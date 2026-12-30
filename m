Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590720;
	b=QBOb0pRgS0F4PjhOSeztPUzjD9/0SD2jQHPZisS7spLCJ5cf3hMQjzDQsChzgXd/IN+S
	 K5sp9BTfgEm95xEtIbH8U/i7YQ4pE0KXMIu6E7ou3cW0ieniOxEuOLEDWa79RwNbmmFtM
	 vcBsg/S47igvoFo1nj/8Q7hDwpCNAS9a6BHQ0ddz6Y0HjUX8nPciPaYTzmPg7pCNSmA9E
	 BtNV3rmg81c7o5nGzkxzkdhVjkEzbIzPJWC7q3vjcqwCd7+GdIDHQNOSCHBWpO7528cpI
	 WbdTw408MmQkfydx7XLKBaAKFp9Qryv0go277E9m+hIgrtqz/LpQsrYPU6OgQmySXew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590720;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kfzfYbQxlHoMPbvLrs32J6cL2mOjvEnEgfRa5Q69+Q8=;
	b=sfdga+B1BANO/pVB/Jljlz3l3GvjYJfQhQrUoc5LJeNaC165urSDB+beU1larnQRCN5c
	 d1aqzBrC946Yup3DsKTKzSE1r91ADmPYBp9bCl12s6Husoz3Mbwvlz9wRK324RMxPUgzx
	 XFczvVYmEgcwRoHajShmDLETXpvhi9+thpDBmb6H11VL40jWywBLu7NSqXiDafVnuQvJo
	 Z5qpfIvokH6/Cx8StUMeaBD4y6Emd+pWQ9n1mE3Bxq+ZtNNoNaMfOKmMSdqM5QA2dkZ4O
	 3lxwjF1kUqgqFUwID5dXiuSMpAAX9Lf82aVM2+Xy3CztZbEGyqpaXpocdGaHpTI3eSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=A9OFBaP+;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEE4606A31F
	for <sched-ext@lists.linux.dev>; Wed, 30 Dec 2026 00:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AEE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=A9OFBaP+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=kfzfYbQxlHoMPbvLrs32J6cL2mOjvEnEgfRa5Q69+Q8=;
	t=1798590719; x=2113950719; b=A9OFBaP+jTUb/qvmDukjebkiMTkVaJPotBk3SazSXWh7qRk
	mXkr5eiCL4QcZUp3EoBWLx6ceJ1q4vXnJlhoKh8Y7fXpAp2/XjpfFzRVTDXH2M1ZoVuGG0GKdbLAR
	dZ/wBVsPk12Snyw/J5LdlxigCkVBLo4FOQZOVxsK/95x4lTwFT+hRLh7VIpoBVnWKQ8lKEZfHoHJ7
	VhCxBrnSBSvTmTSYo5VoyZhWMjpCgrttGFM3uj/y3sV+fyG70tVO90qSJlW6Rg72dHH1jcL4lnUTl
	896e/qKceqarrhpgwvwEr4a/BVoxGaXkMAeW3dYh+GKkpAH/9a58oXIBDBX1hxsg==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xihbe-0000000BC8r-3inE;
	Wed, 30 Dec 2026 01:31:55 +0100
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
Subject: [PATCH v9 0/2] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
Date: Wed, 30 Dec 2026 09:31:47 +0900
Message-ID: <20261230003149.1272512-1-changwoo@igalia.com>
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

The scx side, updated for v9, uses scx_bpf_task_priv() in its shared task
data library and in scx_lavd:

  https://github.com/multics69/scx/tree/changwoo/taskc-caching

ChangeLog v8 -> v9:
 - Mark scx_bpf_sched_id() KF_SPINLOCK_SAFE, so that scx_bpf_task_priv()
   stays usable with a BPF spin lock held (Andrea).
 - Add __scx_read_mostly and cache the caller's id in it, so that a write
   to another global doesn't bounce its cacheline (Sashiko).

ChangeLog v7 -> v8:
 - New patch 1 (Tejun).
 - scx_qmap: Take the value with scx_bpf_task_priv() and drop
   lookup_own_task_ctx().

v8: https://lore.kernel.org/r/20261228144751.613288-1-changwoo@igalia.com
v7: https://lore.kernel.org/r/20261223130259.311038-1-changwoo@igalia.com

Changwoo Min (2):
  sched_ext: Check the owner of p->scx.bpf_priv in scx_bpf_task_priv()
  sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv

 include/linux/sched/ext.h                | 22 ++++---
 kernel/sched/ext/ext.c                   |  4 +-
 kernel/sched/ext/sub.h                   | 26 ++++++++-
 tools/sched_ext/include/scx/common.bpf.h |  6 ++
 tools/sched_ext/include/scx/compat.bpf.h | 73 ++++++++++++++++++++++--
 tools/sched_ext/scx_qmap.bpf.c           | 27 ++++++---
 6 files changed, 130 insertions(+), 28 deletions(-)


base-commit: 1c24a707f9f13aece0e282a38eeff82a5774d7e4
-- 
2.98.0

