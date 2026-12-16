Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397848;
	b=ThFTkmVZG8x5MPDo490O9wrYYKaGEJdGEcnJlH0eXwdz7wi76v5JlZXMXaGUIb9TUu+j
	 QPvVku6LuOydLb7vRoWKZgEh7gu527Z358j5mtp16BjrhY4jLC5+uyGv26euHQq/NWo/2
	 mSNg2auJryxjSl9ONQ46oAkJDkWNITvUa2djyHWakQkB4pLCAewytzwOwSh3dAzpdzFfJ
	 PWKdL05K/q08yE/dCjPyfdkpRqf0xslUgi8ylbl8zEWU2UV9rry10VrzoejOpLtAyJRBe
	 d7yEFqoyPpfyKxkvgQ0OaaTbiIsLM+o0UcvvbKkYQhSOJMi78mSWvP5mVxyGUMMDz4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=hn1yv1nKeR9VgDu7rUV0X9/Jsw+MyepJbeor/RsXvZw=;
	b=I1D3ynJHdxOEfj2Q92emTyiuUXYv2EoKQlUgNlKBEB6M7VUAFhuWi9Rs9mHYjq22LzzU
	 tBzzd5vLdbqyn3FK6zUwAbgAAe/0Se2pz8b0K/CYN0QWF9976TSlT6Gxz2wq1e41bRDM9
	 g99iWRd++7qpcIoqQlp189AkSLAX30L29DEafYVD8DSKwiKeAf+hMpyjiQujGvVvjcr6h
	 /JIS+r3nU21sAfbn1x2xCiOGzsdsQPZLTKSD+iS6V1GF1kw5qe8Ypzdf1jImzMWrLhmuG
	 TSz3Yn19vUb6qlc1gor29hRqdrCU73/9hA9iYsODOEc3rIU9Zrq2aLNqPx6eFji2EPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omH7HWgE;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1713E606A31D
	for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 05:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1713E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omH7HWgE
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f066274caeso10156525ad.2
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 21:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397847; x=1798002647; darn=lists.linux.dev;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hn1yv1nKeR9VgDu7rUV0X9/Jsw+MyepJbeor/RsXvZw=;
        b=omH7HWgELQh6X3DRUga/04wKzYK/Fm47m7IW3pu2b5IDv84f0oGyr7Si0w36XquU/C
         xUvDjl8GKnCjmxZrSnOu8ePIt9a9ckvdy/mnmGoiavb84ApmksWQoAHaDddGwfGk1CDx
         y7XjCGfif1su/FX/JtGXnkdKzw6tzI3r8MFnniql2N07hl48RwmSuOykpP+G7bZqQyfo
         f3+33qX+EJUBWvETDK2P8tkjsv+m/2qwp05bfkGYPFxgzHyigoRmaDcgTpZwELiKTx24
         cnNcUcu7lbUWQrFdbdOMOe0VpTKPFvvdpf5dlD0sPxPvoQmVT7Fv7M8VkufrTaogFIAx
         +VGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397847; x=1798002647;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hn1yv1nKeR9VgDu7rUV0X9/Jsw+MyepJbeor/RsXvZw=;
        b=sJXKdbrq5iLdZoylD2AfSZwp0VhpryNLBZia+MV8d4MZ9tmkalBJ3z7rP7J8UU7o5R
         YIOuMEEQcTReswr+F3jVTZFAf7whjwEsu9hKs2/DiDkTJ6CQvc82yXaBGpeqTaIWvXP4
         Bw3H2o383VVxJcNqcdLCt5IFsRWWTIUvVAvtTygd2uPKPReuhkbMOrtMYDAxfdu+qfmz
         b8fOMjGUB9/PN1X9zM9fJ7f2ajd9dQklWyH6h9YSp+Zfy4qkteIE76cq5ufWrk7Jc0Xq
         Hhwh+9eW5S/o0V5fGMV5dIe+Ru7l1B/sA5FRjcvqYCbViswWQZxP5bwCIo24cdAhCnMo
         /5FQ==
X-Forwarded-Encrypted: i=1; AL+hErFOm/9ilDC83o9hfsCjRYYtYd+pl1Y5qAqIFGtoy1CD+YpEJDwmRUryHI7xPCyflEe14+vQbdYymak=@lists.linux.dev
X-Gm-Message-State: AB4q+uHWibBWO/jLxULJywed7yxmYgL2RS3urmPMt0eOG+T/tCn2V1mv
	KtCpw569eL0fFJEpQpC/CJ2f9H8+I26TRiepoJqm7cgjM5IZCq+eLT+3
X-Gm-Gg: AZFdTZfKYl/Mm4wXOItSp9ydjlMkmMWyT9J6X9Uw9vdrzM0ukqPLS5Pdm7E//pSrfbw
	F3DRDWhPA3EQcV+4OtH1u2wGdgjtqsTNZufjZYFgEEelffTkDnVnCrs0XEKTXicuYqt5FfsOuGY
	dlFEPSWNfFi3TD0WGh1RuOasZOoNBeKZ6CwxgZTl/GCQqx8+zOeKalVks9kSejttSWwUNbodXcd
	UyciIHpRE+jgsIDFFBqf3Vtd0mTR5Of+ez26mZ8E7Do5yBNjn3q5CFHnOkf31Xn7CXAxTkCkK4I
	C4vdU3+QbdqpHjGrEfikwb4XnLlMNMizf9e5BKfWIG/BdGJWndWKpbnjUNPBIyEsaY6XlObQOdX
	B1DuL0l+UEIHckCcRY4i81XSEY9UVw7lzrG47BO0Jqokb6Ghvs40kxt5y86UPQiHCKN6RTtAjCV
	34pNu908/Iu5o5wpatV9lLkr54blltGCP1Gh7lvFBLsGdBXQTeveu3vhe1PKWGUr+m1VbKgv+Zc
	N4od0hQbDhWAp9e7Frsw7Kwrq+y/nIQvh1ToWMv+I9A8qn3reHt73CfzjbdcreOlm+dBB7bIjLb
	047MutHoiwiNyjfIMeISfsBi17idYM+giA/ITR6oCheDcUPnLEK+
X-Received: by 2002:a17:90b:3b51:b0:3b9:4809:f4a6 with SMTP id 98e67ed59e1d1-3b94c958b6fmr853116a91.23.1797397847356;
        Tue, 15 Dec 2026 21:10:47 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c9f7sm3827989b3a.7.2026.12.15.21.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:10:47 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: Lukasz Luba <lukasz.luba@arm.com>, Vincent Guittot <vincent.guittot@linaro.org>
Cc: qyousef@layalina.io, christian.loehle@arm.com, sched-ext@lists.linux.dev, changwoo@igalia.com, void@manifault.com, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, kprateek.nayak@amd.com, vschneid@redhat.com, mgorman@suse.de, bsegall@google.com, rostedt@goodmis.org, arighi@nvidia.com, juri.lelli@redhat.com, peterz@infradead.org, rafael@kernel.org, mingo@redhat.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 18/20 v4] sched/fair: Rework feec() to use cost instead of spare capacity
Date: Wed, 16 Dec 2026 13:10:38 +0800
Message-Id: <179739783883.2580771.8066019999814166677@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <1e1f863e-2173-4098-9057-b3fe995d6b53@arm.com>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-19-vincent.guittot@linaro.org> <1e1f863e-2173-4098-9057-b3fe995d6b53@arm.com>

> I have spent time reviewing these changes in feec() and I found existing
> issue with the EM runtime modification and inconsistent data.
> There is a function em_perf_state_from_pd_all() which would allow
> you to take the EM ps table once and use it many times for your
> find_pd_cost() for the same PD. You will get the consistent EM data

The direction looks right, but your [PATCH 1/2] diff does not match v4
patch18/19: it modifies em_cpu_energy()/compute_energy(), while v4
patch19 removed em_cpu_energy() and patch18 moved the estimate into
find_pd_cost(). In the v4 tree, find_pd_cost() still does an
independent rcu_dereference_all(pd->em_table) per call, and
find_energy_efficient_cpu() calls it for the base energy and again for
each candidate, so the inconsistent-data window is still there.

If your patchset is meant as the foundation for v5, could you rebase it
to pass one table snapshot into find_pd_cost() (e.g. call
em_perf_state_from_pd_all() once per PD and pass it through), or point
out where v4 should take the same snapshot? Patch19's removal of
em_cpu_energy() will otherwise conflict with your patch1 unless v5
carries the rebased version. I might be missing a base assumption
here, though.
