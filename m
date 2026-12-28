Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469281;
	b=1NylafwWzLlBXQ4lsQ0UFOu3AHxbqojWTepO0cG9CFdr1z7vGZQdJ3vnw9O28TtvJrFd
	 XREWf4wdBMfkyXeV3Dq8ST8vWFNwrr3Lb48s7ylE1pWkJWl2PYtLATGVXIRwwOnytL6+Q
	 v3w/cgxx3YhLQ/MINlsvWkzZduzQ1zLPlZvCiNOoFCOYdVmrds1Wnk5UL1c0MUkljHpTM
	 7Ku6REWmqWGjOPGktQI3g8UQPLw7b9cd/OoT/dSORBOlLIlJStZV3AdxppcOqMQaOnesN
	 bMMOvng6dWGFev9mQCvDXUTtQpKixKNpIsKtY/gcXsITnAw333zIvP7f8MRvVnkLdRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469281;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fQoUD0ZIoxyw9ozffk1Hj+f934y8jrM8U3Ahw/HlM9k=;
	b=j2vibvcdxYolLdhR1s/HWgq91wH8eQP0YfAMfGafDEEO/rbvCAKcmHoxvgjoLeBOfUZ5
	 /91/1Z5gJctVdyqmQ41eR31JO2RW42+JknbFI0Q0hoZ2bljWguwP33an4K7dFQ0XMU1yd
	 Fud/+v4De3CQJfS69jVffCRpUKcZxgfyD2JcwY43IR023xI1iDOfduiRTfD/V0vLv7/LQ
	 hRDaj8Wev0FnazX9/rtoXelgx4NLnL9UZsg8T3qn4pVL8PwomnJ69X/OTlFYX5p4ye3D9
	 U/BTLjQHZiAQyJTimz8XsHlOmWsbqhA8GpKXGb6JzpCxwGRBJN3ng5DMxwLSZAPO4Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=KOky5Adp;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B722F606A31F
	for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 14:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B722F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=KOky5Adp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=fQoUD0ZIoxyw9ozffk1Hj+f934y8jrM8U3Ahw/HlM9k=;
	t=1798469280; x=2113829280; b=KOky5AdpZ+yFoe1i9npHI7E4Nv9Ozvor0z1iDsnCmZmbvAv
	freiNVwwlcNOJWN3PhiXvlrjRoPtoqGn+7rh7psPTdUwhqDSBoZ+8n7ZIAdjoMxzj31hNPuDXpGNp
	bv5CywujgCrW59EMusLBTsr2r6v8NjTy7GYZrFBk5ZwewdmanfAUQ/oIUM1DE6/jNknUx3YFl/Vdp
	XgC03P/zonHuDR/qjOeKIqLlC+EZh8s7aI/wUbzdt5QdWIaPgZvGjDGes27+Z54QTug8+Gaf46ocK
	rqPnCPuAW/6QNb3oKeiqpdCszwD1WVTzSTfZhcyFlOQkdpeKIdBMM2KSqD0+IX+A==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xiC0y-0000000AkwR-3fEi;
	Mon, 28 Dec 2026 15:47:57 +0100
From: Changwoo Min <changwoo@igalia.com>
To: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com
Cc: david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>,
	kernel-dev@igalia.com,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 0/2] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
Date: Mon, 28 Dec 2026 23:47:49 +0900
Message-ID: <20261228144751.613288-1-changwoo@igalia.com>
X-Mailer: git-send-email 2.98.0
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

Patches 1-4, 6 and 7 of v6 are in sched_ext/for-7.6. This resends the
remaining scx_qmap patch on top of a kernel change that makes the lookup
safe.

With sub-schedulers, a task can move to another scheduler whenever its rq
lock isn't held. v7 left it to each scheduler to check that
p->scx.bpf_priv is its own, and qmap_dispatch() missed a case. It could
write through another scheduler's value for @prev, as the rq lock can be
dropped before it gets there. Such a check is too easy to get wrong.

Patch 1 makes the kernel keep the owner's id and a sequence count next to
the value, so that scx_bpf_task_priv() returns the value only to its
owner, as Tejun suggested. Patch 2 is the qmap example on top of it, which
no longer needs an owner check of its own.

Two details differ from the suggestion:

 - The id is the low 32 bits of the sched id, as with p->scx.slice_oob.
   That squeezes the value, the id and the count into 16 bytes, so a
   lookup can read all three from a single cacheline where the layout
   allows.

 - The reads use read barriers, not acquire loads. The verifier rejects
   load_acquire on a task pointer that is trusted on one path and RCU on
   another, as in qmap's lookup_task_ctx():

     same insn cannot be used with different pointers

The scx side, updated for v8, uses scx_bpf_task_priv() in its shared task
data library and in scx_lavd:

  https://github.com/multics69/scx/tree/changwoo/taskc-caching

ChangeLog v7 -> v8:
 - New patch 1 (Tejun).
 - scx_qmap: Take the value with scx_bpf_task_priv() and drop
   lookup_own_task_ctx().

v7: https://lore.kernel.org/r/20261223130259.311038-1-changwoo@igalia.com
v6: https://lore.kernel.org/r/20261221052824.545151-1-changwoo@igalia.com

Changwoo Min (2):
  sched_ext: Check the owner of p->scx.bpf_priv in scx_bpf_task_priv()
  sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv

 include/linux/sched/ext.h                | 22 ++++---
 kernel/sched/ext/ext.c                   |  2 +-
 kernel/sched/ext/sub.h                   | 26 ++++++++-
 tools/sched_ext/include/scx/compat.bpf.h | 73 ++++++++++++++++++++++--
 tools/sched_ext/scx_qmap.bpf.c           | 27 ++++++---
 5 files changed, 123 insertions(+), 27 deletions(-)


base-commit: 1c24a707f9f13aece0e282a38eeff82a5774d7e4
-- 
2.98.0

