Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765339;
	b=ErxBYD2b0spNJHSgtgTv1bGGWSntGiovS3/0KECR3KVA7Pskkcf4EWL5tZ2wgRd7iVOB
	 KEmwpyarwQMdM/47+pRoPj9adf36/EV/z0rYVrSXfnAArgvJM9LIr4lUqdAdFfoC6FIGz
	 zxPpwpjRgeh2hO9WMf5IdcERYvjO2row0WcDr7vg0qYObbOQRKzyOnELLklE4UsVXyjtV
	 QZYOfARx2KMm+rDWUuJO2GZCpLuyIujSy+1EaL21UPurpsUPsV9HPcxoauE0/RhA9rLQg
	 zwsOVV+f3O9Gq1OuP7oxc8a/9U/RGLZGDe4yz8UDT6ihwbX1G7N8gBmfsxLRS7thyEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765339;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=jDBxDm1HLkz7+voTc2XvhLed28TaUs0eBgc75TwJ45Y=;
	b=zYsjiJkFoTSh+fj8M5prqoTpZTXiPfB7nHHACQe4L/6z1Lfnq1G+swz5iRmQYy8hZP10
	 dXr9BLn4t7Fuilj5riK1h5bezeOFDfppt49bBcVniR9fBAFb2IU8RzDqoc+qCE+HSbjNv
	 WuO/nbKgGEDPIoLLkh1C0uqQYkRqwaPaT6o8Cx4Qs0kOOzzT/MXa5ENkUc3+1SATYvOkG
	 RaDQNAVTms1SaNU/iMvvQbgizOC3Xk/TgdLFI5yY1Ot+EqqqGbBZjzE5YPqaOWbozppId
	 RABo3QimnsCsXJEqlBqWZnYW7Qoi3HMqxAE1/w1a2ls0rfEXyWxHuQdlYGL5MOtxg3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5fF3Q7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187D7606A684;
	Tue,  8 Dec 2026 21:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5fF3Q7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8981F00A07;
	Tue,  8 Dec 2026 21:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765339;
	bh=jDBxDm1HLkz7+voTc2XvhLed28TaUs0eBgc75TwJ45Y=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=T5fF3Q7UihXOgNiPLHos6+x0D1esRLw2rXrvISOzrJw8DVcHPuvaMpZHvHhevbxq/
	 Df6o9XALyTD4curdr7ygrt4mdTsJ/qpU/REpJdFWvYRIHlM3oA9UczHH2rP+k/09kC
	 3GNlsUx3VPzN/8WrZedA//sr5WhIBpwH4yx15aqdx3T5RapOIHWIY+pYsNuyPISrSX
	 qaRdiiQ7h3JQmOW8Q9dtYdG/g9GCpobSumoZ5Mr484KehHrNdHj6i2pHVQt2Yr6wdp
	 +sTEV/FjaOiPmtZwJYLruAFVSDvRROSligAklS3XF3oqZ+MoqDn8Kcj7gOwdrXqHFk
	 Eh1/hHtCfPGQQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 27432780043;
	Tue,  8 Dec 2026 16:28:58 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:58 -0500
X-ME-Sender: <xms:mXYYa6NHb166hXAk8UjNUyqnRyJUyrwohrxZZiAg-2ycCqsLsrljAw>
    <xme:mXYYazzGkG9_sWHDHvnzU3ppHWzZwMzGXyF3dY_Cw_UXC_wlVzfvUU4S5h4ahy7fi
    uz2l6muwnZJ74UUl6QabWSmzAMEsJ5TUYZBqomCbPxWci4PMAaJ0e4>
X-ME-Proxy-Cause: dmFkZTEIFCQqlyqK6TrlgrQ0k0GYCZ9KGsUifZK1g5ceTfVhsINUfBythkKt+3xOF0O3AB
    q3sZ3U3CBlC3T98sV/b6bB1b77Ulsb7y/GruKRpUKcxu9+qPBXO9YbdPGa8gINyDh+2vLV
    Yi3BThI0hRzTED3DyKCrg4ofhMG9Ox+N6OtRlaYE6kUcHFt+3RxpM3/LJejSsXzXApIwUF
    NXUkMDWtPxFsje4j3xlwQLftdbpoMjRhQ1DGKOqqIAUYDwUpPohjiD+cZ8/EbXiLSDAk1c
    mkfOb25DXsnZo3ja4b9PWXY/hTsvqkJcIqTlNCL+T9YoGD1sbLe+gPY6EQMGh5SAbRgoeP
    YADtwMamtLTM5l0O5C9Bf7a4ud4jseaULOHm/ehokoxh/ynO1uszuqy3vTA+HHWwQchpMD
    R4xwOgjdo3exXVsvYUknt6tzrOBmPJZNG1Cmx2oTipuWfYJ0gc0Xllj7NAy+hrJDGRPJfX
    m+2dwBLgk0s/0/mv4ghvEajPPCYz1hf3NQUx4K+kZ//HkRxg4dVlpiTbTzT4OdkpIoX+aZ
    rXkbaN38qVjd/UQTE5q9CriBTAKB8EmbUWGJ4rqTbCSjW8RdL3N1nJrOi8AcMfJ1YiTsVr
    4ttnlukqrKYrz9xyk8ATlaDwjGLEKXY2/TGz+6FjDTNxl/+zLCdRoDULFd7g
X-ME-Proxy: <xmx:mnYYawbS4I4gLpwA0X4WbgILcMFLA2NdQErM0yWQOZeM8AHyoGW1BQ>
    <xmx:mnYYa8LZZeWYzpL_WzUvVkaOTk80VsLa-MO1x1gMIzA9JRvv2q2QFA>
    <xmx:mnYYaz0zn1aBheJ3mHi2DT9KTDwsPlQgO23Kfu4WsM5T-9esQxI16g>
    <xmx:mnYYayg1rFGO5RVYSWpWLXMHsxFGvZMPPKstc7RLEPt_p_QE8lzYKw>
    <xmx:mnYYa6zUxgld_A_zeMMqpX_gMIPois8wCKxtbD9k68LB0YQVLlq6RbGJ>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id CCE17F60088; Tue,  8 Dec 2026 16:28:57 -0500 (EST)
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
X-ThreadId: A62GmMU3vmcs
Date: Tue, 08 Dec 2026 16:28:37 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 "Rik van Riel" <riel@surriel.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
Message-Id: <20261208195337.14861-8-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 7/7] selftests/bpf: test bpf_task_real_parent()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Check that the new kfunc returns the parent, and that programs can pass
it on.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 .../selftests/bpf/prog_tests/task_kfunc.c     |  1 +
 .../selftests/bpf/progs/task_kfunc_common.h   |  1 +
 .../selftests/bpf/progs/task_kfunc_success.c  | 23 +++++++++++++++++++
 3 files changed, 25 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/task_kfunc.c b/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
index 30d403028f984..b2be4701d08f7 100644
--- a/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
+++ b/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
@@ -175,6 +175,7 @@ static const char * const success_tests[] = {
 	"test_task_from_pid_arg",
 	"test_task_from_pid_current",
 	"test_task_from_pid_invalid",
+	"test_task_real_parent",
 	"task_kfunc_acquire_trusted_walked",
 	"task_kfunc_acquire_after_spin_unlock_non_sleepable",
 	"task_kfunc_acquire_after_spin_unlock_explicit_rcu",
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_common.h b/tools/testing/selftests/bpf/progs/task_kfunc_common.h
index a0c599b58c290..a0e39b2ccd594 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_common.h
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_common.h
@@ -36,6 +36,7 @@ struct task_struct *bpf_task_acquire(struct task_struct *p) __ksym;
 void bpf_task_release(struct task_struct *p) __ksym;
 struct task_struct *bpf_task_from_pid(s32 pid) __ksym;
 struct task_struct *bpf_task_from_vpid(s32 vpid) __ksym;
+struct task_struct *bpf_task_real_parent(struct task_struct *p) __ksym;
 void bpf_rcu_read_lock(void) __ksym;
 void bpf_rcu_read_unlock(void) __ksym;
 void bpf_local_irq_save(unsigned long *flags) __weak __ksym;
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_success.c b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
index 6545b124dee14..7e2d9397ceec8 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_success.c
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
@@ -351,6 +351,29 @@ int BPF_PROG(test_task_from_pid_invalid, struct task_struct *task, u64 clone_fla
 	return 0;
 }
 
+SEC("tp_btf/task_newtask")
+int BPF_PROG(test_task_real_parent, struct task_struct *task, u64 clone_flags)
+{
+	struct task_struct *parent, *acquired;
+
+	if (!is_test_kfunc_task())
+		return 0;
+
+	parent = bpf_task_real_parent(task);
+	if (!parent || parent->pid != task->real_parent->pid) {
+		err = 1;
+		return 0;
+	}
+
+	acquired = bpf_task_acquire(parent);
+	if (acquired)
+		bpf_task_release(acquired);
+	else
+		err = 2;
+
+	return 0;
+}
+
 SEC("tp_btf/task_newtask")
 int BPF_PROG(task_kfunc_acquire_trusted_walked, struct task_struct *task, u64 clone_flags)
 {
