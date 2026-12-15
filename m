Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340874;
	b=BiyMpp5DdWiNfU1HjI+fbmV6Kx+D71upKYB0vnOQOF6vFTrmU1M22Gzfqgvy9VGsIlUU
	 wZ9Fyz5ag0xqiVvRLcMx2Bd9hub0XlX0azSIal89sZyTrhNDXRf6nzfQIGtBjPTFArC4d
	 WfEs4gQLbFweRx/Pj4fwYSYKzg+I9Tl+J2+9Cn4n22XlbXi2z7vva4dHGapcwR3gVPIpT
	 zFg3wOM9Vlm1FJdG7bur5KhtGoznEo7DQ3dHzgPRg5tnjtYuaXUmYAL3XexEHo3KxNlZ3
	 VGRux7YwkrL+U5kpDX8JfrMhzKJad1U+f+vysdKwbwEo+S//ic9AW8DyCj1GGh1qTeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UcelHYti4vEtVDIxbqmlMFFQTAuNd+Jut/BlocYEQb4=;
	b=X5wNu8ekB8eTybf9RCLxVxLpLXCkxWjSd2JSuwNk2efUdZu4XP0Xe++4FujSFd3d7sj3
	 l8hdVgwoO3UQTV+LW9hvJ62wfXgbfhz96sX3NxdEULNiaRYCvL2rT1+z6b5gpMErqkTkB
	 8IUsQAkvtLLCi5Hv6sVmfg1VwNVtlG4t1SMB56f/2W310QsWhUmq7A9YTXcAXCuIiF7rV
	 6i2a6Xmy9h3Tcrvg6OiitsF9weBBqNREYgFfUtnFkF8ofLExjtoWR6cc6tC01LJYPiPdM
	 aDnQ684zXaiKhiLq+qlQwW8csL+VaKRiTjERW3sdUQNfNbUjDQ7YgLNuTz5tZr2oRdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yuQYC3nz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7ED606A31D
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 13:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D7ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yuQYC3nz
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so691851a12.2
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 05:21:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340872; cv=none;
        d=google.com; s=arc-20260327;
        b=qRFckwHXZjD451Lm1FzgZr+NPFcQvCXzz19UR7+N/BQAAmCAAjms0Wms7iEywnF8RO
         Q9pZ8ouNAqfX4hHz/ewdIPfSPThEHVqhIg1Lgvv0Dky+VjfILdft3KGcXUhOsBKIYyWw
         L5VDhcchiqlskKKcVWcfAmoqLd0AUIOrfeGeACKeeEr8vaYFAMUf+bESykt97qRoYp6d
         dmqG5eIb06hq7ag6RVgp5/jzgOHhfse7hudsmdS56cQn8B5RH/tnuGeK5lYb1FDesTU8
         lI9L6PvCUy5bZxZw7uB8m/5ncKOTLZ/8q7Jb9AsLBifRyhQkzUZCRUtLzWhu65PtkUbj
         5xCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UcelHYti4vEtVDIxbqmlMFFQTAuNd+Jut/BlocYEQb4=;
        fh=S/nMgx/REl8Ds75aBN/3lP+ciLYiAz0KcJnF8LwnJsA=;
        b=c2sXrVNYyw/fKtsOlxTNAPGvMYPomug7yvULSsSfUgCM6NFblM4DaAX5lPjuBu2WVT
         Sfq+/f/rAN61rtjPMqdkYfniPWuNdZfX5PVuBbxYUoiSWAmEtVH0RKhuUWaSPC1zqgaW
         hzY1KFHUy2+GyaO9ZCLcFQawkJAZK5i9NxbVMgqO1IRyE81bM2kg2HfCgyrRpKnd657t
         O730/haBp6s/OPXAwuIqeHnRxWpdo/YZRz//m+pfCkK8HJWls18c6m2PtDKdIuwDfzu0
         rlcfUSAN6A1y2XuIFK9Yo9WComJP6DCE3+HdHf+NIv5TUfoImTOrlCxZaNHGpBEjT7R4
         tasg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340872; x=1797945672; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UcelHYti4vEtVDIxbqmlMFFQTAuNd+Jut/BlocYEQb4=;
        b=yuQYC3nz8CfJw27834bZIJRIs6g81+VYNacdfd9HE9JcNQyFWBHUrkzGvkCB1M2+b+
         nFWIfhlSUi/x3SBY3cNI+Sn22aL8g4ybcnxUCVVB/t6XQ3vwAdhlUMQe+qeJY/sZ0Lh0
         gMI5EVYPDPFBameqNbO/vrOI9eKBY8NbMA0QLDxsgtjKL9XUJatZNZX6MCcO/14JxcU/
         /ls/BTPHEEex1w2hlurOmdKeQIKBWK/R9wpYwFagOoWi//Hq8E+wVUk8atFUQMAh8HgJ
         qqpMP9XJ+mv2aIx981iXTYkBJGs+ZwKJmZoBzP1uWhjkrJBMswQ7CNVI6JzbYlzCy3db
         SqZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340872; x=1797945672;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UcelHYti4vEtVDIxbqmlMFFQTAuNd+Jut/BlocYEQb4=;
        b=BDsyWUgykVoI8tAhCJ5XFq+UBxhOoy6Aet1zW33R68Hgj6/2A0MIPHixCqA/W0Zx0t
         fSKLbs7G0ksdCJvtr86SL0ISCJ4699ZFy3cOLBt84mQ6m7gdZGvZl89qPvTvegFOuih+
         Mh22AneGZxbDn7zSaKEL7exv9Zt7pLbiYgRd0FRqQOBFBpxJiB/A245CimMVNj4kMulA
         wQ3sYvuM++VFAQyKulXniSKifgWBRKl47wf2pXXt/8AJUUFychQNpJ7ZOABfSPYfR6BI
         7PTLtTgeU6mTKXrpwv79XoBmBJAZ3jZAldAu+NVM12MUs0QkcoewrKeuX7BP0IcgT3AM
         WDLw==
X-Forwarded-Encrypted: i=1; AL+hErHsrBNMfozmXeFeG1KGbzrPsa3q9Ar3JYlzp6pH9utqOx59/wnQEp43iFeGN8kEKKtKoRcImKfqG7M=@lists.linux.dev
X-Gm-Message-State: AB4q+uHSXn2kHP/H/QWySdnOGaTv6vGla8avHUD2ZhOalm2tzeladVlt
	TJCgisl7g8dzyOqTlcerRHUAiIMmcRlnfs+Z7q1XaFNpBGlZQeN6ob2VuuIBHvvadzvTvHAJ8nj
	d/dsHrQqzIi2fY0AUVRPtnnGu5dATXYZ0FKhhLwrO9Q==
X-Gm-Gg: AZFdTZdB2UN4pyS3RSHMudEmHvarA4naugwtY26xMOVjusf1vbpTOM/dxdeHMHWXNO5
	xnp2T9GfKovHofEts8BT/bLumu3t+VSOMK+6iVmEmiWH13yuHlH40b96MIpra3an30aqQO4MJ0W
	MC4PriDKmN1MO/8OljH1CHFTwr8zL/c/1rHEAp90mY33eIRrVXtmHCdyEipv9ZQtbvIiPgYrR4R
	2YeyrkvkePWgfbHikGulnK92jnVyXYeWJXA2CyZNHmnjQL1BAHPt0mBG9VgJDeNpfWaXXexsmpP
	TUUfNRsX6+CH+0N8ia9qOrYxzzmQnukas9yIzZA/kvTSiaxMainla25KP/AMnqJTUhImMdUgWSu
	D+zrCPcJnKn4KMKcSPns2zDAR3QDxSY11HSYs/wPT3GvbbLxVkpF5pGie5Yc+bSOSjvo1gcoNvu
	UksRwDI+wDgpstWw==
X-Received: by 2002:a05:6402:c4d1:20b0:6bd:2ed4:d0fd with SMTP id
 4fb4d7f45d1cf-6c7fa4b8d76mr1051832a12.26.1797340872190; Tue, 15 Dec 2026
 05:21:12 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-15-vincent.guittot@linaro.org> <20261215112830.GH1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215112830.GH1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:20:59 +0100
X-Gm-Features: Aa3M54p2VHsKMtyu_Q9jgZwXfnq0GqFn2wVtxUJ3eYq7OkwyL-EU9MRZZ0e6JNU
Message-ID: <CAKfTPtDC36_di-dOsiK20KcRJG4cp=oCXkZVx+fWq9+Z1byFJg@mail.gmail.com>
Subject: Re: [PATCH 14/20 v4] sched/core: Add rq flag to tick parameters
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:28, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:12PM +0100, Vincent Guittot wrote:
> > In order to force migration in tick, we need to unlock the rq
> >
>
> This is a bit sparse :-) Why do we want to go do this?

When a task is alone on a CPU and misplaced, like a misfit task, it
will never get a chance to be pushed during the scheduler callback.
Instead of waiting for a periodic load balance, we push the task
immediately. The other advantage for EAS case is that you don't set
overutlized that disable the EAS mode
