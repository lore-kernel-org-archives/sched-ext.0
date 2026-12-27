Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333431;
	b=J6IdANrZ0SvtpRwHHqmgPxbcmjts3iXgpJO0g2VkmqHjM7htxjeJCg+iGrvuToO+Hjnn
	 HLg9b42wEuG2hZ+GTMhSGrcCkbOCeqzOK4UTMHeMTqFcfnes731/Y5k03JkBGb4CpHJ1s
	 PWoQnrXP22aqjjs8w+XUHUr+/o8dW36lSDgofNtunUnq8Mha0fSwzrkyYiS9OCsEq25qw
	 o96Ncgdq4/WCD/YIvWxw7PBuxfIcG0Iq6QDtVakLzO4LXxyTDAVp4eqnC/cUcGzDtL6iV
	 QBt8/k89rbjAJ5/aEi7PqOrNimfyuiHmefVbMpVMv9SYOh7uqOGDJAr9ZiUl0J+QFQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8LZlQn1jTi08HJiicAiisZnJF0kE7xmALdxL0E99JBM=;
	b=lY87NHKCBrE8oTe/McVBY3O1ufqaruHjMorEh3UzQqYFzdjOll0V2Vuy3Mlb/dkVoeVe
	 0eoje9ROGaRb8xPTn5K7wljUedexVmon9LH1c0AzBrM8g4+ZBgde9gF4vY71INoH7KqZt
	 mAsejfn9lsWoZzjiDL29E5iaIzsHOrG56CyNMyfKy2KdmhysyhtO6x+a/IypzQFAk/crM
	 dtnKWjdjZYncwTLP8/68lp+jT3Z0yc6h8xHIo/STBEJjokPGhh8bGE7fcGM7+wsaSlb5q
	 BQHruRmE9NgoFfOsWM7ouan5sF2NPEf+pFLSXy13U2Tcnzj4hN6Fq2Ty30B5uNp9BGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="khlx/oJW";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B46606A31A
	for <sched-ext@lists.linux.dev>; Sun, 27 Dec 2026 01:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khlx/oJW
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38abd922fc3so6588883eec.0
        for <sched-ext@lists.linux.dev>; Sat, 26 Dec 2026 17:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798333430; x=1798938230; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LZlQn1jTi08HJiicAiisZnJF0kE7xmALdxL0E99JBM=;
        b=khlx/oJWWCkVi7i9x0oBKVzYo1rUf31Ez9hJpVqRgq2t27bgUuNkYFHtzui1ijdWGW
         zzlCPjQaVKqmZU0yqd4vqHGWfuK29kamq3ZqfL3mMBWqK4oj/eBHJ3cm8JZddCdaY/Ze
         51geueM9jPU3UR29kYoIZwd6lHd5D27+gpSTUZ5X8Q78iGN3nB9C9AvMtJKgmMql2Jrx
         y5/16nukoMoGZG2d4Yl42t8yW9Pi9se+g7+oc5BwZ3usbPjierG8N6luZLG4hIZYrMPH
         PuKlb5UHcM9xAlQliyspy6IEd2Xkq5gUiYF9esq2/BsZxzVniCDSDdf1qgYQpg0TTD4T
         vXmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798333430; x=1798938230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LZlQn1jTi08HJiicAiisZnJF0kE7xmALdxL0E99JBM=;
        b=fhYJIe0RhKcH/FTegzLDDIf6+cfcuAs/1HgZW+K1Je6Ug64nOrFYJ2T96ufEVdb6+a
         IssoBUNWZVBvYFmiwComT9skjAPDgVe/QTcnI+N/5wJpbpwyCT4Cffbb6g6MRoaFhHtP
         wnXRKjIM3V1nn2aY7l1s4Bq+dekeEdTmg2op6xKRVcLb3e0GyQWTTMYq5wR5ZbONAlQ0
         tv5dCOqSrLZFXHV2ibSuJO6YDi6KjHXWP7umIlNHFvNsDrapiy+uwqDEFsXl6WZ2opcI
         +d3QeDjhxSnAjbduBth1QmSPm4LIMTn7vLwoenwlLL9mLuANyEWP6R/UEzRsP7wFOsk3
         0Ryg==
X-Forwarded-Encrypted: i=1; AL+hErH+zz3Bc+X9qPNJE87whxaUT6gDhqQDy7IWndFw92JHG6hgU20EbqI0S5XqKSxSR3j0t1nzoWm7zMI=@lists.linux.dev
X-Gm-Message-State: AB4q+uEyBkARts8mdzPAcaR1LHVVj9JOeWq0WAOwm4UHTOZZZ7cMl2eD
	5sd9Co9VHe1imNXf5UmrUGIj7yRUisLbj7KtArTORTBi3L84gGJ/zjTn
X-Gm-Gg: AZFdTZfbs3rzXcmX06CYBjamW6+XbIQlmcZmZiC/v1S+kCn4gYmMF7ut9xIKhNdvPU2
	9NI4YdlJ+khTPCuigbnM+tLnsq80ZyqbHSvgq5a3AO5RuKjaTEBl/8pntSoeAu8nN/WTOy37E/6
	3u2fXiLOCJSvpsBUDCdyDafavBeNrbK83IiusdfD+/j6Jl16di0OnBfSK7DISJPJzrOYGxRyp7y
	/bDuA4F1p0x/TKnlP4ZDoy971YKqf4uNDw6O6qiXyMI75EnCxxS4Wj0e2EDKat/3Tnh7IeiT1e6
	Tgk1c1brQWIXg9ugbDaTBt+GFZIg6e4vzzpfmroEmOpj4Iv1BQDx9FYE9jbyeCn4wVNufqf6DQB
	N+lH6Vc8kb/ClHQWKEkzq/DiRxm+b2WEmBuw7WcEWQjNabtAdvE+fLQsnGx4G3JMcRaW7lAgAXM
	uxKlrELEkMLqXLSIAi5PYnnARhbxVS9w/v5Q854eIyXP+RoFxsiXLJyFqWeYF8DtMTIJ/3Vaqb+
	3mCRtMaLTREAmM/2nPAhkc8SM5QOOJ2IOp9ox//0QDRW3096A/ooc/MGaT5kUSDnRU2OfGxVQVT
	KuFPtCTPkD3s8LzbidMpMjiqGCj9sRqZnAfV/b40KzpytCcL4cLZmWjGAHYLSBYpIkJ7jAc7P2G
	U9Io7J2ssquRfk2gUc1PMbbS69kyH488DsRge
X-Received: by 2002:a05:7301:1691:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38b278ff3camr22507681eec.27.1798333429527;
        Sat, 26 Dec 2026 17:03:49 -0800 (PST)
Received: from MacBookAir.net ([2603:8000:bb00:6468:295c:251:151c:e556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm13396783eec.18.2026.12.26.17.03.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 17:03:49 -0800 (PST)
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
Subject: [PATCH v2] tools/sched_ext: scx_simple, scx_sdt: Document the sync wakeup stall
Date: Sat, 26 Dec 2026 17:03:45 -0800
Message-ID: <20261227010345.181-1-alizademhdi@gmail.com>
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

On an SCX_WAKE_SYNC wakeup, scx_bpf_select_cpu_dfl() can return the
waker's CPU with @is_idle set while the waker is still running there,
and simple_select_cpu() and sdt_select_cpu() then insert the wakee into
that CPU's local DSQ. Two tasks that wake each other through a pipe can
keep the local DSQ occupied, so the CPU doesn't call ops.dispatch(),
and a task in SHARED_DSQ that may only run on that CPU can wait until
the watchdog disables the scheduler. On Linux 7.3:

  sched_ext: BPF scheduler "sdt" disabled (runnable task stall)
  sched_ext: sdt: kworker/2:0[94407] failed to run for 30.480s

These are example schedulers, and they are meant to show sync wakeups,
so keep the behavior and describe the limitation where
scx_bpf_select_cpu_dfl() is called.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
v2: Keep SCX_WAKE_SYNC and describe the stall in a comment instead of
    clearing the flag (Tejun). New subject, and no Fixes tags since the
    code doesn't change.
v1: https://lore.kernel.org/r/20261216200009.99151-1-alizademhdi@gmail.com

 tools/sched_ext/scx_sdt.bpf.c    | 9 +++++++++
 tools/sched_ext/scx_simple.bpf.c | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/tools/sched_ext/scx_sdt.bpf.c b/tools/sched_ext/scx_sdt.bpf.c
index a1e33e6..c487913 100644
--- a/tools/sched_ext/scx_sdt.bpf.c
+++ b/tools/sched_ext/scx_sdt.bpf.c
@@ -616,6 +616,15 @@ s32 BPF_STRUCT_OPS(sdt_select_cpu, struct task_struct *p, s32 prev_cpu, u64 wake
 		return 0;
 	}
 
+	/*
+	 * On an SCX_WAKE_SYNC wakeup, scx_bpf_select_cpu_dfl() can return the
+	 * waker's CPU with @is_idle set while the waker is still running
+	 * there. Two tasks waking each other can then keep that CPU's local
+	 * DSQ occupied, so that the CPU never calls ops.dispatch(), and a task
+	 * in SHARED_DSQ that may only run on that CPU, such as a per-CPU
+	 * kworker, can wait until the watchdog disables the scheduler. A real
+	 * scheduler that does sync wakeups needs to keep track of such tasks.
+	 */
 	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
 	if (is_idle) {
 		stat_inc_select_idle_cpu(stats);
diff --git a/tools/sched_ext/scx_simple.bpf.c b/tools/sched_ext/scx_simple.bpf.c
index cc40552..77fd75f 100644
--- a/tools/sched_ext/scx_simple.bpf.c
+++ b/tools/sched_ext/scx_simple.bpf.c
@@ -57,6 +57,15 @@ s32 BPF_STRUCT_OPS(simple_select_cpu, struct task_struct *p, s32 prev_cpu, u64 w
 	bool is_idle = false;
 	s32 cpu;
 
+	/*
+	 * On an SCX_WAKE_SYNC wakeup, scx_bpf_select_cpu_dfl() can return the
+	 * waker's CPU with @is_idle set while the waker is still running
+	 * there. Two tasks waking each other can then keep that CPU's local
+	 * DSQ occupied, so that the CPU never calls ops.dispatch(), and a task
+	 * in SHARED_DSQ that may only run on that CPU, such as a per-CPU
+	 * kworker, can wait until the watchdog disables the scheduler. A real
+	 * scheduler that does sync wakeups needs to keep track of such tasks.
+	 */
 	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
 	if (is_idle) {
 		stat_inc(0);	/* count local queueing */

base-commit: 94ea9cc2f3c168e53e6eaceeccafd30232a9cb63
