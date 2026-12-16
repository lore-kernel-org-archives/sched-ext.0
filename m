Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451292;
	b=xvxWsaAWm0TWtL9DO9Yy8MPSsYOxBxgTAbxDioxR8J9yOnVNGJaMyB+C9G10nNCbohxK
	 Ew1Lo8ubIqbICAF21Cd9sWUbVmlo03PdlvXMR1uZJSKhOrgY4wheJPaWBX51FPmnysPJb
	 +OXWFMr7ypwGo/pvAymyyzbx6h2vcljnwOEjJm/MaI+fdiTtgRfu+NpaSW7JLpMELBcQR
	 ZPQ6Bw4pK3197FSkJcHZdP9MW+xVozTVKYa+CvgrDXbfuCaO4CqquNTUr7805GZgmyPhm
	 JPgEL9OCzPRN1FDJ3eEwSpJGtaVS79ZM/KkBmdWOemmx9gaKFSu0+dbUrfrF6l71jUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mnzrWu3YbgyI73dTqQTnAoEqGe8ARWN2/pVgCyvE2RE=;
	b=m+0V1E1kus0YXarXYch5mW304f8GcvFPBJGGjcFQJ8NRznPDx/I4mOHhvnlfff2yCgl1
	 XyqyldyWHJiRBc+cK6mweKJIaPetrCCHeSALzaIifT7ILSR9mZGWnpxG7EwZgvHPQoleM
	 6ri6xOO1A/EX9/HLbgnu2LkjqUqcOqA++cBr1q94sYkgyq5GcTeMp5Y/0n2rMcemzsGOy
	 /IR6SC9/nxYPLminB/bkgwLgxMxvAgCu9Ks2jfPm+6I3pQ0+jnYitFWpKSN3BtXX+feqm
	 Vc/YO8wzt6vPHfnXwiacul5ml3EgUPXXzAoGzApvcyi2GGZAOs/2p5PGIFAfiiC/jJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l4T7LpKv;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9857F606A333
	for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 20:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9857F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l4T7LpKv
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso3583326eec.1
        for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 12:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451291; x=1798056091; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnzrWu3YbgyI73dTqQTnAoEqGe8ARWN2/pVgCyvE2RE=;
        b=l4T7LpKvsyc1XuFUaMze5ACVsWELFfFiLeroL+99ltP6xYdKWUKWrSOEjcavp7rf/s
         Au6sqph1hSpVcblRSpmnwX59MfNXU15lMNTT9TumwJMhThpJTm4sz9qhtswYIc4rggjX
         ewPWcQE9KIqO7u4TgZOLCHA2+q59nrsnlwlZLpxXkgCPeBAV7CYjkZJZ6C56jHFksGKx
         xogGh14qpWSja64BCV8I8IymIIDhVUBVzp7w7zj9VvmBs2JFxy+H6U5DZahbjztQPSAF
         OHFzcq4VYW6kp44pMOdGldgMvDRKj8fCcP+qFmFsajIie3wOBisS14fTn7C56lhe/HGA
         OyEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451291; x=1798056091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnzrWu3YbgyI73dTqQTnAoEqGe8ARWN2/pVgCyvE2RE=;
        b=ts50insJD0v8J7eEBTv2S/cZLT8PXDgy0Zh7sJYi8VB7RJ6qnfTda/akukmdJ6uI4D
         QfaB158LzeH0/GzTBmcwKETLa08m5p7ZtoUOJMkMpy8DgW/zgBWRyiPh/LV2rsyZnM9W
         f0XsPEGjKtZh6VTfDTc8cbQdlynizWKYSQqb5J5jDY/b9MIDirLXohpf5Kxk8RWOUpd3
         oFCWSsII2dprglkJJ0dLQETDMWXOEd2wcacMKREn79NXxndv0yDzLA/f7qOFa1oyax3k
         1fpzlYcYygsbZRmtjKLS9gcOy0JAhcugIhZH5fCoMz5ZwPTfhq5AUL5SkgYwvKA0X/1P
         ITOQ==
X-Forwarded-Encrypted: i=1; AL+hErHrSehhMM7b2rnDdcGhfbU2eXNnENVtM3iWkOk+NIxGt2A4E9zcKcLLyXY+tPO5ISDR4nJJatncCCQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHxfYNE7AvN9iWF8AVKgvDhPv4Q3MLPtNn4DtfEo+7eN1NUcz/O
	IdxWkYFjfMbybbsdzf+47S8NK2jjIzPV0Uu56tstQT3CCpHJNyEMecvx
X-Gm-Gg: AZFdTZfxXCDW1ZsTszwmMyqDntkVsP5wVczCfEaOOro8QxTqEBXvmNkfoM1gQTlmP37
	k1bC6hT3NhLiXfdfNLdV372aLgq1qmOBOEyJrXAmKmEabR6z/VJCX6M0Yf1ELaT+eQdOEDV2GwS
	EHJZ/Lga1g+9grESWlDUGCwdhYzpG2qGIILSRqRGcxdMpqm9gHQ3oK3aNdcHxxRCNZvyakVnKP5
	1BkgVtazj+E1iUMVFhyhYIRLVWq7ggxoFB5VBParvNX6ZcqI8t0Z/Tb7x+H3oo8skIYw66C3zSS
	KqdMtEom7udyQsNAWb3c4+wwqwbj+2qYMwTyvlv8rsOU2gZ1X60wR7OyXYBV5FxnEov9RDDjly8
	M4pivZnwiKRBTyP0aMDxuEAX/WxzE8iACDp6Lexuty7gy/lWlfG4ymbGjIYfNekG5H3xar232kE
	KpnqeQ/UiSzo0xn0W+MH2tKxsYpmlt2AUPFXFIHgNPJ/ezH9nknRwlMpP7LBZ+SuAe6hZDg43MU
	XKbvx51itQJIqJbc0BP60yZOf5Nedj/VESnyn79ndGHc48FikpOjS3hrv8PlSzgiZJg8Cfys5gx
	JiF2Tx6fVQZ+PHDKFENKRKieF796u/beTY3j/gSLqFKxlYi0gAgkRTOzzt83Pc4bZOxAnA5ZxXS
	KYgKMsafdMmkdZBkyXifK8tBChZk3zaUWLlPgAJUOoKJCqrUQq9srD491CABKcA==
X-Received: by 2002:a05:693c:2d81:b0:386:b526:251e with SMTP id 5a478bee46e88-38a57603baemr4161077eec.10.1797451290490;
        Wed, 16 Dec 2026 12:01:30 -0800 (PST)
Received: from mx0b-00164701.pphosted.com (68-181-17-225.usc.edu. [68.181.17.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm14375660eec.6.2026.12.16.12.01.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:01:30 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Emil Tsalapatis <emil@etsalapatis.com>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tools/sched_ext: scx_simple, scx_sdt: Clear SCX_WAKE_SYNC in select_cpu
Date: Wed, 16 Dec 2026 12:00:09 -0800
Message-ID: <20261216200009.99151-1-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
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

simple_select_cpu() and sdt_select_cpu() insert the waking task into
SCX_DSQ_LOCAL whenever scx_bpf_select_cpu_dfl() sets @is_idle. On an
SCX_WAKE_SYNC wakeup, scx_select_cpu_dfl() can return the waker's CPU
while the waker is still running there, as long as that CPU's local DSQ
is empty and some other CPU is idle, and scx_bpf_select_cpu_dfl() sets
@is_idle for it as for any CPU it returns.

Two tasks that wake each other through a pipe can therefore keep one
CPU busy through its local DSQ: each wakeup is inserted there, and the
waker then blocks. dispatch_one() doesn't call ops.dispatch() while the
local DSQ has a task, so that CPU never moves anything from SHARED_DSQ.
A task that may only run on that CPU, such as one of its per-CPU
kworkers, waits in SHARED_DSQ until the pair moves away or the watchdog
disables the scheduler. On Linux 7.3:

  sched_ext: BPF scheduler "sdt" disabled (runnable task stall)
  sched_ext: sdt: kworker/2:0[94407] failed to run for 30.480s

Clear SCX_WAKE_SYNC from the flags passed to scx_bpf_select_cpu_dfl().
A CPU it then returns with @is_idle set was idle and has been claimed
for the task, so the local insert can't land behind a running waker,
and the CPU calls ops.dispatch() again as soon as its task stops. What
is given up is placing the wakee on the busy waker's CPU, which these
schedulers could only do through its local DSQ.

Inserting with SCX_ENQ_IMMED, as scx_qmap does, also removes the stall,
but it costs much more here: every wakeup that can't run at once goes
back through ops.enqueue() into the single SHARED_DSQ.

Found by model checking the BPF programs against a model of sched_ext's
dispatch rules, then reproduced and tested on Linux 7.3; numbers below
the cut.

Fixes: 2a52ca7c9896 ("sched_ext: Add scx_simple and scx_example_qmap example schedulers")
Fixes: 36929ebd17ae ("tools/sched_ext: add arena based scheduler")
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
Clearing SCX_WAKE_SYNC in ops.select_cpu() is what Andrea suggested for
schedulers that need their own sync handling:
https://lore.kernel.org/r/axLiLhjAB9KwpVjp@gpd4
scx_flatcg gets the same change in a separate series.

Tested on Linux 7.3 (AMD EPYC 9634, 168 CPUs, bare metal) with the
samples built from the 7.3 tree. scx_simple.bpf.c and scx_sdt.bpf.c are
the same in sched_ext/for-next; the patch applies there and the samples
build with it, but it was not run on a newer kernel.

Reproducer: two threads ping-pong through pipes on CPUs X and Y (after
starting pinned to X), and a third thread pinned to X sleeps 1 ms in a
loop.

- Unpatched, 45 s runs: the watchdog disabled scx_simple in 3 of 4 runs
  and scx_sdt in 2 of 3; in the others the pinned thread didn't run for
  5 s and 25 s. A later 90 s run of each stalled at 45 s ("pingstall
  failed to run for 44.846s" / "44.605s"). Under "taskset -c 2,3 perf
  bench sched pipe" both processes sat on one CPU in 42 of 42 one-second
  samples.
- Patched: 90 s of the same test, and 300 s each of unpinned
  "perf bench sched pipe" and "stress-ng --switch 42 --futex 42" on CPUs
  84-167: no watchdog exit, the pinned thread at most 21 ms late, and
  no per-CPU kworker waiting longer than 21.1 ms.

Cost (CPUs 84-167, other jobs on the machine; pipe: mean of 3 runs,
ops/s; switch: one 10 s run of "stress-ng --switch 42", bogo ops/s):

                       fair    unpatched  SCX_ENQ_IMMED  this patch
  simple: pipe, 2 CPUs 87.8k   79.9k      52.6k          63.9k
          switch       6.55M   3.97M      0.21M          10.4M
  sdt:    pipe, 2 CPUs 87.6k   83.2k      43.5k          68.0k
          switch       6.55M   3.93M      0.29M          12.0M

The unpatched switch numbers come from batching: scx_simple did 1.4k
context switches/s there, the fair class 14.6M. With SCX_ENQ_IMMED,
81% of the cycles went to native_queued_spin_lock_slowpath, mostly on
SHARED_DSQ's lock. Against SCX_ENQ_IMMED, unpinned pipe, hackbench and
schbench moved within their run-to-run spread, except one slow
hackbench run of scx_simple with this patch (12.7 s against 7.1 and
7.2 s).

 tools/sched_ext/scx_sdt.bpf.c    | 10 +++++++++-
 tools/sched_ext/scx_simple.bpf.c | 10 +++++++++-
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/sched_ext/scx_sdt.bpf.c b/tools/sched_ext/scx_sdt.bpf.c
index a1e33e6c41..014e91d43d 100644
--- a/tools/sched_ext/scx_sdt.bpf.c
+++ b/tools/sched_ext/scx_sdt.bpf.c
@@ -616,7 +616,15 @@ s32 BPF_STRUCT_OPS(sdt_select_cpu, struct task_struct *p, s32 prev_cpu, u64 wake
 		return 0;
 	}
 
-	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
+	/*
+	 * Leave SCX_WAKE_SYNC out. With it, scx_bpf_select_cpu_dfl() can return
+	 * the waker's CPU, with @is_idle set, while the waker still runs there.
+	 * Two tasks waking each other would then keep that CPU's local DSQ
+	 * occupied, the CPU would not call ops.dispatch(), and a task waiting
+	 * in SHARED_DSQ that only this CPU may run would never run.
+	 */
+	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags & ~SCX_WAKE_SYNC,
+				     &is_idle);
 	if (is_idle) {
 		stat_inc_select_idle_cpu(stats);
 		scx_bpf_dsq_insert(p, SCX_DSQ_LOCAL, SCX_SLICE_DFL, 0);
diff --git a/tools/sched_ext/scx_simple.bpf.c b/tools/sched_ext/scx_simple.bpf.c
index cc40552b2b..90804968a1 100644
--- a/tools/sched_ext/scx_simple.bpf.c
+++ b/tools/sched_ext/scx_simple.bpf.c
@@ -57,7 +57,15 @@ s32 BPF_STRUCT_OPS(simple_select_cpu, struct task_struct *p, s32 prev_cpu, u64 w
 	bool is_idle = false;
 	s32 cpu;
 
-	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
+	/*
+	 * Leave SCX_WAKE_SYNC out. With it, scx_bpf_select_cpu_dfl() can return
+	 * the waker's CPU, with @is_idle set, while the waker still runs there.
+	 * Two tasks waking each other would then keep that CPU's local DSQ
+	 * occupied, the CPU would not call ops.dispatch(), and a task waiting
+	 * in SHARED_DSQ that only this CPU may run would never run.
+	 */
+	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags & ~SCX_WAKE_SYNC,
+				     &is_idle);
 	if (is_idle) {
 		stat_inc(0);	/* count local queueing */
 		scx_bpf_dsq_insert(p, SCX_DSQ_LOCAL, SCX_SLICE_DFL, 0);

base-commit: 8c5152f540fb3d9811aef1c94b8c3c959c62a2b3
-- 
2.43.0

