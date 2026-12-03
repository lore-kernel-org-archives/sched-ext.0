Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328385;
	b=XH0Bkyf+MDN/GZKpMV4+jGne0YSQr10fK6cf5SUUTsnfA11U5fiBs/O2DUkCf7y+S9To
	 zDauABPw6PCtm1UacAZOD1nb4XAwvTQnS7ulVcRtDumcs5b1ORvrs+S/khlGhOUdzX8+p
	 TaC4oIYHZLikF8D1PenDiPUaWK6swE+VnnnMwZqmBNERyLuJivbqmiETqivUNcVoqwBX7
	 dsHbG/9lGWnxPVLaOip9GPLTiFZvQMw++JmCeaiaBIaP61w21ug41lFzRavB66Rv6UBbJ
	 WMOCzOGVzdkl/CbDe6zMxfRAUSNGzOr3qYSDtyMmo9zY77Q/7/dbp0VU9plykNkx3Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NK5QMZ/Wma9m3jlWcvv6BU25eY8F9RXU+aCRB+Gq67k=;
	b=HHvhq4hTUuWrVaNFiiaFCyedbySq6KdF87AxxkLug3tTzqbiEir5pCkZmQBEsHX8dS/y
	 UWHaGeqyMfvRdss4ZnX2wkGPWm7c/SlCWFx5mM3jE95mc5jd3kEq99DzRLir26pslXfuP
	 h/XSNLrO/KkvU92KuUxjvVfg8/G8OropwLllUl5I9432rQZam8ghLiLFqLvTIBm3KM/tw
	 pjQh7TmVV8xilTS1QYC1YGK4hP2Rp8deYj2jOHFcer1YlZmLMnBWvYgmEKIZXvANaRJLX
	 rRElbRmNaTcbk8LY+YSCiL+enuh58+Fik2donTyFYZEjAadfozXL0S2JaAoTPTQqBVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohTxvuZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A91606A68B;
	Thu,  3 Dec 2026 20:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohTxvuZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 420131F0092C;
	Thu,  3 Dec 2026 20:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328384;
	bh=NK5QMZ/Wma9m3jlWcvv6BU25eY8F9RXU+aCRB+Gq67k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ohTxvuZ5kqajN+UgpP3KBm2s3FEl1gJOY9YsF4U2OulSPQIPb+F/FSwnMwekrayyv
	 dnR7eHG9NJk3Byv2ioderb8JsO6JEV8123QvBw71fTHv/J+nIcrRNV+vB7D6nkX+ba
	 j0f6frBoQ4IJvh+NPF8HTy38RXG0B+sjLJtwMAmFT7niz2auxwyMYLNHQD025wz5cx
	 LDpvC1S2z5zLaAuGpcoJmN2ikaa5fqz8Rlzc9RErxid7tBT4OYtDJQJ960cftd/V1S
	 EByRa7UjY4YpkbSWUDxIiVY7FG6cYrbaTM2GoQIhyDbPC8r4H/GZ7eGxdwJmjaLqK4
	 G9vz7FMEg53cQ==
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
Subject: [PATCH 3/3] bpf: Don't start a thread walk at a released task
Date: Thu,  3 Dec 2026 15:06:12 -0500
Message-ID: <20261203200612.26376-4-mason@kernel.org>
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

bpf_iter_task_next() hits a use-after-free on a task_struct if a
BPF_TASK_ITER_PROC_THREADS walk starts at a released task.

list_del_rcu() leaves thread_node.next of a released task in place, so
it dangles once the next thread is released and freed. But
bpf_iter_task_new() only checks the start task for NULL, and a trusted
task, e.g. a kptr taken from a map, may have been released long before
the RCU section that KF_RCU_PROTECTED requires:

    T and the next thread N are released, N is freed

    bpf_iter_task_new(&it, T, BPF_TASK_ITER_PROC_THREADS)
    bpf_iter_task_next()             returns T
      kit->pos = __next_thread(T)    T->thread_node.next is still N
    bpf_iter_task_next()             returns N
      kit->pos = __next_thread(N)    reads N->signal

The fix used here is to reject a start task that fails pid_alive(), as
next_tid() does.

Fixes: c68a78ffe2cb ("bpf: Introduce task open coded iterator kfuncs")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/bpf/task_iter.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10be..a5f0849500715 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -1145,6 +1145,9 @@ __bpf_kfunc int bpf_iter_task_new(struct bpf_iter_task *it,
 	case BPF_TASK_ITER_PROC_THREADS:
 		if (!task__nullable)
 			return -EINVAL;
+		/* ->thread_node of a released task is stale, see next_tid() */
+		if (!pid_alive(task__nullable))
+			return -ESRCH;
 		break;
 	default:
 		return -EINVAL;
-- 
2.55.0

