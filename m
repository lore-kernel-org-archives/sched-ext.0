Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116770;
	b=YaSzGc1mQYr76iJgCmJTAFliekSKLHllVtkxWP519DU4BSz+MXNPKDTjAjbr/0kfsXOg
	 4OrmjhGXbcnn93mE8wefbH0wyF5/AOzNIcUg+xvElZs6fClctUu+Sfr6ohB5cmIp2ohv3
	 S2Kr71T7Shoyr14u6W8OJ0xlwH+1PnVrpJp2lsEX+CAk+cgr1JnOVp0+K8/k9ifaw+KUy
	 x6DqgEusTRohE4p8jrI+5keIIksWstBumwwiGdYTjgF8H/Ywgdoc43TCF7fgW4GN2hQlv
	 6vbhRxhgwhwBV8ORrXG9HZbAqyO3TvJ02PO3fs42wd7fZdRCeFBSpk9/u0rMpFt0y5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W73QzWzSo6w5hYykV/5V2+7Zi18qlMjn21tkwetUF5w=;
	b=Ma91T6Ycp2ziIc+Yrnhaqs1jeDDFD5lyEjMmeWA+PjP+mJBrdPN4TmnV7QozzgmHXhs/
	 IMZA47QlJ+bTeaVcfFQ80/FU6/lVQW8P0rlgzvm1WHaBq3+Qwv3p2WU4IeWRafNoMQ8yT
	 lPN3fM1kW+m8xdgxBbNH3X3BAPgYaLp9AJUfLdoQHd+UeRETUJpr0uI8Jn/XEmP89q61H
	 08PwlQLJzK+HFYSYclXd4prvtA8UVgDnOFkUiyOkqb04FNAkVYGgjlah/PTjCdnzXOsOq
	 Xz5tnp59BU0cEBYAsns3xupzwVfk7jaNlSHGOwmr7HUQIRiUTEDRsQM2qkJ1U1wFtNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/603G2X";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A16606A320
	for <sched-ext@lists.linux.dev>; Tue,  1 Dec 2026 09:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A16606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/603G2X
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso7538864a91.0
        for <sched-ext@lists.linux.dev>; Tue, 01 Dec 2026 01:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116769; x=1796721569; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W73QzWzSo6w5hYykV/5V2+7Zi18qlMjn21tkwetUF5w=;
        b=J/603G2X0Nh24H6XEPMncD3TWaHsKrG5wEIHm6N2M5hY8APXQtCHEs6uAel5Z5w9vJ
         EkelAa23tmUKI4V1lU+dHqftlsU+9MDQILTt9o/uVBEXLxe5t5jhZ3LLulEHqHythK6E
         EQhgPM0PeTxZs54n41bHMFfaNRbiF+kl69iJ5v7+CpViu3olSjx56kylkgOcjysQxIGM
         CNZbw3fp0sON5wx3kUQniI1NqPR4fDZ0BYDQtIMRBchNYpc5zGe1EQ6UDZUapzyp7Q20
         sMgCqTlcyFT9/b9p9RmknOcsJmQ4e248EjxXahN6MbMm7jkcOHyuuuapzP+TqBxCnYT5
         EO6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116769; x=1796721569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W73QzWzSo6w5hYykV/5V2+7Zi18qlMjn21tkwetUF5w=;
        b=Lpe3iX/2KIuciaMXYcFCbNkfVPTW5I6PL8B9mbT02xRtCiFu7gftPsXwrvx/QDSniu
         1ex1SwTfpR45NPYkR8hhry3pV6197bX9U4MEFnGSvwoVEkmfQfwbrCk1Za+9WB4aU5oR
         z4/UgD0XyvScoRKSfmCPqWtBMSm25B5nm+QJTXkc0GXBl3MiuGpN1bRTEeR4k2EA3aZU
         ds4UL1nGbfnqV2LdXLWa7/GlW6BliIBlhZshCATsqBh/nDmlTfgXw4bH3JObV4ikTfqF
         pLZxaIhbYs4GMirSyUnMCiTbJZ0xv5zKIG0XgO6BLjj9jIl571frvsu5dyGWJACgwNqy
         w5Vw==
X-Gm-Message-State: APuU4Z/Fm4cfq/wasjVaRgWMJqvv5XfiU6bIu2EJwTkOAIiwUiu9+6Y+
	gRdNwAulRVeyWPM8VAspT1JNHzWtJ6tQLxJx2xqUICIG2ULB109N2INFM9wDmKT7
X-Gm-Gg: AZFdTZeWsbpTWwrjTsrQdsd3qIFKf3yUqevR6gOh/PNMw9WoFqao+Ge9gSntQXuOkaO
	4M4SoT34h7dfBeH5530sTHH7K7XgLl2CWuaCPg63+ufPP9QJE71nq9RZLD74tNtUiUwcIpf83UG
	bKHLaNSmtrGJSLrsuJEJ+u2bF0lVjj0tRndYj8x1yINM+d2fTv3VZm7y9M4oyKGMxwY2OekYBrC
	9ysre+KBthCJPELXOZGVQpprYsCiyfColUEFalytKaP4aNJFQU8meF388HB14bXwCfZjcHU7/ew
	0G6TKR86X4ohM/2kauNsgnhTIMqt5b4jugHzE4l+cDNespbHQSLiXIa1AXFXVtm1ZH/XfYh1ZIu
	74C2Q89HIr+MEPPpPsX5yxsv1iZ3LvNOAom/0/YlUbT3GEYEn4MojrB8eqLOPpQ1LXeyqKXSaR/
	yPUSs/85nG5TgaVhXFlZPD4XQxO1LPATnlA0V7vEtanAoUEPiUIHDelrUiXygFEIEcjU0QC6eVL
	tBHYkxtrgUPrJy5KeFJ24tEPkCNCOsfrKovSxzF8w9YMnBSnlaEQPjuYSPZQ208FX9tvBpQn1of
	KRo4xrW+YkOFeHePslvgvYnv6h4l4GImax9vMEZSJDHNsfftKj4qrb+opZQQkO/2CW8NMu2748J
	cbUjMsJVeWovWMlxq5bqW
X-Received: by 2002:a17:90b:4a48:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b41c8fe3bbmr38560679a91.14.1796116769262;
        Tue, 01 Dec 2026 01:19:29 -0800 (PST)
Received: from eric-hp.. (36-225-94-109.dynamic-ip.hinet.net. [36.225.94.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm63580544a91.8.2026.12.01.01.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:19:28 -0800 (PST)
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>
Cc: Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	chengyang.chou@mediatek.com,
	Cheng-Yang Chou <yphbchou0911@gmail.com>
Subject: [PATCH v2 mm and sched_ext/for-7.5 2/2] sched_ext/idle: Skip nodes without CPUs
Date: Tue,  1 Dec 2026 17:18:03 +0800
Message-ID: <20261201091829.16311-3-yphbchou0911@gmail.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261201091829.16311-1-yphbchou0911@gmail.com>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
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

With SCX_OPS_BUILTIN_IDLE_PER_NODE, a CPU is tracked in the idle
cpumask of cpu_to_node(cpu). When the starting node has no idle CPU,
pick_idle_cpu_from_online_nodes() walks the other online nodes in
distance order. Nodes without CPUs, such as memory-only nodes, can't
have an idle one, but the walk still visits them.

Walk only the nodes that have CPUs.

On a Raspberry Pi 5, whose firmware adds numa=fake=8, the previous
patch leaves CPUs only in node 0. Five hackbench -p -g 10 -l 10000
runs under scx_simple, without and with both patches, gave these
means (ops.select_cpu() time per call, run time):

                  global idle cpumask   per-node idle cpumasks
  before          135ns, 7.39s          484ns, 7.49s
  after           139ns, 7.36s          141ns, 7.37s

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
---
 kernel/sched/ext/idle.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/ext/idle.c b/kernel/sched/ext/idle.c
index 922fbc3065cc..1e7b26869e8d 100644
--- a/kernel/sched/ext/idle.c
+++ b/kernel/sched/ext/idle.c
@@ -168,10 +168,10 @@ static s32 pick_idle_cpu_from_online_nodes(const struct cpumask *cpus_allowed, i
 	unvisited = this_cpu_ptr(&per_cpu_unvisited);
 
 	/*
-	 * Restrict the search to the online nodes (excluding the current
+	 * Restrict the search to the nodes with CPUs (excluding the current
 	 * node that has been visited already).
 	 */
-	nodes_copy(*unvisited, node_states[N_ONLINE]);
+	nodes_copy(*unvisited, node_states[N_CPU]);
 	node_clear(node, *unvisited);
 
 	/*
-- 
2.56.0

