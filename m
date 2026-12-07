Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680029;
	b=gZ5lN0ciNCNEdKO0JnTAxUmD2SJGJCu+orS1LJsuBnaScXNRd/BCOZMR846+/+UGiFpz
	 QUSICHN6IqF09u2l1nd9+7uS3qhIlcpxgGxXtZYnFXg03Wv25i9OfpTBkqKP7lZ/GUQZ9
	 sw/utMbSo+vyG91T9Ctsuq1dp7ZMCs8nEOoOUIspBfSsfg6lwFDyM7y2fQAPcUFcvOa0i
	 G2+kdBznWcKakvnsB2Nu1l5X2hLtJ3e0tqt1MvC+o3YAYYpUCpkANLRBo1q9XQuDWTeF5
	 mVQuNOT830nPjqR5oR969hvQKNqbtzs0ZUHq9w+EE0OM6YpVRa7Chhmfd0BCecs8gWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680029;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=XKfdvnwSGo2JP5K6cDzGMmy4rcmpkWB5XEQ3CccJXHw=;
	b=YuHE/R11CaU/NO3rZBT+7V2XDQSFZBHx1kr741iq4rVVLiAWSTvYCkEg45aoCf4UhCrz
	 BIzuW5M60oAeRkxObcvKN92JN5IQPWMWmyyCsv7Y2pzA2xpbrBJZSJ/hXemsTpjcuLXc9
	 th8LaBBpPwDKh8Gdj2r1QZI9qV+/yzDzvsrBxVwOulLG85g7eJWdWCFwVo1BOn94b3ChQ
	 ddxmTc3VifkIO6RoMoMstQDOnd+32LsAOoMprOiMcrDnZDvnipUypIuIjRSHS+PecyNPo
	 /kFLamhC/oPYSZkN8l+lPExAfD90wy74NHyb5cheSqaDrovRzrPTKWjg1FzslJpVMqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgzvN+iv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87E1606A33E;
	Mon,  7 Dec 2026 21:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgzvN+iv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D174D1F0093B;
	Mon,  7 Dec 2026 21:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680029;
	bh=XKfdvnwSGo2JP5K6cDzGMmy4rcmpkWB5XEQ3CccJXHw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=EgzvN+ivUReXuLW+WU/rRvAxwqE9lkn7wT+pbWMkXm1KTgTIOlqafnQ5Jze6PLjkY
	 RYP8PJx/ojz4WI7y93cHm7sfv4I1x3Vmcxk4x7eNT97hu+BZFAH/9ZNuLeN8kexv1D
	 Y5m+as+8st4KSP/HMwOz7AD6KSmmP/rxYDrd06cBtQKQU890akWL0XdOTQew59YPP9
	 3VbDXmvQNPgVU2zyLxWuddrgu4bcTkkRjn21wpPlMkzUeCbWKu4NHnxeUAQ656C/NY
	 9QQFGzUqBcfQv4QGrbmwgYlTdy68e2RlDYhq81e2Q8WAEnBC1LszlyPpR4tWvS/ETu
	 4Mc/YyqngxAOA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 68D04780043;
	Mon,  7 Dec 2026 16:47:08 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:47:08 -0500
X-ME-Sender: <xms:XCkXa5PNGZNr8OPS6ABXym6L0Gea87LgssRItwf_4-Zgh5sVSsemzA>
    <xme:XCkXa2xtwanF5C5gHHlAdJZ2u7qBEPY_Myx2Qit9KqONygTxq40wbsnWTWAd5PJ1W
    Tq8tbeGI4XU19XGOU_JV5y8fWCUs8BX9s4iwCDZ3pRHGzgmf4b0NOU>
X-ME-Proxy-Cause: dmFkZTGgIY9nDAcDRexlE0RPwe0OnOMwrdtsXrDmQcdgO/kEzOOIUfkk1iOZW13/ly/7gP
    +gRMlpnkRglTnBzz7wBnHc6M7FBYCZNaz++ritpB8AYCOCAu9XOY0SOSwvN0CQX7V/iS+s
    Uj5QdevZEzawtX2Dw6M+igp+xJRYZA/L0m++i+CFC0KgHvxCNtsTzTV62HpMBHOimopcY6
    ujZLebKlJGXzXAhVbsJluy+N5EAVNjQ0qVk+T6VNLZbb2QGEMDYms0JzsYppT7u345krDh
    PNaicNrmoeNI14Hq4KwjjGXTXxHk9RZroVufzLPBWqKIMmeZBqm6YgZliQugYQA1o8YGJM
    UHWC8eITx5EOWd3dnMGVnhm7DPsxDs30xEfaoEjl9oeJcBObGYxgcUT38ZGFDxnQ8UuUm2
    asJ7cLuU6Cn6Kfl8SrYAUMqIUiV1onHolJPrVbpvkBYvWWU9TzPcducV+5ErrvXoe5Km/C
    FhxzbL1mDSoWfLueKYitOvlhDPWlQJ2SkUF0DR9gHyMFO95v1yM0nZXHAZ0L/DEMUe2UJQ
    pvsBFF2XRTOw5HSkipPdOPe/IfbQjR88/LkLtDUOH7lD0BtZxoRI+mYl3UJ6t8YvbfBagv
    aucWH6gdktWw1bA1cEV0HdwOc3IoaOXqdYzOzIGoj7cSRsaFMCCnKp/uTR+Q
X-ME-Proxy: <xmx:XCkXa_aniemxz9hgS0ofeNpP5FA0XfGRXot4_QUQmou25V-tMpiNBw>
    <xmx:XCkXa_KQvogLmieVIVnRRii9ELXeUVZsAWL5RNL2ZrfytnK_qNLSCQ>
    <xmx:XCkXa61SOhgs228hhqnoPvnTDc9uZHeFJk_CPSR3dYcD1cFB6b9khg>
    <xmx:XCkXa9g3Nzq4v3TYyajCsnMvNNn-5zTj_7XTdZvJaUvX8omJdBw1Rw>
    <xmx:XCkXa5wZoQsVnrOCp3dccfbFX9NsE25CXdEMYKQXSorZe5FT_1hCt_Aj>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 37B06F60088; Mon,  7 Dec 2026 16:47:08 -0500 (EST)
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
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:47 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org, mason@kernel.org
Message-Id: <20261207195925.14861-8-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 7/7] selftests/bpf: test untrusted task pointers
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Check that the verifier rejects programs that pass a task's real_parent,
parent or group_leader to a helper or kfunc. Also check that programs
can look these tasks up with bpf_task_from_pid_rcu() instead.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 .../selftests/bpf/prog_tests/task_kfunc.c     |  1 +
 .../selftests/bpf/progs/task_kfunc_failure.c  | 49 +++++++++++++++++++
 .../selftests/bpf/progs/task_kfunc_success.c  | 22 +++++++++
 .../bpf/progs/verifier_kfunc_prog_types.c     | 12 +++++
 4 files changed, 84 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/task_kfunc.c b/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
index b75fac0207530..9dd4985e1bc86 100644
--- a/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
+++ b/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
@@ -176,6 +176,7 @@ static const char * const success_tests[] = {
 	"test_task_from_pid_current",
 	"test_task_from_pid_invalid",
 	"test_task_from_pid_rcu",
+	"test_task_from_pid_rcu_ancestors",
 	"task_kfunc_acquire_after_spin_unlock_non_sleepable",
 	"task_kfunc_acquire_after_spin_unlock_explicit_rcu",
 	"task_kfunc_acquire_after_spin_unlock_preempt_disabled",
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_failure.c b/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
index 12c8ac6099cae..a825500e00a4c 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
@@ -316,6 +316,55 @@ int BPF_PROG(task_kfunc_from_lsm_task_free, struct task_struct *task)
 	return 0;
 }
 
+SEC("tp_btf/task_newtask")
+__failure __msg("R1 type=untrusted_ptr_ expected=ptr_, trusted_ptr_, rcu_ptr_")
+int BPF_PROG(task_untrusted_real_parent, struct task_struct *task, u64 clone_flags)
+{
+	/* Once a task has been released, its parent can be freed. */
+	bpf_task_pt_regs(task->real_parent);
+	return 0;
+}
+
+SEC("tp_btf/task_newtask")
+__failure __msg("R1 type=untrusted_ptr_ expected=ptr_, trusted_ptr_, rcu_ptr_")
+int BPF_PROG(task_untrusted_parent, struct task_struct *task, u64 clone_flags)
+{
+	bpf_task_pt_regs(task->parent);
+	return 0;
+}
+
+SEC("tp_btf/task_newtask")
+__failure __msg("R1 type=untrusted_ptr_ expected=ptr_, trusted_ptr_, rcu_ptr_")
+int BPF_PROG(task_untrusted_group_leader, struct task_struct *task, u64 clone_flags)
+{
+	bpf_task_pt_regs(task->group_leader);
+	return 0;
+}
+
+SEC("fentry/__set_task_comm")
+__failure __msg("R1 type=untrusted_ptr_ expected=ptr_, trusted_ptr_, rcu_ptr_")
+int BPF_PROG(task_untrusted_group_leader_legacy, struct task_struct *task, const char *buf,
+	     bool exec)
+{
+	/* The task is a legacy ptr_to_btf_id, but its leader isn't. */
+	bpf_task_pt_regs(task->group_leader);
+	return 0;
+}
+
+SEC("tp_btf/task_newtask")
+__failure __msg("R1 must be a rcu pointer")
+int BPF_PROG(task_kfunc_acquire_group_leader, struct task_struct *task, u64 clone_flags)
+{
+	struct task_struct *acquired;
+
+	/* Can't invoke bpf_task_acquire() on group_leader, which is untrusted. */
+	acquired = bpf_task_acquire(task->group_leader);
+	if (acquired)
+		bpf_task_release(acquired);
+
+	return 0;
+}
+
 SEC("tp_btf/task_newtask")
 __failure __msg("access beyond the end of member comm")
 int BPF_PROG(task_access_comm1, struct task_struct *task, u64 clone_flags)
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_success.c b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
index 3ba739f308377..a1216d1b83c68 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_success.c
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
@@ -374,6 +374,28 @@ int BPF_PROG(test_task_from_pid_rcu, struct task_struct *task, u64 clone_flags)
 	return 0;
 }
 
+SEC("tp_btf/task_newtask")
+int BPF_PROG(test_task_from_pid_rcu_ancestors, struct task_struct *task, u64 clone_flags)
+{
+	struct task_struct *ancestor, *t = task;
+
+	if (!is_test_kfunc_task())
+		return 0;
+
+	err = 1;
+	bpf_repeat(100) {
+		if (!t->pid)
+			break;
+		/* If this process is gone, its parent may still be there. */
+		ancestor = bpf_task_from_pid_rcu(t->tgid);
+		if (ancestor && ancestor->pid == pid)
+			err = 0;
+		t = t->real_parent;
+	}
+
+	return 0;
+}
+
 SEC("fentry/" SYS_PREFIX "sys_getpgid")
 int BPF_PROG(task_kfunc_acquire_after_spin_unlock_non_sleepable)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_kfunc_prog_types.c b/tools/testing/selftests/bpf/progs/verifier_kfunc_prog_types.c
index 1fce7a7e8d030..397b391d43136 100644
--- a/tools/testing/selftests/bpf/progs/verifier_kfunc_prog_types.c
+++ b/tools/testing/selftests/bpf/progs/verifier_kfunc_prog_types.c
@@ -63,6 +63,18 @@ int BPF_PROG(task_kfunc_perf_event)
 	return 0;
 }
 
+SEC("kprobe")
+__success
+int BPF_PROG(task_kfunc_kprobe)
+{
+	struct task_struct *leader;
+
+	leader = bpf_task_from_pid_rcu(bpf_get_current_task_btf()->tgid);
+	if (leader)
+		bpf_task_pt_regs(leader);
+	return 0;
+}
+
 /*****************
  * cgroup kfuncs *
  *****************/
