Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682606;
	b=wb+C6XDanu5RibZwYGgpwuzAGB4aIeLqKRlsHlY9se3KQeWk9EyCd4JZl1tKXwTw6dCG
	 X6I5ldrlQ2vJGuYDHhy0Hov+z/bnHZhpEeutIW39omDKb7AC8FPlG/5B8GWymGpu8eqfu
	 Ny6CPM3YF+6aHH6udLP8OEmAG9ecvLWvgwU57c9Zv3D4QcBNIfbJdZSIxYW5VvADBJchu
	 IHExp+sVLE5FRkduqBXa0YKlXhv2ko1Rb3FiS74mE1j5aPTxNjbG0xu6ahtNAcYiItTIJ
	 0R110VrvIkBkuwTzyVe4P9WePI79KYt4L1XQWmlMklVdwI4qyqXfJoBQNiKCJGlZMYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682606;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=gnmOZoPbadSDwAun/bTFyYNA9o/k9Phk6ekUBdqJgk4=;
	b=2ku12epbtaKiWurjRah3z2RtAPns52m7L7kW4AhepNIi+Tj5Yy5Gv0nvc3lLz6u5gg82
	 0uHr2MKa36Wbx8ZO3abDsEcM20yLggapggDkUduR0qlMpzEhtny/rBP0nm/UyJgGDYyv8
	 UNTOA2imH8A7owtdu8H1oP35wonjFk9OD3PK/WJ9T1O3HuUAodvXjPUmfkKcXKM6ax++m
	 PelWwEnXSoAhIohcIPdiXz2WSmwFPmNlX8N7FRUJQis9GyfTP3LnapQn6hL3p0oLXhVh5
	 KC5WDdzTiHsxzsednhY+lBVwI0jC1vwJVgofSWt6xHdpW1J04er6t2LeJmPzeH2tgxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dq9jU4SG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82801606A685;
	Mon,  7 Dec 2026 22:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dq9jU4SG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DF4B1F00A1C;
	Mon,  7 Dec 2026 22:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682606;
	bh=gnmOZoPbadSDwAun/bTFyYNA9o/k9Phk6ekUBdqJgk4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Dq9jU4SGaO5/5vwQEAUc+L1i+7n6Z9vOkbajiAuVG4HEjJm7MVSsjYHnZ21hkSj1W
	 3D6f+aC8fFXTegAOmmQ/BqiopWnehLmSJv27hhBKZQhkCAFV0lX9fWd/s51s/RQcqr
	 wiOQW1B4j+wyc4pif0TSPuMqL16+s2gqyQWeaLE3e2d662ZXI2QKUQVxhj8/uGnJCB
	 qJyC1QXIR1aDjJvK7dMxNu86HbKfSsDjyGJjVtUY0QywGxfjzddHim8fPhI8d0uxrl
	 SApDudMo4GDjQ2EHuqm5HFjpvY04tE+vkZdH0X3Dz6C5syxPja0F12unVo3fR65F6x
	 1QE7j+8mf04Ww==
Content-Type: multipart/mixed; boundary="===============7577405866811544288=="
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <69f5453d841a5c10840919c3cdc17efd2bb9fd0160829e44ef4b6ef7a4ab6285@mail.kernel.org>
In-Reply-To: <20261207210718.14861-7-mason@kernel.org>
References: <20261207210718.14861-7-mason@kernel.org>
Subject: Re: [PATCH v3 6/7] bpf: don't trust a task's parent and group leader
From: bot+bpf-ci@kernel.org
To: mason@kernel.org,brauner@kernel.org,oleg@redhat.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org
Cc: Felix.Kuehling@amd.com,amd-gfx@lists.freedesktop.org,akpm@linux-foundation.org,peterz@infradead.org,mingo@redhat.com,kees@kernel.org,tj@kernel.org,bsingharora@gmail.com,eddyz87@gmail.com,memxor@gmail.com,yonghong.song@linux.dev,martin.lau@linux.dev,song@kernel.org,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,jason.wessel@windriver.com,danielt@kernel.org,dianders@chromium.org,kgdb-bugreport@lists.sourceforge.net,sched-ext@lists.linux.dev,linux-mm@kvack.org,mason@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 22:30:02 +0000 (UTC)

--===============7577405866811544288==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: don't trust a task's parent and group leader

TL;DR:
- Fixes: tag points at the bpf_get_task_stack() commit, likely the wrong
  commit
- selftest rcu_window_rcu_ptr may no longer test RCU invalidation across
  subprogs; convert it as the other tests were

> bpf: don't trust a task's parent and group leader
>
> BPF programs cause a use-after-free if they use the parent or group
> leader of a task that has been reaped.
>
> The verifier treats these pointers as valid in an RCU section, so
> helpers and kfuncs accept them. But nobody updates them once the task
> has been reaped, so they can point to tasks that were freed long ago.
>
> The fix used here is to mark real_parent, parent and group_leader as
> untrusted, so that programs can only read through them.
>
> Programs that pass them, or a pointer read through them, to a task
> helper or kfunc no longer load. They have to look the task up first. The
> new bpf_task_from_pid_rcu() does that in all program types, and takes no
> reference.
>
> Fixes: fa28dcb82a38 ("bpf: Introduce helper bpf_get_task_stack()")
> Signed-off-by: Chris Mason <mason@kernel.org>

The Fixes: tag points at the commit that introduced bpf_get_task_stack(),
which does not look related to the verifier treating real_parent and
group_leader as RCU-trusted.  Those fields were added to the
BTF_TYPE_SAFE_RCU(struct task_struct) table by a different commit.  Should
this be:

  Fixes: 6fcd486b3a0a ("bpf: Refactor RCU enforcement in the verifier.")

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -7292,9 +7308,11 @@ static int check_ptr_to_btf_access(struct bpf_verifier_env *env,
>  	if (ret != PTR_TO_BTF_ID) {
>  		/* just mark; */
>
> -	} else if (type_flag(reg->type) & PTR_UNTRUSTED) {
> +	} else if (type_flag(reg->type) & PTR_UNTRUSTED ||
> +		   is_untrusted_task_ptr(reg->btf, tname, field_name, btf_id)) {
>  		/* If this is an untrusted pointer, all pointers formed by walking it
> -		 * also inherit the untrusted flag.
> +		 * also inherit the untrusted flag. Those in untrusted_task_ptrs always
> +		 * get it.
>  		 */
>  		flag = PTR_UNTRUSTED;

This isn't a bug, but does rcu_window_rcu_ptr in
tools/testing/selftests/bpf/progs/verifier_subprog_callers.c still test what
its description says?

That test does:

	bpf_rcu_read_lock();
	parent = task->real_parent;
	if (!parent)
		goto out;
	rcu_window();
	parent = bpf_task_acquire(parent);

and expects __msg("R1 must be a rcu pointer").  Before this patch, parent
was MEM_RCU and only became PTR_UNTRUSTED because rcu_window() (a static
subprog calling bpf_rcu_read_unlock() then bpf_rcu_read_lock()) triggered
invalidate_rcu_protected_refs().

With this patch, is_untrusted_task_ptr() makes parent PTR_UNTRUSTED as soon
as it is loaded, so bpf_task_acquire() fails in check_func_arg() with the
same message whether or not rcu_window() is called.  The test would keep
passing even if the cross-subprog RCU invalidation broke.

The equivalent tests in rcu_read_lock.c and verifier_global_ptr_args.c were
converted to bpf_task_from_pid_rcu().  Would the same conversion work here,
for example:

	parent = bpf_task_from_pid_rcu(task->real_parent->tgid);


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47930854332
--===============7577405866811544288==--
