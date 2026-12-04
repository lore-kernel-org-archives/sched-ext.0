Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406158;
	b=fhtS9AD0drgUzWx2450aLsQoU8ykLISoYGDiqFxQoii7/KTqRksLP6L3KP3ujd58V6tu
	 jDD3PqXERwrqmm5x+mxAUS9OIGMj9c8fsf/YpnSGT6yDaJZWyjUUxB6AksdSNcQPVNSq7
	 EovWl781/KvwJItedWsyLH0/TdxTnZh7YOVyiLM8N+/fUXcm3IQOO0w8a4xauk5F28wwl
	 xNhtm2c/I+OLx1ZdlWKEkksGSya/gGd9pjQd+cBPEn1sxMWRybr3uRUYsXehbsEgZ1vt+
	 4Qy+RLViKSRtOut/T4XhMjy557sqF1+UQyAXgL1NGDTe4WXZ0lmEEMftNZIjAiwqf0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NSK4fNrxvh91v1o4EzDKI+cpNDxDA7q9MltpN0Q+h4I=;
	b=W8eYWGFW+Tj/uZ9nhYWWmiy/+M2x5P8M+FdBAP2GJvdw9Gb14WNOzAC3/0Cfmq3t3QB8
	 Xw5RhphGxXfp1VG46tiKYrU2rTHf+hbzIWkbELVTrqsHG28BCTV7KC/2gqcuR1InZOvqW
	 1QGPECzOhIOTUWmd1Hy4y4g9m9Ig28pzCMp4vlBVkdtUHv5OrUCLFhIMLiQzyDw7XRa0E
	 rg/ROb1tNWLiKuWBPCET1hnlIomZFCF3o2KM98aGJNYNuH+9DgamMA9k++fmE9jsHeOpT
	 BJjMpRuq26g6xFH6537y8qNuj671QUiQ3AaUuDXUeaznIX1k5LKEM3sy8oUAtMY1/sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=EfboUzBS;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2F6606A322
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 17:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E2F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=EfboUzBS
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5198302d38so203780966b.0
        for <sched-ext@lists.linux.dev>; Fri, 04 Dec 2026 09:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796406155; x=1797010955; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSK4fNrxvh91v1o4EzDKI+cpNDxDA7q9MltpN0Q+h4I=;
        b=EfboUzBSJF8aKBb87tAaTo5wUIHf+V1G83djhKOEeIT1xz2RM/YD4aroEYzC6zqAtU
         oqwlfmVlpgJhSI0jx6c+UIQ48/YVHrDDEZ/tX97VxFdC/RCDAQtTsjJBA98Qq6S0mdx7
         5OaderVzeCNNrjuwwZ9PI2qWBWtfg2poenH+o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406155; x=1797010955;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NSK4fNrxvh91v1o4EzDKI+cpNDxDA7q9MltpN0Q+h4I=;
        b=zCs2P5tIGzXRST0Evan5vKzXOErsKRH7g9zFW0JsZqejC/aJ9eREXfTMOsWEtmolKV
         D7IMQOUXJ9POH9TdvG8Ti/mkkMRB93AAKE00T3xuZsIreS8VLuZSvtOjKwbXKEB7ZWwD
         4nBU0UkbOAmcE22AQJ86xD0aVk5TyjBcI8RnBHJ1L8CEdnBT9/iSun/vNif1aOFLBquS
         CyTr2rYhFp9iNgawlBACjeN5W0aqsY8Nf8dc0aYi5GKagtq5bmAxZGCAeOev3/VlORP2
         uwyFTVJ9Hx3kHhctvyk2p92UNbe0SUmTvugu3XlEDgxqb0gcPezNSQwRUNSntrylossx
         yvxw==
X-Forwarded-Encrypted: i=1; AL+hErHcwPRyF9FD+I/zEcmjtJR/C/F/JEFj9REocUqa1t0jcfvPTlcySIgzUZ9nLN6KfBrz1zQsLcxrPxA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/H0fzCLKWwJHrvrOE5Tv+g4mENiaU8L8j+T6/4SMUwOEIzNGd5
	K0bTsXhVm7iNLaxsVzmL4mwUyAJQ23schOLFFm27Kg6ldpH0Gj7ykkZ63cuQKIs7hqSsEBTZ3fb
	6QJ/+47A=
X-Gm-Gg: AZFdTZfGL/lNaSPi/5FFwVuk4wymXitYChuDmDlDl/mU2qG0qUMP5znGxRFqGVY6XiW
	uaj4RZ8NEplzw5TlXuQkQ4dBL2cJVEQlXcVtKqi11vUC4tzjJBC5gNop+lkpZGBaQ7HnHwtLctH
	MQEQTVCTJ5en0wFv3CPa5eBf4i+KqILOVxBsc41pRzxX6vsU93dJm/FM3Xhm1R84GKh8Wthp6Oe
	HuQzSrkJVV6qZJ59rkmQiyaKXh+tr+rBq0gsGl55UFJCMHarDTrum/HinCUL2gcQ+CRr3EOa5pt
	utULd1eTQhtHv34rQM20Dp3kINo/tYhgv+NS9g8eB7hjk7wOUd5/Js9cuXorvhPfncLk4Rf1tx7
	BnVzZMmZVsn26vNoFVosDqNr1DvCYccmLqRROcy3Fr4R1rkoKgN/8IePWg1lsPn15e5Av1+5MAO
	JzxNnXNxe0JSxRxRtpeQedOURbmH9KPzEpisdTgexriwDV5phdMshZI1YwADRQtC5g7sKh33eY3
	1Ewoe83b8upNTJkRCnFT8pt5aEHQCw9xA/wYYvm7NmxxRmlO1SlfMA+nB72Hmgt14FVP4DrJq7g
	a27ARHzidu5BiylQJpYXZXGmelmFulx95IO3n8dOLrahGK0qmLZK5NBZPmepiVLBpENA2fHOStr
	oESA=
X-Received: by 2002:a17:907:ea8f:b0:c46:8b51:c17c with SMTP id a640c23a62f3a-c52624e7ae0mr198843566b.17.1796406155359;
        Fri, 04 Dec 2026 09:42:35 -0800 (PST)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com. [209.85.208.46])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b9227sm145056466b.11.2026.12.04.09.42.34
        for <sched-ext@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:42:35 -0800 (PST)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso1521726a12.3
        for <sched-ext@lists.linux.dev>; Fri, 04 Dec 2026 09:42:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEVZvRX7MnDOYGd8g8ELClqBsNBT0KvrrUBL6H2RLfOvGp7v2CfB4oowdUllcq8hSuWX4GBeMfp5mc=@lists.linux.dev
X-Received: by 2002:a05:6402:280f:b0:6b7:b872:27b4 with SMTP id
 4fb4d7f45d1cf-6bcc0c639famr1807783a12.21.1796406154441; Fri, 04 Dec 2026
 09:42:34 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6d3898fd23bd2d67f573f5dc5018094c@kernel.org> <479190828ef22bb4af9ca7580a77abc1@kernel.org>
In-Reply-To: <479190828ef22bb4af9ca7580a77abc1@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 4 Dec 2026 09:42:18 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh-JCr_ep_WhNb=b3VG9EUQd2FdxeAvE8yxq8-c5KUzoA@mail.gmail.com>
X-Gm-Features: Aa3M54rPLp9MC_hlJy4f60e2D3IoDGRYKufUgI2E6prk5MMQhVjHz5gFxaEYSjw
Message-ID: <CAHk-=wh-JCr_ep_WhNb=b3VG9EUQd2FdxeAvE8yxq8-c5KUzoA@mail.gmail.com>
Subject: Re: [GIT PULL] sched_ext: Fixes for v7.4-rc5
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	David Dai <david.dai@linux.dev>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 09:14, Tejun Heo <tj@kernel.org> wrote:
>
> Would you prefer selftests to go through the development branch instead of
> the fixes pulls? I've been keeping them together with the fixes they test as
> that seemed more logical, but the volume of selftests is getting higher and
> it may make sense to separate them out.

Yes. I've pulled this one, but going forward it would be good to keep
the fixes branch for fixes only.

Your tests are at least in the selftest dfirectory and run in user
space - they don't affect kernel code, so it's at least _less_ of an
issue.

We had ext4 tests that were added that actually messed up the kernel
itself in the process, that's a complete no-no going forward for me.

              Linus
