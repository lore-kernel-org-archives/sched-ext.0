Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476376;
	b=UuznQuYdOhJWcxyTwm2nFoAlghn7SKxSg/PpUQK/Wq7KqLfrXcv/UbbBwEql3ldyakvt
	 fVYN/AVutPIGU3KezIeLvztLhPHiI6vj5ioWsTIUUQz++f42Y/KSrsiSlJqjzYvI6ItXF
	 ebfm8YtgQZmSkoLeGwUT5Uh22OZFf+fiBDt3aRJEsRGkFvgDXfhADOiNP3t4nTABDSwlh
	 NxCkEZWeUTYgrq9hcZhhe4/ylakblb8iQMzXOIPvMukrbLmGHOCuSWmIh+Tww5J4KBknp
	 L4/lrsoaFOMPSExw86GR7jGysWfvbeusRdxN23i2sGQcSrb09GKcrEE2P74qNTS1/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476376;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=0eln7ggYcfiQHv+vERHjy8vzT7SxgrlgyRJkkJ1mOXE=;
	b=2BoDCVIbQHX1/3JKcNehL3arLVHcuJMPnTcefrukDmsfFj9/fZyIMLv7xRfHtCu4zuZ3
	 aRxduXzO20P6+t+0gKEOAEhog/gyxJDN4f7ZZ1UxkMD/YCgTj2tIYB57X07cTT3MT719U
	 ovP/6ZjMsdrHDlnQUiLjCbA57qOTm8DpHU7PpSc4/1X/8uzyJbXHaqGDr7pFUE8atlfpe
	 IxRIhcZdkJZ6H0NBXmJCLPI6MQRoY/BB4V7LtAF8sJokhXEYJaYdg8tyw/scd2R4hL+F/
	 N5wMJCRUzcN5stWhur/XdpV4kjoJjfYxk4yqLtuvWQXDigiY8ZMvmw5VwoF4OLLB5Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyBbxVYG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28996606A322
	for <sched-ext@lists.linux.dev>; Sat,  5 Dec 2026 13:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyBbxVYG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 647E01F0092B;
	Sat,  5 Dec 2026 13:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476376;
	bh=0eln7ggYcfiQHv+vERHjy8vzT7SxgrlgyRJkkJ1mOXE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=CyBbxVYG+hSbQX+0zmBbrAIuJK7/hNmyCNMokZohi49E4t8TckT0LtxGyf4ZPdru7
	 nx7nob7XOdo1f2aaxTPs0MkQskblZxdmbnohVmVHyfHQUmh+DnhJx/VbRsNPxdhLPa
	 ORT65ebZstaY3MgSkLhQmSiiyq/NcfZyrpCQsrYbKoxkM8pcRjoEi4SKSP37QrReew
	 H8PnPa9H1SN5gwTkuETwCnVYsNe++/tuzC7blhZsoG3x7n83zgXqE5bQ5wc74/lJHW
	 CXqKtKoTpTErrrEwa+KkrrLWW4TIMsJoIS+HVTnb2KLssugzd6GLmdZ6xNmQV3dhTy
	 qjQO4MLVOPFEg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id E33BB780043;
	Sat,  5 Dec 2026 08:12:51 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 08:12:51 -0500
X-ME-Sender: <xms:0w0Ua9OXsEALkcsU1Wp_DveYPMU0CMcs8d_5QTVo7M4dh3bk7LWjWQ>
    <xme:0w0Ua6wKq_8gZkRPVqc1myJVPuH_tntPLzpUs-Onp027GE0PHgYkKqRs_74r3E72d
    zEfZhNQaLPctslyhHJeFkNQ59PObWE3aqXUuLxaz3TB-batH_Se_c5B>
X-ME-Proxy-Cause: dmFkZTG2z1lP+la6ZTh+FeIAPpdva49rz+ZMWlkFNpAYSMiW4Kf0223VUI632ajwD+deSv
    QSSGr+iYB7MdDLZwl6xQP40Qg6OGe3e0No2qdOpR5mKlhszFOGiV6kaHv0AUQvIwTZ1K7L
    9NwaFiXVSL9VYHwKdepFNo7b4aKcAcrpCLbDeuAThYEzxnFtjUBriV8S9aYccE6Q+dp8Hi
    xcxbKadWpvyF+1Tf1mx6Tq3iKUclLku4EQJsb3RfwFG8QznyJsMKRpOglsEZjPmW2C+2c6
    tQLlBZb1dljSsf32JCOxWeJi/PKrRtbJJnNdeAlZmK0FO+YLQyXPT4y/r22IDwEaJRLfYx
    Fu46sn3mIzu6LTEKSxRgGXV72tfSzwIfakZI61kZjssRyg1Q2HnNJFiAkjRhgwLzIbu5Tg
    oqTWh4DN82hoaSvDQ603PaPOns705MZ3sS4Y3LldUK8ns7DnjLDnHJcEBuznnUAGZq/Icu
    P1YpZJHAtDkkVkDxUA3Ty0BMUxVcDHvaqBkNiWGSLZT6EGrPP++Aa8o26OlDa93USjwKg1
    aMDs+NQSWp2UKmWeSLpgPXJoRE9mIipGaDMryu4izkyHoIZgu/rfQVgE1il1pV1VJw6/sB
    n3nUQUiJDRviJKh5eXRCkwznkRMGohGT+ZLupyr2xkftyMOuA/AZDCB08phg
X-ME-Proxy: <xmx:0w0Ua2FwNYdKLupaZTZdi_63LysxAwVjl06fNovDg6Us2DcL_JY4GQ>
    <xmx:0w0Ua-S5-E0iBrQhFpDITc76pkX4tspgu43AzSbAo4M8YP9D9pQx0A>
    <xmx:0w0Ua5EzjYrXFsY3B1TZI7QvkD8BpxXgyD3pAahKYO6X7-EkPD_yeA>
    <xmx:0w0Ua34y7X6fUc1voqpg2K-K9XIHHNf9Wzuhhi_OfuRrnzLt0r5-AQ>
    <xmx:0w0Ua2mWENQuc04gLCGH2lC9RTNXXokI5rzIvjCKpvEliMrP_edMSU3b>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 98347F60088; Sat,  5 Dec 2026 08:12:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AuvvtD4j5FdZ
Date: Sat, 05 Dec 2026 08:12:31 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org
Message-Id: <20261204233428.14861-5-mason@kernel.org>
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
References: <20261204233428.14861-1-mason@kernel.org>
Subject: [PATCH v2 4/8] fork: don't leave stale parent pointers in a new task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

copy_process() causes a use-after-free in BPF programs if the forking
task's parent is freed during the fork.

forget_original_parent() doesn't find a new task until copy_process() has
added it to the process tree. But BPF programs can dereference its
real_parent before that, in the task_alloc LSM hook and in sched_ext's
ops.init_task():

    copy_process()                      parent exits
    ==============                      ============
    p = dup_task_struct(current, node)
      /* copies real_parent */
                                        forget_original_parent()
                                          /* doesn't find p */
                                        release_task(parent)
                                          /* freed after a grace period */
    security_task_alloc(p)
      BPF program:
        p->real_parent->pid
          /* use-after-free */

If the fork fails, the same can happen in ops.exit_task(), and later in a
BPF program attached to free_task(), when the forking task can be gone too.

pid_alive(p) catches none of this, as thread_pid is copied too.

The idle threads from fork_idle() never get into the process tree, but BPF
programs see them in sched_switch. Their real_parent is init's first
thread, which is freed if another thread of init calls execve().

The fix used here is to use the forking task as the parent during the
fork, and init_task if the new task never gets into the process tree.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 include/linux/pid.h |  1 +
 kernel/fork.c       | 17 +++++++++++++++--
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/include/linux/pid.h b/include/linux/pid.h
index 185bf0cde2d14..26eee52fb1e30 100644
--- a/include/linux/pid.h
+++ b/include/linux/pid.h
@@ -319,6 +319,7 @@ static inline pid_t task_tgid_nr(struct task_struct *tsk)
  * @p: Task structure to be checked.
  *
  * Test if a process is not yet dead (at most zombie state)
+ * and no longer being forked.
  * If pid_alive fails, then pointers within the task structure
  * can be stale and must not be dereferenced.
  *
diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb2..c99d7147f1f1d 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -928,6 +928,14 @@ static struct task_struct *dup_task_struct(struct task_struct *orig, int node)
 	if (err)
 		goto free_tsk;
 
+	/*
+	 * pid_alive() has to fail until copy_process() links the task. @orig is
+	 * a safe parent until then, as it can't exit during its own fork.
+	 */
+	tsk->thread_pid = NULL;
+	RCU_INIT_POINTER(tsk->real_parent, orig);
+	RCU_INIT_POINTER(tsk->parent, orig);
+
 	err = alloc_thread_stack_node(tsk, node);
 	if (err)
 		goto free_tsk;
@@ -2480,14 +2488,12 @@ __latent_entropy struct task_struct *copy_process(
 
 	/* CLONE_PARENT re-uses the old parent */
 	if (clone_flags & (CLONE_PARENT|CLONE_THREAD)) {
-		p->real_parent = current->real_parent;
 		p->parent_exec_id = current->parent_exec_id;
 		if (clone_flags & CLONE_THREAD)
 			p->exit_signal = -1;
 		else
 			p->exit_signal = current->group_leader->exit_signal;
 	} else {
-		p->real_parent = current;
 		p->parent_exec_id = current->self_exec_id;
 		p->exit_signal = args->exit_signal;
 	}
@@ -2520,6 +2526,10 @@ __latent_entropy struct task_struct *copy_process(
 
 	/* No more failure paths after this point. */
 
+	/* Not earlier, as nobody updates it if the fork fails. */
+	if (clone_flags & (CLONE_PARENT | CLONE_THREAD))
+		p->real_parent = current->real_parent;
+
 	/*
 	 * One for the user space visible state that goes away when reaped.
 	 * One for the scheduler.
@@ -2678,6 +2688,8 @@ __latent_entropy struct task_struct *copy_process(
 	 * can access it concurrently anymore, but prevent later access.
 	 */
 	p->mm = NULL;
+	/* current can exit before p is freed. */
+	reset_parent_and_leader(p);
 	WRITE_ONCE(p->__state, TASK_DEAD);
 	exit_task_stack_account(p);
 	put_task_stack(p);
@@ -2718,6 +2730,7 @@ struct task_struct * __init fork_idle(int cpu)
 
 	task = copy_process(&init_struct_pid, 0, cpu_to_node(cpu), &args);
 	if (!IS_ERR(task)) {
+		reset_parent_and_leader(task);
 		init_idle_pids(task);
 		init_idle(task, cpu);
 	}

