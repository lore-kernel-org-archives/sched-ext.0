Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798592261;
	b=2Flv2SuninUsjfteUSJ1RNzABJ+Z4hp3aAflB9umqNOWN+86IqOK6jhO8aHffmR4Hcn8
	 mnfiUSazIKkzNKgQcYpcVUx3h2AzdwE4ktuFfyjgsIdarocai4p6H6/coZjw6ifksw5ca
	 l9wXKrfxp5ZRwo5xP9gHgQFl0n0RniDISJrg8Ptbp6nvCTPtU9LjWS04bT7DYTHw2HFeZ
	 8OzyG+Ub/YQ08Lh5KMqur0a5OlTiwn99fwB3s9BWGzOF1XueOfctWDgQUNz3xc+1g36Up
	 tJb1WovqrqdgVWDQy1WJ3ZBZp3A0hPUn6SrbCobNxr/J3mVzTOcPKHWShMYez7eFSzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
	b=Lr5ZZvVB6fx0fbYWod9uuIZ4H7UgnglCBeceT7+PexvBfvgtb5JmwyVW1k8XI3AL0wBX
	 JCirYgJjBgJCr9iuN97xNEsww8WlncGKSFlwA890/xgQS03u7dvUCEE1cp2mFNvrgaMbs
	 9rd2JfVCiaF2+xG+BhtQx+k50oKLgo0cvqffhFbrPyfbRZct7J9GO1+ZIJL6P7wiPJGaS
	 1EWBglcuAMHLGBobjYzPxmbda4qAm0qYgmtwveanxu+ihlujLR7wHu7wxE+yxjq+ObFV7
	 O7AC3pn2stOaQGRx0/zvCSNfqmEQpLKhcdzwRdIkC5TFqUepwqmVVFpXjZ1C3AwuYrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KwnajDnV;
	arc=fail smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355EE606A68A
	for <sched-ext@lists.linux.dev>; Wed, 30 Dec 2026 00:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 355EE606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KwnajDnV
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-51cd1ff7acdso3555696fac.3
        for <sched-ext@lists.linux.dev>; Tue, 29 Dec 2026 16:57:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798592260; cv=none;
        d=google.com; s=arc-20260327;
        b=iyp4BosEvMKo/vCaDsOaQqt0lB/9ghF95xeaivHIx9BhQFRKRlvgfyrhRxiPGxzidC
         8nfXojQgrsCv125D2KJ4cNZkBJhOp88dWrxwex6E2PpW13NjjQh1dp01qmahk8WEZD82
         1LC33KYEv7+QFkJ+Hukcugi97UvgLBnNPVyDR6Pc4uAhIkMadpJCda913kwy2Z7oCMyP
         PKEvQ+eHF/6TEIX6wVoGphiI4BiV7O/3PGaf0xkuaqdM/XbAdAbhumSKbAoxwM7SG2Tp
         aEDLik8U4fZtfBOFXC1oiPSL9tV4Q8/lyyj5uYBp5I6SBh3fUnuiK8IIL15auNxIEW9w
         0ZHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        fh=KPcsWPV6PfU+F7P9sXmPFcJftCtE/2hwCK/YJxaRJKU=;
        b=VGITEXPAp6qHZ8vHOT4I2DS7C2o0qjyLgBMIVH+ncOGPgk4Udb3lL/wJzgPr958y4E
         +z0Xdwre5qiyKmdzmBP/VCphgX5A1Q/geNLi/0SRpmkVqdTPv4oEa3H47mDbqNmwi6yl
         GJevm/HVyhN1TOBdISa9RexXnV85TMXqkEjr5tqXZXpSOiaqPLMShiunGoUwiVPIMgzg
         I/y4RgBmhAkMMznXCy/PeHmV/LUj9BZ4VtvTohCCTF4RlLnb73cnRvVDVKFrdudLoL+G
         blghIUTs/abS6nZpf1FBRZ3KZr+KB4Z0a5mhQZwAJG0VkcNCY2crZAZDHENjhJYl/CgB
         ueKw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798592260; x=1799197060; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        b=KwnajDnVWbOoGFk/VmdzHdYQ0pIHL0qK5s0nEXaRAU8xDXPLvGTK2BHNa4aYmtFFaJ
         Modf0QMFazexNvy3cGoaXJQR874S5t4BvuG0ukpbEoeJgfyb3Pp627W6k/l7ybp6d1fR
         VL9kWUmqJ1n3opHwsgUyRk/ZmfUXW07x+l3+Mhpu7U4kE9U2Zqot/GqtqCHVys4x44sn
         HdYHQ441L3Z6sIrDzTmIK2+zBXeUG601Y5Li/fDqtX/vAafhFUhhEpb74ONlDo731mrf
         tS6uoukIriGK13WlwaXeT9jwimva7w5C5zdd7FQ7I0bU33r2VnNIlmnYCMuvRerh54pa
         rbmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798592260; x=1799197060;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        b=fDvO2FL/gqyH1qshAE8EYa1ryAHYQaPOFessl0Nn4XZGR1jRdgCoINp1BtTSaqzSuY
         AgzXr/84CSAVNz1yK41n81o1EPSmN8Sj6nXFoyXjh7AblIbndAC+h5fh1e0QbbiDAKNQ
         amT91KfGL8tOQRhHnguaPNrtxqI11mhayHoyIhI6N5jztDjLMIaLWyxbX5ox5pVlLCPD
         iP342aMx4ltnZNEV2AnqtQ/rJVUKsRfodedWssfCB3HU/ZJQGY0ltSv2KegVVoJgecpV
         QWh0igHFHe5X2XYebwlcdEtWDTJB56VoGBrBkvTxAD2bPzuZQAyg2e+Xl8Ik/+nui59n
         4i1w==
X-Forwarded-Encrypted: i=1; AL+hErG9JpuD7Uu2TZ9xsVAy5Q8nzK/9aAOqFnDaDP4LA64i+SThBSCKYBdfoQtVzTDai3OE+LHVvbiR6Go=@lists.linux.dev
X-Gm-Message-State: AB4q+uFDjOExbKgq0As49CiRkjGl2Y41prPKC61sR1iD70J4TsXVbEKU
	vNNM2x14s/BCqxTZ2WEvEABcsHxZgsgA58r0oiGt81hvRT0xfQ2P2kqBPttmShWdI0RfIEB/Jlb
	QD2fyJGkAS9q5D+cOSiwCgU4GPVY2Y6I=
X-Gm-Gg: AZFdTZdmjKHo29XhRJgRFUh/UZkoCk7E0FZ90BjBnTHyVMyMo5mPY/nGG+gGhVK5e+P
	aaO0ddCW99GEbzFSVaTpWDhQ9vIYzr6xPX+7soRgf+2HnOxvyo2mmCc4+ZsGvihA8gNYqvhEKor
	i5FuAG8KgZurb4DqMf5r3hBkOSMq9rH/b2FbHvDR6xO13DotsYUAam/9Bj30zdR+PsTdyRX+VG1
	+PB2kaYjthwt5wTeF8qGfGIIXjYfHLqco69dszErNGJDv6rYV9KGKQI6r8RiWnGeVXzzu4D3enA
	VKqZ5cc7xuQU9ckT1r4GSCR2SHPTkyty/j5HcWb/cNxacTfKqB6c0obXoSpGtA+wAxDBEwJgPFe
	H/vLpefMVl9deW3Lasnzq1/5ibaTF3FswCwzCi6uS2In1VF72FbH4ZzSI15zYASfCCvgRNaURX9
	k987gagjM1BgqNjMhcw2kgR7fJxFxEaIhH2onoo8+P9ypq
X-Received: by 2002:a05:6808:2205:b0:587:8ac9:675e with SMTP id
 5614622812f47-589a3ea3300mr19093230b6e.23.1798592260131; Tue, 29 Dec 2026
 16:57:40 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261229154955.141199-2-moha.bekh.pro@gmail.com> <5a1a937245dd036e9d9fc51242fef9349b2be1dd9c8602f36faa9593bb1c5d28@mail.kernel.org>
In-Reply-To: <5a1a937245dd036e9d9fc51242fef9349b2be1dd9c8602f36faa9593bb1c5d28@mail.kernel.org>
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Date: Wed, 30 Dec 2026 01:57:29 +0100
X-Gm-Features: Aa3M54qU7ZCe6phZU1cG7Lcv8WpRCkMTo9lDJGVWvKwyED_vcQVOosHWJk9NFKM
Message-ID: <CA+TGQ+p-9ZkCNgXCCCaf4+6_Q17KMtSTCfFGNJDSX_p4rU2o_Q@mail.gmail.com>
Subject: Re: [PATCH 1/1] mm: memcg: do not drop stock references from kmalloc_nolock()
To: bot+bpf-ci@kernel.org
Cc: hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, akpm@linux-foundation.org, muchun.song@linux.dev, 
	vbabka@kernel.org, harry@kernel.org, hao.li@linux.dev, ast@kernel.org, 
	tj@kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	bpf@vger.kernel.org, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	andrii@kernel.org, daniel@iogearbox.net, martin.lau@kernel.org, 
	eddyz87@gmail.com, yonghong.song@linux.dev, mason@kernel.org, 
	ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026, bot+bpf-ci@kernel.org wrote:
> Possible remaining css_put()/wakeup under runqueue lock via
> free_pages_nolock(), since page uncharge hardcodes true

Right, v1 did not cover that path. v2 takes the approach Roman
suggested instead and defers the css_release() work to irq_work, so a
last css_put() from free_pages_nolock() is covered as well:

https://lore.kernel.org/all/20261229214205.389094-1-moha.bekh.pro@gmail.com/

> Would deferring the css_release() work to irq_work, as obj_cgroup_release()
> does, be preferable to plumbing allow_spinning through the uncharge and
> stock paths?

Yes, that is what v2 does; v1 is superseded.

Thanks,
Mohamed
