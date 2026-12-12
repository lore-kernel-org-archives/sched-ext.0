Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088950;
	b=Q8yZTBCM+9auqj40/ETCiYwPX4CW5jrCadXgw+DI7ZOvt7zqD3t/38uayPhHYmpXApL6
	 vQpdTu/4j0UI6NzjwPxE5RaE2DOKMjXtS/IQnfQDFdpiikMuFlXszSaWnj8PwcVh42UZa
	 aL0ezRWlFDUMpI1ESekgJ3FNl+Ys18TbO7tvjF23d8OHT41l68/Ue6JbBS9K1IXomaNT6
	 rth87ZL9L8g938SH0xkvjfYj5XOaa1a5vOvDKtF3WUQb96A/G0vNhIb9sXoNYKz9wqvU3
	 vSPrRg2PDL6atGfRj/DOKeBmLa/lGpIqsz0ThT146zITDoQN7AF/lctkOCa4DFPEfxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=x9AEZ08B82KhdawTF8TbeCpVd8fIhglTGEXF3ykikkU=;
	b=rI6uzhS5Ob1I5Yys3Dk4ke6N257M6GT7BS1gU53X6XELwBsYTJiw4IllwTwpaHlCE0N6
	 L7pzIVFlaAQ+NUpUWoLCp6OVjDaUjWD83VOiC07N0FTNCSIbFkfuG+0siGy4DanPCoF0l
	 yWZH6/0DQRtxzLVkVExkp/svqekir5MVw0azmW4fxT6GMCaahJbl7CFI1sFlLYBe4Q+h4
	 +QPsRV2af2ypGEWckPEP7p9MjTR7HkSwyyki1uqV3aLdpDmQs9xHu9tGg3/D9gzEUUVyK
	 dcFNOvmm5X3B1FSuNo4EPuPyRo9etD0iv/cGFq9AkkJqoph1CniklbPj3i8bZqxsuEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Grn+EIUq;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9419606A325
	for <sched-ext@lists.linux.dev>; Sat, 12 Dec 2026 15:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9419606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Grn+EIUq
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so1647715e9.3
        for <sched-ext@lists.linux.dev>; Sat, 12 Dec 2026 07:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088948; x=1797693748; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x9AEZ08B82KhdawTF8TbeCpVd8fIhglTGEXF3ykikkU=;
        b=Grn+EIUqfHCNskxfCCvmdLDxxK+s/lrUvOx3opl3jLJJqYY8XERFSQGgiZ3Rb/bpWE
         wdFUEONnokqroWPQ1ia3KfT9XhlY9Xu9U6KBqAIplORy992QWjmtynLnZfb4qup7dknZ
         LgmXiiXCCvSzzesp6K/bDY1KtQ9OiKvi07DGHHxyefLvCtHADRdOhE7BXXyGbZEHrL+Q
         3DmBSLVSiq85+9nQvxq5ds7ugcAOp+pSG6s3AyS7EF9jly1iU2TUcBXwyTIyDd5XJM6V
         sFV7mCTRj0bsOPfILWMHBlPZAkxMjR5hnzX9BmTc/d3rrNBlbnviLLAmg5hOX9ByxaSP
         MZsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088948; x=1797693748;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9AEZ08B82KhdawTF8TbeCpVd8fIhglTGEXF3ykikkU=;
        b=o53TnTL7ho1bfUzbJe5s1wc9ReubICsYeOiSkdS6GDKngVtt94+s03nRQTfOpEhVXR
         DxOlf+SpmZmkPRk8kvlJexWLBTxOjWRWInmUG5ikj4pMvRqDOu2tSVIvulA+k6ZQlcND
         dEO6p55lJPdplKI+EiGbwAZ0iMC6+U1v+hrQWC3NEfxzpRD0ndwwlUIo9jVLqRqGCA1W
         F8Nb3Dy7FXonKkvIKJBc961K0f5bbJv8Xt+LGY47SPtNfjuAhnSJHQf27m3qF078+Cdf
         Im0eZyquw1GRcgoAtC1Yqi2lp9ymvLXBt+p8M3Ple097nFx17RqvkqjH2yTMgRLSJiNm
         5K4g==
X-Forwarded-Encrypted: i=1; AL+hErGgl6d3gHqcqCqyNfAnmjkfNjE9BsOHevSnnLaxidXck+e4jyJeeEQzJv2qQdzD3bVfDerpisQ+48o=@lists.linux.dev
X-Gm-Message-State: APuU4Z/1dUAKrhtmyezIfhHaK537g3IccVWQe3EWlJYq081hlEUdgNRC
	YWftWqhMW2G7WLSRwzKEH3IvbJfYLVF3wyIIW2A30ZOQrczCqq+i+kjI
X-Gm-Gg: AZFdTZctFWU/3o2gzjVldhnaiP4u2uXe3jXnp4cQEjk+su2YXKahdOJkr6gAVRpaDNp
	QIshTx/AXu4fYgWUVdBheO3vHZqo/3pNyXfyDV0I12mX9P/k2sJ8GClKAnbVY0p313ZRRS9Lw24
	ly+RYUFNuxDaeiL2BuWIYZM+MOVutLfjyAdETdAHp+sVnO2ba5MEJaRabx6Jrvf9mLGaALXRkCG
	Y7Pyc0i8b/Lq4hgar0x0Np8bqIEpaDkI19aXE3utVbt3V5i2LrooeSxXVpAhurJM8ZRPeNVH9WK
	aHtFED0xiJOvpiSLtqnRew4z1eX0A3QdfF9uk1UE69/deEky0n/tURj83ggSNEDa2Z3uEogu+J2
	zsNim1bN16UGA/veJApsFUo9HBrdESxpAkBDfJ0zdoaEh2mwToatMlSxTOFO5Oh7MD2KTte13kh
	kscgrCONRqCfGWL1gsbXS4fpDwy5puOzq9GO7iCK+dldrk1SOp03uSSHuBlDE18/BqT4N2GJwgM
	cwQLEv+XzTCP/GVzvFg9MHxJENwFn0DpXIHqA+Z350gT/t3iiF9znF0IgiQPz+RAISdowZIehoK
	6brKknA2tgv/p1wz9qClSftcNCJaMX/ixDLWq62G+prabzk3LcYdBljEeaydRzsl0rsagCyg8bc
	QTYrZLkj3eRXU5cF+pZNUy68=
X-Received: by 2002:a05:600c:5397:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bc318500f5mr55879665e9.0.1797088947974;
        Sat, 12 Dec 2026 07:22:27 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm44969445e9.9.2026.12.12.07.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:22:26 -0800 (PST)
Date: Sat, 12 Dec 2026 18:22:22 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when
 migrated
Message-ID: <ax1iOMho4R5xnBeW@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-2-vincent.guittot@linaro.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211141119.1442608-2-vincent.guittot@linaro.org>

Hi Vincent,

On Fri, Dec 11, 2026 at 03:10:59PM +0100, Vincent Guittot wrote:
> Make sure that se->exec_start is always cleared when task migrates even
> when migrating on a throttled cfs.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>


Well this needs a Fixes tag, no?

I already told this at the old version, here:
https://lore.kernel.org/all/awAajVOu5t80Z0QM@scheduler.schedules/


> ---
>  kernel/sched/fair.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index ea90e0c3d0ce..f36aa3f31ddf 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -6589,10 +6589,6 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
>  
>  	account_entity_enqueue(cfs_rq, se);
>  
> -	/* Entity has migrated, no longer consider this task hot */
> -	if (flags & ENQUEUE_MIGRATED)
> -		se->exec_start = 0;
> -
>  	check_schedstat_required();
>  	update_stats_enqueue_fair(cfs_rq, se, flags);
>  	se->on_rq = 1;
> @@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
>  	unsigned long weight;
>  	bool curr;
>  
> +	/* Always clear exec_start when task migrated even for throttled one */
> +	if (flags & ENQUEUE_MIGRATED)
> +		se->exec_start = 0;
> +
>  	if (task_is_throttled(p) && enqueue_throttled_task(p))
>  		return;
>  
> -- 
> 2.53.0
> 

Yeah. Well something like this happens:

We have TA on CPU0 that is restricted to only CPU0 and CPU1. And we have
TB in CPU1. They are in the same cgroup.

Both TA and TB get throttled and then we pin TA to CPU1. So now TA is
throtteld, and it's going to CPU1 which is again, throttled for it's
cgroup.

So we enter the fast path in enqueue_task_fair() and leave without
resetting exec_start.

So later when TA gets unthrottled and unpinned we have a window. From
the point that it got unthrottled to the point that it gets picked again
and works.

And if in that window, we try to migrate TA task_hot() could read the
old and wrong exec_start for TA, resulting in bad 'n wrong results for
it.

I was normally going to test this, but I have a fever. So, I'll just
trust my reading skills. And test later if I can...

Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>


Thanks,

Kayra
