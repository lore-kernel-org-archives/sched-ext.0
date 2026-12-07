Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680005;
	b=ySWB5MSQyYPp987A1vDDia+bSTYo0sLaS6jluymS6JT0sDntnACDmWwgAiOHcubR5jm4
	 Ml7+DHc+c/NBV8kLxVrBBTp0ri1KOEXCBR4lncqeLEMMs3mAhRNI4/fNG5uj+uYN/ONcX
	 XRJl80QQAX8mdLl1cda9SOHINi1DOY5QB4CdO4yeJgFdA30B1poqkAFH91O4C1uFKUkgH
	 RxufuU0CoF2jbEPq1/bthimdAqyjUo5KzNTfBTbqJs/66RWU5UBidCw8CnSUgZJNHATdh
	 yN+Br+f10nVFDtMSLvzf19Vuw7eGn7TOnXNgVNfnWrAUK89iowbUQwIOEXEgfKpLAkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680005;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=68ElJKDtRq5s6gU/NfOfdPRDykXShyjIpr56kYRARtA=;
	b=tQbMa30ZvbLLzXIWSoLSzN/yjivX+bm0A/+6wklOwndXJfreqE7w+V4stgdVm2SBAT6s
	 8HeG5shBdv4qjSVoTqoIwduK8Kfi1LDvD/c2v2E0hFoUbvaox2FMMqAFjnxBZkxqK1nPh
	 4m9p+fbAk7YFEM7CZBmy96lpELzAXbvIjYLcu1lnQworjO3VcpWkpbIarB60iWFsp3uvh
	 CY0RFTeiE2TXIwzZ9aaOP9Q8zJyxmlhi6tpcSRzK7eEXmfppJ2E0AanBd+2vp+ZQOh0fl
	 oEFb38eJVOuoqzvgmF/veInnhLxTCDG1xGOk6NEzeaie+HfQFcYmOUeWUW2AwBsze4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYZ5t0c0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDEC606A687;
	Mon,  7 Dec 2026 21:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYZ5t0c0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6B381F00A04;
	Mon,  7 Dec 2026 21:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680005;
	bh=68ElJKDtRq5s6gU/NfOfdPRDykXShyjIpr56kYRARtA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=RYZ5t0c0VJdtkA6yRZGjbef/xrD/Pm8PDWGiIl+TgQuU3D51l//2NJXHPD1vng+rJ
	 8jLH2Mucj+iPo8P1qqYn/Fb35om7cI5eJHj7uHgeOTp2DXwjOeUIuzwYFJqGjtLK4c
	 UaUaQN9rIdw5EXajO2ca8U2tKHMzJVIt+fbRJUW5g4MAVJLxHkNZ1Hax/3gKifWCNK
	 967u9Wb0xeIVmhJMu17kdS1xNJo1agBfHGy3Udv385y/7Cy50qhMo6csHXQe27nIO8
	 UHlCJeVAbK1kwPzU4CvLHslkallWF2YMlGp/f6GshNNwOJu9hn9S+VtnF9mPtY1HvD
	 qnmhYwY5nMb/Q==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 7B657780043;
	Mon,  7 Dec 2026 16:46:44 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:46:44 -0500
X-ME-Sender: <xms:RCkXawV2AsaL1jEOurA_zirNE0nLqlO8LINDCZPuutazTzIvWlwSWA>
    <xme:RCkXa_aRP4Od8K8a6XJBPDJXwuL01elURqCabLbX0ppQpgsAl8j04j7Xww2nBW8Uf
    B5qKI83TWx37igKxxrOV1iYtgAtgsTSea7tMY65-i8WkmZe_iG23dc>
X-ME-Proxy-Cause: dmFkZTFCbm54guxZr1FjKP+mPQ6wfhZ0uJ5UKpKjudc6fQUQDqKh2POLXuBxmOgQWYQA1m
    ZyOF5eMWLoW5nPKcoUNtlcFfgWvNaXDGpKolZE2UoNMGpzN2Ys8C5EWGV8MHc55V3TEtEX
    Fp/FkPV3v6QleN4Wc0ITt8f5uqEpHl7Elicz5ZszhbMKYHqzZBGqErHu96WfzAuS2UpsoT
    BzYJ8f1ZwgBS1Ub7aGHueVe/1bm/DnNrdEBBUyw4axe45jlWChWQ9oG2Wm8lXeAgyF7RoH
    Y/yZfikZoQXbvX97L7WPiGcGM4A0DZnSEB89j68hirVKGBzahS8EChssIbTvz7SnFrG+Cr
    yjsMB6vCEZNuDGHP3rFkLbFO2rLC9sq5lrTcoGnru8SWzacV3OALxKotafxi1+Ta0cd7Hq
    x2LDAR5S3kSqdhikvCvcBAyZh+9zgZb1/Uli0uBlNf1Zv8z5J8hjknwOHQ19HJQgvRR9KN
    85Jjhz4aV1VqF0ozP8toYLAFBGfnPMpSDUKUvdKhdJXRQ+0p6TdcdnK4lfVNZzRLvKsFEF
    Oj+6DOiZm9ccQuDIO6uAcWS78xPSfESKmquYN8HeQ1RyMMrLmu4jW8d/iBEHpSXCuIEga3
    jfI8Ir4KuyP9JNIsd8BDzLO+DFvKdXk4LHGL6LdtXEWiCxlde672ersf71SQ
X-ME-Proxy: <xmx:RCkXa3yDdMgCZA-gbVWyQTS7C3rEEhhMWsxCMME7gXySROQdkvCbTw>
    <xmx:RCkXa2-T0vMyV2GGuZrKt8JeRgY6rEP2ePr9pTLmmeouJBSefARvAA>
    <xmx:RCkXa3IWEXOG_fauWjeKv_6mqQoH9QmVtoDz_nmC8oAi4riWmqysBg>
    <xmx:RCkXay49W8DOC8uR823mniaZ9jKvc89cu2mgNu-NHS53f5vd9k9ENA>
    <xmx:RCkXa0vQS4EdNOsfzzpsRaq-AXM4yPatSMuIOeeDm53rH_gyXCHHukcZ>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 3822DF60088; Mon,  7 Dec 2026 16:46:44 -0500 (EST)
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
Date: Mon, 07 Dec 2026 16:46:23 -0500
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
Message-Id: <20261207195925.14861-2-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 1/7] bpf: don't let the task iterator reach freed tasks
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

BPF's open-coded task iterator causes a use-after-free if it starts at a
task that has been reaped.

bpf_iter_task_next() follows that task's thread_node. But nobody updates
it once the task is off the thread list, so the next thread may have
been freed. The same goes for a new task that isn't on the list yet: its
thread_node is a copy of the forking thread's.

The fix used here is to return only the threads that the process still
has, or only the task itself if it is still being forked.

Fixes: c68a78ffe2cb ("bpf: Introduce task open coded iterator kfuncs")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/bpf/task_iter.c | 4 ++++
 kernel/fork.c          | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10be..8cead81be5867 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -1155,6 +1155,10 @@ __bpf_kfunc int bpf_iter_task_new(struct bpf_iter_task *it,
 	else
 		kit->task = &init_task;
 	kit->pos = kit->task;
+	/* The next thread of a released task can already be freed. */
+	if (!pid_alive(kit->task))
+		kit->pos = list_first_or_null_rcu(&kit->task->signal->thread_head,
+						  struct task_struct, thread_node);
 	kit->flags = flags;
 	return 0;
 }
diff --git a/kernel/fork.c b/kernel/fork.c
index 6d7ca36f26117..000afd2450fd2 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -968,6 +968,8 @@ static struct task_struct *dup_task_struct(struct task_struct *orig, int node)
 	tsk->task_frag.page = NULL;
 	tsk->wake_q.next = NULL;
 	tsk->worker_private = NULL;
+	/* __next_thread() returns NULL until the task is on the thread list. */
+	tsk->thread_node.next = &tsk->signal->thread_head;
 
 	kcov_task_init(tsk);
 	kmsan_task_create(tsk);

