Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765333;
	b=nJA+qzsk0zFnAgM1TO9b1CC6cle1xeocrQguL/C5BmJGwJGj0WKzY/DMstiFlyHsGbpM
	 5Lri3Z0UAGzybk2iW5fT3a6a+4CehTX5j0Y20kbUcMunZmpmFQn3K6wXskpFWs2j4xCd6
	 e6tNnLtENKs4TlmkPyTAdKklNRunMu/jg9DULr+74ew4W9jJ5MVKaoF/Fb4ODA5HOB/ip
	 OvCS8iurNiYtb5GeMWPie8RzS5+zPPshReLumv5/yWcBaSHl8rFkSocfUopIm1u22rH4L
	 pPbsYCwdJ1vz0Ng2jSa9FdbqGNybLnVQxNSGFVehilhwaS1K94885i1ySCIJ3L1I2jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765333;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=oSg4F0cl3rTH9D/J2ci3TMuhK5ibowyB08o3v8DDL4A=;
	b=mK/heeQe8sW4MzXUNn1yubBswVWNBdQYGTpQan6wYmmWpfwmZ4OvxRz1ahTu5j2DEanM
	 qpfEEnhc7p8eDCigVsoBICX4t0CIlMb1t478oAZliDweNBFA0u7XP04OwEeLhrjvoSLku
	 wWnJu34vgE2bi+banXIUyeV2tE6AxoMTca0f+a1i2ip4YsFRsNM8oRPeK7FqPT4Dmm9uH
	 MY+FxZYDxznNLzNStX3j9cIRFh4pnpZLJwGELPzoIQnxn9QQX5QMFG8fqqr7dWfK8O1Rx
	 WVCkng0szU5vWaColHmNINYLTT/e/Ov/ihsitLPx+A789WPs02kv3ods8Pr/wqEPM4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9SVnWpk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C76606A695;
	Tue,  8 Dec 2026 21:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9SVnWpk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6A41F00A2E;
	Tue,  8 Dec 2026 21:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765332;
	bh=oSg4F0cl3rTH9D/J2ci3TMuhK5ibowyB08o3v8DDL4A=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=T9SVnWpkJp7dRoYO9Ws1HnmiUtBRp8mKd7TYCfv+57bgRBiIUATCPjiZ20eWXqMi8
	 ZZaRkRDu7ziDJuGK56GW4Cqz9Me/SrMyWY/1D50OD67of7Jj8AsEfEsN9uGj627tJo
	 UBzucdrDDW67s8dCAishTwsZXr6+sqd5VaFQIA24sQQASJi4ESdB+wEXYcTA2iPyVU
	 FobSfiVtdrzqPwcxGLl/jtO8bcgQ/T+hR98uLXVQa+FezE9YEtkGwRl01AvgyE1nVl
	 KNnKA/2J7BYLOVXNA28bNNugYIwST5ita9nAjasBci4uGGi9PRbHqo+4gIoxDdwWOb
	 ZYqMTiSgwFK0Q==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 9D8B1780043;
	Tue,  8 Dec 2026 16:28:51 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:51 -0500
X-ME-Sender: <xms:k3YYa_Cl9qTFjObvZCW4T8d30IxgvA18yWByxmIe6MgWS8RGav4Now>
    <xme:k3YYawUb6criFARiJuuMvouRR-5pqNQqpAai787wZXpXVZIS4D2-_7_gkMcvZr1ta
    yzST6LlgWy0S7wcgGWl2z5KLUYAhGsBIbYti3GWPaqnWnnd1QChWKY>
X-ME-Proxy-Cause: dmFkZTGTGvKXT5llskpu9+++uWaRiaHMh0+hzOKgs917Ia7xhr2i0cWJEcZ3ZJr/Bpjh6P
    u9teW/TBwxGGNeixBK4h/zMf+mFHfVqEQa6MW8Vt2yaeD40xjE06QFQULRwKKMB/SAHLw1
    7iM3WL1UPMuMZMfZbDqaE77V9Bpg4RcANN0MYkcBvokMVaacCafAM+mwV37DAg0JuRijsC
    mMMVcxLfc3WXyMWHTS5aFcNu6pdWSWZvewzR54tELNd8g7CrfnO2UkFx8QbKEGgSMnwHHh
    e2A1wcnjbeQFFKldj0/F8j+o/85psKRwObH0PHeAkuHPPAvEN+ZH8evOzv6Jq+8asH4tPF
    kngsPXHSaQ0C1A5HVxhkcM8HpGB0IXsfdjuJ6BVf9KDSOK88WzbNVGM0uzBVISVCcDwPpj
    /GuBmbt8delw4TGcffqrRzwU5MWVQKo4KLuRPKtja5Sge+LhDeUsGUtgeIP1dUVgLqcXuN
    2MueH8WwMWfk/gwhAx+NeflDHsooeY9FwLBmUo2ePHdv2QHTZdDANvxaSWE3sIuUv4A2mh
    fz8Msmpob7vTNbmkY8yxEASDWsT2EwqMn1PJb872VGNcro1iKyN08EqRj4d6TltHtGFyk9
    i7rDdlkStdlUxlCXxOMSQxWTl+I9m879VBwl2QBF7g5Nle5cq0hw6viNFIbA
X-ME-Proxy: <xmx:k3YYa4uB5kcoT8A-I0mlW_JYNTmJbS2sXA3qKhBurt9Aw6cUT5yDEw>
    <xmx:k3YYa9I5cdmTYopYBKCtfq26-8Zyqvunl46VURwlw8ZPDXHmFtN1_g>
    <xmx:k3YYa5ngXv6p9S9CqRL4CrQBuIsDmNOVIFOrdPw5jCQUcnZfgSruDQ>
    <xmx:k3YYa8lZDSJY0atMECpBYeUkbYJNk-1gooijzuxwZLuaT2XjO8XOgQ>
    <xmx:k3YYa0pAuehluqst61H6p8wOiTZWo8tmZ8-OrDtOyL5uvRO1FjcDwmJ0>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 5434EF60088; Tue,  8 Dec 2026 16:28:51 -0500 (EST)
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
Date: Tue, 08 Dec 2026 16:28:30 -0500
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
Message-Id: <20261208195337.14861-6-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 5/7] kdb: don't read the parent of a reaped task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

kdb's ps and bt commands cause a use-after-free if a CPU is still
running a task that has been reaped.

A task that nobody waits for reaps itself in exit_notify(), and runs on
for a while. If its parent exits during that time, the task doesn't get
a new one. kdb_ps1() then reads the PID of a freed parent.

The fix used here is to skip the parent of a task that has been reaped.
This also adds a missing rcu_dereference().

Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
Reviewed-by: Rik van Riel <riel@surriel.com>
Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/debug/kdb/kdb_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
index 40c332d2179d8..9cffe1837dd67 100644
--- a/kernel/debug/kdb/kdb_main.c
+++ b/kernel/debug/kdb/kdb_main.c
@@ -2197,7 +2197,8 @@ void kdb_ps1(const struct task_struct *p)
 
 	cpu = kdb_process_cpu(p);
 	kdb_printf("0x%px %8d %8d  %d %4d   %c  0x%px %c%s\n",
-		   (void *)p, p->pid, p->parent->pid,
+		   (void *)p, p->pid,
+		   pid_alive(p) ? rcu_dereference(p->parent)->pid : 0,
 		   kdb_task_has_cpu(p), kdb_process_cpu(p),
 		   kdb_task_state_char(p),
 		   (void *)(&p->thread),

