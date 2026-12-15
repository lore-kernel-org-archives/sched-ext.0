Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341269;
	b=xZ4Vv+SCljErgCropW6EVvbFH9PfZ9SktTZI7bjVwiPd8pcVRXl3fQSKJ/DEPFBDROM6
	 rzyMiR3Wzyjl9xd/ks8nFLEGbJo9PVNkMj7/JILwpMBPNASUkDcprS8kIZRuwPdwUukt1
	 SKGE08ubKiqyG83o9l4turGO0lc/w/53oycCABebzqYDk0PIm5OOhLb05DWCEonKOEzuW
	 ubYo4QpIoZ5A49Dhb3wEsv9bLtoUskWU4CkV/nMMzTLP1zRYobBLzEMyAUKct8p4vn631
	 UxUFDiGZLpZ8kkR4yvaVNOITmesJT8LVuug6I5qfavCDwQ5Cej4nAuQBMMqyqeyAh2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JEy77K9udKbqH7f3RmDD7X7vFOH5xuUgT98f+ISZCHM=;
	b=3/qlKS8BcRS1lXwTBuRAITqEr3pZ9FeY1clOHBMlQEtHVH9iKgfjKbLYZaY8mbeiSD/J
	 s9TQ8t6+LYYwu5jfwQ1xpOlLnEACwKrPSZh2JIUHFiN4z0fxYAjMzLOMz1qZuNL6OsG5f
	 fqA3FfPD54XK9nsB9IpJ7fipkZBEenJGe7yvbEin0PxygEh/8lWLqaPg/FCP6mOvAJMVD
	 h8lW+w+bkZlQ2in4GPcchFYP6YZKxfqvyrqZEWWZGdti1MR20C1w27XZUadDVHJcTksKT
	 IVMrAfiPl8bDIjHF7i2ohixyY56QDnJS07FIa3AXH/5AimMfq5iTcEDq6ycAlqlqkeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JW0zpjoo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEEF606A6A9
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 13:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEEF606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JW0zpjoo
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso779552a12.3
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 05:27:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341267; cv=none;
        d=google.com; s=arc-20260327;
        b=OlvIz7qVHof7zQtCszR96X5xlg2jMtWgzo9OKD4D6SZv+xJcR+zzj7WWu5BuUpUkOH
         vWAsYpRmtVo11FRQJ/IJODFw3f3P5UuDybGsswkdRQZar70MGw14CHvj8bg4oUeFt46j
         NzSrf9zsqBHDezOTiVQHaaMEKw/axHS6nO0yf1f9K6KrrS3JO+NmHJ3tP7RXly9RNaip
         1yfaGGh+CRIdYEInOYj9u5QIvRkI+WcXXbK92i08WlH11JTY+0LVop+WNIDG0TclxmaV
         QM0zXNA+AfEYEudAk1NMekC4f5idBHlqSVksvrm3wn+YYGwzDIJ2yHotEuzT5ZoWWTGJ
         ZBEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JEy77K9udKbqH7f3RmDD7X7vFOH5xuUgT98f+ISZCHM=;
        fh=sgXpFkIxX51EEidz78p/bFMzBxm+aADt5OSy/tqR/qc=;
        b=VC6cMqjCekJf7LFNm9XdkXbt0WGZ/pm0QjTuyO+aiTikVWHnVGwwPP0axb1o9NON0u
         THMBIuT5i3+Lh1sam5E+5qkzemUMzP3L3x/h/lN+BD5qkBXh4gN8grtyHGlELrMIIM+s
         33th4PlMaDqWLy98cYaM/ymo8RIaxraAErYssBVjZbs+e6O9piM0GJIkknrZZpaQfXok
         4+ESJL7cdDHfueArY14fUImaeTfZOvhzG0D9c/tw5ZqJP53V1x8IVeWEl36HtLBd3Rc/
         L1yGqX7Tms0vaQEQX+eK2dxw1XMsLjEVzdY3O2biHJYRr7X1XC2c/PigxDBPPUFdbSKk
         EgcA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797341267; x=1797946067; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JEy77K9udKbqH7f3RmDD7X7vFOH5xuUgT98f+ISZCHM=;
        b=JW0zpjooeEo1qFenwj+o3fjXxDBb+oPL/bILwAOWq8jzbTBrLzvfKWJJWgOx0SPR9K
         +8zZzx/Wk5XnDT0fh/yduXiSz6GXTSFhyKkizN3tOlwpJ+TD8xBesZqHoDdZr8ZQyneV
         PAIPk8oS8aZi++jsgRenSZvxQngI6y7bdXWgEYHfY+n45hEKDK3OevHtQA9WYeIvZ6vB
         pidsnNEmcWUnVdPTCCz6P6mR0BgoMAs2DPRBWBdL5cb5PytKrrVVT+UGLPvd4/nVbVxu
         chbtpRUGzGrthH3EaPTkdnwR8mHnjConP7cpno3fTd0N5ZRdxL09YYXfS3jJv41LaWIv
         BR5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341267; x=1797946067;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JEy77K9udKbqH7f3RmDD7X7vFOH5xuUgT98f+ISZCHM=;
        b=skmVXvdd7UJ8ZPZxEdyU0aFnCKW3tqt6gg8mfalH6PV3QWz0zO2FyPG93aReQI7XCG
         lZokdGXnn+o1Aj2Mu+mFL0ckJbtmkXfG1/i1YxAUgHR4Z2rn6oDsElvtONDvfERF92VU
         BPEUoPtMylbqtIVC/4bY+iVne9saas0C+ndEWbmz0tYmp2Jli4frH31C91qhlNsQec5n
         gJQl1+vXGso4jKkT/7M/0U1PsF9Mmb4nUAMKu80Z920NS9iukvCFGeEdm/OrI+o36cjN
         cI6ua4w01Vt0zSlb9V7blqD9ulMMx5QpirxhnBXQWkgZqTIn1jCwpzQeJajCHsLOhfGH
         5ZNQ==
X-Forwarded-Encrypted: i=1; AL+hErESqM4XAGz41fFyooudHMHVNAozSJ2VlWzHDU1eG71Wn3eLRhPnBdMLJOiUQ3jxYkV+Gv4e45oCwys=@lists.linux.dev
X-Gm-Message-State: AB4q+uFcH+o9H1xxnFLvrkPf5QEUXBERrWtG7ErUbrQOA8A3ZAqctlan
	8to7qpDh1E/1XoQTUo1fE9jquFjtiXux8J2vqri89IHJcWKA2BshOUmNuU4/TlxBJFvmUldf7oF
	KE0wxZnFpDbSys9Pr9BSbkz658LCYVyBq7GXSsEsnFg==
X-Gm-Gg: AZFdTZdUqwNJumNRwmYnJJPabjvpwMjT5r1pZd9OG97dOoJQZjxjh+TBUzpkVTYqo0P
	dy4QnIyg/40/6a2/lDKveAW7/QdsUK3SGj3B2Ku+n2pfc1lsbr6/w8s3cJn/NpHyu6SwFkdmAju
	P7ApttdSLq2dmN8CJt3X8r3AHrNNIXfmus7qX+BcLF5f9PNLL8UI1Qw5/lccOOZSJHJk0c/I+E6
	KRfoU09PC9kelLOHaRcN8sBTxse+ierNrlH+oQlttjUp/Oz0JQubk7dk2j8XtRHsdJEMupHUKh5
	j4xmIr/hUIPh80fX+LOHKhsJbUGDMK6FTzGTReAffGpBN0C4NiEBv3L5HWnTMyboL196v8m8at7
	QWFSIfU/wdNX8WzsMzGcF6K96GgzLCZ6o46ogxB8s0NxC/rZz7TNHsYiCGRbaYXinhPKWscIGmi
	xh1IqTrsJZQCkKiw==
X-Received: by 2002:a05:6402:cd83:10b0:6bc:df72:a4c3 with SMTP id
 4fb4d7f45d1cf-6c7fb25ec9amr1108986a12.43.1797341267112; Tue, 15 Dec 2026
 05:27:47 -0800 (PST)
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
 <20261211141119.1442608-16-vincent.guittot@linaro.org> <20261215113049.GJ1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215113049.GJ1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:27:35 +0100
X-Gm-Features: Aa3M54ppKppf8gg4sAw70It5yREzT3MwO6TUyLKMdjr2eLsObzhfbSU9g7sKSos
Message-ID: <CAKfTPtAPbwNTaj-=LDq5Z2ALuFVNN+jkoDOwj+zUe4evcVqDDQ@mail.gmail.com>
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

On Tue, 15 Dec 2026 at 12:30, Peter Zijlstra <peterz@infradead.org> wrote:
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
> > +static inline bool tick_push_task(struct task_struct *p, struct rq *rq, struct rq_flags *rf)
> > +     __must_hold(__rq_lockp(rq))
> > +{
> > +     int new_cpu, cpu = cpu_of(rq);
> > +
> > +     if (!sched_feat(PUSH_FAIR))
> > +             return false;
> > +
> > +     if (!rf)
> > +             return false;
> > +
> > +     if (WARN_ON(!p))
> > +             return false;
> > +
> > +     if (WARN_ON(!task_current_donor(rq, p)))
> > +             return false;
> > +
> > +     if (p->nr_cpus_allowed <= 1)
> > +             return false;
> > +
> > +     if (is_migration_disabled(p))
> > +             return false;
> > +
> > +     /* If there are several tasks, wait for being put back */
> > +     if ((rq->nr_running - cfs_h_nr_delayed(rq)) != 1)
> > +             return false;
> > +
> > +     if (!fair_check_pushable_task(rq, p))
> > +             return false;
>
> I are confused; __fair_check_pushable_task() way early in the series
> seems to already check most of what you checked above, no?

__fair_check_pushable_task() check the basic condition that prevent
from baing pushed during balance callback like being current, donor or
throttled. In the case of push during tick, the condition are not
exactly the same.

Then fair_check_pushable_task() check if it's worth trying to slect a
new cpu like beign a short eligible task or being a misfit task for
now

>
> In general; repeating this list of conditions seems like a bad thing.
