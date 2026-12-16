Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451317;
	b=zsasvT8kQj/vUWZEL53vkxU2NWcf7npl1qZgrHCSihWlaCtrA+sc87vwZQPX7TM+1IdS
	 TqihRKPyEzyjn7Th5FwO9ktj11wAIknP3dL5y3aANlN3Z0z2o42P7z/UTSKptPxOmlpey
	 NsYNnsAYcDPtDG2RNEzlpUZNf/r6qSuMYasLnawdt6NMNPnJYCuPm9DAKrSemkb+epNK7
	 8qVa3dw3pyBCAUPDYWLSSG6h+AuHtYiBQtAcuqniApOO0JjPdTkZXOsMQgl15OU5o5Qmv
	 adeeTMRaDHZaSH8msS2H88fYripbdnkYBM8Sy6YoUqxvjkaHhku80XeZBTeWTCwwqZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qv4L9rTAfgQeSDc9DDXAGCejcVktgoGd86ZXaEF2Ox0=;
	b=njXVIR1QQDa4204Q02jSKjq025Loer2/afiRz71buk7bP3/302jhSSVBBMxJjaRaO/L4
	 cUOPOpKk66KTGu3vLrdeRmnFNSjj5Wa12SxIoW7rwn9+1b4UqZQ8UssILxyktm9wS4hT4
	 W8S+0T3fUV5DFLJMgzSewv9S2Ife8MJrdYJgEzA8HPL5KcGl8qH0FcMHEhb09hYPUTvVa
	 aCK25OX/vW6z5sw1qaePxZTC0JEg4Q0trlUKg4LBr++q2PltxJmXSk1v51Guua9qq8znM
	 yngemh8jEc1X202byAIZPlI6bD+6masWxk8JkyBSgeQQamjR+sbgMNrAjx0YwhG21zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=os1fynGC;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97125606A31D
	for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 20:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97125606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=os1fynGC
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3208303c88.1
        for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 12:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451316; x=1798056116; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qv4L9rTAfgQeSDc9DDXAGCejcVktgoGd86ZXaEF2Ox0=;
        b=os1fynGCZLWaCf8YUWFqKqCy5w4lVSFxYnj+eKvKD5A70wwXjPBgToAwAjn3o0ZxaS
         6/ImJXSVQFKS6noHEGieHwKWQFyoRXIhjaxgU0CW1f3/s0Kbqk/+oLbSA18mwJcTFrG3
         OOr5/nFC7mFRACYbkY7iyvT/2nw7k5g4AdF2AQMnszi2XlL7lGCynRrbpjq4ZTyOfSi2
         PPeR2Vx7qYNKCRO/DM0zK+Ss6kxIlgHQeQMnmJ523jTdV8tP4h1qDQVYTV/L2eZ3ooWZ
         0YXrnWWBfivltrfME887AdH0z1aFnMWr+oKnQY1dmtZO+tXo3nKSXONTkSEfSQWuORsr
         dcLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451316; x=1798056116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qv4L9rTAfgQeSDc9DDXAGCejcVktgoGd86ZXaEF2Ox0=;
        b=SkphdnW5Uy6Aj8KdkFgIQF3pcj8JyPHROTP0ds1PAGvoPjUZsctZOisKzsKyBcQLnN
         KL3ZNz0ZpNDrIDp4Jw2x7GCUieXQ+ip6vWmU8Yn+vfdslbAdWUEDSkgTP2OLpd01C0AW
         b+AWpe3sGT/pGq7WSRYGSTGFWkZUHGTnaZcnSmNGa1S5N6/80fwefakUq9eY38D1na6Z
         uD5KzSq5j9ZgiPWGaHRy6WzYNRPOO09E3dI/tIlfD1rYlLiW5krdZLtL159TgNzoXsSX
         HapZPrImexJjAZMmkex9CCtvNW7n2mUdUsUOOg6cK5DxkwHUWRcvYdrUqZpZirQSXMrE
         szMQ==
X-Forwarded-Encrypted: i=1; AL+hErEjn+BXrBpZrtbVxqhJHauopHdV34tA81FcKjE2zmuR74VdxcRuZSlIIq61Vd1FrdgC7Bm/mKH8MhY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEgMdKaaLFeJkMpYrI0WfejdM7SlP5sU2NpeOyxPG/hxdTTxQEf
	vDSPVIQCuhbmTVwvrIsETfyyskQ8NJ6AgPWSfyWVeO7RMKBXKlknSQ8j
X-Gm-Gg: AZFdTZdK3/wVNz7lK+f/SqdDcJwKsSTdBRFb0djPjr01XBEPLYtATfEXsSQmchWa/cJ
	BrlP4o1deBcpuwLKn1Y8Zu7cchGoyW14fQgY44hLdP6DJq1Os9FdWPzCpKVch7KT8ntIY7lzLmX
	ikxudynXanRnMa6WLyUR0Vt11TssjJfslCiBySYsqH7kkXqPPywP0NON2akfOEZYlgqVOLMv8g0
	rSHUKwFwiEimEZnTd6NomLDZWTZBxEqu4JRR79/3ehhEo2EeCdLtZqRPLs1SCL1/Eo933jP0hyr
	TEo26BWmX7wQa4dugvtznMPnE50LMGuNmGvssQTQYlijddMcmhCHzO/o9fFyQIAHEZaP9wpcB8P
	cq9G+24WmbNq373nL0TugX0SQtjtfBaXtbr9q5WKEY3ui197jecV63UQoHlSKK5GG+1JtpsKMo7
	X+lKxWQKXgK8NC77nJgT0grODlAqnr+M0kBNSx2kgxB9zc1lT8AjbUHOxaAeNayMc9j6Nhb3qNU
	bLL3ZQdpmJfOdbrWY4H42GGF9H5YLIaOCJvd5Kg/0ArcI0P2zBPmIQj4YgnIdwrp+pAD+yOmeEI
	uc9v1I5dlDXOpfLBoLRKpz4QlK82CHjsH2s1BvF72lWaWkwdl99bS4oxKOvOpnOqInkydnheavi
	ukgEwvsRN+Aajd2fhl9aMQEJaOET+7epHgOYM6ZaKynts7VSsHYz2Fpayj5Ih2Q==
X-Received: by 2002:a05:701a:cbcc:20b0:1bb:388e:31bc with SMTP id a92af1059eb24-1bb388e3547mr424499c88.1.1797451315556;
        Wed, 16 Dec 2026 12:01:55 -0800 (PST)
Received: from mx0b-00164701.pphosted.com (68-181-17-225.usc.edu. [68.181.17.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12955554c88.1.2026.12.16.12.01.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:01:55 -0800 (PST)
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
Subject: [PATCH 0/2] tools/sched_ext: scx_flatcg: Fix a sync wakeup stall and a cgv_node stash error
Date: Wed, 16 Dec 2026 12:01:43 -0800
Message-ID: <20261216200145.99303-1-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hello,

These patches fix two problems in scx_flatcg that we hit on Linux 7.3.
The code is the same in sched_ext/for-next (8c5152f540fb), which the
series is based on. The tests below ran on Linux 7.3 (AMD EPYC 9634,
168 CPUs, bare metal) with flatcg built from the 7.3 tree; on for-next
the patches were only applied and compiled.

1. A pair of tasks that wake each other with SCX_WAKE_SYNC can keep one
   CPU busy through its local DSQ, so that the CPU doesn't call
   ops.dispatch() and tasks queued for it wait. scx_simple and scx_sdt
   have the same problem, and their fix is posted separately
   ("tools/sched_ext: scx_simple, scx_sdt: Clear SCX_WAKE_SYNC in
   select_cpu"). Both clear SCX_WAKE_SYNC before calling
   scx_bpf_select_cpu_dfl(), which is what Andrea suggested for
   schedulers that need their own sync handling [1].

   Two threads ping-pong through pipes on two CPUs, and a third thread
   pinned to one of them sleeps 1 ms in a loop. Without patch 1 the
   pinned thread was up to 0.51 s, 0.57 s and 0.51 s late in three 45 s
   runs, with no watchdog exit. With both patches (and the race fix
   described below) it was at most 21 ms late in a 90 s run, and 300 s
   each of unpinned perf bench sched pipe and stress-ng
   --switch/--futex left no per-CPU kworker waiting longer than 21 ms.

2. Since commit a3a81d247651 ("bpf: Cancel special fields on map value
   recycle"), deleting a cgv_node_stash element leaves the node in it,
   and the next fcg_cgroup_init() that reuses the element fails with
   "unexpected !NULL cgv_node stash". Empty cgroups created and removed
   in a loop stopped flatcg on the sixth cycle in four of four runs, and
   systemd's own cgroup activity stopped it in 4 of 8 45 s test runs.
   Justin, Kumar: Cc'ing you as flatcg relied on the eager freeing that
   commit relaxed.

The tests ran with one more change applied: a fix for the race between
cgrp_enqueued() and try_pick_next_cgroup() that Tao Cui's patch
addressed [2]. Without it our stress test loses a cgroup for good (a
spinner per CPU in one cgroup, eight threads sleeping 20 us in another:
the sleepers stopped in four of four runs). Tejun suggested a comment
for that race, since flatcg isn't meant for real use, so it is not part
of this series. Our fix counts a cgroup's tasks between ops.enqueue()
and ops.running(); we can send it, or the comment, if either is wanted.

1 was found by model checking flatcg's BPF program against a model of
sched_ext's dispatch rules, and 2 first showed up in runtime tests.
Both were reproduced on 7.3 before their fix and retested after it.

Cost of patch 1, with patch 2 and the race fix applied in every flatcg
build (benchmarks on CPUs 84-167 with other jobs on the machine; pipe: mean
of 3 runs, ops/s; switch: one 10 s run of stress-ng --switch 42, bogo
ops/s). Since the benchmark tasks were limited to CPUs 84-167,
fcg_enqueue() put them in FALLBACK_DSQ rather than in their cgroup's
DSQ:

                              fair    unfixed  SCX_ENQ_IMMED  patch 1
  perf bench sched pipe,
    pinned to 2 CPUs          87.9k   67.1k    62.5k          71.0k
  perf bench sched pipe       89.0k   67.7k    61.8k          57.9k
  stress-ng --switch 42       6.55M     -      0.29M          8.75M

Inserting with SCX_ENQ_IMMED is the other fix we tried for 1; it sends
every wakeup that can't run at once back through fcg_enqueue(). The
unpinned pipe run is the one case where patch 1 was slower than that
(56.4k-59.0k against 59.9k-64.4k ops/s). hackbench and schbench moved
within their run-to-run spread.

[1] https://lore.kernel.org/r/axLiLhjAB9KwpVjp@gpd4
[2] https://lore.kernel.org/r/20261112130934.563321-6-cui.tao@linux.dev

Mahdi Alizadeh (2):
  tools/sched_ext: scx_flatcg: Clear SCX_WAKE_SYNC in fcg_select_cpu()
  tools/sched_ext: scx_flatcg: Free the stashed cgv_node on cgroup exit

 tools/sched_ext/scx_flatcg.bpf.c | 39 +++++++++++++++++++++++++-------
 1 file changed, 31 insertions(+), 8 deletions(-)


base-commit: 8c5152f540fb3d9811aef1c94b8c3c959c62a2b3
-- 
2.43.0

