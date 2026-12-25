Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206979;
	b=Y/v9OWvO5VPa92iLg6w7Um6QoXepdH6iXAHXiP5/VJ9b1zpV57GieKFvYAsXWZ4yb27V
	 zHmAB1fYC9i5n5xz12N9ShJwq1XTTvublt/oYOhzhQUVrmHYs7RIpVEktEuIHVNTAncNW
	 9TxWEhdg+2vwC8j0ReRvA4iC91OqYhOt2aM6E/vlqgW28VNi4uqTFsDvS77dCwnZsLhrA
	 rW+DxIUvlNnwJ9Nj5/gZLf+jdAW4Mnq7kIfXcxfk7SEmC6+XP4hsmcVCo+7n7KUTwRdq8
	 LAkWjwA/b6TpuCUZiU2rJyeQ48mhtpwvUgt6OjOgjzooSI96JUXpX203MNI+S+k0V8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1aPFzqBFqb18+b3X+BPLtia+zt4Zt4JpwLWH6y1I1PM=;
	b=z/8DD1W5wkpytshd4aeIvvC9c/kjksELWtG1UCxIigptiqdxQoENa1WL28uNmLJoy+xK
	 9w8L/z7NCatv/PbNofkoQkUuri+bQWzE+hBAQNw0ASBcXpv6G5zYCEfyvtgVysSkfTKbw
	 GN1nLhEGeyp9fBHIQKBBVZYwJKLW1VyeEC6y3t7fZEVJnaU1/exEqSC1j9mzqjK9n06X3
	 wP3L4ZepLEQOfGhxzGHreSlnXIWZ44++HDmSkF1SXtv/dxoJqsltVt7ECr7gjqARdeFU/
	 VHqkiBCLfBGrQHoi5mOgV5baDBAuu2TUNkbLHlveZAmsHpIaglocEqUWsIucthZxGBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNgi+mC2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA134606A31A;
	Fri, 25 Dec 2026 13:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNgi+mC2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29B401F000DA;
	Fri, 25 Dec 2026 13:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798206979;
	bh=1aPFzqBFqb18+b3X+BPLtia+zt4Zt4JpwLWH6y1I1PM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nNgi+mC23FWKO38Zp3VzTOH1+DDIakmrMAhqPJkGOKM1FtQq90h/peeD5l1XPd/SN
	 nFtIWE3dSGIgrX67/qmH5t4N0UPa7cl/K65udCwBsuyRx/mgKvwrZOo6k2FnobBLTx
	 iUgKRTRfm4f4b3wII4flupgywBbfzYGMt+Jh39UYM4u4uI4+QgVcN0sGkfl8hAECMy
	 DUMItrXd78srq2Xww3qoIy3HbXrcik8FzjZJeVjKoNTDk5vxXaosgbU66U/ZJp8WK3
	 7XYuCk+GLZXoRJKrXehf/AUiYrpM0/V+wNQyMLCYxcb4HUduezrFxKEF8nzMLWWpQr
	 s5SoHsb0NTdPA==
Message-ID: <sashiko-outbox-288290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] sched_ext: Mark tasks cancelled when root enable fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nhat-Trieu Huynh-Pham" <vikingtc4@gmail.com>
Cc: sched-ext@lists.linux.dev, bpf@vger.kernel.org
In-Reply-To: <20261225134540.330298-1-vikingtc4@gmail.com>
References: <20261225134540.330298-1-vikingtc4@gmail.com>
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
Date: Fri, 25 Dec 2026 13:56:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched_ext: late publish and reset of enable_committed breaks
  root cancelled
- [Medium] sched_ext: late enable_committed publish in
  scx_sub_enable_workfn()
--

commit cb9c068b1f1c325c08c1bf407e3f6ff94348fb6b
Author: Nhat-Trieu Huynh-Pham <vikingtc4@gmail.com>

sched_ext: Mark tasks cancelled when root enable fails

This commit adds an enable_committed flag to struct scx_sched so that
__scx_disable_and_exit_task() passes args.cancelled =3D true to
ops.exit_task() for SCX_TASK_READY tasks when root enable fails.

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index 81018f6fa45c0..8a3ad513b7b5b 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c

[ ... ]

> @@ -9083,7 +9085,10 @@ static void scx_root_enable_workfn(struct kthread_=
work *work)
> =20
>  	scx_bypass(sch, false);
> =20
> +	WRITE_ONCE(sch->enable_committed, true);
> +
>  	if (!scx_tryset_enable_state(SCX_ENABLED, SCX_ENABLING)) {
> +		WRITE_ONCE(sch->enable_committed, false);
>  		WARN_ON_ONCE(atomic_read(&sch->exit_kind) =3D=3D SCX_EXIT_NONE);
>  		ret =3D -EBUSY;
>  		goto err_disable;

[Severity: Medium]
Can publishing sch->enable_committed here and clearing it when
scx_tryset_enable_state() fails report args.cancelled =3D true for tasks
that already ran ops.enable() and ops.disable()?

By this point, the second loop has already switched eligible tasks onto
ext_sched_class and scx_bypass(sch, false) has let them run.  If
scx_bpf_error() or unregister sets SCX_DISABLING before
scx_tryset_enable_state(), this path resets sch->enable_committed to false.

When scx_root_disable() then tears down live tasks, switching them off
ext_sched_class calls switched_from_scx() -> scx_disable_task(), which
runs ops.disable() and moves them back to SCX_TASK_READY.

__scx_disable_and_exit_task() then sees !sch->enable_committed and calls
ops.exit_task() with args.cancelled =3D true, even though those tasks
already ran on sched_ext.  Between the speculative store to true and the
reset to false, a concurrent sched_ext_dead() can also see cancelled =3D fa=
lse.

Leaving sch->enable_committed false across the second loop and
scx_bypass(sch, false) also opens a window during normal enable where
SCX_TASK_READY tasks exiting via sched_ext_dead() (such as partial-mode
tasks or tasks switched off ext_sched_class) falsely get cancelled =3D true.

Setting sch->enable_committed =3D true right after the first task-init loop
succeeds, before dropping scx_fork_rwsem and setting
scx_task_switch_enabled, and never clearing it avoids these issues.

[ ... ]

> diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
> index 7c069a2897660..432b945ac8798 100644
> --- a/kernel/sched/ext/sub.c
> +++ b/kernel/sched/ext/sub.c
> @@ -2521,6 +2521,8 @@ void scx_sub_enable_workfn(struct kthread_work *wor=
k)
>  	ecaps_enable(sch);
>  	ecaps_report(sch);
> =20
> +	WRITE_ONCE(sch->enable_committed, true);
> +
>  	scx_bypass(sch, false);
> =20
>  	pr_info("sched_ext: BPF sub-scheduler \"%s\" enabled\n", sch->ops.name);

[Severity: Medium]
Does placing WRITE_ONCE(sch->enable_committed, true) after ecaps_report()
introduce a regression where committed sub-scheduler tasks receive
args.cancelled =3D true?

Once the first loop in scx_sub_enable_workfn() finishes, enable cannot
abort.  The second loop assigns tasks to sch, and scx_cgroup_unlock() and
percpu_up_write(&scx_fork_rwsem) unblock concurrent exits and cgroup
migrations before ecaps_report() sleeps in rcuwait_wait_event():

CPU0                                CPU1
scx_sub_enable_workfn()
  scx_set_task_sched(p, sch)
  scx_cgroup_unlock()
  ecaps_report(sch)
    rcuwait_wait_event(...)
                                    scx_cgroup_task_migrated()
                                      scx_rehome_task()
                                        __scx_disable_and_exit_task()
                                          !sch->enable_committed
                                            <-- args.cancelled =3D true
  sch->enable_committed =3D true

Any SCX_TASK_READY task owned by sch (such as a non-ext task in partial
mode or a task that switched off ext_sched_class) that exits or migrates
out of sch->cgrp before ecaps_report() returns sees !sch->enable_committed
and falsely gets args.cancelled =3D true in ops.exit_task().

Setting sch->enable_committed =3D true right after the first loop completes,
before the second loop starts while scx_cgroup_lock() and scx_fork_rwsem
are still held, closes this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225134540.3302=
98-1-vikingtc4@gmail.com?part=3D1
