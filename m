Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322672;
	b=KIrcQ4bUBfB5eDWE+xRgekxqnKr4HI4ccU+jv8aATQehzChGWj1bxxpD73asW6sZ7Hkj
	 tExPyI53NUYqf4YtYFAmXAR8Fz/FcNozskhrh4DCcVEQNIcbVe+9vE2aztkX8FhQwhtoT
	 ntXeu7FyQxEFiWZp2YteUBPdVxKG8MsqLf0dblblS3CVJRXCv0iGheRMpf1rglWutMNla
	 wlAwb8L9NtihCZClGp+4N6Bt5zLXNVCOar7oW/vVToW3THwG1iGTSqIr4b5M2W4M9jDkD
	 soKHUMxg0/kI7pVQSJGZEfCmge7t2T/h25M0ets9khKgvTwU2mDJbsxnGtLPwL3WpPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=uEbSzShvg99hPUM/zEpE52+7CmGYsbAluiTyu3iP5ho=;
	b=TnJ48csy8PIsjAACDIMVow2AXlRcrApOL68XAdx1bsEcMiuTzyaIKdo2qNmFLmmwFh3i
	 UmTglysakIrDNjtO7e72I9MoD4yU8PTBErLTFa9pHbdLUns2IMlE999vueunBLiDtjt1i
	 KF+zZi00rnz3bk4TJ+Y0IWbt2Qmo7OS4WY+hYDNTli+izHqdpgq+rEcTqGxt4S1ERhouo
	 dG+U/SAX5IBZs6h/cxbKDvED3lEy1q4u9xipBx/filzu58gqIYYcjOd0TdORRUmIi9buh
	 89XoFo4sphcUYCD/J1/cFdEE6aFmE1rkLTVUNO+RiwuGxf1pnUF+8NG8mR0augr0kNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klc0RcaH;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DBD606A31D
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 08:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94DBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klc0RcaH
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f052ae3c86so2697175ad.1
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 00:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322671; x=1797927471; darn=lists.linux.dev;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uEbSzShvg99hPUM/zEpE52+7CmGYsbAluiTyu3iP5ho=;
        b=klc0RcaHW9rie9yeRTpq4bYdgox8j4nsxGntoCZ1slaYFe2EppjKTWVFgys1Vp2VFn
         AdXadksIkuo92vFmsb0Gd75n/DMazuSaeOCegrExEnE9/qFB/HR+1DRu2qGHVwGCcTCz
         S5+jjCmrzh4gpKAkKmREcrEC8iPpfq0IYpyXSQv4drO6ypcSYZqxO+6xh7pSbVZeC1bp
         /ElHH0oZEE0Frs9ZX0LWUWxnu7QqeHSUSpZcFxcLYUPi2wpO2cziR//Pf6h83Y8PHrXQ
         jVVfwO76kmplVQCThCFTmpwbHa+lwoe2gHZCNOht7+TsM4JaXMXJe70hdtD+AfyH/iH7
         oYfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322671; x=1797927471;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uEbSzShvg99hPUM/zEpE52+7CmGYsbAluiTyu3iP5ho=;
        b=Vr9+V4qpKSAI8vJk2cg7bOIXKDHGhqE6UcFqXJRNxAMKwD1xsOfBGovDNAY6u5c5+f
         7Zj9sU/6XFkrTIl2BuHON5HobwknTalgkkHEfQcTpaNr4MZZPl15NeyuT9ZQjxFxMdEn
         Tfa6E+OOxY+YZg/00BWGX//E+o1wnN5/AlGGZt6C/+JKkqWE8+q/Lg52JxQwsBpc/cP9
         IYnMdOZiwpmGRf8udRmGxBjyxuOFdtXKPHNAhxQxY5Yd2qY4ge+fCf2u8fZb7ik30C8L
         9kYykfswAK/eB4L4Kg8ZyzlPQtDxdkzA2pwZ3YUT+EEU8B5XRnBJw5bWttOGc0Utt/1B
         G/Ag==
X-Forwarded-Encrypted: i=1; AL+hErFtAva9kMaCEvoHZzqU8/oUS09ZkNu/NGPBneej2hCtPU1yFvyFi2K8PXEZG8G5TG6aF/QTe+aKrxo=@lists.linux.dev
X-Gm-Message-State: AB4q+uEXgUjA8KxwrFiOYIMMk82W4onfqhvq0ilCUWDosm8zSYVX5bS5
	ms5J5fGA00SPBecoZa0ikdfHOiczzuRH1NGAisfAift48czJuChl2rOz
X-Gm-Gg: AZFdTZcZ7VyrwynKeeEWe038TD2CIkGKRu9Rt0A674+ckU1oRpaUC8RUbLG6GspW8+9
	dedxKCQXcuLE7tRSBgaSYMYtbMw4ezuSo1Vs3jgTZcaTLP405X8hS85pE3NAEDYFzCr7RAeH4rY
	TajOvml288w1PTLm6Zhq9SKgCr2/m9lzk79ww+atv7Pm3cbADE+rwCpGkzj5DjCzYfPvy179psY
	QI2wLMxjzlsq+dNdKj7vCaIWXz/ivmZmaZ9BOuiCbBLrHJM7RE1f3y4yFV98yQuoL66RVlFdy/U
	yUz/EZSjLGD7OxceqwwjBQJgsnfeHPB/Xw0vv6gjEsLAPR/RLxBEIG0B/dyev0KRQE6bSeGEKbg
	mMEU8GNuWwzcrf6QT0DfO/Gicmi8nflC4VHrKI6RixhI5qjbNyn9LBDiezRV90a6dqqkAiN7ahR
	8dmNv93uEhF0asNVOebv4XW9bwTsOcVm78lmZw9kkq6sQ7ZnLorYbszL6JkqYm2cQeUHm94/c3p
	GZJFkeeC1yEbZJCpPpJRaia8lFHN4bey3p7QBeYQWOA7CoQdjOukspk+7QIiL7/tWonoJmIGJcA
	9jwpeo8S16QjayKjlMqfdf5PoaqpD/pxQdRlrI32R+yu42VSt7/H
X-Received: by 2002:a17:902:da86:b0:2e2:d09f:d770 with SMTP id d9443c01a7336-2f4a92cf467mr79017835ad.26.1797322670871;
        Tue, 15 Dec 2026 00:17:50 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm10947765ad.54.2026.12.15.00.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:17:50 -0800 (PST)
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
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Kayra Cizmeci <kayracizmeci@gmail.com>, K Prateek Nayak <kprateek.nayak@amd.com>, Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Tue, 15 Dec 2026 16:17:40 +0800
Message-Id: <179732266065.1841082.8404506970906315811@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <CAKfTPtA_uxpTfm_F8rrhBL-yypKOukyyCU_OMWm0U60MtkvRNw@mail.gmail.com>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-4-vincent.guittot@linaro.org> <ayAUZrRcVaOU1I3L@scheduler.schedules> <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC> <CAKfTPtA_uxpTfm_F8rrhBL-yypKOukyyCU_OMWm0U60MtkvRNw@mail.gmail.com>

> It was the easiest and also fix the case when there are scx tasks
> waiting to run. In this case, it's "idle" from a CFS PoV even though
> we don't run idle task. But that's might be acceptable to inc the
> idle_seq when setting idle task as the runnign one

Makes sense that moving the bump to idle entry would miss the scx case.

But with the vlag_seq assignment in tg_unthrottle_up() in place, the
rq->curr == rq->idle path in patch 5 still runs before the vlag_seq
check and clears se->vlag on unthrottle when the throttled cfs_rq was
the only fair workload on the CPU. I reproduced this under QEMU with
cpu.max=10ms/100ms: the task unthrottles with rq->curr == rq->idle and
ends up with vlag=0 even though vlag_seq == idle_seq.

Should that idle shortcut exempt the unthrottle enqueue (or only apply
to new wakeups)? I'm not sure whether dropping the lag at unthrottle is
intended here.
