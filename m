Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116749;
	b=Np4IvjJ/4H2J2mnLKbWADWoPWArV1qapH8p5WzGt75DcPr1+LVoz7b5kytw67rYb5W42
	 IKfIMVuy8Cyg9wxrz54vu+kX7diKf2s3NaiM/ZZTtx2cKSUvEPhmzuC7HyrjkWOxgDdBd
	 LmT5ApHLzseoB3FPdET12AcWl5yMpyj/440qQdNHofcN4gfEU1KpsUXJjjWbc/ADt82dW
	 ZNxahCELB4Gmb6kpLhHz4keCCpuLmC8Fp4ixvpuIESZ4+1wXVW5A1MEw1sBcJeDbj3G6k
	 qcu4/Kf8ffdkkZekJ0p9/rXcKNZShFwo3j8tN3CC4LFtPq+FZF3GtM7HR/Na8NZ/T7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PuqGdUebGjaauxV9S4jk6QrHUxD+tSEJrXrLzLHOSRQ=;
	b=qyB2Igu0vmtMwXXOFzJgBHtX7QjCWhtSgZQiT2PLK7OqZbJLVNpNT4KSK4Z2yt0jrD7C
	 dpICu3EpQ+SgDvJjdU1rprki1Wm+IaVy6ZJbCEbMFa3wCfOgcYXdsC0za+gN54ijckQEL
	 Swz/lnmDZMXJW9+mcR1vGpNl4pkeNEfmA8cBoT5pTlUZ7iS+9qlh76LJPNC5f91IAnfDR
	 0m9oome22XSPcuyFRulKHqg698p0QSDX1uYEDEYIIy83aZ9MO4wFe6M161L2Hxagw46hS
	 udj6zpaE6raz9dVkpsLfbrpDb7rglGI7B3BloTStNGoq/DkUlpIS9445qBhsoY+I9Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgcKIwb6;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2412606A325
	for <sched-ext@lists.linux.dev>; Tue,  1 Dec 2026 09:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2412606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgcKIwb6
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1880232a91.1
        for <sched-ext@lists.linux.dev>; Tue, 01 Dec 2026 01:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116748; x=1796721548; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PuqGdUebGjaauxV9S4jk6QrHUxD+tSEJrXrLzLHOSRQ=;
        b=VgcKIwb6PUXo66mnT7xZgfJRYJzo8nrLjtXaEH8luzD3hQ7eZO2j6flrTiKDlR2dAR
         9NQo3G9mfDyhrDQWh6YfeqrhyjeqJg/AvXrQIUjPnWjRHOGvNnodD6lZgLkO4wEzGvII
         ZC8EfzlOB2B48NP+0nCysj/8m2xwIeEKF26nBgnt47DfVqX5ibO118pFyWcG2bHkXUFr
         3A7n1VuPoJUmz0myJ3mFYfBf7Qf8nN1tkhPKgWNxLqp6MphAOZdq/T3Jz8P+FpjHhJS+
         ed8SQnqUzaexdjSIJUc8ugV5Vc7/EKA7q0t9RebWqzyKQ2mLU2KnndW0YhKuiWIiZMbJ
         rTXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116748; x=1796721548;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PuqGdUebGjaauxV9S4jk6QrHUxD+tSEJrXrLzLHOSRQ=;
        b=RwAyZ6EK79Tf15wn0E6D0TTR7QG/+eKb+GFIc7qKvFb0jXToebVXFL4nW1NsKPHv9H
         F8Txj5k8xZ+MoHr+DOLD07lQi7NAOA8LKF3gNn2TwXuK6ONAZfUPGsaMeKmUUOgKeDHD
         irieNvY9srDODmoaD0H/5Jzrz4fCldnmUYzMUE8DnpbtfgGzc0fSjLghmJh+YXM96KrU
         u/TkdGwQhrL870YrzCExkGSAbx/0v0XkPwEYWYEcfBph++XMcvc/fqCDDVx5+O0F9C+O
         QYBpPIWTdAiiYX66sxN0uxRKi/JjhAI1Q0pYHnhZSb6tjS8+Mb723wkY9oN64piUcES+
         /ihg==
X-Gm-Message-State: APuU4Z9ecwtIFqepgDl+FuWVWJfTXFSBmLLft8Uksz9Vl1kXMy0uXsWP
	fjnyiVShhol6AD2vlKPRi81WX7SjE92mIZdGoT1g8L/pp2T1zw7TLkZHajXT0Ln/
X-Gm-Gg: AZFdTZeTp/iMB0ECqvyROLr48dRTZeUrsdAQ0rG9tuQUlsB/WMfD7FeyydHUuVAub+Q
	utsMODkFtxKH6ulwtqUoX91XczpmRgG/mOXVT8ZeJ/fiYmB81uYDrwrJhv0LrCmSQWLnJJwqPon
	TiAjorVZPbqomZJHaRDEK/pQIOO6oNqepSXk2sP5+rpuiTSpX1SBJQuyPeKi2FGuW90C/6+BO08
	2By4O+oTHq010x+B88mDlsCm5c+AUZGXeIW0rCJByBQdaL+zsQL32cAGTqbZH4WPFpiW12UsLnu
	w265V7wmz7ZrJDNW4kxy/RcCy1psM7M/CzcuffhiOKwrIJCPAxBC3GOLn2/EXSttSZXPY+0mAW8
	CQCVoemPxgCcJHXVJFGoC0jedAFoPustwJ0f4NT4OLGM4TBwon1hRyx/jIg5GW0ARqYUTHL3EDk
	ZNqIbhbzrL+UZDSLP3zH/9PqYIUrIZwWMqSSp59wD3xvSBsaJ5vNPVMm/7/AM4tYmUOJd6RvMKi
	yxF1KnfCHAaIOiuHf7vIS+0HMfmBdgcfOpEvpGH2bXRDIiyGvZ+dBFJXLgfRVa+Ob+uERtIsovL
	krqeltqTcMIujUdpcUyTAWVKhJJ14noFn06U9VAfHja0mR/ISBROPeXGSvmvHIPawpMB1oXhjnl
	TOJV0uzoOxjoBcXJ6+RK0
X-Received: by 2002:a17:90b:5109:b0:3b4:e3e:650 with SMTP id 98e67ed59e1d1-3b41c9c40a1mr37023654a91.67.1796116747662;
        Tue, 01 Dec 2026 01:19:07 -0800 (PST)
Received: from eric-hp.. (36-225-94-109.dynamic-ip.hinet.net. [36.225.94.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm63580544a91.8.2026.12.01.01.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:19:07 -0800 (PST)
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
Subject: [PATCH v2 mm and sched_ext/for-7.5 0/2] Skip nodes without CPUs in the sched_ext idle walk
Date: Tue,  1 Dec 2026 17:18:01 +0800
Message-ID: <20261201091829.16311-1-yphbchou0911@gmail.com>
X-Mailer: git-send-email 2.48.1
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

With numa=fake, NUMA emulation sets a CPU in cpumask_of_node() of every
emulated node on its physical node, while cpu_to_node() returns only
one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
for every CPU. sched_ext's per-node idle walk then visits seven nodes
that can't have an idle CPU.

As Tejun suggested [1], patch 1 makes NUMA emulation set a CPU only in
the cpumask of its own node, and patch 2 makes sched_ext walk
node_states[N_CPU] instead of N_ONLINE.

On the rpi5 under hackbench, the per-node ops.select_cpu() time goes
from 484ns to 141ns, against 139ns with the global idle cpumask.

This series is based on sched_ext/for-7.5. Patch 1 also applies cleanly
to memblock/for-next.

[1] https://lore.kernel.org/all/e89bc79ed200cc40699ad62bb3d762b7@kernel.org/

Changes in v2:
- Fix NUMA emulation and walk N_CPU instead of keeping a separate node
  mask in sched_ext. (Tejun)
- Link to v1:
  https://lore.kernel.org/all/20261129163536.15478-1-yphbchou0911@gmail.com/

Cheng-Yang Chou (2):
  mm/fake-numa: map each CPU only to its own node
  sched_ext/idle: Skip nodes without CPUs

 arch/x86/mm/numa.c         |  4 ---
 include/asm-generic/numa.h |  4 ---
 kernel/sched/ext/idle.c    |  4 +--
 mm/arch_numa.c             | 26 ---------------
 mm/numa_emulation.c        | 67 ++------------------------------------
 5 files changed, 5 insertions(+), 100 deletions(-)


base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
-- 
2.56.0

