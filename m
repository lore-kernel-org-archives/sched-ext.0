Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797501389;
	b=nsmaLQoIAC1w/sZEDZnjbQwcLG89nme93OAdwMGjE6/JHRxIbFNVSEWxY0Iyrcpxgh3L
	 D8SoBgpyGR3S7/INjFcB0J5jQPx2/v3u3yoR6HiEAhcwRQd6kbAtSqaR++sIPfYmBW0tl
	 tBwFFKyOssPGc1qtWPo1aRh9Ew4EykusxPkuJzhUFd2sU4kgp6y13kDTQrCuoQeLU5jX0
	 fPiNqSzRK7v42083Ed0VMrWrCVXpRLO8SObPsB+UBQopRT4IRw+FVxUpprz3gngWDhGys
	 aDYrHbLgbwlLNyMbF8Nz59XbdnZGob9IOPSEKpy29kZNNmUNUMIDVVtrtGSXn8TS8hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qbZTc3GRqXoBAHlBwpS6qQpwFDM6RGuoP0ASsDr6/B0=;
	b=yMz0j8RpgLnKqSE32/ONCzoWeMmWJ00ZKfGuiXyyIynV6b+lU5F6IBud4ep4S+OJEN/m
	 EXVtS3M3iw2YtMrp5ycqsv2TrkEDAFoH68P2b1i5Akndc61WR6kito3jv/YDEoM0ZqLQI
	 yXxFmTY4iOq892g003Ki6Lr7qhk7iBroK5eTxWbMhOjfwTDwUn4p0kvQCOZi37PwZcqvR
	 bw+NxssfjuTCp6RYQFlrKhjNrG0dUdqIJO8aTn74eTtz7S6yxHOPSZjWvWP+FDvk8f+6w
	 uX0/bSBQr7QR76rhCP+CRRa/0AWVSQsRCs1nFQ4JPPfQXIP3eYiw3vwfYTbiqfZMxvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qr+hOstq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F05B606A32C
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 09:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F05B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qr+hOstq
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso529629a12.3
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 01:56:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797501388; cv=none;
        d=google.com; s=arc-20260327;
        b=SKrJYoHfC+nPZRURx6LKP/bLx2dkiWlrHI+/R95AXhUZ+10ntPTRLSo0JsFBeSK0eK
         GYYUCT7ve3EYVu32btnYH12DEUbBvPPkZ6gThNcp9inSvFEu3P4zaxkNPhAdtUzcq8gL
         x6TexznnMijfe//3BpWKaOZ00uOINT16TebNXJvJC19G0M9V86b3/+YHvkkiEL0FRKAF
         zGbVxMCQcwcrK/Z3kgoFrZHieVhXOyTTVtwyJl41w3502XdpS1um08uEbUgeKK+iyVmp
         +KiSpPpGYHiBPxzambsmwP3moLjptXbGz69LwCoiQGg9thRQwLUf+ZXdXZ6ZdPmyhIjI
         RZSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qbZTc3GRqXoBAHlBwpS6qQpwFDM6RGuoP0ASsDr6/B0=;
        fh=1ArF6zhztQgLitvVz4QuPla2YqeDosYfYpTRBop7rSU=;
        b=d/hxCA3VRp1nTgscHpYQn+pQBveTWEMWx8RfHTw5le4gpLy3O572Saygd/gJBj9sKF
         MPBoooSkZi+fT9jXeGBZr/vDE5jzbax/Y9X8dk6NyswNVhF7fNDgxNvs1XMgHUCYmtqO
         7kuPMLTpH/iytNOz/z9nR2LF4SJcnZKFF1b8yoWBzzPMPr4OHXBqGGfF15AvelO2bG4z
         OYgbHnGamUvnL4YELTuUCZChcpOColGmeM86BgHvZJMiHMUJuvVz/e7v1Zwp+3xIIaIs
         8vHErd3gOcRLTFTmwmSTbG71z09ExT14eVzsd8xgNIpThbY+zR0SYCQFmrFtyW7YXpzu
         Pxrw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501388; x=1798106188; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qbZTc3GRqXoBAHlBwpS6qQpwFDM6RGuoP0ASsDr6/B0=;
        b=Qr+hOstqXr6tOaVZ3AAZUCV7u7m1mtkL6EIhWNFBvSwvSCwK5WaVNwLsHKBzjrRf9D
         7wjvvc9RJhiZ7tz4t4FkFi3NkGz/zJuLjtsnKC+Oqj5amcgCpY5H+lNkFpV64/PKJaJL
         qE9pSwd6na493o0IKNvKtSADEv3WeiNU1EFMIm9H+zV7jLng1fB5lq/7NHaC43prXUul
         H3AH3e1Fc1M93vKR5mbt3LKP4Hjrny2tcJdihjMbhVQS+Px1NmZvLPaATXINRpOl+Hng
         qw/h/5ja0GuEiqkv6jj7lffsdmJxAVVEsJQahi2BLj8bE54kMACL0DGEqG6JhMtuY5uG
         7A7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501388; x=1798106188;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qbZTc3GRqXoBAHlBwpS6qQpwFDM6RGuoP0ASsDr6/B0=;
        b=13d1G616fpfT9ViCufNALTkKaK0IbLjA3rS3cKUHFKFfflDyn6EhaaIGDORsxtYaMw
         bflFCVtqOp8wBqaOS6DGECAQrja0+KVCmCpdD8oQ29ho801lEJIhWMwcmNk8VmCNTDZM
         b/eFz4uJVFG2t2rGXk5tXbBP1nBgxQnRb0h+QRLL6nvOZb3fYiVdAOOpLsp2KWkSYKi4
         +LCaCWKeEsucvHsw8uOA8tNLLbKDWMznSaotNyUzVUd7K3TX8jxeTtMOn56O4CCGVHQW
         lz79JhdpLOGUwIvb0/oLoGIYqugPzBduMI30Zo+mddKH728tLMzZsoeUeXAPdQUT3GZv
         RQSQ==
X-Forwarded-Encrypted: i=1; AL+hErGkAEz1Jp7P+37kirF6Yv6mskDEWMIPBlK53Bl50yW9O3ozhLORnnzJRaFqa6DUR+7CRcaTrixfqGg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHGDS7/+EiK0p2KwH48lBXFlhdLAOXZguUsn3NManO3rzUxD0OO
	nGUQEm4g54wc0U/qe1QF98kSanM9vK26uZ1RsMHs7JI6oHxWUQrLW3G+NC/rUloNF7Py/YqXA/3
	j9iirVL2Mwaom6pj9UVuZbjyZWUxk7NjOYFky6KsZzQ==
X-Gm-Gg: AZFdTZc3WQC3uSxDO+2hxCQpi2boWcHVtm5MdV2C8giyEzpvobXMkNeyfRFmJg/zOoq
	QfCHTv+uIEVff05z7v/QYVmZRUnGFrHfGVmKsS5efFuVoG1Q5gJolr7UpkY0CEOOCn8NFoVyhKA
	pAPAGjGE89cM9rj/nJ57pz/IP5fpeu2BHdQ0563lUaU6uZRiE55qRd6HJAn8Rml54byORN77Xgy
	FvHa3BKJX/eXvfvZfCKzfHKR/UxqR3KwDdEvD3mmJjexxtxiVdWZzuCvrhxT2js39EaeZr8W95D
	Z7v37Fv3awnoZ2fw/yMPzZmhwVPWIwn1fFsMBmL5uWKc9dKw5aU6eH5qRF/ubFwQVqh5UIkCrvu
	JF6ys0RErjLXR/GiWNsJpSrEZdNk+MPjFPZx5itbHdSgfbEjOkXInu8CHcppqox4WfDl/un/2mq
	b99Vf8U/wlG9FCCGXeVvr/v1TcD+B+vkou1Vk=
X-Received: by 2002:a05:6402:42ca:b0:6ca:2927:b669 with SMTP id
 4fb4d7f45d1cf-6cb3633f757mr782902a12.43.1797501387706; Thu, 17 Dec 2026
 01:56:27 -0800 (PST)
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
 <20261211141119.1442608-8-vincent.guittot@linaro.org> <f35ec225-0db4-4380-b873-64d6b47ed46d@open-hieco.net>
In-Reply-To: <f35ec225-0db4-4380-b873-64d6b47ed46d@open-hieco.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Thu, 17 Dec 2026 10:56:16 +0100
X-Gm-Features: Aa3M54rf3nt_qDeRf81_VSjTOxp0wlV9xoyaO5ic7qydEasSA5wgu03_iHO8xi8
Message-ID: <CAKfTPtCwCzeqzBiH+Z_i2LMV=Nh9UA7i1TM6eNp01gSwXEONNQ@mail.gmail.com>
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
To: Li kunyu <likunyu@open-hieco.net>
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

On Thu, 17 Dec 2026 at 09:22, Li kunyu <likunyu@open-hieco.net> wrote:
>
> Hi Vincent,
>
> On 12/11/2026 10:11 PM, Vincent Guittot wrote:
> > @@ -9096,14 +9119,14 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
> >
> >       for_each_cpu_wrap(cpu, cpus, target + 1) {
> >               if (has_idle_core) {
> > -                     i = select_idle_core(p, cpu, cpus, &idle_cpu);
> > +                     i = select_idle_core(p, cpu, cpus, &idle_cpu, &slice_cpu);
> >                       if ((unsigned int)i < nr_cpumask_bits)
> >                               return i;
> >
> >               } else {
> >                       if (--nr <= 0)
> > -                             return -1;
> > -                     idle_cpu = __select_idle_cpu(cpu, p);
> > +                             goto abort_idle_cpu;
> > +                     idle_cpu = __select_idle_cpu(cpu, p, &slice_cpu);
> >                       if ((unsigned int)idle_cpu < nr_cpumask_bits)
> >                               break;
> >               }
> > @@ -9112,6 +9135,10 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
> >       if (has_idle_core)
> >               set_idle_cores(target, false);
> >
> > +abort_idle_cpu:
>
> I'd like to share my view. When we cannot select an idle CPU, we could try using
> idle CPUs in the nohz mask of the LLC scheduling domain. The code is as follows:

Accessing nohz.idle_cpus_mask is cureently costly (in particular on
large/numa system) that's why we don't update it at each and every
exit idle and why we don't use it here. Some proposals have tried to
split it per Numa node/LLC to reduce the overhead of accessing it. If
it were cheap, we would use it instead of looping through all CPUs in
the domain.

Your proposal below add one more for_each loop which we don't want

>
> +#ifdef CONFIG_NO_HZ_COMMON
> +       if (idle_cpu == -1) {
> +               int nohz_idle_cpu = 0;
> +               struct sched_domain *sd = highest_flag_domain(target, SD_SHARE_LLC);
> +               struct cpumask *nohz_cpumask;
> +               if (sd)
> +                       nohz_cpumask = sched_domain_span(sd);
> +               else
> +                       nohz_cpumask = nohz.idle_cpus_mask;
> +
> +               /* Look for idle CPUs within the LLC sched domain. */
> +               for_each_cpu_and(nohz_idle_cpu, nohz.idle_cpus_mask, nohz_cpumask) {
> +                       if (!available_idle_cpu(nohz_idle_cpu))
> +                               continue;
> +
> +                       if (!cpumask_test_cpu(nohz_idle_cpu, p->cpus_ptr))
> +                               continue;
> +
> +                       idle_cpu = nohz_idle_cpu;
> +                       break;
> +               }
> +       }
> +#endif /* CONFIG_NO_HZ_COMMON */
>
> As mentioned above, if the code performs one final idle CPU lookup in
> select_idle_cpu when NOHZ is supported, do you think this final attempt is
> necessary?
>
> > +     if (idle_cpu == -1 && !choose_sched_slice_rq(cpu_rq(target), p) && slice_cpu != -1)
> > +             *best = slice_cpu;
> > +
> >       return idle_cpu;
> >  }
> >
>
> --
> thanks,
> kunyu
>
