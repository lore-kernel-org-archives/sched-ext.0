Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328382;
	b=nhBCtN9FFRaQpN4TLbGO+wOdSGeJ5apaNdlhwO4ZLObQvryetmj8SXkvGDLHhiVg58n0
	 PwuprRadKjL7I7HB98VEWZN8buVpi9gUVMpmqR0o6GDwZuvKIgdkuFH+xEyTowut0+sYh
	 h41w9sP7AoItfuRByV62bIbTllNtDfMeQYiA+x69hcBUJuIWJB8CRyi2YGK7y+b/2mQAc
	 b/JCIBuPhTyPhXxuE96qYqSFsevUlX95OL5u8YyDp1FtBThmeFAdh0WuNgehfTp5x5ImG
	 s52snzNAudI+OSsPpNffP1myCLDWSzLbuJ38tfq9kwXQVUIG+nJ+k48jPDWL0dcDipw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9TlIyvqgoJ2ppkGegeqHTaYp4rG8xf9b5A/BxpgNbzw=;
	b=jk8lYz9mcaOFJRrhlrXHH82KuQaAvGnFjmo2u2UqNgPCgAsciAu2r+kVXi02CfrfuUmu
	 Uo2f0y0pkvJmA2+o5ibmkh9Jgzi/ztXZiyVpegGAT2cvaPpC1Y3drxIMHqKphl7jI1sT2
	 SKscz34iYhoAEvubZ6EsrKZkzfzj4d+9+Xi1NNVSpqG4Vr90Z9cNGbL+fAPZxp2kig2PK
	 NeF9GXTXcCvDqM8vOdABjVUDJuZpjkLFuVmUt6RvcBOgm+mXDwvVCXOgNgYx2wtVtXs2/
	 CpN5Tko9Wya9gl0a8fQydpjKx37kNZHP1Sv1/yrGw3Kk+7DpFyaWQN4DTSTJiw1KsLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fE3tLFFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CDD606A322;
	Thu,  3 Dec 2026 20:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fE3tLFFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32C881F00933;
	Thu,  3 Dec 2026 20:06:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328382;
	bh=9TlIyvqgoJ2ppkGegeqHTaYp4rG8xf9b5A/BxpgNbzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fE3tLFFjgGl6ARo/KxHgwNVykancZ5noVzcpe8hz9KJL+gXv94c8MESahAfTxPTne
	 I2AXxIlE2clSnV5YbfMOfgWgwdpvezWUFuFhQ8ENgqBjbcv0s/UZFeHd4hBc+01Li9
	 IbVT5AxCfwjXlMjZoLlfC9mWYRPjbSSbXwPJG0YDOSa/zsjegSJHKjmskaUm1hemcB
	 mJcWsAocVnh6AWK5KEBEBmFrd5SQ+aANq3Lg3m8th3vpfiZL515kpsfRXU6FyCfNla
	 ezUODjzBtojRklGsrTfogAk+Hhv3jetpHMIMVuseh+ZwK+JWvKYe4VSrj0aWFSic/B
	 9ecQMiELQRMTw==
From: Chris Mason <mason@kernel.org>
To: brauner@kernel.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org,
	peterz@infradead.org,
	mingo@redhat.com,
	kees@kernel.org,
	tj@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	yonghong.song@linux.dev,
	martin.lau@linux.dev,
	song@kernel.org,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev,
	mason@kernel.org
Subject: [PATCH 2/3] exit: don't leave stale parent and leader pointers
Date: Thu,  3 Dec 2026 15:06:11 -0500
Message-ID: <20261203200612.26376-3-mason@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203200612.26376-1-mason@kernel.org>
References: <20261203200612.26376-1-mason@kernel.org>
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

release_task() leaves real_parent, parent and group_leader dangling, so a
BPF program that follows them on a released task hits a use-after-free.

These pointers hold no reference. The verifier doesn't require a
pid_alive() check. Under RCU, BTF_TYPE_SAFE_RCU marks every trusted task's
real_parent and group_leader as valid and non-NULL, and the __rcu type tag
makes parent MEM_RCU | PTR_MAYBE_NULL. A program can hold a trusted pointer
to a released task:

    bpf_kptr_xchg(&v->task, T)    /* or the task iterator's reference */
    release_task(T)               /* real_parent, group_leader stay */
    release_task(parent)
    release_task(leader)
    <grace period>                /* parent and leader are freed */
    T->real_parent->pid           /* use-after-free */

The fix used here is to point a released task's real_parent and parent at
init_task, and to have a released thread hold a reference on its leader.

Fixes: 9bb00b2895cb ("bpf: Add kfunc bpf_rcu_read_lock/unlock()")
Fixes: 6fcd486b3a0a ("bpf: Refactor RCU enforcement in the verifier.")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/exit.c | 22 +++++++++++++++++++++-
 kernel/fork.c |  3 +++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804a..74d7a93355cbc 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -245,6 +245,7 @@ void release_task(struct task_struct *p)
 	struct release_task_post post;
 	struct task_struct *leader;
 	struct pid *thread_pid;
+	bool pin_leader;
 	int zap_leader;
 repeat:
 	memset(&post, 0, sizeof(post));
@@ -262,6 +263,17 @@ void release_task(struct task_struct *p)
 	 */
 	thread_pid = get_pid(task_pid(p));
 
+	/*
+	 * A released thread pins its leader, which lockless next_thread()
+	 * needs. Until @p is released its leader can neither change nor go
+	 * away. notify_count < 0 means mt-exec: @p is the old leader, and
+	 * must not pin the new one, or repeated execs could build a chain.
+	 */
+	leader = p->group_leader;
+	pin_leader = leader != p && READ_ONCE(p->signal->notify_count) >= 0;
+	if (pin_leader)
+		get_task_struct(leader);
+
 	write_lock_irq(&tasklist_lock);
 	ptrace_release_task(p);
 	__exit_signal(&post, p);
@@ -272,7 +284,6 @@ void release_task(struct task_struct *p)
 	 * group leader's parent process. (if it wants notification.)
 	 */
 	zap_leader = 0;
-	leader = p->group_leader;
 	if (leader != p && thread_group_empty(leader)
 			&& leader->exit_state == EXIT_ZOMBIE) {
 		/* for pidfs_exit() and do_notify_parent() */
@@ -288,6 +299,15 @@ void release_task(struct task_struct *p)
 			leader->exit_state = EXIT_DEAD;
 	}
 
+	/*
+	 * @p is off its lists, so nobody can update these pointers any more,
+	 * but they have to stay valid for whoever holds a reference to @p.
+	 */
+	RCU_INIT_POINTER(p->real_parent, &init_task);
+	RCU_INIT_POINTER(p->parent, &init_task);
+	if (!pin_leader)
+		p->group_leader = p;
+
 	write_unlock_irq(&tasklist_lock);
 	proc_flush_pid(thread_pid);
 	put_pid(thread_pid);
diff --git a/kernel/fork.c b/kernel/fork.c
index 3734aaa717130..fbad2637d89d0 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -793,6 +793,9 @@ void __put_task_struct(struct task_struct *tsk)
 	exit_creds(tsk);
 	delayacct_tsk_free(tsk);
 	put_signal_struct(tsk->signal);
+	/* release_task() has pinned the leader of a thread */
+	if (tsk->group_leader != tsk)
+		put_task_struct(tsk->group_leader);
 	sched_core_free(tsk);
 	free_task(tsk);
 }
-- 
2.55.0

