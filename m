Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340260;
	b=G/TF6pp414cRNqyuddso3MIykzAzjGHOEZefafBQlWxOwQpEjzAX5luxgzSzaHW1LWda
	 s7l4vcdI5W1Z2pealjRv1mF9M45FasLomBg0U7rFR3b6t+rR66ylx61aELYCHS6lhvexn
	 ANRPdlxj8/YlZASVgFFQ02XHxJGOc6Uodj/sXrfeYKfCFEw13EgAUI/V09ypFRD5gmzNH
	 oaq54091N3rubWpIRCiKO/igyFXmJgIi2wQHBzV76M2NauulWB8yIJGSRrI6GG3wyGxLa
	 JZBxZ5zLVtvI9KolIsGf68AqN1eg8v69ldmsOQc7vBj9LBn2ypeFKvWLc/BIgzHs/3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vji7+6vV37TgUbH748O+IO30DsJ/zlTtDW8VQHZNU5I=;
	b=45oQxQG/tJCPzGT+dIhT01mwFotGG50hda3H43zlBxbwRFhObhMO7ajP1dpBuzQMuKsj
	 jG1YK0eB9YmyXyvK+BuBe8UnV7xKuUH055kjX6FfBAmn1Lw+N9nSwHo0PffKzlRbY6C0Q
	 HOFDGZk3HRJgl0bXirPV0ZHkdVRE42bXo8N+i2M7vbEgSzKhDmqvqHlWT9xUBo7sg7eQ+
	 zkkzLPSbWDixLYXJdWgntCAZsIkS3KHB0MUmE0tNzf4PbvXKfv8j3w3IG3HibUBIVpp2g
	 82D9kcXkkHD1k++l+/HXjsvYPNsiJkyu2Fac5CoKqlgxgldBfp37HzDRbZrURr5Z1TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tr5Z7CSi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAD3606A321
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 13:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAD3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tr5Z7CSi
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso761125a12.1
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 05:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340258; cv=none;
        d=google.com; s=arc-20260327;
        b=gQaCZyjo+4/koO/ReHIOci/32y/48yNFauNdsUw+2a5uNoc4oSL+NCKrWrcrHPEk5D
         b+ukYaqZNsi2VSX2toAOAXCzoTDGExhKPa9dJooEV5hE4c4MIOCQ8tfggrb6sgz+A1On
         vAyFusjiaPXQsv51O59KkMrp0Ie8d0KYX5SAku6agxkGMXvPtnHLdIZnhFgRUZdMD65h
         S916aT/36loZLuhUHuoEprVzMlL6wO7i1hOZjhS21vEk30G/eWBsqlXWI3uYr2+EYp/9
         ZrRFQ6/GV/ycThcJ0N97InTfXF59wBsYZY1bIq0z/YevwS9MFFKZA4vsMd+J0WpfsCZ/
         zapA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vji7+6vV37TgUbH748O+IO30DsJ/zlTtDW8VQHZNU5I=;
        fh=lYcMF6ElWYWrzXoTyV0/nPb6nONA0QzI2VJzvB/8U0M=;
        b=VpPhTYwMyN5g22lvDMYnzDDologZLu0JW/X5n19tzSCBswRfmf8VVwkrBVH3ioU2gr
         gu0xLpwFqrD/W2iNzdzPW5eYXQHAzsIp/nh8TRW67rYC/zNABa8G542sQjfsPJDy52k5
         G1zxaBXT+UStW97h3NaWGLoqoZxXF8UpUeal9pzydsgz34COR5kJLK/MbQGeVhBuOojv
         HRnGAlLf5osFKci9lMEZ2FcnZwltUGZfhwqiDEF14rclxAltei/PxpZyzmUXaItifIFW
         zkVcy7jFZS0fWBNDFFzM0WNrRMyU7j7odxz4Y1PczfUcQREf7nxzn+9pl+1J40VrFOfp
         /sIg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340258; x=1797945058; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vji7+6vV37TgUbH748O+IO30DsJ/zlTtDW8VQHZNU5I=;
        b=Tr5Z7CSi9H/iyHF2StJffqNJDZRotBNl+FmD2McxDuQuBwBgpSuvv/8FVXYzTkFH2m
         bS8NcW+B5QEc5vgDEG70HRuJhJvqVglIPGHH+7+o1+yZ0ume0vpWnNUrWNVyELW5Qe5i
         4w5l+bowSa/k10LFuPI6g9Ywfl9/Q0zg/vGuK0qbue0deKvsdptpZlddBDtfelp+1uBd
         eRjMBwGgeXgDZwVh6NoDXE/BqK/L4l6fciGTUjPtwkPDmxfWBsiiin2VocfnSoEKtqNM
         NCMrOHpx+0P77r6owLaJumhbB6abwd+Ui1mqle0c4z9J93tAMg7HXC5MrXCfsdSCkk3s
         swfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340258; x=1797945058;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vji7+6vV37TgUbH748O+IO30DsJ/zlTtDW8VQHZNU5I=;
        b=w1uk/XiLXoCO3qeuIlj3/mITFSuJE+VYrZp4Lo/pUyrOJ5MREQjW9VN7sDsXHakptB
         cpVMGsbQ/X3ZRQQSxqMEbQQv+MvtTmGCVFbTEAgLlotfqClBSnTtDg6BIbiugtSEK3Q9
         9ngkZkbcRyOwiu/mNC1mTaZR9+vouvhoeo9OEuEjYA4NHcDfJNfrmleyUpYO+IMb9Z/u
         B6RskoopAO9UyhvKIlEPqPj0T++i9o0hzD8QdJ/j3GU8L8pJQCdw6mHABhI57bdTsmDU
         ithGw3UubpWzCeTWEkWfrcZbUa1loMWHgAN5C3SVK466ueJsEYnKYvO8Gw0efpk1m0Rc
         ZY4Q==
X-Forwarded-Encrypted: i=1; AL+hErFokumt913gn7EfQENXLmdpHLD9idgGPVojH0UYwge05ZZsb2rN8e3iDXjbNTXoN0cw8AiibaWh3XI=@lists.linux.dev
X-Gm-Message-State: AB4q+uF9oxj9Z9P8NcJWRVn+YIcHTDWZekx8643jL5Uiqzrp5iJsJiz9
	vIAxDpNbQdYn3bSSnX/XSXgw3rwW5NclooWjJT7nd2e4E5rSnhSffLVkTPs0p5HCQH0j4nh7jcy
	CXly5od3KYgPUYWe6GAgD9WV2nJ7SrfGt7In1YF2ICw==
X-Gm-Gg: AZFdTZebCmcAnUX/UcsmMLpuWTSjr4ZMM1zGWgWrqkp1tREzNaugOIZVKlSAkqh4ouh
	4cEsBwReb6feZhUEn1X+5qhV8dC7dMB1TJtEVvPYaCiPIA4fwP9ahQdhrYlT9l38A9RbHM5MM4/
	nWx8G+dfKr2Bvq81oS4xtoavXDaE654e80bCCY/eDQS2EM88Fck7B9fgF6uLgDmN9vfjZaE6Sf3
	YEcEHDSfjzNdBxeAodS4iGyD0mGojvaaBIr2F9LKKGsRp1gZwK9BnhnOOqkTk2U+6PW/p+EVjLi
	ymXCLeN4DrIIfQg6moFxbf/tikEGn3EPcN09zHJCbTH7514h3UN4YzBdsk4/0DXeA0jUWR3yg29
	vK3UiVwcVR6bpyE+javiBLE0o+SDegM3EaCG8qV6GoVItwTQltLUrU2QL7nyq/T2CWum9pOXFn7
	yUAfq6vW26XiJLZg==
X-Received: by 2002:a05:6402:4594:b0:6b6:eefc:ae7a with SMTP id
 4fb4d7f45d1cf-6c3c214d658mr5066617a12.4.1797340258371; Tue, 15 Dec 2026
 05:10:58 -0800 (PST)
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
 <20261211141119.1442608-12-vincent.guittot@linaro.org> <20261215111355.GC1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215111355.GC1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:10:44 +0100
X-Gm-Features: Aa3M54r8mZkk75HniZjC0FXpIXDLAo1oXXejp17UdZGaPQEp1UTlXrLCZsqOeFg
Message-ID: <CAKfTPtDba_LTWPBSuE0LkvS=-BYqw=kgVnZtsT5J7impbbaqWA@mail.gmail.com>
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

On Tue, 15 Dec 2026 at 12:13, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:09PM +0100, Vincent Guittot wrote:
>
> > +static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct *p)
> > +{
> > +     if (!task_is_runnable(p))
> > +             return false;
> > +
> > +     if (p->nr_cpus_allowed <= 1)
> > +             return false;
> > +
> > +     if (is_migration_disabled(p))
> > +             return false;
> > +
> > +     if (task_is_blocked(p))
> > +             return false;
> > +
> > +     if (task_is_throttled(p))
> > +             return false;
> > +
> > +     if (task_current_donor(rq, p))
> > +             return false;
> > +
> > +     if (task_current(rq, p))
> > +             return false;
> > +
> > +     return true;
> > +}
>
> Still think something like so on top makes sense.

Yes, will add it

>
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -4675,7 +4675,8 @@ account_task_enqueue(struct rq *rq, stru
>
>         account_numa_enqueue(rq, p);
>         account_llc_enqueue(rq, p);
> -       list_add(&se->group_node, &rq->cfs_tasks);
> +       if (p->nr_cpus_allowed > 1)
> +               list_add(&se->group_node, &rq->cfs_tasks);
>  }
>
>  static void
> @@ -15568,7 +15569,7 @@ static void set_next_task_fair(struct rq
>                         set_protect_slice(cfs_rq, se);
>         }
>
> -       if (task_on_rq_queued(p)) {
> +       if (task_on_rq_queued(p) && !list_empty(&se->group_node)) {
>                 /*
>                  * Move the next running task to the front of the list, so our
>                  * cfs_tasks list becomes MRU one.
