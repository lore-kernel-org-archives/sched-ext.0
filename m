Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765300;
	b=APsI6Wg5h6ctdjxoypo+ksulOUPT3Ycn7bXHUeGWnkG0Xsi8aZyITd7LodvR2WYnZBk7
	 hTij1E9iLhwnUWwgObdMBNpTMvccU/sQnBryUIxfxfWJUmY3MYBF2lK3rIcfGLhiiNoM+
	 rE86HDH8pLGqUF6UgzZGBPepB3RNM/MDNeMlpVYGCZfsYsq8ixSQGatytXShR2oCiKpDx
	 x6VW3A3IyaiwYZdpUt3qdgtQrBA3anQYKQMVml34Dw2d7fIuiBY23W5vjCHBCK382uAov
	 kO8VtEW945fDqq7kj3TqxfsGwp7L3D4DFlFFW9N1EtFx0NL+jyURWKYtHTF9KE/NDog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765300;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=6e2D41TgB4ZEPtf/aGVnjw/uf5iPjtKcdylqxsVam70=;
	b=ox8sFR6W0wCVbKQjKm6eUm4fYiZWJTTvnD/G1l6GWaDcSwoJdY+riD5T5EtHbbJ6pHfe
	 Gz+vpagrPfeMq514wB5R6jPJJ5aU/SFmEn3UgYrcXGIKQ/Y5fqFFTeDl76G0DC5QAqQMy
	 rvPKoYmp0rE5fU17Zavw+J44ZCY4zFaDctX17RA0IOOP7juz739+mTUt5+8SQ1HzeYqpK
	 YgOxr8/bt09FmwBlI+iaBARulVWE4236358kNv3np6JaeYPkfLssWXDv+xJkBIq2XfNuO
	 2VgE6HIx6ri3TC6xZi+gwH2z0+Q9y/p0xbX2MDpPQIhUZRUR5SObuUqvKHQ9WlVjHMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxAl5YBp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DBB606A32D
	for <sched-ext@lists.linux.dev>; Tue,  8 Dec 2026 21:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxAl5YBp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A3C81F00A04;
	Tue,  8 Dec 2026 21:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765300;
	bh=6e2D41TgB4ZEPtf/aGVnjw/uf5iPjtKcdylqxsVam70=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=WxAl5YBpjXGJMkYm9eCOTJX1tfx3DNGUtP+dLJrIikiolGMogsR55TG6fYCIf7Nfs
	 qTfK+C4Dqq9XZ3QQA8ckVfA8vzdwMiTnGNozWCrbtAcPhAYksqucZxiNKoaVgCpfLP
	 eWS4UR0i6+s+XU1rT1IbNgiVDzu8t2SIySvRz/RAaNxB5yJniUSvcY6F/sx8dZukvQ
	 /TNxfnrsAYZ4qxOM4n5UdGC56bKF5RBQay5lVkGMUHfeOQhrPOfypskVoliooJiDxR
	 fixTcrV8oFXcFUBbQ0Vhd+zSPnaKW0F9XWFnav44q4zgw/Dbgm6ErVfZyaUshQAPsc
	 P0AK4vaIjn4aQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id AB220780043;
	Tue,  8 Dec 2026 16:28:19 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:19 -0500
X-ME-Sender: <xms:c3YYa6skc5vvh9HKlsS1H2kQf8fgwyUaLAB_exzQpetf8ln_SrHNLw>
    <xme:c3YYa6QSK5bxHqloDgmfL87oS_CZP8BhOG_CytQ5P_1UechuBePRTbl6wj9k0lqid
    T_speA5m21p-slo4SxLq4yu4EFqp-8G3YIuTc9OC7gHEGJ66fxdeos>
X-ME-Proxy-Cause: dmFkZTE/iz5OJ5E3MjO4hyhU4avW30N0CXw57VdXhScMelOaPAdQdI6+JEcuIukBR0m46f
    MQim625Yjz7k5lPYu8NtQ2k6XKX4Ajvax6OjLbxHvPWQWOGnqp1jm80PzFJzGqRnm8j2tt
    I0DjM2jgjISggwZjU9BxMsfpuK6geqTgk3LUKbSDTRXPZM7vO4aEA4egSR2Xe2KrdKWQtl
    M4j5tOs1KzINV5noCVj3H01stGMGlRRs/71GSMeAIZyAT23pwY71EP6ywG0rO8YfVqx+iQ
    RnUOb4dgLRFmE3K5XsgqlLE2XR1Q2H0WmiXPSLOTTDIwrfXmkCPwj4QkRVIj5FYZr61pfG
    nYDOGN5rQh4qbjpZl79yUfoE74GAZGybam0z1mPUXic0urWjAJlc0GqTTWyWXAZLRIaUaY
    0P2uAFGt7qM1XXhooruIMNgLZliy+imTxu/QO6MEbhbReSykhldl/B65l4xSE4g5CzF229
    68K3+s/XfNSxHVaCtYinhvHqe+0Tadyb4iUwICKmlNfJqcJ2EomHSVbjN/wMbdS+gZU9gU
    k+FUOofIeqm25FgOQsAZAmlnCYrIxoEFgncAMH3PO4F1T2d297LJTxepjPXd5uRucW4Cir
    YLldYlIXzQ5LqGyVy2W5LvwzMyX1bxmGwdNI2/MN5DBSn4L7XaURDggKyteA
X-ME-Proxy: <xmx:c3YYaw6HRYNEPyJnysuYSuCV-2jFKRGXls9T5RxHO92gNMN-UzqwsQ>
    <xmx:c3YYayoeTEKhUvstQHEF12kvQPkEVMarUfhhv4MmsR-eVAs081oIsA>
    <xmx:c3YYa4XD_wX6-WZebJyw2j-dcU-UV3BPqXDRXll8gufAP58rkhlrGQ>
    <xmx:c3YYa9BTyjGuvRma4fllEbkDsecwvMrtc5BlOlmlVp1oYOqXJMmGQQ>
    <xmx:c3YYazTSBHnPC7pjlV1uFk1DCrCdSkqqkzShOS9VtmLa9-WtMWdnCIvS>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 521F2F60088; Tue,  8 Dec 2026 16:28:19 -0500 (EST)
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
Date: Tue, 08 Dec 2026 16:27:58 -0500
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
Message-Id: <20261208195337.14861-2-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 1/7] bpf: don't let the task iterator reach freed tasks
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

BPF's open-coded task iterator can cause a use-after-free if it starts
at a task that has been reaped.

bpf_iter_task_next() follows that task's thread_node. But nobody updates
it once the task is off the thread list, so the next thread may have
been freed. The same goes for a new task that isn't on the list yet: its
thread_node is a copy of the forking thread's.

The fix used here is to refuse such tasks. That includes init_task,
whose rcu_users is always 0.

Fixes: c68a78ffe2cb ("bpf: Introduce task open coded iterator kfuncs")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/bpf/task_iter.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 4ee51743d5395..89661d74df92d 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -1161,6 +1161,9 @@ __bpf_kfunc int bpf_iter_task_new(struct bpf_iter_task *it,
 	case BPF_TASK_ITER_PROC_THREADS:
 		if (!task__nullable)
 			return -EINVAL;
+		/* The next thread of a reaped or half-forked task can already be freed. */
+		if (!pid_alive(task__nullable) || !refcount_read(&task__nullable->rcu_users))
+			return -ESRCH;
 		break;
 	default:
 		return -EINVAL;

