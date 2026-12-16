Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451336;
	b=N6ue6bSraByMr9mNf382lBGgG+BObvIQI710wRlbsrbQVtJEjCA1uYIIdEVn81/vA5DB
	 gEIQtyn3uVSWySNAKO/jV+1dxr3VmQneXYDdhcpJ6nYiV2d0AWlhGjrxcqmUIUa/kK0ZH
	 vx2lOq1HoXN/e70yKP/ympk/46zdMyeZBt49ge9bGFs7MnUwHk7ubX2HLgezrjymllfSd
	 kSohVQW00+oGrpQJpj8DaQ5PTYcFJrn4r5IyknR5Lnullg1z145cLTPW/lWSF/ejUiBKz
	 jR9I82ES0S8LP4Rc+sWygZJdluTkKI42XDpYIGmbWRg5m1UTUPejKRXO/6QeQiOgGxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvaBE3Z4mN5Qyql/H3Vh6dKJtGe5cRX10Jcb0PsAJl8=;
	b=w3bRzS5Z8ElVndKEqxpuVmNAPNFs1lVuDmbExsJ6Ei8BUAMmvnAgRW1d23Lg0+yhq5H+
	 xpJ6SVMj+1N+za/WLL4kt5FzrdzK4Op3sHxO1zGHTENAi05S5w3v1RyEIe9xuecGRuNt0
	 goXGG6EARElJC36ZTeP6zUYJqNt14uppWBjj6bFRAJ/CIJ1ydM0g/0NahuRag9/xUz7Xj
	 QkF7w+zn9/5TfPh1YIinENLWCBFTcXC1p2zFW0r2IqgjelfBTBlcDcMoyX74wp85xNVu8
	 20rwV8744H0b0xKbCoPO3mA6QUWoK1OlPrzXxNioJR/GdFWaDSfVsgw1zHugHR/IY1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xci83TLH;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC47A606A321
	for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 20:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC47A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xci83TLH
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so6571057eec.1
        for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 12:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451335; x=1798056135; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvaBE3Z4mN5Qyql/H3Vh6dKJtGe5cRX10Jcb0PsAJl8=;
        b=Xci83TLHEtmL1l6xDqDLai/s6fjXrJjU06VbFJ4NSgb779G1p8oEISgywSa9ckHoaM
         Qxkpw5w5BnsuxSDKmzYLxDuFUkViv5HChjpZ8xWc7y5NEQOi0Tn39acUZfSKzxR064lj
         +HNVUVvAy6PMEJUs8nL/s5vF6uHAr6TZnxroIqghf8zJoJ93tTMO59uQr13YSB8fTfdz
         wSRk2Vfxr0nkH/hdLtfdBo0xY0BOLwcNbbiebrTcZcBlcOXfrNbwy3RfH2V7/59KEnqE
         6COSoEC3/0nHuQ/Uo+c23LlCdPCXu0VbZzS2lzBM7iyddmgHCCPqkiiVCYMAQvbDeS6I
         w85Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451335; x=1798056135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvaBE3Z4mN5Qyql/H3Vh6dKJtGe5cRX10Jcb0PsAJl8=;
        b=DO4qJHansyM5xIXxkUKQSPCwnCUtg7R+IUcfaBD3zbKTFs0ei4ESM/10ut/V33YYxB
         LAhHwL3eH8XfL9ISHrs1cvgWy1hKF2DbIoWy4toJQI2hJBYjmAK4bRajN/rVmWNV8Bvh
         60f/ozB9XbOWa20eIWu9CeZf4nTo9JPSlVJve1cqvUqjJ+tw58lDPVuNvMGGKdGdWqUJ
         wwMcYhj2l4DIk4rVa3y7AICXoPm6DyQCi575tzdgqtyBANv18F3p7Nd61v0hpY2h7f+p
         WNeCK1/pfamk1/XGR1WRCBODIm/Ba41Y4gSupRRJtTxll8ev/mynF+nKFfim2prRG2ce
         J3Kw==
X-Forwarded-Encrypted: i=1; AL+hErFLn7vmQML3odx9sk4RMyHJqEC3PvKwFXVSZuuFWx2OQe+zlRZSufoFdpDUiYX9JixFZzj9HOOFKD0=@lists.linux.dev
X-Gm-Message-State: AB4q+uF/cN34hgEE6OF5JRwrwU5nfcM5LeisYUuxvVmMGpVb/VWACHZc
	BYHEkdLHec0RU76+d7ynd/SixRZnsYE9nuppB5BEuh+G8cL/v701/bEM
X-Gm-Gg: AZFdTZe1lVijeDJRiotfOSXPUpd/y5FtA1bNMsh5Tf5l3mgilDU1LQpV2ECAXMlkui2
	Vj2dqQRWutczK7SCO+8eXAMhKqs2gOy87n5iq39o7HRakYaaXyix8tbzGLlSJrU2657zOWBwGJz
	WqE6FaT4RpfbIeeWI0g+KwPd0RoQmOcquywAyZ+eihGEL6+LiwWFYF7Vp4V54y73UhozSuQNrfP
	SoOfTmQ3tnUKbCanV3LPfV8W4NV91gcvoRDg8h3SZGIfPb/RN0Dkwipa5prpBb36zzM8rfcoGvT
	gIrKhdDZUxxSr+j98tCu3vyMTH42yCIXmaCTBoOOU3YANlTuNZYXA5ZGaME0zuI97TUVeLH/+l4
	QXjEc1weStATW1mMBhTAQ6hA5FUp2MOwUmUnT6edcJLE4Ov80iUJqP/060IBh+5zCIVm+AiQ8ZY
	vk3MPTMT7VV6aagS1kyRg2a0M7RA5xkwzFAuoiG8zp6i9lHZHfFz3AvDO4DvHcZuJjRi7Mnyze+
	DJSI6AtE23dsAwUADgLu85MRTDZBWQIvM6GRUiWV+cuMdr7hMMhJJ7HYkZ65IExcT7GDG/kYQ+e
	qcu024CxPftm6K9IOASwzfEsznv5DOZutPEQWAf12UYqN5HA+VAzxKwN57oDHs8d5H2dnl/Kath
	5nujqXvcr3UuY0gK0UqPNRMt598d85215aQFlXBSdBa/9uTiBlPRlRT3FbYFCENxFouptOfoT0q
	yjDqn/aBso
X-Received: by 2002:a05:701a:cc55:20b0:167:d73a:e994 with SMTP id a92af1059eb24-1b859cca970mr3920222c88.24.1797451334627;
        Wed, 16 Dec 2026 12:02:14 -0800 (PST)
Received: from mx0b-00164701.pphosted.com (68-181-17-225.usc.edu. [68.181.17.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12955554c88.1.2026.12.16.12.02.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:02:14 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Justin Suess <utilityemal77@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	Tao Cui <cui.tao@linux.dev>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] tools/sched_ext: scx_flatcg: Clear SCX_WAKE_SYNC in fcg_select_cpu()
Date: Wed, 16 Dec 2026 12:01:44 -0800
Message-ID: <20261216200145.99303-2-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216200145.99303-1-alizademhdi@gmail.com>
References: <20261216200145.99303-1-alizademhdi@gmail.com>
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

fcg_select_cpu() inserts the waking task into SCX_DSQ_LOCAL whenever
scx_bpf_select_cpu_dfl() sets @is_idle. On an SCX_WAKE_SYNC wakeup,
scx_select_cpu_dfl() can return the waker's CPU while the waker is still
running there, as long as that CPU's local DSQ is empty and some other
CPU is idle, and scx_bpf_select_cpu_dfl() sets @is_idle for it as for
any CPU it returns.

Two tasks that wake each other through a pipe can then keep one CPU
busy through its local DSQ, and dispatch_one() doesn't call
ops.dispatch() while the local DSQ has a task. Tasks waiting in
FALLBACK_DSQ or in a cgroup's DSQ that this CPU would otherwise pick up
wait meanwhile, and a task that may only run on this CPU has nowhere
else to go.

Clear SCX_WAKE_SYNC from the flags passed to scx_bpf_select_cpu_dfl().
A CPU it then returns with @is_idle set was idle and has been claimed
for the task, so the local insert can't land behind a running waker.
What is given up is placing the wakee on the busy waker's CPU.

Found by model checking the BPF program against a model of sched_ext's
dispatch rules, then reproduced and tested on Linux 7.3.

Fixes: a4103eacc2ab ("sched_ext: Add a cgroup scheduler which uses flattened hierarchy")
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
 tools/sched_ext/scx_flatcg.bpf.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatcg.bpf.c
index 1d168d4922..e08b73fb02 100644
--- a/tools/sched_ext/scx_flatcg.bpf.c
+++ b/tools/sched_ext/scx_flatcg.bpf.c
@@ -315,7 +315,15 @@ s32 BPF_STRUCT_OPS(fcg_select_cpu, struct task_struct *p, s32 prev_cpu, u64 wake
 	bool is_idle = false;
 	s32 cpu;
 
-	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
+	/*
+	 * Leave SCX_WAKE_SYNC out. With it, scx_bpf_select_cpu_dfl() can return
+	 * the waker's CPU, with @is_idle set, while the waker still runs there.
+	 * Two tasks waking each other would then keep that CPU's local DSQ
+	 * occupied and the CPU would not call ops.dispatch(), so tasks waiting
+	 * in FALLBACK_DSQ or in a cgroup's DSQ could wait indefinitely.
+	 */
+	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags & ~SCX_WAKE_SYNC,
+				     &is_idle);
 
 	taskc = bpf_task_storage_get(&task_ctx, p, 0, 0);
 	if (!taskc) {
-- 
2.43.0

