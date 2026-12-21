Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849688;
	b=v+1iDL4d5KFxdomBGy5C/nxuhP/cEWxLwNHcY+tKZm8RNV4bL0J85ONhCKTgAVEYERib
	 ZvSC3JtLlkbOQCgo2VLS02HszFfy3xBck6MchLL1cp/du3g0feOUT3FAqO7g2lLmb90cX
	 r498OBGMnox8Ql9LjGxDriy6u6yErNk5P85YqQMcYdvxv/lPX2PkAXByJGVMs8Ns69Ha7
	 dj+0anLS85ALd7NNNmtzsTYYuajQWKOWBYIosAn40R634+JYKBrn3tGBX+E7f5TU9KdY8
	 l9cjaw/uYu5jZJ6AfBi7xjfwugLwsAc5YwtPf5I4xaXPHWE45Fe356+/q105b2c97dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849688;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mfpHa4J1K+ECv2hR4OatJ5G1rMvlT69kvawn6AqYIPI=;
	b=agoumbis3syo/mwOnabpVFDFNTiRlGUADBFR5Kv3zN3NEQbSX+pEtrSsoM5Tag9OzJuB
	 GnAnWPtKk6fLFhatSt7Yj6fvy7pmPdY8/lTMV0+rw0oX1Sxb19+I8bz9ioBEUkifogo5H
	 AKQyCHAmGFgXqlCuu8fuMx2BImaa0Legj4U7mCDFKWaPYg1VRCb5dnmr037sqhv4NJmhv
	 iELrdcyAWwd/AjVWJwMuIV3a9H8rmhXWR5bLWMYeaQTFRIdBAgRp/dDxXOU9X8mxSyyIG
	 XQlfE/0f4YVYZ4ZBMq9ArUQRjFjsJcRSlT14oKN43KAJw9cNpEfOQjnGiIQttFBkA7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F52YVO0m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8CB606A31A;
	Mon, 21 Dec 2026 10:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F52YVO0m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6371F000D9;
	Mon, 21 Dec 2026 10:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849688;
	bh=mfpHa4J1K+ECv2hR4OatJ5G1rMvlT69kvawn6AqYIPI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F52YVO0m9dU99nwA/nlzk4IuzfB+pZ5XRikbJUPmwl2jdsa0AoL6uP4JYuUFzs5eP
	 rOb1Bjim7TSU4XEv2mSCbPDbt3M4QuShHIf1xoDWyC9JuDr58b/WOI1yRsVzhrYul5
	 XzPMqnD80jKgAp5Lv0PfmYTVy6nabO6zw2JNRAiVNs92ZacfagFlrwv4Qx76ySDhLU
	 8I4SWIJA2/8p9XVgprLOWPk2JkhWQnbbszb3ZnTcrO90IP5Wq5ueb4Hb6/v7qsEuwH
	 muUM+FcWcIoVY8b8qGavUkbs4VE1G3++NPC1za0J7XTvMG6w2i7WbWy0760fPDY4e8
	 rXJL6uoln8fPA==
Message-ID: <sashiko-outbox-281496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] sched_ext: Enable __scx_tid_to_task_enabled outside
 scx_fork_rwsem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavee Zheng" <pavee.zheng@gmail.com>, "Tejun Heo" <tj@kernel.org>, "David
 Vernet" <void@manifault.com>, "Andrea Righi" <arighi@nvidia.com>, "Changwoo
 Min" <changwoo@igalia.com>, "Ingo Molnar" <mingo@redhat.com>, "Peter
 Zijlstra" <peterz@infradead.org>
Cc: "Juri Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Cheng-Yang
 Chou" <yphbchou0911@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Kees Cook" <kees@kernel.org>, sched-ext@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org
In-Reply-To: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-1-69cfb2ec7e8f@gmail.com>
References: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
 <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-1-69cfb2ec7e8f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 10:41:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched_ext: UAF in scx_tid_hash from unguarded
  static_branch_enable()
--

commit 4c79bf3e402158958b35b5b2163cb25463b26294
Author: Pavee Zheng <pavee.zheng@gmail.com>

sched_ext: Enable __scx_tid_to_task_enabled outside scx_fork_rwsem

This commit moves static_branch_enable(&__scx_tid_to_task_enabled) before
percpu_down_write(&scx_fork_rwsem) in scx_root_enable_workfn() to avoid a
deadlock with CPU hotplug, and teaches scx_tid_hash_insert() to tolerate
-EEXIST during the initial task walk.

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index 6e1ce86813525..49a4ef6ab6b22 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c

[ ... ]

> @@ -8951,6 +8951,16 @@ static void scx_root_enable_workfn(struct kthread_=
work *work)
>  	if (sch->ops.cpu_acquire || sch->ops.cpu_release)
>  		sch->ops.flags |=3D SCX_OPS_HAS_CPU_PREEMPT;
> =20
> +	/*
> +	 * Enable the tid hash static key before taking scx_fork_rwsem so
> +	 * static_branch_enable() -> cpus_read_lock() cannot deadlock against
> +	 * CPU hotplug creating kthreads via kthreadd -> scx_pre_fork().
> +	 * Concurrent scx_post_fork() inserts before scx_fork_rwsem are handled
> +	 * by tolerating -EEXIST in the enable task walk below.
> +	 */
> +	if (ops->flags & SCX_OPS_TID_TO_TASK)
> +		static_branch_enable(&__scx_tid_to_task_enabled);
> +

[Severity: Medium]
Can this leave a freed task_struct linked in scx_tid_hash?

static_branch_enable() does not switch all call sites atomically across CPU=
s;
jump-label sites are patched sequentially before synchronization completes.
Because scx_post_fork() precedes sched_ext_dead() in ext.c, a newly forked
task can be inserted into scx_tid_hash before sched_ext_dead() is patched:

CPU0                   CPU1                   CPU2
scx_root_enable_workfn()
  static_branch_enable()
    [patch scx_post_fork]
                       scx_post_fork(p)
                         scx_tid_hash_insert()
                                              finish_task_switch()
                                                sched_ext_dead(p)
                                                  [unpatched: skips remove]
                                                put_task_struct_rcu_user(p)
                                                  ... -> free_task(p)
                                                  <-- use-after-free
    [patch sched_ext_dead]

scx_tid_hash holds no task reference and relies on sched_ext_dead() to unli=
nk
p->scx.tid_hash_node before p is freed.  Leaving a freed task_struct in the
table leads to slab use-after-free in scx_bpf_tid_to_task() and in later
rhashtable rehash or unlink operations.

Gating the scx_post_fork() insertion on scx_init_task_enabled (set under
scx_fork_rwsem after static_branch_enable() returns, similar to how
task_should_scx() gates on scx_task_switch_enabled) would close this window
and avoid needing allow_exist in scx_tid_hash_insert().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-patch-fix-=
kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com?part=3D1
