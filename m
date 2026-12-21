Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883950;
	b=N4ivujTzpTPc0U8ci/O/f1B22CD/Z/KJNsACojsoawIo7w9Cz5p+ivNzT7EiK3wzE7rH
	 kNXRHzuN8pTo1m0ZQo4vFwVdlm5lFfFljg2rhKexwRFLb32IsEcLuedUC/jPEdWpL37aN
	 ikPIw9DEQBnwHUNHW+HP+J1TmrhDbAaZTnxPlht04F/mqLMHrgQ4ANoL6dQm4v6fs6HX3
	 B/yH094avziLsUaVeg9YLXKzTrHrF/38lX1huZLhi/9696OkyqkWHrtLmfe7TmZ8eX+px
	 hkRqhDQFZN2n+UYRdJjAZYZqO2qE6vJs0Ah+6vD6XnBW7zaww3BRXoHYY5zfioHuRMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883950;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RyMux4n84xPPc1mSqXMcLzkDFyzJHxxdcESBxRkmoyg=;
	b=zo9UaoFJs91b0gHgbfWmVUUyXPNye2WWdLkTP5odLzQjVojuNeu5HrfkcIKv0H5k8v2D
	 jLmgzj41o0ccyhaPJdVUB+gmVQZLvoz7vNt+6NuAkmUNAhFntKlfV7mjcn/Pzqo7B+JG7
	 +SOpLU+Bj8KnkJeYlGb1KoUhYHz8KV+AEoEcagQTK/4ehHPX1qQApeoNHkBwJ6ZnXhQ4A
	 e1Y1fpFlUdCQ8/acbVbjVo42Vd4Kk0eFdp3SP+w2HC/AZEdr0KsCdf4j0BzBgLTO2jK22
	 1wLrWEWZDkkjwEL8ayvwua09QlAyHbXmAeWpe4KJ5ma937MXqjNQP0E4H94jh63d2BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2DlCgNZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6072606A330;
	Mon, 21 Dec 2026 20:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2DlCgNZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 678F71F000D9;
	Mon, 21 Dec 2026 20:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883950;
	bh=RyMux4n84xPPc1mSqXMcLzkDFyzJHxxdcESBxRkmoyg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=a2DlCgNZ43Tc+zf4BHWGmleU2XnRPxL2r+ipOi6AMz5gGiT1qZs9phAnryeVlN6QX
	 4McjDxpDD/g1fRn1vRE2YTLQkcwcdh8/eavQoaxzP/2ei51w2lNHfDyPvyJMRTW+Xe
	 grar200Uik3mLP9GW3Y3H9Tqo6ZLOEQ8PktUZX5+DPgNjz4Mi+vf+MQH/lzzR07sUM
	 pczcVlfLU/wSmjGTjgq0S17b2y2pQs5a4FjYwLjCPFwgCxqcXBO2u6vJ2cwK5eGXOa
	 mat+3QPdcNSrFqIJ6Gt9H451tG6zlH8iSugMvYzZlmSn3IT+IVtnEt8rEzRL86Dg5N
	 Co3bTjg6AmNwA==
Date: Mon, 21 Dec 2026 10:12:29 -1000
Message-ID: <e82a9c7e76c6b9a004b4fe8d0773c7e1@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Changwoo Min <changwoo@igalia.com>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev, Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 5/7] sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
In-Reply-To: <20261221052824.545151-6-changwoo@igalia.com>
References: <20261221052824.545151-1-changwoo@igalia.com> <20261221052824.545151-6-changwoo@igalia.com>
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

On Mon, Dec 21, 2026 at 02:28:22PM +0900, Changwoo Min wrote:
> + * p->scx.bpf_priv caches @p's task_ctx so that lookup_task_ctx() takes a load
> + * instead of a task storage lookup. The field holds whatever the sched owning
> + * @p set, and a qmap sched also sees tasks of its sub-scheds, e.g. in
> + * qmap_core_sched_before() and qmap_dump_task(). So the cached value carries
> + * this sched's id as a tag:
...
> +	if (key && (u32)(priv >> 32) == (u32)key)
> +		return (task_ctx_t *)((key & ~0xffffffffULL) | (u32)priv);

Wouldn't it be simpler to store the plain task_ctx pointer and test the
ownership only where qmap can see another scheduler's task? I don't want
every bpf_priv user to have to do something like this.

- The ops called for a task only run for tasks the scheduler owns, so they
  can use p->scx.bpf_priv as-is.

- qmap_core_sched_before() and qmap_dump_task() can see other schedulers'
  tasks but run with the task's rq locked, so they can compare
  scx_task_sched_id() with scx_bpf_sched_id().

- scan_shared_dsq() doesn't have to be exact. The kernel rechecks the task
  when it's moved or re-enqueued, so a plain read is fine there too.
  update_core_sched_head_seq() can take the task_ctx its caller already
  has.

Thanks.

--
tejun
