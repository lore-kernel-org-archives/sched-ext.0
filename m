Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680024;
	b=Xm7crXaELaFvmpOLlbNaQAQ1Gb5LHCMNZCSXLyI/4Zgb0cCYd5l84V8aAG83ogGN/vu9
	 YOhOiTgNExP/ZXFcdZFHMUDHue/uSv3m4PEwGGKpTYpG6qRUBk+xQz5IgH6l4R7RJAEo5
	 UT51793B8dbAdT2ot9tjkWMcENWH+lMEhw4HGfT2quvtp6Q4+/kS1h7vmZ+WDEOlHqzul
	 2Y66Ly9vF0uR1Y7elGVAVELSf/aIRdVVvUD2oMOuJ6K3AFOGr7ppJFzaL8QdDZxFMbNot
	 FzEW03V1sguPav76dqdXecZx4au1xbeu2n+inmiYLW1RWAqLGu+UsrJ3vEIRx7zoP7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680024;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=6r1aYfobYrI9M300r7z1lnMBWwGEeHcDV59a9teu5mE=;
	b=agHYh2SnSlAiR4NWVKqcKj8Q23oS6mXHvwtFtEiFbCY7gs5xjGBT53zIuLBz8teT+xw6
	 iz8CICIT/4dm3L/BDGssG7Dl9/y0iiKIvw7sZ8O66EElIB7TaUBumjZWpRA0aksNPb0Zi
	 MbBeY/dTemnXqTcmXu6pK1lkIraaOSQzFhvyS+rl4tqxtkQvts4i7govI7vtSh+1thYqN
	 um5/VqqMkjhWiTmLJrm0sTwNF3HSbHdsyfQx5pbN00NJVcaF3gUonFK79E/PUG5ZzSzjo
	 PqrzvElUWkY8VzrsTSI5sVkiUJFyQXgyG8U2E4F2TkqPK0h6xPBtHgdBrH45US6WNVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3Oz6+zL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9247C60A2600;
	Mon,  7 Dec 2026 21:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3Oz6+zL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABEF11F00A13;
	Mon,  7 Dec 2026 21:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680024;
	bh=6r1aYfobYrI9M300r7z1lnMBWwGEeHcDV59a9teu5mE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=i3Oz6+zLoQ+lVOZfnO+1DF7n1JtltLHrzTzHatC0e/jOga8u0OYR+BUqkTRk3XDam
	 c9k/NxMu+7/f1fRlcOBRSTbR/nbmRtxbvCenob4V3OfW6gOdTfQvb7ucS5F4lAzdrz
	 ortFE+kf9r/0Fi8ttnXZEXPPm0KNHjV8LTl2MLBnAtIovs4ekDZ1c/iLkxMQbFBoh1
	 T72HgFRe9KQGFWsoNxhQni8yKz4ewUBjBSexTDjqZyNKJHutOhD96+dw8p9Nj4uuRd
	 Xru84D0XXSN4d9MPtuHV1T2SvV2ZRO8bU94S8C5MeXLS6TL7iUmtV2owCWnr7qRGJd
	 AbivLrpRaqtlA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 30B8F780043;
	Mon,  7 Dec 2026 16:47:03 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:47:03 -0500
X-ME-Sender: <xms:VykXaz1kIDZypWUkQORhDDUlTK55KMa6COCPtGDxkPrdbdHd8gGITA>
    <xme:VykXa85PpE86XZLNJ3kpATDQn2X8PZJzhhqZEJuKbuyYPXw9iGubzURmVFTpc2Raa
    dmknbD5Qvcbgz62jLeD9KhlkM0cF87-aS1L1XRcLyg6ehKxh55ljiQ>
X-ME-Proxy-Cause: dmFkZTGdOTSfdBCoAsPwnvw2ibwA2cv3G+A4a49iRe5Ipkq8f86if4BTdSwPxPnzFbnARr
    4a0YJw2BoXO19evb4O3peA1Ht1iOcT/s5++VqEUKIy3x+lKe8pte6s7ru09Bvr4iVhsbhR
    MHz5ZcgGX3SDfvp6Rnki7ElYtZA+iSCUIB67cTdmdc5gYKkciokLirrHMbqDbTpejqq6yg
    p8DTYewSbmnU+yWxRPh4ORq+czJa6t8GAlIZjJoXvSm5liaIEfgdqzgs4NtshmAKPW1RHF
    9WkDLY8V4EviIww3BynvFv9hPI2XHJEtdKMJF7G27+vue/IQo/BOpXQ8/PZ1D01HZdfXRu
    8RLslE91ohPYs31M8+2/njQD6WXFWx6tzmHdRnqEjdJlG0EX8/A8asbaf4YDyCXRu8/MUM
    VwIktfmwYtCK0mx4aTJflchbves+8qP4UeHn1/WtvBdH07n5ufdq9y4Xwb/HhmbkSwvWvg
    TlB/t5TmdAMilaYavaBnT15pryCFnt3hC8+E1jppznhpNl++6w9OgO8joFJUqDYTs0ykX9
    SDqXW9grYkOdp4tr/u1KQ/GhJHEMHyuwXgus8i0bLbyAA6EOpaDG++LZmya/wxySeIynff
    5KhzbCnL1hRo6qayBavdROmrC5fXB6/9e/RCchBv71CkEqVithS4l8uj2LQg
X-ME-Proxy: <xmx:VykXa6Bs1Va5QtQNpZo8tw1OWLr_-zDt05hLpAndd0Xg1FlMvnfZjA>
    <xmx:VykXa1QJat3_D-olEErY0DjsXSXY63MHqnJrBbqytc7C0VKOJ61FyA>
    <xmx:VykXa2egvCkepxzttpbLihJUe7u1kEM2rcau0kIJEt2nB89XGhC9PA>
    <xmx:VykXawps_7P8xAC9NmG9w_nYlLi5jzcEMW2S4BT1eCAAqQI24Hsnew>
    <xmx:VykXa-Y-3D5tunQZ0Rb4443BGPOYyZkDv-XblwOZTNOU7orHYw_X_ZUa>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id F188CF60088; Mon,  7 Dec 2026 16:47:02 -0500 (EST)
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
Date: Mon, 07 Dec 2026 16:46:42 -0500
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
Message-Id: <20261207195925.14861-6-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 5/7] kdb: don't read the parent of a reaped task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

kdb's ps and bt commands cause a use-after-free if a CPU is still
running a task that has been reaped.

A task that nobody waits for reaps itself in exit_notify(), and runs on
for a while. If its parent exits during that time, the task doesn't get
a new one. kdb_ps1() then reads the PID of a freed parent.

The fix used here is to skip the parent of a task that has been reaped.

Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/debug/kdb/kdb_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
index 40c332d2179d8..13b7fe6372130 100644
--- a/kernel/debug/kdb/kdb_main.c
+++ b/kernel/debug/kdb/kdb_main.c
@@ -2197,7 +2197,7 @@ void kdb_ps1(const struct task_struct *p)
 
 	cpu = kdb_process_cpu(p);
 	kdb_printf("0x%px %8d %8d  %d %4d   %c  0x%px %c%s\n",
-		   (void *)p, p->pid, p->parent->pid,
+		   (void *)p, p->pid, pid_alive(p) ? p->parent->pid : 0,
 		   kdb_task_has_cpu(p), kdb_process_cpu(p),
 		   kdb_task_state_char(p),
 		   (void *)(&p->thread),

