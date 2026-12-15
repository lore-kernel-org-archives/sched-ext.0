Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363135;
	b=eSiX1WibdLTeCgnQGs1Gh8iZJxBmvUML3nrFHTHXMJwNUSVIL4vxH3jTBsMqiFIvUh3U
	 FJE8Y+j1Gf1kR2ppgqdzy22dlTFbvOPOQ8+U9k/pZCL/EKTOrLBnPep2rvIjqlALBUGSX
	 lgSeiHIqawdEpA4BE8f0A6yfSstRIOVIMo8mTm000mbUKrGtdMINJkFh7rcmCTeqqFjy/
	 VR0/t0HivPOSIQT+bI8sJSy8vjv3BBlaV/F3s3uRQQK5RQKh+/PBd8lWr6kc7yeXUINJz
	 1FOpErpb935invbVy7HvWGACQ5MiH0N2YHhj+L/w3ZT/MET2AGo2GjE7Ny8e+1QCwPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363135;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TaUysgYctO+k8s+rVaqG5ERM/AP1DU7OW6kjWKrn3cU=;
	b=C7rQ7z8XfNIbu6NV5W5g2Lgy0+CJu2+DeF7L2uBpJcZqYpyzbWLWy9Uh/GclCXDLsu8W
	 0l3x54T0WzV7P4HLdquCLwc6Lb3lKcSu0qfP0SI7vNTRxMgfyuUPhkN/2qMCqk8iDjtJ9
	 JIUgzz4EC2kDjUJ/ADiFQzzfLEbP/L6MKrMqjpSxKloDyTIHbPiOnhYB5T/p1fL5J1Y7l
	 faWxVoHDIELSgbf1wk2NeQhkedRfd0MkqyJbpobE9lQfC6UKkR/ScNX0koM2kFAQSZS6z
	 btp1/9rujY58tc7eSXkN7fpITporQLSccSaK4g2Bek4sFWRRxl48fihinNFEuzpDibg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxEhUWyj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9388F606A31D;
	Tue, 15 Dec 2026 19:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxEhUWyj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F30B51F00936;
	Tue, 15 Dec 2026 19:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363135;
	bh=TaUysgYctO+k8s+rVaqG5ERM/AP1DU7OW6kjWKrn3cU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mxEhUWyjOX/QjM1u3ap9aLjJ08qTdmqy4rq7MIJOkuInw7q02/h02FXgvmqFy1QDX
	 nzbxRN9JEn9fnF3VaebgFPfb8x+t+rqa/CMPI2x2kRC8X8Lg9eJ/nKHuRe0wpnXPxf
	 2mu2WpF4RL43RKkSJm9EK/TOamcSr3qzBWG4TbdNacEf6Ev0pr+zffqcWJQ7iQMx+I
	 z5c6mEmhmNzlGv2pb5x3/yXX3o86fKaskUNnL5otNt3h3Xm5/JduRIuzy0b7XWlyN7
	 oZAXsqdqvRE9UTQlkAh75JDs0SNLiaGmr1enTmdEy1ycjZVttNljoEX1r0dMfrRCpX
	 uH/qbm0kC2ZcA==
Date: Tue, 15 Dec 2026 09:32:14 -1000
Message-ID: <69558be1a148aa3c82bea8bd25fa3dc3@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Changwoo Min <changwoo@igalia.com>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev, Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 4/7] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
In-Reply-To: <20261212014406.2730744-5-changwoo@igalia.com>
References: <20261212014406.2730744-1-changwoo@igalia.com> <20261212014406.2730744-5-changwoo@igalia.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hello, Changwoo.

Sorry about the runaround. Staging the value through the kfunc was my
suggestion, and now that it's implemented, I don't think it works.

On Sat, Dec 12, 2026 at 10:44:03AM +0900, Changwoo Min wrote:
> @@ -4846,6 +4847,9 @@ void scx_sub_init_cancel_task(struct scx_sched *sch, struct task_struct *p)
>  	lockdep_assert_held(&p->pi_lock);
>  	lockdep_assert_rq_held(task_rq(p));
>
> +	/* @p won't switch to @sch, drop what its ops.init_task() staged */
> +	p->scx.bpf_priv_oob = 0;
> +
>  	/* @p was never associated with @sch, dispatch on the explicit @sch */
>  	if (SCX_HAS_OP(sch, exit_task))
>  		__SCX_CALL_OP_TASK(sch, ops, exit_task, task_rq(p), p, &args);

AFAICS, when a task is initialized for a scheduler but never switches to
it, the scheduler loses the value it staged. Its ops.exit_task() can't get
it back, and what's in p->scx.bpf_priv there belongs to the scheduler the
task is still on, so it can end up freeing a wrong pointer.

The underlying problem is that a task is on two schedulers for a while
across a sub-sched transition, initialized for the new one and still owned
by the old one, and there's only one value.

p->scx could keep two copies and present the right one to each scheduler,
but that'd be too complicated. One idea is making the value an out param of
ops.init_task() and an in param of ops.exit_task():

- ops.init_task() writes the value to a new field in struct
  scx_init_task_args. BPF can't write to the args struct right now, so
  bpf_scx_btf_struct_access_common() would need to allow the field, like it
  does p->scx.disallow.

- The kernel keeps the value and installs it when the task switches to the
  scheduler.

- ops.exit_task() gets the scheduler's own value in a new field in struct
  scx_exit_task_args, whether the task made it onto the scheduler or not.

If it goes that way, I'm not sure where scx_bpf_task_set_priv() fits in or
whether we need it.

That's just one idea and there may be better ones. What do you think?

Thanks.

--
tejun
