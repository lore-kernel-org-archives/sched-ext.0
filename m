Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340561;
	b=a77PYCQrAWdO7Zhi1LR3AzENSY4wTFMsVlPQAYRRuEOUBI359wwlnnVpUgOfIQ5Mxjpc
	 1khQ6vW9KxK3H0H7sqRyMCjkGAyfio24U65tcjMDmhYqc3Uf+1h1rHW4iKDRfiSBtYjuD
	 i1aFeffRe2Akroc38B3sQFhqUoBK1OToOWwohwV4xRNm0EgzRjnNBAERM07lkUldp8wlp
	 jgHG5h7KdiAqa2PYtFdelse52mC6awhN06ZSYuh4iQBlkocf6PbdgxCpzwnJnBbJCz+ba
	 GJFn9MktPA1YJGnozO1mZYr21FosBOqtzrjlhv2shO8ClygqRDTCiLzdI76otOjmZqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gyFokhe5fZAn3Bf9tL9E5+aty67bSOfJa0pBgw056GM=;
	b=CoVpfo3Qw+gOI+ReqyBsVuG6zW5ZpH1mhRs0krF1vZC8VCf3Op5xwNz6xKi8oqLGnw2Q
	 kUrM+3+K3xqZWioXur33l5IDaVQVc4SnUhK/xEtoaBjU2sFkn30KEFkX9ZqIYR+OpS+u4
	 WGv6PTSIimMDXI5TvDSbm+cMpcqUTI0pPL3FdY1Hq/kgOWjlHIs4AIXuCJtYNhhy21Pga
	 5DU9wfZiHFQcvsZVJZr3V+nrYP6ehpKzBWtgJRHZIuj9PjxBJujhXZvQLrBdez/TG1tWQ
	 T3IK4D4UqoTug4vg8JZ5riUMiLxq3m/Nk7c+8M6ggvsR0yKhWeGXPMqrmqCm0/3xQVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UKjgtkxl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92162606A31D
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 13:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92162606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UKjgtkxl
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so994338a12.2
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 05:16:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340559; cv=none;
        d=google.com; s=arc-20260327;
        b=NB+0HTuK+qoGtC4PrgA1wY+2eZ6yrC9XI2R8wmc/zfNKa+C3LN6ELRsm8ZHodl4EJM
         Lo9c8V4kjgt95Uai2bP6r2Pk47lC1F1M/8fkXX4c+YDk1fN82e3OAeettaG3FecqcH7x
         PuOvFxISByDlhZxy2b5BqKw3lEbZdRhGd3oTHQsmr1pcQEQuBPOx9UVTFSzzEgcG/t5c
         ANdc9uYSjZwJgcH+0+FQy5UkW4ppG5EBuZk2u/mhxjQbMc8wer+45Ld/V6qKO3esMeX7
         BE7VBrtzC/KwcyKJDdN7Wi18OPnqymYhFhPi6XmmcLOI48XU25IKwLZls02VMhnesJVY
         5aDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gyFokhe5fZAn3Bf9tL9E5+aty67bSOfJa0pBgw056GM=;
        fh=nPLPUJUJI/bzt1qmzslf3bu2Kc/4HyB7tQGx1su5P8A=;
        b=JTW1Jc7xeP8p5K1KYPIODhgx+/U1JqsP2vK8oczfRFyr/TWjiUP9+o/VJhMNLW0b6S
         FAXRjVBRfRZaBIcMluz6gC0tJlUuin/ccU1J3vdKqiTqWJVJZzAGy+PGj0/Qah5y9+/O
         6ULQl2QpLtKrWdQfr+2JSwIVeqNB6nJr0zTYD7EzyH+fk6ebDQ2kUomSZKawJLcZRmve
         aUNLg14+Hi1yKdFvDmHxkXMTEmYp5iR/CPr0q6sHO4VG7ullgwzbFyNOckTfjYu0AFLW
         FbnY290Cmu801rcYy4l2Q0V6joN9DVBBxBM7JPvAIHxsUx21YKkDEmS/yGrJR/V37ky9
         roSQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340559; x=1797945359; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gyFokhe5fZAn3Bf9tL9E5+aty67bSOfJa0pBgw056GM=;
        b=UKjgtkxlkwYqfuF5H+3Heq3/HE9NuwYqv+eyzvVLNfvKo897aI0mNu+UJOTbCGxF1l
         fH14xsXyCySzLdUg5SgNC3Q3YbEtVMgxLW/d5kiF7IznSqczOilYgFc3mOSLGCfIMsge
         3m9oJEbZbmQuLYnsPmeAlgZ5JnTkHplexNfQgCZ75708yP9WV8/tFtKlX2uSg1Y/TO0Z
         R6+BTylyuecQZYXK1Rs9PjW4oEAKKukxrll56nNmPzJF57d/WDk3Uva+ICqDv8Q6blJC
         VeEb1Kf4ltHRnGWHBycccqQsRC8Vt67hcawKMwzZWLQlexnw1Vtsl99rGF56mNMH1SOQ
         Tymw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340559; x=1797945359;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gyFokhe5fZAn3Bf9tL9E5+aty67bSOfJa0pBgw056GM=;
        b=18pWidXafeD/cnBEVx85OnGYnof6mm5M43pMBU/17M+tYvywWtFUP/DihFcPQohH3C
         Ijob2jgb+UxQqCZU2prH2rgvb3AS78547HA0xLkpG2qiSTc/IlTLo3omntoJuSv+RuZd
         Z46U8+hS5uXIJfABZlcPtd/qRNlKHoVD5x3Lbko+Q42MF7jPT4wtiDZsxnDt5c0kTRdG
         9+vWnOx81qjCoxnMYocTRzKWt8+fXGMmgCyRH8AUpNneXu93+778t1c6Xr0iSWuXT+3b
         95IFvCxIM9AgTwy5L6/ENgNUnFLkNcDPgUfM+4LtX6SnwSfxNCipcDBFkjhmm8Zkp2l/
         cc/w==
X-Forwarded-Encrypted: i=1; AL+hErEcZq2L0lIeKfgDWi5aHJYRJKQ/InVL3Y/0Z/ThM/KvHbl+aYK3ImJEISH/Ud7Dwua7J2CanG1Xdzc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFBkkVkM386TnaRLlnTcZf7qu6KXaH9Nk97TugsA1M5Ohvy/A0O
	dOv3o7jON2EC3A1PuaurZZaFcMYolikmO+44ztMaYRHogJmTLRpCAQw6B9pBQ95nrDqvuBp+mqb
	lpKQYXl+gK0iKcUAkiseT5PgHY4Lx/8BGfHGTM2jdGA==
X-Gm-Gg: AZFdTZcO/h8L4gUpzVHvDsbOEgwfCH47lwPhz7UBfO8z0aqEdXDCyqeNAD1HRkp8kq7
	Fb/ux34cjeQrnDXohWzM7u1dTUeCe20qbAkVI/6iND6mYGAGFfzEyVUOkAvOBDCt6SSSUrKT5KR
	vsi3UcTBIWH7NYi2xwz83mlQtLGT2AbPvGTjAfAW5opvnUHR7ML9Cj2vEoFMCe0aGORds2e3yb8
	rVJuAw4rPaCVktEYsK+4UIbsMH+xHhQh04mRdrXSJ3nj+EuRuA+V/bhg244xhZod7pC7mOgSmZS
	vZ4TUeb3kt482w+r4c5C6RurQ6zXhcE1lST9Itl+3dsKOqP53V5KIFzVOhOwZ9LjRQWL6Y+FXIK
	zOGgmiV4iEAJCDpSevAGcOdmbWfV53qGcD23/FbHNrPz6ZLvXbRys05DHptuzvoNFTpJSV8FuDJ
	zK
X-Received: by 2002:a05:6402:cd94:20b0:6ba:5993:cec5 with SMTP id
 4fb4d7f45d1cf-6c7fa5c4967mr1002900a12.35.1797340558175; Tue, 15 Dec 2026
 05:15:58 -0800 (PST)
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
 <20261211141119.1442608-12-vincent.guittot@linaro.org> <20261215112231.GD1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215112231.GD1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:15:46 +0100
X-Gm-Features: Aa3M54rVMzMTCbxJRVZQr2lhpY6mqNbbFBWmciRs8-2irB-adZsUr6eOjE3G6L0
Message-ID: <CAKfTPtDc-OG8whvyGx75e-DNO9k7uwaLQrWpVSoLV2SWPSr=Bw@mail.gmail.com>
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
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

On Tue, 15 Dec 2026 at 12:22, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:09PM +0100, Vincent Guittot wrote:
>
> > +/*
> > + * See if the non running fair tasks on this rq can be sent on other CPUs
> > + * that fits better with their profile.
> > + */
> > +static void fair_push_task(struct rq *rq, struct task_struct *next_task)
> > +     __must_hold(__rq_lockp(rq))
> > +{
> > +     int prev_cpu, new_cpu;
> > +     struct rq_flags rf;
> > +     struct rq *cur_rq;
> > +
> > +     /* We might release rq lock */
> > +     get_task_struct(next_task);
> > +
> > +     prev_cpu = rq->cpu;
> > +
> > +     /*
> > +      * We need to release rq lock and take both task and rq w/o
> > +      * triggering a deadlock.
> > +      */
> > +     raw_spin_rq_unlock(rq);
>
> Why exactly is this? Is this because of select_task_rq() doing
> lockdep_assert_held(&p->pi_lock) ?

Yes

>
> That is more an encoding of sufficient (for the usage sites of the time)
> rather than the full requirement. As the comment alludes to, what we
> want is ->cpus_ptr to be stable. And that is when 'p->pi_lock ||
> rq->lock'. Lockdep just sucks at expressing that.

Ok, I will update

>
>         lockdep_assert(lockdep_is_held(&p->pi_lock) ||
>                        lockdep_is_held(__rq_lockp(rq)));
>
> As we have in set_task_cpu(). We could make a nice helper of that I
> suppose.
>
> > +
> > +     cur_rq = task_rq_lock(next_task, &rf);
> > +
> > +     /* Task already migrated */
> > +     if (cur_rq->cpu != prev_cpu)
> > +             goto skip_push;
> > +
> > +     new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
> > +
> > +     /* Task doesn't need to migrate */
> > +     if (new_cpu == prev_cpu)
> > +             goto skip_push;
> > +
> > +     update_rq_clock(cur_rq);
> > +     cur_rq = move_queued_task(cur_rq, &rf, next_task, new_cpu);
> > +
> > +skip_push:
> > +     task_rq_unlock(cur_rq, next_task, &rf);
> > +
> > +     /* Restore rq state */
> > +     raw_spin_rq_lock(rq);
> > +     put_task_struct(next_task);
> > +}
