Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259670;
	b=IvL4nWbdSVWzNNSD8MBosLTuBdjsJ48JYlN503/ZXpNcCREMKnb2Im30+9IQA8Ytsjsy
	 zegG7YgfIe9HGqOi4TmMbqlXTkO58tnks7Yn3NKrMpmxom2RLS3ksWO8mn356kAkkg9Wl
	 5/Ee+ZzB0xvTyt2+lKwE+Qnk3hFepM3e1R/Fw8LJpKBDaePZiUSiw+WE7MPxDZ82p5fbB
	 Y/JkGb5kc+t/XqQb+A9MUt6//mpPtamEhNGcQ1oZmwVer41L9KANJs/gU+VS8lmqFtmxT
	 3zNBCglj7MYVKsbkafisIqIZKVwuMC8hj3UYSZrRdF1BA/fYFw+T84RA/kxN7PYuLOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0VWs9cMD3dM1h1t9lwWEInwhRJyHNFRoht2iN5GKdq0=;
	b=Z8Xe5xHJ5dweA1Ycq4VC96R+b1MKjw4s4dasV4ReSq/ymmNrGWS/g6qgHBSDS5R1DlZR
	 md6W2SOCEJQYMLXwEyF6RhDIyO9r+bV1KNeejSvHmwmzPbA5znrw/9D6e426Qm816J3fK
	 3iS0cybHkYhWmvdbKj0X3RO9WmH1yt/Uf+cL26BBwK7AclUk5B73hc6cKLx8AUASVwpMC
	 a6ANGaMWzCbBwzF++s+Z/yEsBiwp6LgtnZsObhN29DM1rilEyMHgLXmKluebFBweVZtsd
	 Zt9MvLaFAKvOjNMDCz81xYHjLbVx34AqogBtr+CaYspNGi10/SXrP+E5/C4ilMCWWVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YRYdzbVe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722BE606A6A9
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 14:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 722BE606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YRYdzbVe
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so4459277a12.3
        for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 06:47:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259669; cv=none;
        d=google.com; s=arc-20260327;
        b=gTKO5T3DdicRSPdXjAvcW6e42M6OWl3Gcgur/+oBV/YsYKdTE/rDEy5Z/Paqc8p3xS
         m2T6gxG2zVtXmyipac5kiH3OrqBdhJdBIga2YDFSLksEJ0abnzryZ96Cc0bUNpXe3dcg
         A/gkvL3HBxLu0lEwpLCOqVLMKrr99ZcDSN0r64NVZg9HxRmXpjrgrtlVGrBnIzKBDbAk
         HNu0qow32q8maK7QgcFPcYsTFQedFHjlT/bOkpmY8CGs9HgrwY1EPxUWPC8PeiRukERP
         NQiXi9vtFZGO0fnRM4Pmj3sfVwLxKSP/2lSTYzNAge3JgNg8kTuKlqYKyTEjs6mfwzAX
         oizw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0VWs9cMD3dM1h1t9lwWEInwhRJyHNFRoht2iN5GKdq0=;
        fh=3eqd1r6wJujJg/KeBa3tXH6rstXGlEzt5l/Gf5VmbgU=;
        b=sXS8uMLx2SXAbTLyNpc8xlYow9Ea9RUdZ9CpESF+I+6eEChPbnnm1KEqoH7+OEHsRv
         hI1P3TUX392xQoVuALl5d/jlJQLx7f3IVAItB5nq4ysbq0ny8fAOa97RzKdKhBvwzaz9
         bu0+4YB0Vd5RdrDXZjbGxPn9S4am8Ep5Ge51OzHREyszJMNnYqdsDb7NLCcuHcKA2fb0
         DcouxWtzBQsg2oOCaRx3K7I5n0H9NhZq53sjfGpC7wrJNxQoUrg09WAu0Apv1rf4GfwP
         4BMq+W9aiDfo/Xfd0SfTYrWATgolzdP40iS820bBjEcovV5WhN7TaIW14lK1VaZdi3Ex
         qChA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797259669; x=1797864469; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VWs9cMD3dM1h1t9lwWEInwhRJyHNFRoht2iN5GKdq0=;
        b=YRYdzbVeNiXx8z3hFeqTTlIrQHfB8+TD27aRL2+lUqnxsfj5R1DXGlAKmFo4zCtQ0V
         Z6oWi+WYo1z049DAkCd8O3KmTDl+tXQMJA0Mn/aiKBrdaIzrI5ZpISE+sIRvjpWJv2pA
         1mRahFusRa4cLxzFr37uuLBChUbSxsWuk9QZBUlDu1J1TmP1Er1f3NZcpNNyVmrcdEx3
         shJzN/sYR9ACaZHoZpHKHGE7vm8yNwGqpH+j9O4z9zLtzv+eNFSYZV+9ILWGd7E5zbdd
         CmnqDxbEOk2YwH/jOx5dNPhka138zsa5YuglhXLlybyJG/g2D5Azt+IoiFwlkjIldxT/
         zg7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259669; x=1797864469;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0VWs9cMD3dM1h1t9lwWEInwhRJyHNFRoht2iN5GKdq0=;
        b=GdyBlZblIgNt35pw+TIY4ZVnE5xHH4vhX4mrpqZzTC5CTLfta70FUdiVo+MHXHQs9q
         9AcRveSuDMLhh4PFXRAJkk9KZPZ2eAwbdc0T0+d/+tKyih/aeOlpbyBj3JhNT2hkInvJ
         jvmAoUXkBHEVLjeF50Bqtr2PUgtjOq9UPznV+lxhTJguwZPHMRu1+VdMDeQZTPJrWrFm
         2SDrAEmbtjT+0yqat57iGOm6f99YfrXmWioIDyYZR1TFW5JRZ5G7XC+a+lNvLMW4SNP9
         RP9VnCING9oWTRRtAVGNpJF6DkkpX/D6BG3v2wjlGVFxZmGYaplUwSjoTP4XP1OkeBUA
         af8g==
X-Forwarded-Encrypted: i=1; AL+hErGidRy/basWj3HQ47IxzGYn9aTDy8O9Z04D9uQSgNsyNwV0a4Nwurymuvxu8TPINAxf3Wr9ddmz//4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEjbLJ94PRGcMotcUpyt4cenqQOpEHcMFNNOkRhVrAPrBwsrEzU
	zI000c7d/Zbqs4z/9YfBl/s30SRBxsVZzIqTjGLtsjpfHffa5pwu/uCrfN8rTsD5oI32A9NXcXv
	FwA0yllNpy22mDAdQr4dWJHberRWTAy9pjSy46ecsrA==
X-Gm-Gg: AZFdTZfmloryXKgN2LR1NmOIiayeA+Vp6UlBLQZAeh3gw5m5EX/bLe7E6osGsXkD1WB
	55CqxxKisSMKboOPLO0qlPtBnYRzYbjbIAanumSJvy5g50xmrIN2lqwATHuOUPcFQhcMZSHzOY5
	uNe8sEllN51nIp+7XoGfHZiHBS5XixBdolkUccZmMnq7sM2gdBatcBC+exGsD4XqaftGD0Yc9vC
	wUXRR0KYpCG9SiHBaufcSxBcxFdctSnBUifpNjVEYhkRM761qK3Eua0tK7tSvsxqmX7EKtdPrHw
	lHSEzRFaxViBhOEteIMZRmkMwJIMEIyrWkCaD6Cg9lnjF71/QT0H2n7mgu+mlxZg4k1odME+Upu
	7tsBX7oihUFwjgP8KvoMWelzWF5N26hNBVnYDB5Duy5/odXFTbVWt8ICtPsyvTCN/xEB/+dQtQ6
	HO0YH78FTPbaBwHIM=
X-Received: by 2002:a05:6402:c4c9:20b0:6b7:d22b:c3ed with SMTP id
 4fb4d7f45d1cf-6c36c952f28mr2689832a12.27.1797259668664; Mon, 14 Dec 2026
 06:47:48 -0800 (PST)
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
 <20261211141119.1442608-13-vincent.guittot@linaro.org> <179706986197.2893341.108827878066098104@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <179706986197.2893341.108827878066098104@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:47:36 +0100
X-Gm-Features: Aa3M54rQ-u0SuLScCwYCmmJOS_NdyLHdfrvz1rm5XU9BbaQhRQI8DpRrF18ukEU
Message-ID: <CAKfTPtD3otskBWYMVgQMFTNnQNnXxc=niyAJE6+AznKkvyDEyA@mail.gmail.com>
Subject: Re: [PATCH 12/20 v4] sched/fair: Optimize push task mechanism for fair
To: zhidao su <soolaugust@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 11:04, zhidao su <soolaugust@gmail.com> wrote:
>
> >       new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
> >
> >       /* Task doesn't need to migrate */
> >       if (new_cpu == prev_cpu)
> >               goto no_push;
> >
> >       new_rq = cpu_rq(new_cpu);
> >
> >       deactivate_task(rq, next_task, 0);
> >       set_task_cpu(next_task, new_cpu);
> >       raw_spin_rq_unlock(rq);
> > ...
> >       rq_lock(new_rq, &rf);
> >       WARN_ON_ONCE(task_cpu(next_task) != new_cpu);
>
> p->pi_lock keeps the affinity mask stable across this window, but it
> does not cover cpu_active. Hotplug can clear cpu_active after
> select_task_rq_fair() picked the CPU, and set_task_cpu() only warns on
> !cpu_online, so __set_task_cpu() commits it and the task is activated
> on an rq that sched_cpu_deactivate() has already drained and
> balance_push'ed.
>
> Check cpu_active before committing:
>
>         if (unlikely(!cpu_active(new_cpu)))
>                 goto no_push;

Good catch

>
> is_cpu_allowed() would also do, but it is a static inline in core.c;
> either move it to sched.h or use the check above.
>
> The check above builds on tip/master with the series applied, 0
> warnings. 100 hotplug rounds with 100us slices on 4 vCPUs did reach
> fair_push_task(); no warning was hit. Code argument, not a crash
> report.
