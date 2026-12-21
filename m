Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878919;
	b=TuYLSmcHYE76follB80ogAmL5pq33+iPhrbQTJAvklWp5s7iSq2ACtfml6OI8lQ84KzE
	 39Cp6xLBwDmT/0Y6usOBRUFqPSH7X41GOoBsFeAlKVUHJxzImeNNfyB8M6Cvg1PVEmHnP
	 7DVPM9uELxv5cD974q6/ONytT9iQ+gjb0BLnuIe4HI06woNzppOMBjQZCtBxRkHn4VZUs
	 50027zDt80h2VjjOCmmxFJ6jmHAOx9kghzpIfW1Q4r9mpr87Pkc+mbTr8b1U6xmYwjBp0
	 5nkHIkQar1lM2BbK+829mjYEK9FL9qnDou/8N/HUC3boPjc5LlNF6Tul3Ro2oWNZJqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878919;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cphYsNF71w7qi2PbsaYP7XJeiira2+BkBNQfbT+9JuM=;
	b=GraN4ORUwVTObfxoGfkSWKiVgkvX0+QNFnxiqMBYjlN47G7mRNRbuxn8HXz8+W0RXxTa
	 b8IfMYHrW7v0xJbW6Wkf3Lb3gq/WRaP83xwF+oIQAQHCJrp0n3vTYyIp2e+4qeQeOkTBG
	 p0p35W/raQjZzouWvPASPM1ckHQrIldCWpNn2wn+X92yiahgC6nDOcJ72QumKIbOIWnZh
	 Ax7BXRJbRJEGAcYX3mIHw+9VHIkxp18YpD6QKx9cjFcbiuwQC50qLZYRo2qy6hqBflh1j
	 PQDflTVToeMVZwcskZVtzvIultwlSJyu+3SV4u4KZeU/l0wcWcNAxDteKqUeOKj3/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVp0qZcx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296C7606AB01;
	Mon, 21 Dec 2026 18:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVp0qZcx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4471F000D9;
	Mon, 21 Dec 2026 18:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878918;
	bh=cphYsNF71w7qi2PbsaYP7XJeiira2+BkBNQfbT+9JuM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lVp0qZcxT77xU5xwFkIkLxzPICmJxtLMiq8TpABSdrpj20Kwa8Mn+IdgBukZ3EoLD
	 9dPJD9bdWj6BcnCq8nKlRrPFMe8XlwNRrTAhU4rJuXfkP1ah91RM+zterVT0eGqJc+
	 KOQGDcXgfYB71KBR+gxlE3DFS1WKg4X2HiPymchdG9DclF7dnJodUPqKtT9dj6Os5U
	 8vZoYZDaxiykLGhhonhEUbEaGQ+4jDczH4uWPaXKYng+S70Vvk8mXdhC5gY4y93Rqy
	 6GXe0Iwy/ZN3dH+IV30GF4yEuwn7V46CBt6FU57rCk3pf6VnaPvBP7OLyypa9mJVZG
	 EaWeQoaXbsDtg==
Date: Mon, 21 Dec 2026 08:48:37 -1000
Message-ID: <dbe26a7de00fa862c09386a507959ddf@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Pavee Zheng <pavee.zheng@gmail.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
 Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 Cheng-Yang Chou <yphbchou0911@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, linux-mm@kvack.org,
 Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Subject: Re: [PATCH 0/2] sched_ext: Fix two lockdep-invisible fork/hotplug deadlocks
In-Reply-To: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
References: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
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

Hello, Pavee.

On Mon, Dec 21, 2026 at 06:29:32PM +0800, Pavee Zheng wrote:
> This 2-patch series fixes two lockdep-invisible deadlocks in sched_ext
> between scx_fork_rwsem, CPU hotplug (kthreadd creation via completion),
> and cgroup_mutex:

Thanks for tracking this down. It's a subtle problem. Given that CPU
onlining depends on fork making progress, moving scx_fork_rwsem inwards in
the locking order makes sense to me.

> 1. Patch 1 moves static_branch_enable(&__scx_tid_to_task_enabled) out of
>    the scx_fork_rwsem write section in scx_root_enable_workfn() so
>    static_branch_enable() -> cpus_read_lock() cannot deadlock against
>    _cpu_up() -> kthread_create_on_cpu() -> kthreadd -> scx_pre_fork().

I don't think this one is right. Can we instead set the locking order to

  cgroup_mutex -> cpus_read_lock() -> scx_fork_rwsem

and follow that everywhere? Then, the key can keep being flipped under
scx_fork_rwsem.

> 2. Patch 2 defers scx_pre_fork() from sched_fork() to
>    sched_cgroup_fork() (re-evaluating p->sched_class under
>    CONFIG_SCHED_CLASS_EXT, scx_fork_rwsem, and p->pi_lock) and reorders
>    all four sched_ext writer paths (root/sub enable and disable) to take
>    scx_cgroup_lock() before percpu_down_write(&scx_fork_rwsem).

The direction looks right but picking the class twice is rather nasty and
sched_cgroup_fork() becomes a misnomer. How about something like the
following?

1. Rename sched_fork() to sched_pre_fork() and sched_cgroup_fork() to
   sched_fork() so that they line up with sched_post_fork() and the
   scx_*_fork() hooks. No functional change.

2. Move the class selection from sched_pre_fork() to sched_fork() so that
   it's picked once there with __setscheduler_class(), along with whatever
   else can be moved. AFAICS, nothing in between looks at p->sched_class.
   What has to stay in sched_pre_fork() is the resetting of the sched
   fields copied from the parent, TASK_NEW, the prio and reset-on-fork
   handling and the -EAGAIN for deadline.

3. Establish the locking order.

   - Fork: Move scx_pre_fork() to sched_fork() so that scx_fork_rwsem is
     read-locked after cgroup_can_fork() and thus nests inside cgroup_mutex
     for CLONE_INTO_CGROUP. As the class selection is already there after
     the previous patch, it stays under the rwsem.

   - copy_process(): Add bad_fork_cancel_sched right above
     bad_fork_cancel_cgroup and drop bad_fork_sched_cancel_fork. When
     sched_fork() fails, can copy_process() jump to the new label instead
     of the function calling scx_cancel_fork() itself? The current code
     already cancels through the error label in that case and it'd keep a
     single cancel site.

   - Root and sub enable and disable: Take scx_cgroup_lock() before
     scx_fork_rwsem as in this patch.

4. In scx_root_enable_workfn(), take cpus_read_lock() between
   scx_cgroup_lock() and scx_fork_rwsem, leave the
   __scx_tid_to_task_enabled flip where it is and switch it to
   static_branch_enable_cpuslocked().

Thanks.

--
tejun
