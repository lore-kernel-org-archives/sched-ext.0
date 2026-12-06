Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574226;
	b=hG5YShlc45K5Mf7DirZumDCpxc+h88R4qalkFnZnhI7oHmaHHjGI/tCS6vX5qIhRVHFy
	 wds0oKx5oSwsufkeDL5CPPBkaYLSYdHuz/l/jYYdGDQTOlst2QhT4w65DK0RxN2nqMeiG
	 r4wF9Rl7qiBeX0ANAJEpeYccUiYb5ra3/jhXaEqJj3+uulOVpwQjCILcDe00XXXTYl66H
	 nxVuyLFQaBg1xfKDUHTRy7q2bdanFccme1Ey0qVcY2fEmmR0hUdXVwJAk1//JW1Hv0I7P
	 6X8Yq4DBxD3ZpbFb7taFxS3G3kpOLvqbvL3TCTvxiNSo75YvrtNNhF37ZFjSqvAQYxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574226;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Fs5YHwjyd6Y8EGuh/C6BPD6+ory9d62Sbl0Ba4y9iL4=;
	b=rwJgoCg71sqmiXTaTwtquCb9JEjpGcwIcM8h9glNhX4sAeb9m4EZaLzirVprw2wHneIQ
	 aKkYPfslUwdtfXMJHnu9I9Z5Dc2vvfVJr2oEs6VdX3dgAvE900s2R42AL/9ubOtuv9Tfp
	 klLaMO7bNIQKNTsOqGHmTHhCJWZlp0MSMuCEKPJyEsan5fs3Gci3+Hq6CEbzq+PnO1P0i
	 /ofyOnKhydC+2Qd8P+WIseHjh8hCU5Y+cZrv3FSNg/EBMFKdZ/SZRLsGSK0lhrxwpUQ/D
	 qm2V4h4TLOP4wWmETw7/e1H8jS3FKr24OKoGJgH9NSr7xyjhvRvFdoC0WWkhaa/qtmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN5yJICK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8C8606A31F;
	Sun,  6 Dec 2026 16:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN5yJICK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CDD51F0093B;
	Sun,  6 Dec 2026 16:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796574226;
	bh=Fs5YHwjyd6Y8EGuh/C6BPD6+ory9d62Sbl0Ba4y9iL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lN5yJICKxUAkRAK+SFrfu9HKI7J728K190OD9IbiuitEavE3GZ2onqVZqQTZU2E7i
	 c023j783kqbJDlrdbYaUnePNla9HPlh64NSWLUOt/kE7Bo8tGfeDie4hAH1FlcJ+Ml
	 svkw9YpykOsE9H9Atv7xfdi0lXKXaC4mk2qT4+VjV0E8f9y62IU5zAkFTDCH/Fby0L
	 VQygroTrXNHoo+LM3CmKrsOGzgSY5m33e4wxBE4c2p+oXaLXpr114DIRfdIYicSb6O
	 z3Pa83gXSvkcl3jv3NfnCZYVau4EeW5RnqUbE9HEYsp7ZtBRCoS96NXCIcbt/CmH3R
	 T9KHyKFBNpr0A==
Message-ID: <sashiko-outbox-252531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] introduce signal_struct->group_leader
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleg Nesterov" <oleg@redhat.com>, "Chris Mason" <mason@kernel.org>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, "Felix
 Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <axWGOnzsTXMjcyRj@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axWGOnzsTXMjcyRj@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:23:43 +0000
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] fork: use-after-free of signal_struct in
  css_task_iter_advance()
- [Medium] fork: __put_task_struct() tears down creds and LSM blob on
  live group_leader
- [Low] sched: missing __rcu annotation and lockdep check for
  signal->group_leader
--

commit 727c8222d6d617a9bd77b3792d903c2fbaf25924
Author: Oleg Nesterov <oleg@redhat.com>

introduce signal_struct->group_leader

This commit adds a group_leader pointer to struct signal_struct along with a
task_group_leader() helper so callers can access the thread group leader
under RCU even after it has exited.  It defers free_task() on
signal_struct->group_leader until put_signal_struct() drops the last
signal_struct reference and moves cgroup_task_free() into free_task().

> diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
> index 0adb51ab15428..ce697ce8612e0 100644
> --- a/include/linux/sched/signal.h
> +++ b/include/linux/sched/signal.h
> @@ -99,6 +99,9 @@ struct signal_struct {
>  	int			quick_threads;
>  	struct list_head	thread_head;
> =20
> +	// rcu-safe but ->usage can be 0
> +	struct task_struct      *group_leader;
> +
>  	wait_queue_head_t	wait_chldexit;	/* for wait4() */
> =20
>  	/* current thread group signal load-balancing target: */
> @@ -256,6 +259,12 @@ struct signal_struct {
>  						 */
>  } __randomize_layout;
> =20
> +static inline struct task_struct *task_group_leader(const struct task_st=
ruct *p)
> +{
> +	// assert same_thread_group() || rcu || tasklist
> +	return rcu_dereference_raw(p->signal->group_leader);
> +}
> +
>  /*
>   * Bits in flags field of signal_struct.
>   */

[Severity: Low]
Should signal_struct->group_leader be annotated with __rcu?

de_thread(), copy_signal(), and __put_task_struct() access it via
rcu_assign_pointer(), RCU_INIT_POINTER(), and rcu_access_pointer(), which a=
ll
invoke rcu_check_sparse() and will trigger sparse address-space warnings
without __rcu.  Adding __rcu will also require RCU_INITIALIZER(&init_task) =
in
init_signals and rcu_access_pointer() or rcu_dereference_protected() instead
of bare READ_ONCE() in put_signal_struct().

Using rcu_dereference_raw() in task_group_leader() also bypasses sparse and
CONFIG_PROVE_RCU checks for the documented locking rule.  Moving
task_group_leader() after same_thread_group() with matching const parameters
would allow using rcu_dereference_check(p->signal->group_leader,
same_thread_group(p, current) || lockdep_tasklist_lock_is_held()).

[ ... ]

> diff --git a/kernel/fork.c b/kernel/fork.c
> index e9e52fa81c9d1..29a4f5f266e32 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -532,6 +532,10 @@ void put_task_stack(struct task_struct *tsk)
> =20
>  void free_task(struct task_struct *tsk)
>  {
> +	// false if called by bad_fork_free:
> +	if (tsk->exit_state)
> +		cgroup_task_free(tsk);
> +
>  #ifdef CONFIG_SECCOMP
>  	WARN_ON_ONCE(tsk->seccomp.filter);
>  #endif
> @@ -759,26 +763,33 @@ static inline void free_signal_struct(struct signal=
_struct *sig)
> =20
>  static inline void put_signal_struct(struct signal_struct *sig)
>  {
> -	if (refcount_dec_and_test(&sig->sigcnt))
> +	if (refcount_dec_and_test(&sig->sigcnt)) {
> +		// can't do this in free_signal_struct()
> +		free_task(READ_ONCE(sig->group_leader));
>  		free_signal_struct(sig);
> +	}
>  }
> =20
>  void __put_task_struct(struct task_struct *tsk)
>  {
> +	bool free;
> +
>  	WARN_ON(!tsk->exit_state);
>  	WARN_ON(refcount_read(&tsk->usage));
>  	WARN_ON(tsk =3D=3D current);
> =20
>  	unwind_task_free(tsk);
>  	io_uring_free(tsk);
> -	cgroup_task_free(tsk);
>  	task_numa_free(tsk, true);
>  	security_task_free(tsk);
>  	exit_creds(tsk);
>  	delayacct_tsk_free(tsk);
> -	put_signal_struct(tsk->signal);
>  	sched_core_free(tsk);

[Severity: Medium]
Can __put_task_struct() tear down credentials and the LSM security blob whi=
le
signal_struct->group_leader is still reachable via task_group_leader()?

When the group leader's usage drops to zero while a sub-thread still keeps
signal_struct alive (sig->sigcnt > 1), free_task() is deferred, but
__put_task_struct() still runs exit_creds(), security_task_free(),
unwind_task_free(), and sched_core_free() on the leader.

exit_creds() clears real_cred and cred to NULL with plain stores, so standa=
rd
RCU helpers like get_task_cred() hit BUG_ON(!cred) and task_uid() or
task_cred_xxx() NULL-dereference.  security_task_free() also frees
task->security without an RCU grace period, and unwind_task_free() and
sched_core_free() leave dangling pointers in unwind_info.cache and
core_cookie.

Deferring the full __put_task_struct() teardown for
signal_struct->group_leader until put_signal_struct() drops sig->sigcnt to
zero would keep the leader intact for the entire lifetime of signal_struct.

> -	free_task(tsk);
> +	// Explain why this check can't be false positive/negative
> +	free =3D rcu_access_pointer(tsk->signal->group_leader) !=3D tsk;
> +	put_signal_struct(tsk->signal);
> +	if (free)
> +		free_task(tsk);
>  }

[Severity: High]
Can put_signal_struct() free signal_struct before cgroup_task_free() unlinks
a demoted group leader from cset->dying_tasks?

When a group leader L exits while sub-thread T is still alive,
do_cgroup_task_dead() adds L to cset->dying_tasks.  If T then calls execve(=
),
de_thread() updates sig->group_leader to T and calls release_task(L) without
unlinking L from cset->dying_tasks.

If L remains pinned until after T exits and runs __put_task_struct(T), then
__put_task_struct(L) sees free =3D=3D true and calls put_signal_struct(sig)
before free_task(L):

CPU0 (releasing former leader L)   CPU1 (reading cgroup.procs)
__put_task_struct(L)
  free =3D (sig->group_leader !=3D L)
  put_signal_struct(sig)
    free_task(T)
    free_signal_struct(sig)
      kmem_cache_free(..., sig)
                                   css_task_iter_advance()
                                     /* visits L on cset->dying_tasks */
                                     atomic_read(&L->signal->live)
                                       <-- use-after-free
  if (free)
    free_task(L)
      cgroup_task_free(L)
        list_del_init(&L->cg_list)

Because css_task_iter_advance() checks atomic_read(&task->signal->live) on
dying_tasks entries before checking thread_group_leader(), a concurrent
cgroup.procs read triggers a slab use-after-free on signal_cachep.  Saving
sig =3D tsk->signal and running cgroup_task_free(tsk) (or free_task(tsk) wh=
en
free is true) before put_signal_struct(sig) would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/axWGOnzsTXMjcyRj@re=
dhat.com?part=3D1
