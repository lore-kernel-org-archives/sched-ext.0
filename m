Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283894;
	b=k1HY5rV+8M6uDoTGgLmZzd8LrO+9DYKypuEEHKDhtEfIJRT3WOHhGR/hO+Oa1YcJfy65
	 EyTY4p8SjYAEx0WuuZfLlkTSvSyY/cYbnjhXCqMtGfom+EtACcqI/3Wr16mUQIbRft4u6
	 aCvvF8HJ5Kfjx/ameq1SsqazEx7S6TCrCH/LiekMUTJq7gkXBQ83ek/yBYU1q8JoUj4vV
	 DrxyO1gVxl9l7Gt9zUdkgfeF5g6VfPaA71pCi6GTXgd9fhqHifAYLJXM/ysVwinkHLpYj
	 7VQ9WuI12aMzybjVKfCYeQNffih9C5vffdk2tBm5r73WBrOsoKG0CC64JfNueYPkOiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283894;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RtYBYCj55Uu1vYxUe2iYatVvJis0Hl1k5yg9WpAk/g0=;
	b=AUeHwruf8n723Y6+Qo/xN/A/MBnILkp5DIqsTxuJl5P26ays4tMqujm11g5XG4nTIsyD
	 M/op3lXAjio2eLWa8c1iA/ek2ftqMB6B0LQKA5JC5J1QzPDgFtitf324X2mHXWjGU9qBx
	 BbmhThdTap2wTX3Ff6if7q/n2+nfL6ulEFSrPrqj/7kF265piA7ny5dzNhdrD7qHhAwHT
	 sR/JX/pvLjPiPUxpdsS1MIVKW+pamFJ76teKSF17Aic+IivkCtP+dTJqNYmNzgm0GE6gM
	 E725BPHxbmZ7Wbmh7VKeebqQvAZgXxd3iwZojbvKkKdimr8OOEgvckX64rBGng/nxIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=d+xPUqX1;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E70606A31F
	for <sched-ext@lists.linux.dev>; Sat, 26 Dec 2026 11:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=d+xPUqX1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798283890; x=1798543090;
	bh=RtYBYCj55Uu1vYxUe2iYatVvJis0Hl1k5yg9WpAk/g0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=d+xPUqX1uBtjfOfF4rEDKXd/pRLTYbhm8XvWyctM1H+jAWCGaJeLmAMbjrCLqZDNk
	 ue4S/PdpuF10OzU7s1mNu39qDRUjm0NH2FwLyqH0vPH+XfNpprIWpaLcKXQtEDrI7a
	 ZPBki1OQ4zUdpHgteWJc9O7CGGt1Lct7RW98CcG75MpymZXXEE0rFKsRjUKNMub+/u
	 /NH8pIiPygx2RjqtdrdfMmhVmH4dRo8r8WpAjam/zqv1N9iIPOvIY5OhTvzUJMIYVR
	 vtfwyqhPaq1DNECPRuTMoDpKlb7ILYH+WVuTcHtwj9PJa3PRrw3uZippm7DQ1Bbpm2
	 clJcazgIbSOqw==
Date: Sat, 26 Dec 2026 11:18:05 +0000
To: Tejun Heo <tj@kernel.org>
From: Yun Wang <arsenova@a7snv.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH sched_ext/for-7.5-fixes] sched_ext: Don't count remote activations as select_cpu() fallbacks
Message-ID: <20261226111758.1312885-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: cca330527f9ea74af0a506af1021470618f2d397
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

enqueue_task_scx() increments SCX_EV_SELECT_CPU_FALLBACK if
SCX_ENQ_CPU_SELECTED is set and the CPU the task ends up on differs
from p->scx.selected_cpu.

This is fine if ops.select_cpu() picks a CPU the task cannot run on
and the core has to pick another one.

Now consider a task that the BPF scheduler puts on the local DSQ of
another CPU with SCX_DSQ_LOCAL_ON, either from ops.select_cpu() or
from ops.enqueue().

Say ops.select_cpu() picks CPU 0 and the scheduler puts the task on
the local DSQ of CPU 1. The core enqueues the task on CPU 0.
move_remote_task_to_local_dsq() then moves it to CPU 1.

The move saves the flags of the first enqueue in
remote_activate_enq_flags of the destination rq and activates the
task there. enqueue_task_scx() adds the saved flags back in.
SCX_ENQ_CPU_SELECTED is still set, and the task is now on CPU 1.
This counts as a fallback.

The core picked CPU 0, as asked. There was no fallback.

A scheduler that does this often gets a large count. Mine showed
15607739 after six days. Real fallbacks are lost in it, and the event
no longer tells whether ops.select_cpu() returns CPUs the task cannot
run on.

Check SCX_ENQ_CPU_SELECTED in core_enq_flags instead of enq_flags,
as we already do for ENQUEUE_WAKEUP.

The test scripts, the bpftrace probes and the test scheduler below
were written with the help of an LLM. I ran the tests and checked the
numbers.

All tests run on 4 vCPUs, on the same kernel before and after the
patch.

The first two tests use a BPF scheduler that uses SCX_DSQ_LOCAL_ON
from ops.enqueue() to preempt a task on another CPU.

The first test runs busy loops and forks tasks. This gives the
scheduler plenty of opportunities to preempt tasks on other CPUs.

The second test changes the CPU affinity of a sleeping task and
wakes it up with all CPUs busy. If ops.select_cpu() returns a CPU
that is no longer allowed, the core has to pick another CPU.

The third test uses scx_simple, changed so that ops.select_cpu()
returns the CPU it picked but puts the task on the local DSQ of the
next allowed CPU.

"event" is the change in SCX_EV_SELECT_CPU_FALLBACK. "real" counts
calls to select_fallback_rq() and "moved" counts remote activations
with SCX_ENQ_CPU_SELECTED set. Both are counted with bpftrace.

                                      event   real   moved
Busy loops and forks
        before                        10568      0   10570
        after                             0      0   10702

Change affinity while asleep,
no idle CPU
        before                         9354   8990     364
        after                          9064   9064     366

LOCAL_ON from ops.select_cpu()
        before                       450575      0  452168
        after                             0      0  438451

Without the patch, the event count is the sum of "real" and "moved".
With the patch, it matches "real". bpftrace runs a little longer than
the event window, so "moved" can be slightly larger.

Fixes: f7f6142107f0 ("sched_ext: Add an event, SCX_EV_SELECT_CPU_FALLBACK")
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 kernel/sched/ext/ext.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 09e8b0beda73..b8274a6b87a9 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -2538,7 +2538,12 @@ static void enqueue_task_scx(struct rq *rq, struct t=
ask_struct *p, int core_enq_
 out:
 =09rq->scx.flags &=3D ~SCX_RQ_IN_WAKEUP;
=20
-=09if ((enq_flags & SCX_ENQ_CPU_SELECTED) &&
+=09/*
+=09 * Only the core's placement can override ops.select_cpu(). The flags
+=09 * stashed for a remote activation may carry SCX_ENQ_CPU_SELECTED from
+=09 * the enqueue the BPF scheduler moved the task away from.
+=09 */
+=09if ((core_enq_flags & SCX_ENQ_CPU_SELECTED) &&
 =09    unlikely(cpu_of(rq) !=3D p->scx.selected_cpu))
 =09=09__scx_add_event(sch, SCX_EV_SELECT_CPU_FALLBACK, 1);
 }

base-commit: 4ec66cd8c8d6a87fd5823b491548d26b06737b15
--=20
2.98.0


