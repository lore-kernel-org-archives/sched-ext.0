Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024645;
	b=Nsg3uQAqoKqK0eu/tDgq6CNcDh/kg8yec/zmnxIMH6cMyejWmoSmkNJMf1SAMxOsL6Zx
	 qkP0enFD8dNBD2ftOr3tXQLvQJ3JySwYaKJi1e7ACcexXyl3dijX5D3gtzniK6CmDZqkr
	 62HGlraCof+j63p5wslA5B0lASJBmzAo73DQcKIIRbLOX4bY3NaMfHErW2YyXCb2GcNz3
	 vO+zZ4YPIQ9xsNnGhOVXl65dY0pBEViFxaFSe9/WbiLqbhXaZOJu8UlWMi9SeVB47gOWa
	 TWdObWs6A7jI38GXdSiySf6B2FHUux3qHhOf+TTCvsA9RCnjjEj3VSILUWjN4ayRNAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024645;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=4dhGzneJ2gXHH1VPcppe2lajheBIPrIKvqb0fmaAxMs=;
	b=ibZkNTikF5vDqjgHEQn+Q5JyLDlWcW7Fz6OMOZUhxDGSjAvFPfBgXFqC44zSEtFlwg6/
	 dl97xEBY3mLi/0wWS7HVfrw7v0IT5KUDjN5rTqKTEEj1jFMfCWUPUZWfSKvMBxOS1w5hv
	 AkxgVfFQZJZmXIXwsjYnAckMlYCsFBKqYazArvhtib+Afo/cM23nvpwgukBCFd4TUMEBU
	 kcLVVse0TVFZbMkE883rsTzk53vRsBPfddp7WPN+L6AhWPrrt+FzSvM6yae7FNU2fPSkv
	 rMdtmM8CUzdpd0desHvEi/qEUjebuGSTNTAtzb8a+1hsTyMp3OL/EuDT2xGdZiAN86g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fGqxTL4L;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB2A606A31D
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 21:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fGqxTL4L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797024645; x=1828560645;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=4dhGzneJ2gXHH1VPcppe2lajheBIPrIKvqb0fmaAxMs=;
  b=fGqxTL4LRqoUkb9WKOUvSuQFy3PDarCnTBSKTLYuPlYcph0+eVu8S+eu
   Zyk6RiBGpfW/H3WOy5tQ6LTqqL0rbdh/3ce7Y54RJrlQnySHjv8qQ4B9u
   kcg3+4+qk42/r8tj5uQCo2uJm5HPqodmNC82M9kvlIW7ka2zCd68ubVxv
   7GviYKQ3YkmER1kj4M7eMG+7AbMIZIoI28fA8SjVpFOizwRHXybcd6vkJ
   zZGqqBxSR1dZTwHJGbXdoQGaRkgr74zNm6pditGPATWwA48HgVWlfUP+4
   wZw2aqCbUqkC6DE+ai1qHyGoZlDerGsXBkWRhFEHGgjnuLUsgDMcHZt33
   Q==;
X-CSE-ConnectionGUID: tnnXnMv4QrqWNdp/AVGFxA==
X-CSE-MsgGUID: Bxga6ki6QryN6HUhWrsAtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6051088"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6051088"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:30:44 -0800
X-CSE-ConnectionGUID: 45R524iQQQ+Y4iR82sSadQ==
X-CSE-MsgGUID: hJ9wrjPdREefsDUxFRFIAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15864328"
Received: from schen9-mobl4.amr.corp.intel.com (HELO [10.125.109.142]) ([10.125.109.142])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:30:43 -0800
Message-ID: <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
From: Tim Chen <tim.c.chen@linux.intel.com>
To: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, 
	peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, 	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org,
 lukasz.luba@arm.com, 	rafael@kernel.org, linux-pm@vger.kernel.org,
 tj@kernel.org, void@manifault.com, 	arighi@nvidia.com, changwoo@igalia.com,
 sched-ext@lists.linux.dev
Cc: qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Date: Fri, 11 Dec 2026 13:30:42 -0800
In-Reply-To: <20261211141119.1442608-4-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
	 <20261211141119.1442608-4-vincent.guittot@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.1 (3.58.1-1.fc43) 
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 15:11 +0100, Vincent Guittot wrote:
> When prev CPU entered idle while a task was sleeping, we assume that the
> latter received enough running time and the lag can be cleared similarly =
to
> what happens for a negative lag.
> Track CPU's idle phase and save it when a task goes to sleep. Then check =
if
> the local CPU entered idle while the task was sleeping when enqueuing the
> waking task.
> This only applies if the task didn't migrate at wakeup.
>=20
> Suggested-by: Peter Zijlstra (Intel) <peterz@infradead.org>
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> ---
>  include/linux/sched.h |  1 +
>  kernel/sched/fair.c   | 34 +++++++++++++++++++++++++++++++---
>  kernel/sched/sched.h  |  1 +
>  3 files changed, 33 insertions(+), 3 deletions(-)
>=20
> diff --git a/include/linux/sched.h b/include/linux/sched.h
> index 4b592b2ad58e..db6ba89e4de8 100644
> --- a/include/linux/sched.h
> +++ b/include/linux/sched.h
> @@ -593,6 +593,7 @@ struct sched_entity {
>  	u64				vruntime;
>  	/* Approximated virtual lag: */
>  	s64				vlag;
> +	u32				vlag_seq;
>  	/* 'Protected' deadline, to give out minimum quantums: */
>  	u64				vprot;
>  	u64				slice;
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 77f0e1ba141b..6a7c7f1ce772 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -909,10 +909,32 @@ bool update_entity_lag(struct cfs_rq *cfs_rq, struc=
t sched_entity *se)
>  			vlag =3D min(vlag, 0);
>  	}
>  	se->vlag =3D vlag;
> +	se->vlag_seq =3D cfs_rq->idle_seq;
> =20
>  	return avruntime - vlag !=3D se->vruntime;
>  }
> =20
> +static __always_inline
> +void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p=
, int flags)
> +{
> +	struct sched_entity *se =3D &p->se;
> +
> +	WARN_ON_ONCE(se->on_rq);
> +
> +	if (unlikely(se->vlag =3D=3D 0))
> +		return;
> +
> +	/* Lag of migrating task is handled during migration */
> +	if (flags & ENQUEUE_MIGRATED)
> +		return;
> +
> +	/* CPU has been idle in between so the lag has been removed */
> +	if (se->vlag_seq !=3D cfs_rq->idle_seq) {
> +		se->vlag =3D 0;
> +		return;
> +	}
> +}
> +
>  /*
>   * Entity is eligible once it received less service than it ought to hav=
e,
>   * eg. lag >=3D 0.
> @@ -8228,7 +8250,7 @@ static void
>  enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
>  {
>  	int rq_h_nr_queued =3D rq->cfs.h_nr_queued;
> -	int task_new =3D !(flags & ENQUEUE_WAKEUP);
> +	int task_wake =3D flags & ENQUEUE_WAKEUP;
>  	struct sched_entity *se =3D &p->se;
>  	struct cfs_rq *cfs_rq =3D &rq->cfs;
>  	unsigned long weight;
> @@ -8258,7 +8280,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct=
 *p, int flags)
>  	}
> =20
>  	/* Wakeup of delayed tasks must be handled above. */
> -	WARN_ON_ONCE(!task_new && se->sched_delayed);
> +	WARN_ON_ONCE(task_wake && se->sched_delayed);
> =20
>  	/*
>  	 * If in_iowait is set, the code below may not trigger any cpufreq
> @@ -8268,6 +8290,9 @@ enqueue_task_fair(struct rq *rq, struct task_struct=
 *p, int flags)
>  	if (p->in_iowait)
>  		cpufreq_update_util(rq, SCHED_CPUFREQ_IOWAIT);
> =20
> +	if (task_wake)
> +		clear_entity_local_lag(cfs_rq, p, flags);
> +
>  	curr =3D (cfs_rq->curr =3D=3D se);
>  	/*
>  	 * This can actually happen with CFS_BANDWIDTH, a task can be throttled
> @@ -8306,7 +8331,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct=
 *p, int flags)
>  	 * into account, but that is not straightforward to implement,
>  	 * and the following generally works well enough in practice.
>  	 */
> -	if (!task_new)
> +	if (task_wake)
>  		check_update_overutilized_status(rq);
> =20
>  	assert_list_leaf_cfs_rq(rq);
> @@ -8412,6 +8437,9 @@ static bool __dequeue_task(struct rq *rq, struct ta=
sk_struct *p, int flags)
> =20
>  	sub_nr_running(rq, 1);
> =20
> +	if (!rq->nr_running)
> +		WRITE_ONCE(cfs_rq->idle_seq, cfs_rq->idle_seq + 1);

Hi Vincent,

Two questions on when idle_seq is incremented.

1. The increment is only in the fair dequeue path. If the last fair
   task sleeps while an RT or DL task is still on the rq, nr_running
   is not zero here. When the RT or DL task leaves later, the CPU goes
   idle but idle_seq does not change. A fair task that slept before
   that keeps its lag. Is that intended? Doing the increment where the
   CPU enters idle would cover all classes.

2. v3 skipped the increment for DEQUEUE_SAVE. v4 does not. A
   sched_setattr() or a nice change on the only task of the rq does a
   dequeue and enqueue pair, so idle_seq changes though the CPU was
   never idle. All sleeping tasks whose prev CPU is this one then lose
   their lag at the next wakeup.

Tim


> +
>  	/* balance early to pull high priority tasks */
>  	if (unlikely(!was_sched_idle && sched_idle_rq(rq)))
>  		rq->next_balance =3D jiffies;
> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index c6337416d03d..7a44f208be4d 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -696,6 +696,7 @@ struct cfs_rq {
>  	u64			sum_weight;
>  	u64			zero_vruntime;
>  	unsigned int		sum_shift;
> +	u32			idle_seq;
> =20
>  #ifdef CONFIG_SCHED_CORE
>  	unsigned int		forceidle_seq;
