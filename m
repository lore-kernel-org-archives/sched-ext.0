Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206405;
	b=mAoo3kgwcSMx0lt6zhr1O1+1FUfBpdiinJZT9YG7h0rwZ0Lnr/9ebuQrEocavxEDXsZO
	 7FKQEMZrYR3ytpxM81XZWw9E7Gg3kA9Izru5bjEU93aOYNBMafmYGo1sc/q+d7DlyPOYu
	 Vfb3aGYg1ZNX8dZpOu7enya//N8gDHThJEDVHb4+B2xTsv3anxToxweKuLzr0gUzTBkpm
	 GCDqraIPT88I6OlxLcTVkx5wZ58JV6ZeFnzbjAeo2aXOnVjrmw1IqKd9JBC1XiVH6Laml
	 HfTWTBrhBBm7UFnqfOG+vg6Byqq9p44uL+wcT+q6CkZy8DVAnStggs6mOQTQ4/cSPAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dNx67AAOObW3d5q9ZMH0pwBnVMTThkoR60oQWIgX42o=;
	b=MPEn62XlGmG8Lu1PpytUNWRomnn6VP2lXEPSjWcrdDHNLdeTB/hCwJrBw/GlY5cuyC92
	 2vI0R85HOU0TqtSEJOVBam597xL1l+LUEl1auupGBvEiwGkW4yqP+jxrmgBvJZ9H7WNMo
	 MA0lLiFRjdTGM01vhOD33kp+e/+FNAtf/kQ6PWNaAf5l9PS0x7UqVsME/O7Cv0xtGgcVF
	 s9JejmsFTFDpJSkT/27p0KVRT+SO1ITEiDbdljv6NEpiaSpOQGuKJfVUNoUa48IQMo7LW
	 62kh5pkSQFZuD5LtgfBrtIlXwUYOFEO/aPXFZ/FtsT3GxA2szd8a3oLwEP+E8UrCd0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pknq+DLY;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7BB606A31A
	for <sched-ext@lists.linux.dev>; Fri, 25 Dec 2026 13:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pknq+DLY
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso24908835ad.1
        for <sched-ext@lists.linux.dev>; Fri, 25 Dec 2026 05:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798206405; x=1798811205; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dNx67AAOObW3d5q9ZMH0pwBnVMTThkoR60oQWIgX42o=;
        b=pknq+DLYiOV3E0wDd9sWq3iJlJxmlvDrrP/FLnFz0NGHmlJo/oxHfZQh2nh12CSq6m
         YKsjE/rM5h2I9FVW1hriLSx3Nny0vUkO7gAGyf8us0pnOPG74u3tF3Pur1OCqmOZUQxv
         GokOs40JPxHvJvQ+ZDLKR57FduK89Ta2iIliKaNCndJ4aLFyO/vrybRY2UgZRDP0gH86
         ebpq6y55yDXqMomVDg2xQCBcuBM7Jw90dv2wZLaec8/xXlh0UxCVDqZfKOVCxUxE0mXb
         KmFzRTsFrvGcGJL8bah0G4svC6HeotdT0RlKt7aXHltWxeJ9E5C4MZOjtciUsAXFjSk7
         4jwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798206405; x=1798811205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNx67AAOObW3d5q9ZMH0pwBnVMTThkoR60oQWIgX42o=;
        b=GFOd4Y+81VyH01SeEwXhabw1dGB26o0uQ0YeiEWGUBrYc9WdAUoWzoHInJLcoGgM0t
         vY8xsc8mjda4EM/3PN+4+7HYpKmMYXzZrK47BwhdE662e9PnSdXpkKQeYakNwl4HxjS8
         CCGt/U0HdT88K5j//79DiqklOzNmYMhgKVIljILR+174HGHco8T6HYeLUQ00UWpDVBdx
         ahUtgWYE7ohUTeCsRUwj7A6Ylu6So2TFF+oFNJmsJQX2LsykyqiInZfTWE0tKiE4dZPh
         NbSGYe+lDDNZXdFyylSeeBHcfmmlCrfCtTX6pIAUjAbdtoaqFnsEtECCGQkhwgD5RPsW
         4jLw==
X-Gm-Message-State: AB4q+uH/nGf5Y+JRA6rRb0aGbbP0KssYy75aHzFaZHfAW4gChvpEyuVN
	VO3AITgjA81QnqnXa0PhwuRpXg9ZwVPkLXKkyiCgxzpBxF2Go8RWhm1c
X-Gm-Gg: AZFdTZd6/QQh8FBMOBl/1DcAnLxNuOYXj8STKPfcwjVsIgZsUDsBE69pPiFBejRCcfW
	RdkqaJ+CfZgXJxmr1jDj01FaVoNog53Wc3Jlo9+1Bjg5Eus8fnv0IpKqvmFX3RPuAXdsBgqq9kA
	xi7uVXfSVhQZhdKZyKACngINS0tv4ST4qizilo4IcJUDjEh5z4WcPe7HszktXyTYbZ42qBkEqhK
	oGxk6O+MkZ4rbBuva87948llWgiiZq1syaA99usvOrNJKWJQtdmd2MtDHYX5rD3FIRB4exLiCcd
	9g6/oqkuhYhvgNj8O8HaxiAJNETx1kFX4278YSlBirpi35OiBrQl3MLTljSqv6t0WxDyHVdzthq
	J13hLSkFzA3y/wSuf4WxCC+/ezaNNyJIufSQVaoYqhgR2rq3Gfo/tW3TwPMvnsHFqQymqnBTn/1
	RRWMcesu7khY0KcUS78AVX/xvRyl/Gz+hNMWTyZUzXkWO+2onPZutgA3wyT8bBIvXZiuvaYRYBx
	N5KZT/WeF2Eo6EOJQNx6jHXctNUm4vMkC3Rw+9zoqmF4QcPmTa3uIaF3jFZ1Es2QYnpSUJMxPB5
	dkh0o7eaczD3VAdBuLDPPDq2vS3QXmzF/Z6eMRIDl37htzWv7FsiUqE6nBITYhKcTkyYgjgGQcl
	Q5FoVpuAXPoxm
X-Received: by 2002:a17:902:d54f:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f7722e886emr107300005ad.21.1798206404616;
        Fri, 25 Dec 2026 05:46:44 -0800 (PST)
Received: from MSI.localdomain ([14.245.68.170])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm131457045ad.37.2026.12.25.05.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:46:44 -0800 (PST)
From: Nhat-Trieu Huynh-Pham <vikingtc4@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH] sched_ext: Mark tasks cancelled when root enable fails
Date: Fri, 25 Dec 2026 20:45:39 +0700
Message-ID: <20261225134540.330298-1-vikingtc4@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When root enable aborts after some tasks have completed ops.init_task(),
those tasks remain in SCX_TASK_READY. __scx_disable_and_exit_task() then
calls ops.exit_task() with args.cancelled == false even though the
scheduler enable never committed and ops.enable() never ran for them.
The sub-scheduler abort path already reports cancelled == true through
scx_sub_init_cancel_task(), so the root path is inconsistent with the
documented meaning of cancelled and with the sub-scheduler behavior.

Fix by tracking whether enable has committed in scx_sched and setting
cancelled=true for READY tasks when it has not. The flag is published
before the enable state transitions to SCX_ENABLED (and cleared if the
transition fails) and before sub-scheduler bypass is lifted, avoiding a
window where READY tasks exiting concurrently could observe a committed
scheduler with the flag still clear. Tasks remaining READY on a normally
enabled scheduler, such as partial-mode or non-ext-class tasks, still get
cancelled=false on unload.

Steps to reproduce
==================

On virtme-ng with 4-vCPU, 4-GB VM:

(*) Start stress-ng to keep more than 16384 tasks alive

root@virtme-ng:# stress-ng --loadavg 1 --loadavg-max 17000 --timeout 120s &

/proc/loadavg reports ~17080 tasks.

(*) Run stock scx_qmap with default settings:

root@virtme-ng:# scx_qmap -i 1

Root enable aborts with:

EXIT: scx_bpf_error (scx_qmap.bpf.c:1035: task_ctx slab exhausted (max_tasks=16384)) on CPU 2
[   46.875469] sched_ext: BPF scheduler "qmap" disabled (scx_bpf_error)
[   46.875476] sched_ext: qmap: scx_qmap.bpf.c:1035: task_ctx slab exhausted (max_tasks=16384)

(*) Observe SCX_TASK_READY tasks passed to ops.exit_task() during the
    aborted enable (e.g. with a kprobe on the exit_task call): all 16384
    READY tasks are reported with args.cancelled == false.

root@virtme-ng:# grep 'scx_exit_call:' /sys/kernel/tracing/trace
 sched_ext_helpe-17240   [003] d.Z2.    46.842931: scx_exit_call: (__scx_disable_and_exit_task+0x180/0x230) flags=100663300 cancelled=0

With the fix, the same run reports args.cancelled == true for all 16384
READY tasks.

Fixes: 9753358a6a2b ("sched_ext: Fix SCX_TASK_INIT -> SCX_TASK_READY transitions in scx_ops_enable()")
Signed-off-by: Nhat-Trieu Huynh-Pham <vikingtc4@gmail.com>
---
 kernel/sched/ext/ext.c      | 5 +++++
 kernel/sched/ext/internal.h | 2 ++
 kernel/sched/ext/sub.c      | 2 ++
 3 files changed, 9 insertions(+)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 09e8b0bed..d40c80345 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4826,6 +4826,8 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
 		args.cancelled = true;
 		break;
 	case SCX_TASK_READY:
+		if (!READ_ONCE(sch->enable_committed))
+			args.cancelled = true;
 		break;
 	case SCX_TASK_ENABLED:
 		scx_disable_task(sch, p);
@@ -9111,7 +9113,10 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 
 	scx_bypass(sch, false);
 
+	WRITE_ONCE(sch->enable_committed, true);
+
 	if (!scx_tryset_enable_state(SCX_ENABLED, SCX_ENABLING)) {
+		WRITE_ONCE(sch->enable_committed, false);
 		WARN_ON_ONCE(atomic_read(&sch->exit_kind) == SCX_EXIT_NONE);
 		ret = -EBUSY;
 		goto err_disable;
diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index 82491eaf3..144e38ca5 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -1782,6 +1782,8 @@ struct scx_sched {
 	atomic_t		bypass_dsp_enable_depth;
 
 	bool			aborting;
+	/* enable has committed and won't be cancelled, see exit_task() */
+	bool			enable_committed;
 	bool			dump_disabled;	/* protected by scx_dump_lock */
 	u32			dsp_max_batch;
 	s32			level;
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 8850894ce..52302b6a5 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -2534,6 +2534,8 @@ void scx_sub_enable_workfn(struct kthread_work *work)
 	ecaps_enable(sch);
 	ecaps_report(sch);
 
+	WRITE_ONCE(sch->enable_committed, true);
+
 	scx_bypass(sch, false);
 
 	pr_info("sched_ext: BPF sub-scheduler \"%s\" enabled\n", sch->ops.name);
-- 
2.53.0

