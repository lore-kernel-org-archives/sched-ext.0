Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490653;
	b=l1L+2nODTx/UYVw97cijOLp9kTXokqAfV26dHvJ/YOGsGEzPh8TXFlrK6+YQxv2N2W/v
	 X0PeXA942j45CMDCPxZ4B3OL3h/EWGNbf6CWJhry8afrIwtgciOQd9oqD8iqgBjI/fJvw
	 P+yoOkFF7KcdMLnuPi+Nlk/MfUqX0DMyTXnxvm74TKMPj3PB3bZL+lIO6coJuizdOkRVt
	 JSB0aN+xGQZmErYEYbFjk0UKRBt5gKVyqXPOCQxR1Wl6mK79bq07Mj8WYags7gBthRghn
	 qyWyd9Yj6sZThmCwF8/DdNlFGR6az5gbJEfCKSq7CTrTav28ZNslcpTaqXp1C3TqLdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490653;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-Id:In-Reply-To:
	 X-Lms-Return-Path:References:Content-Transfer-Encoding:Date:To:Cc:
	 Subject:From:Mime-Version:Content-Type;
	bh=YQ1zSXI9XV1cewEKcjbF0Pichy+zvwWTQyLoi+JvXQo=;
	b=xcQuRQtdAWp7er8moF9lwiAcTToO69exGSzbKlYUcfNHrebLelcpoxXndFBJBthCO37f
	 JpGuRO4VVcZVeI8lgWbpKczhkeBt/D/cBbttGzYT8pjYza7g2QqP5cMbCfZ1buu+DJEeD
	 0A1d34liVGFBVel5gRCiLAZRcH5wjxJRv81SwPa6nT+vWrZrHY4hSQJhTZcyFuxIfbqUJ
	 8nCnWOP6MZy4Rk6UhTnnGNvQFNRo3y3O2Ua8AHLLXZLL6aPRKHw6xvqFvMyRfqlwgEBoY
	 Q/xz8UhHEKOFTgnCeKY9wWqepWyT7+WbQRH1gPWMOPBXocjpZ54S5+jp7ucFkP3igjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.74
Received: from out28-74.mail.aliyun.com (out28-74.mail.aliyun.com [115.124.28.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F12606A31D;
	Thu, 17 Dec 2026 06:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07456073|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00698591-0.000364288-0.99265;FP=986552279848543730|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=yanghaoming@kaihong.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kPuunaR_1797490640;
Received: from localhost(mailfrom:yanghaoming@kaihong.com fp:SMTPD_---.kPuunaR_1797490640 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 14:57:21 +0800
Message-Id: <cd731767b90e2168e57f6f8ae0389d8c9942982b.e8fd5347.5935.4a29.beb0.1996f2557aed@feishu.cn>
In-Reply-To: <sashiko-outbox-272263@kernel.org>
X-Lms-Return-Path: <lba+16b2387ce+cd5887+kernel.org+yanghaoming@kaihong.com>
References: <20261216054940.3383549-1-yanghaoming@kaihong.com>
	<sashiko-outbox-272263@kernel.org>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 14:57:17 +0800
To: <sashiko-reviews@lists.linux.dev>
Cc: "sched-ext" <sched-ext@lists.linux.dev>, "tj" <tj@kernel.org>, 
	"void" <void@manifault.com>, "arighi" <arighi@nvidia.com>, 
	"changwoo" <changwoo@igalia.com>
Subject: Re: [PATCH] sched_ext: Suppress kick irq_work when !scx_rq_online()
From: =?utf-8?q?=E6=9D=A8=E6=98=8A=E6=98=8E?= <yanghaoming@kaihong.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8

On Wed, Dec 16, 2026 at 06:11:11 +0000, Sashiko wrote:
> [Severity: Low]
> This fixes a regression where free_kick_syncs() busy-waits in
> irq_work_sync() on an offline CPU. =C2=A0Should this include:
>=C2=A0
> =C2=A0 Fixes: 8b75c71f23e5 ("sched_ext: Make the kick machinery per-sched=
")

Agreed. v2 adds the Fixes tag targeting the commit that introduced the
per-sched kick machinery and free_kick_syncs().
=C2=A0
> [Severity: Low]
> Is the scx_do_enqueue() reference here and in the commit message meant to
> be scx_do_enqueue_task()? =C2=A0scx_do_enqueue() does not exist in the tr=
ee,
> and scx_do_enqueue_task() checks scx_rq_online() on the destination rq
> rather than this_rq.
>=C2=A0
> The commit message also attributes the hang to ops.cpu_offline() queueing
> kick_cpus_irq_work after !scx_rq_online(), but sched_cpu_deactivate() run=
s
> before take_cpu_down() -> smpcfd_dying_cpu() -> irq_work_run(), which
> flushes IRQ_WORK_INIT_HARD work queued during ops.cpu_offline(). =C2=A0Th=
e
> sched_ext callback that can still run after smpcfd_dying_cpu() is
> ops.update_idle() when stop_machine_park() switches to idle (or a BPF
> tracing program).
>=C2=A0
> Finally, the commit message states this is unrelated to d35a535d3e3e
> ("sched_ext: Fix CPU hotplug hang when a dying CPU's tasks sit in the BPF
> scheduler"), whereas that commit deliberately kept ops.dispatch() running
> while !cpu_active() && (rq->scx.flags & SCX_RQ_ONLINE), which is the
> window where this check now drops kicks.

You are right. v2 removes the scx_do_enqueue() comparison and fixes the
timeline in both the code comment and changelog. The changelog now describe=
s
the known post-flush paths identified in the review: ops.update_idle()
during stop_machine parking and BPF tracing code calling
scx_bpf_kick_cpu().

The changelog also no longer attributes the orphaned irq_work to
ops.cpu_offline(). That callback still precedes the final local
irq_work_run(), which consumes work queued there. The orphan in question is
caused by queuing new work after that final run has returned.

The changelog now also explains that !cpu_active() must not be used as the
gate because d35a535d3e3e deliberately keeps dispatch running while a dying
CPU drains tasks.

> [Severity: High]
> Does gating on !scx_rq_online(this_rq) drop legitimate kicks while the
> calling CPU is still online and handling irq_work?
>=C2=A0
> In scx_kick_cpu(), this_rq is only the local CPU bouncing the kick via
> kick_cpus_irq_work, not the kick target. =C2=A0scx_rq_online() requires b=
oth
> SCX_RQ_ONLINE and cpu_active(), which goes false at the start of
> sched_cpu_deactivate() before synchronize_rcu() and scx_rq_deactivate().
>=C2=A0
> During that window, scx_dispatch_sched() intentionally keeps running on
> the deactivating CPU, so both its dispatch loop breakout self-kick and
> ops.dispatch() kicks to active CPUs (such as central_dispatch() kicking
> central_cpu) are silently dropped, risking a synchronize_rcu() hotplug
> hang or watchdog stall.
>=C2=A0
> It also drops kicks from __balance_push_cpu_stop() when migrating tasks
> onto active remote CPUs via ops.enqueue(), leaving tasks stranded on
> shared DSQs, and unconditionally discards all kicks from ops.cpu_online()
> and ops.cpu_offline() because handle_hotplug() invokes both while
> SCX_RQ_ONLINE is clear.
>=C2=A0
> take_cpu_down() clears cpu_online(cpu) in __cpu_disable() before
> smpcfd_dying_cpu() runs irq_work_run(), so gating on
> !cpu_online(cpu_of(this_rq)) instead would prevent orphan HARD irq_work
> without suppressing kicks on online CPUs.

Yes, the v1 gate could drop those legitimate kicks. v2 therefore changes
the gate from !scx_rq_online(this_rq) to !cpu_online(cpu_of(this_rq)):

=C2=A0=C2=A0=C2=A0 if (scx_bypassing(sch, cpu_of(this_rq)) ||
=C2=A0=C2=A0 =C2=A0 =C2=A0=C2=A0 unlikely(!cpu_online(cpu_of(this_rq))))
=C2=A0=C2=A0 =C2=A0 =C2=A0=C2=A0 goto out;

SCX_RQ_ONLINE tracks sched_ext's online state for the rq, while
scx_rq_online() additionally requires cpu_active(). Neither state describes
the lifetime of local irq_work.

In particular, scx_rq_online() goes false when cpu_active clears early in
sched_cpu_deactivate(). That overlaps the window where scx_dispatch_sched()
intentionally keeps running under d35a535d3e3e. SCX_RQ_ONLINE itself is
cleared later during rq deactivation, but it still does not describe whethe=
r
a locally queued irq_work will be consumed.

cpu_online is the appropriate conservative boundary for work queued locally
by scx_kick_cpu(). __cpu_disable() clears it before the final local
irq_work_run() in smpcfd_dying_cpu().

Kicks queued while cpu_online is still set can be consumed either by the
normal local irq_work path or, during teardown, by the final flush in
smpcfd_dying_cpu(). Once cpu_online is clear, the CPU has entered the final
shutdown phase. Its sched_ext rq has already been deactivated, and tasks no=
t
already on the local DSQ have been moved there. The final flush may still b=
e
ahead, but those tasks are handled by the regular balance_push path and no
longer need new sched_ext kicks. Refusing them from this point covers all
late post-flush paths without having to distinguish whether the final
irq_work_run() has already executed.

scx_kick_cpu() checks cpu_online and queues the work on the same CPU with
local IRQs disabled, so that CPU cannot execute __cpu_disable() concurrentl=
y
between the check and irq_work_queue().

> [Severity: Low]
> Can calling scx_rq_online(this_rq) here introduce a data race on
> this_rq->scx.flags?
>=C2=A0
> scx_kick_cpu() only disables local IRQs and does not hold this_rq->__lock=
,
> while scx_rq_online() reads rq->scx.flags without READ_ONCE(). =C2=A0Remo=
te
> CPUs holding this_rq->__lock concurrently modify other bits in
> this_rq->scx.flags via plain read-modify-writes (for example
> SCX_RQ_IN_WAKEUP in enqueue_task_scx()), which will trigger KCSAN.
>=C2=A0
> Switching this check to !cpu_online(cpu_of(this_rq)) also avoids reading
> this_rq->scx.flags altogether.

Agreed. Switching the gate to cpu_online removes this unlocked read of
rq->scx.flags entirely, so no READ_ONCE() is needed.

The v2 patch was also retested under QEMU/KVM with eight vCPUs and KASAN.
The unpatched kernel reproduced the hang in free_kick_syncs(); the patched
kernel completed the 900-second scx_chaos reproducer with CHAOS_RESULT=3DPA=
SS
and SCX_CHAOS_RC=3D0. The relevant hotplug, kick, reload and cyclic kick
selftests passed.

Thanks,
yanghaoming
