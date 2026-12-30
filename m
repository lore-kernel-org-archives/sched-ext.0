Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798646664;
	b=P9qT76xb5oLYr8IzF/gRpaMrqtC0uxXn/OzFR9bnDDjnWzf1ziYR0JwQ5BkKK9blKG3h
	 tQH45+JXCWgA2nplGvc9YrQ2ZPyVq5I3fsFY1W9ASH+rbWGqAwRB7sf78qoIoHQ0gFlA7
	 UTQfkc7P1qgIWD5DhXbq8t/sTniZFZ94UPP4lK2NyWhhJIodBJzROznkQOq81msW88BIa
	 XOVrjwD04jC4Mr6yerWPrNL2x982EaNmAovTTvKqeYQ+n1LE8jUnuAqtoP9PUFfbPl7ub
	 sS2X0s1+hldx+tVQuyuZ4+U4RYc6/Ljgm4LNzD9kxYu8OjFDThtyoC73xm9Fe/AKjGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
	b=BnCMrU5BfFM65Ib3IgBKN2bmAXuUgViBQem7crGwk5EMLwwPGc5mlSN9xKesv9MAjIwg
	 R4+FEB0DcvFZJ40cUTb5djqAQME553R+ym45ml2EC0jF18QyXYvplIjzF5zWxJKjVmrwq
	 CzdBZnLybuHTeW+6fzREhsJChgAmnaxwWpLhfhie5FBU0xmlN79EbTlcTaHY/7RIHXjf2
	 IXRYDBmOuawMkOMA3pm5zbUjdsFrapH431BqaCcjkFeaad+XqiyA0ixGJHVlBgrRrrIsz
	 OWAnPGdiHDBj/kITwwv3Grs/FP3WchaAkVDRcI7oid5R8Xr/Obemw9sjvDj62LphB2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRVTg+5o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1654606A685
	for <sched-ext@lists.linux.dev>; Wed, 30 Dec 2026 16:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1654606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRVTg+5o
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8665653f0b6so5188815a34.1
        for <sched-ext@lists.linux.dev>; Wed, 30 Dec 2026 08:04:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798646662; cv=none;
        d=google.com; s=arc-20260327;
        b=aQU5+YamF+l5p9Obv6Qy6AL4CwmmMZCe3b6j4bZktV/5rRDUpd8XAM5/z5Y1I8wTXt
         pIJ2lsbcAuqfGhm8dQ/Yg762YoX5lsYxf6LwWPm9jgRhfcGM1j6i66BC0FOuIfl56BVQ
         H4K4DmJ/4DA2NyOEf/1UhTEd+5ogtJCpj/iyML571+c7LbCv/d+WKWOBr5q2oTMOtN56
         p2fq2cKNNULhG9YC95wqr8guHsro0BpDrOBqBLP5CsKRwRU7XAZSqOIf9Dlvuagipdod
         f4CC+Mp/ux+5a9GWqBwOcz5kjbwha+FwtwHh+nzSmgqlGmB1inLl7xzHZbnJtz621EHS
         eBJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        fh=BpWSJWcGRgnHcMKUuf7BsEpW/Uk+8Ukeb0loExX/wSs=;
        b=MsAGHjgU6jleO0eHV/sL2S+8GsJu/9TQ8ZwKROOES00GEoPYkrbFF95QMzFrizuWeF
         hUe7ZHJajyfgE0UJPNTr8vNB76IzeyFxFIA0LOhgM+23MQRqRLbewF0JtF5ktJYnASqU
         uYb9CBTzIhrbQ1xUcjhqbwF6z5/9wkUdheVLrmqd7Sp3Lysq9qDkJOddBaVTO6WDkepr
         akP6D33do3x0vcRwcF/nTB5g4OQYno2iYI8feUZsM5Dvcg9AT/Fa5AZbzSLIkmK2VKl4
         lWA2a+vpD7LAUbikYYFwjiqQykw7/M1rV4Otyv7HQ6I1N3ZPBFcIeuOQTyqmazFqMo3O
         ESkg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646662; x=1799251462; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        b=TRVTg+5oxfVblVX9+O1SYlCHTIp0LIT7AFtQRfXkhCo2Q/AYO07dG6Rei3dkgVotOb
         TNx9p/SEen8qEquzFN8+9EJm6iZxe4xVyDpcCyCClxBEMkaMLMzwnRCQwEBjGBAdFtZB
         ag81I6RqrZGj0DI0lMpdrfD+jwKFT8ozbjMuacc+hYMqy0c9YPjujAh5GsUVhIsvMZor
         72uHJwnDawd6rzVAz7J1QX7j2uyLstdYeJW0PGBwAfUKgUanN1Q4p4oLnBNngQyyoTgd
         C07S+ngrxpudDCoXsaIEJCYXhSN0RVfCZqzaEBH7UXAzqUgBwTurP9FfsY5j6nwf/UVe
         VL1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646662; x=1799251462;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        b=p51L3sQDQoLnp3fH6Diw2KOgKdlhvF6H1yG4C7gC0DsDNi2ywJmQ83Kc22sjUsYaB0
         8JOE6b4xLFk3ddPDUNm/iLLgIL2iKrja1p6fD4UnzsWJ68u1dIz63wx6UxoEXqqjYn3m
         7U4VNL8RpjuEUEZHl8kU+xg6fnsc+oOif/4pqzzbJBSVFEDlvE+JXkQ1FrwRaJA58QFE
         2wXHLCJ0ybZIrndWBCWIzdvZN3do4S7W3Lj9osqwwkC57GfyxT3FvKgpENjQaY/0uWfe
         0lxniqVHttNL32KV/eIjPkNIMYJFkUJzHBpWLNrBmzyXBEzpE9m4v4RP/vCz7Wv1nWiV
         Ok7g==
X-Forwarded-Encrypted: i=1; AL+hErED22QaxD7sxg60TR7sQ6lujrFMeejQkQF4aNSL1j1H9bdF24OTd7KpLAefeuCbLzCLk6M74F8do34=@lists.linux.dev
X-Gm-Message-State: AB4q+uH/gL4Lc1m2IK2YSR91cd2mbM9nTK0LQEUeY/rYjIA2+ZLecjmu
	TDOUnRmrRbDZh+a5kUPAdUbWisWnTSBiG98CRDMYyp22Yf5dTf2lakt41YPe2BQ0isuIArD16Ok
	g85biKGZetaw/o2b5lfMMDnQsQzeGtMU=
X-Gm-Gg: AZFdTZe6JLyFGKdfc47u9QTSnBQ4GX/qhIxSlWiYBFcyLv+YJDZ2HJVMWSwRoShDM3r
	5M73Lkzzdz951klS+yv3kS6pszy0JX7EfonQLo2AcdlVHPkuImY8eMKi+xm3NvuOFGv9OW1FyLg
	FdDQ8z2WahkLWN/Ysdf9DWfD302eSLJzSpKh4ORG0EA/TsaOSC6OVf+lMfmmUnZJreQVe7OiMwb
	+bcd7QuTL2civkH/BqkZ9GBqlBKjtGVojunCsu4OP5YmRkTqPEd5ulaUmSvyk4Y8L1EEyRmi9OC
	hqxGREMvx/Zn5uH8wWWZolqreiQ9y7tr+bNq5U8Xh2y2vVjW5k8cXg7IOf0RR9adLOJEMI9HWgi
	a3smDtBg1ttMA/97rn5nYyZxeAvz7oDvpk3hPMfNB8w0sPlyen6aMxCXaB9delo/EHVt3R8rdyJ
	JeGkYrVgEw/nQi
X-Received: by 2002:a05:6808:c236:b0:581:4c78:2927 with SMTP id
 5614622812f47-5899cabccb5mr21861368b6e.36.1798646662659; Wed, 30 Dec 2026
 08:04:22 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230135934.77825-1-moha.bekh.pro@gmail.com> <7b5e2131c34913eaa8916f0179a38dd6018831b2270a8531b009aa0aceac0fa3@mail.kernel.org>
In-Reply-To: <7b5e2131c34913eaa8916f0179a38dd6018831b2270a8531b009aa0aceac0fa3@mail.kernel.org>
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Date: Wed, 30 Dec 2026 17:04:10 +0100
X-Gm-Features: Aa3M54oj_gG1LHDw5ylbeUIaHcS_efI9NWe3rAuwIYWMD8KcSz_LU3lKFmCwTxg
Message-ID: <CA+TGQ+obgV8ez2MXT6J_mHMc=vyfz8zb_xGP+TN2d-k8mE1ZkQ@mail.gmail.com>
Subject: Re: [PATCH v3] cgroup: queue css release work from irq_work
To: bot+bpf-ci@kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, 
	roman.gushchin@linux.dev, mhocko@kernel.org, shakeel.butt@linux.dev, 
	akpm@linux-foundation.org, muchun.song@linux.dev, vbabka@kernel.org, 
	harry@kernel.org, hao.li@linux.dev, ast@kernel.org, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org, andrii@kernel.org, daniel@iogearbox.net, 
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026 at 16:17, bot+bpf-ci@kernel.org wrote:
> Does that match the tree this patch applies to?

No, both traces are from v7.3.7. Since ce857f202923, refill_stock()
calls css_put() itself; same deadlock. On a79543c10b20:

  queue_work_on+0x61/0xc0
  css_put+0x11d/0x130
  __refill_obj_stock+0xec/0x3e0
  __memcg_slab_post_alloc_hook+0x4a8/0x6f0
  __kmalloc_nolock_noprof+0x5bc/0x660

I will fix the changelog if a v4 is needed.
