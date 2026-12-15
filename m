Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341314;
	b=Ev0CYRN1PKCGrh/Yyc2ZXicVirkrpgEDPc81nI1EcS2JBD9s97jmkujIybNSgIZoERiN
	 Mz56TrpTovufQ2ZOe6JFsU9jawFuRXxNiLLfhSaKHAlD/GfB8RC6vH4eY2l47Do8CvUCG
	 dKmgG3QTuhbil4/kC9va1tLXWRVvTgY11F11/hEQPbujBDSrvjuZaZ7Mb4Ju19Hq2s2sT
	 rOGUsvYvMuzd7xKzSD0J+vOkZdguzq6NQnw4T3iC6wvzN7JlzeHOy2XhGQZzOyZRrVaQF
	 g4zb3O74EyceawqyeJhyuvKyFaiXjPlG8vAp/hn0nB1bFIi/ObHYIUWtBNKNUU6uMjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZcF+Tsk4ch+OViUwhKRwGjufyzn34/O6QD13SgDKFHc=;
	b=Dfs2hDpvZmMaryrF8c7k6ft5zyHkjZISVxzeNcpP9bMR6qxS3gYd7HHlWfbP84L3gE+k
	 JBbsGWf9Go594i5/d7NA5IqMaKZECTxGxu+s06c6v+35UMtKMCPfP1Z8rSl0sC0WVgRvJ
	 bqbS/C8G4BHtrq3Bgb3+E7v0rl1Yr/EmCnCDWbetWU6olp3Jn557ta7HmAyiPyHdH5RTb
	 h5Flzy9OaU4RQbK5o94cmU7YZOsVRGo1oEWoG5GD03wYDVk9Rgu4VvYMKqqEb/8lYo6c7
	 T7UowFGkGslI6s42+TPRXtFv5WaiCSK9wRrm+NPKJPGWeGIbaYaw0c3tMWF/9AHujMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HbpHKSWc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFAD60A2606
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 13:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFAD60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HbpHKSWc
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso944503a12.3
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 05:28:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341311; cv=none;
        d=google.com; s=arc-20260327;
        b=D4pfhC2Kdz3G3zzBqCgKLwO1r6Pil73lT4C/BYTqs5Jfjo0biNOUb0y8juuVtCYoeL
         hH7ichQe2U2wCbn2Io5NiDbQTyQG7mpHOXFI2jA+Zi2G6L1OZohctKkMoSK00R2OKtG+
         y9l6OqETDvycsoJEHHvzbvAusxYpJhxAvYTVHT6w394F35fdBpI91/V3XzhM08ktM2Db
         JzZgy+zA4Vfvi8KluCJ//sDAotvn7ev3r7pBo9WpdVF+2mjU1tizWmAN8dByUVtDdH+b
         zHFW4MdP5GOp5WRXhjYiAK6gl9rLkTOu85L8PqZJnoQoCA6aJCYPqDMKaklCWxWN+6qN
         MK0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZcF+Tsk4ch+OViUwhKRwGjufyzn34/O6QD13SgDKFHc=;
        fh=7Q2L38fM7Ks0pa0ol8w1TkCuZh0x8QW7Kfn8K8RrdgU=;
        b=ZF4hy7yi++EbA2WeCYEKGH1Yq2H1V+mb2Fyl8+Ye+EwJQeQF7hlYaN32GWCr0pk2B9
         BPYyW85ypVQqWVYNmmPmfNHDYcsDBD0eSBxF8CxMO9wzcgnr8Wo13nRBUxxzTAhz+z0m
         Ddd9ivDz7bnTHAARZIhPzofy01EUu+iMccRgaNJLrgIw1jjxA1SoqZhrIY0pi3N1eR6o
         CAOGUxPNa1OZcmJ6gwGvr8+ABc7hn+RojphY5wAijUKXEoVeuIBkpKc5eHo7aHIwQSgW
         I1zbZHZy4KGT8CnnHr31Q548F1arpyxFI4ImV2ieOB43qD8HF1N4gpmB+gTPpmQT+fX6
         wEvQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797341311; x=1797946111; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZcF+Tsk4ch+OViUwhKRwGjufyzn34/O6QD13SgDKFHc=;
        b=HbpHKSWch++i/HDatgDmMGTeUYTEy6c7i+VOT1fvf3hFvSGwP+hdx7zM4Ce3emmV6P
         V69Ajs7eu/1wEUCYfLPjZ4fwQMfEbD1YUBbf31lAcv5cCdDMpR07FV/PG/fzkNxQflK0
         HAHEycyACyWg9IHoO4JPt83UWv4MvM0Ybu7Vwj6+l0M+dSEWKglD/0dJGjeLTBwrg8/v
         Tcf7E0DYCA4kGeft25NMKy3sDB4B33ZvwjyqsB2GtQhJC5pX99kwrIuRflmJK8SN/mZ4
         J6guxhyThWXTKz4CF6/E/RVVrP4vBkRrXNBTjBZVDrF0O8RQt9PAKydyGx26kMbXkW3z
         pZKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341311; x=1797946111;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZcF+Tsk4ch+OViUwhKRwGjufyzn34/O6QD13SgDKFHc=;
        b=dhXQeOEuHRt/JanrneVWjQtCDlhgfWBKreigoar+LJo9crAtf45YoyRXeKzm9DrYmq
         RGa7R8q1ZuTu3YENiD8WIfYrwYnzQ4dBEZvlVG37jRuXBjMt3HhwjTiTRxv/gF56e6z7
         /c0O3I5Uyf3X2wWidXcgcwagQPeiKsr0Gb1pxR17M+mWScTwipCvlkx3dCIQ0+tXe+v9
         c/veVltRQZgSZcadZ3cAJxvHQiTllf9Lo+pGB5jsx7jTOl8M+uZwomd1o3Ti4M4xWd1e
         cnXl/VDM1Xg8i8Hnb0tijY0O5kQ7I9+vr9Q0vPee3GZFICLuDWeIhXmoMrUeNPFDNSB7
         5cng==
X-Forwarded-Encrypted: i=1; AL+hErFwSWQ8jvNHgIhb86PO8RluJJkRxNZtF7NWC4X0tIUUduIX5k1+VUPE8YcVD3YovvBL6x7atfQ6QQ8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH4JV5cVvptDRAq4diq1RYVlaXSTuJM70zTty8NXCm5y4c96f23
	/NdZJ2mykfNLggc9K/ePJWiQQtTG9BcyT5bZl3aYrgXRK8A9YjRECV4dJiY1SurBOhiy2aCBr2D
	wlCjREQiVMXQuPhL6i/j5AwnHug563LOuLyMfDPNC3Q==
X-Gm-Gg: AZFdTZeZLDfvvgoTgwK/69nkJ7fvcsFbPq0uzHCEa0CieVo5FjZaRquu3JLSESbrhjO
	aKKqjpT+PGLIYv55hPan6wl8a9PJK0g3YbxgVNJgczdAvN0Hltx2wX4TzoMJmsBPgEFH7SCHz1O
	nF4UWQu2S0xwqwqLV07hiOEZUOnHQokG9MVe6xYgMK9AUfzZTjF2OYZW9Nc8/tXPZQ9418IE+fC
	FYPVskrZ+X8qsxR/gp5lzIMdP2ohA8uoRfsalnFNlyHZQIIzkzP/bHkdvF4IsimO+O0knbcsxQr
	3I31zMOlnX9GHn8C6908VweIIj7CIbxhOGUQVE9jO0KN/OOzvCjPe3blUq9FptmymXZ3YPqt+MH
	Lt2pBza2fl79xg7+/K/IO4UxkTzqwJFHwn1bkGgtzoXkyqXr/MzUOEw0MW0/Y+VDKEWWZ/A44/x
	UDAVejfNj2d/xSaw==
X-Received: by 2002:a05:6402:460f:20b0:6ba:b1fd:6e6e with SMTP id
 4fb4d7f45d1cf-6c7fa5c3843mr1289415a12.31.1797341311277; Tue, 15 Dec 2026
 05:28:31 -0800 (PST)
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
 <20261211141119.1442608-16-vincent.guittot@linaro.org> <20261215113227.GK1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215113227.GK1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:28:18 +0100
X-Gm-Features: Aa3M54oVt9fUSOtg3e7hb8QLMzeiVvkikqMslRxYTicz4WfOIlUWsp0WU0_rer4
Message-ID: <CAKfTPtAA=uYfHDGc9PUNWUZ_wVoFA+t56vFG-esdn90EiNOO9Q@mail.gmail.com>
Subject: Re: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for fair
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

On Tue, 15 Dec 2026 at 12:32, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:13PM +0100, Vincent Guittot wrote:
> > When a task is alone on the CPU, it stays on CPU and can't be pushed to
> > a better CPU. In this special case, we use the tick to check and push
> > the running task on a better CPU.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  kernel/sched/fair.c | 77 +++++++++++++++++++++++++++++++++++++++++++--
> >  1 file changed, 75 insertions(+), 2 deletions(-)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 312594284855..9599645b8cb5 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -10284,6 +10284,77 @@ static inline void fair_queue_push_tasks(struct rq *rq)
> >       queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push_tasks);
> >  }
> >
> > +static int active_load_balance_cpu_stop(void *data);
> > +
> > +/*
> > + * See if the alone task running on the CPU should migrate on a better than
> > + * the local one.
> > + */
>
> > +     /*
> > +      * ->active_balance synchronizes accesses to
> > +      * ->active_balance_work.  Once set, it's cleared
> > +      * only after active load balance is finished.
> > +      */
> > +     if (!rq->active_balance) {
> > +             rq->active_balance = 1;
> > +             rq->push_cpu = new_cpu;
> > +     } else {
> > +             return false;
> > +     }
> > +
> > +     preempt_disable();
> > +     rq_unpin_lock(rq, rf);
> > +     raw_spin_rq_unlock(rq);
> > +     stop_one_cpu_nowait(cpu,
> > +                         active_load_balance_cpu_stop, rq,
> > +                         &rq->active_balance_work);
> > +     preempt_enable();
> > +     raw_spin_rq_lock(rq);
> > +     rq_repin_lock(rq, rf);
> > +
> > +     return true;
> > +}
>
> This; you're doing active balance. But we already have active balance.
> Why do it again?

We don't wan to wait for periodic load balance
