Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291469;
	b=xzWfe4JlGUvkjQ7BEobUpuug69/0rOnLUyE7W1nVoPJlXFEtNo8U/kPh2ilxiPDuXTop
	 sOTHGvQm+vHpEj+plJ8ZNXEU+NowEGVio6SNXBd/p9ycfSQv7jWD9LG72ROxD09Z8iOow
	 qlxKLtWQCcZo1p100IXwPpCeOvz55LkTuy76QUuGh5A1uC3qoGONs+rzqgrtFP7iUHcuN
	 8byGYV2+n17e81c75Qf8L4Mh6asiL4wx7X5UawtZ8qVg+bfxzj4Fe1wV0Q6cQuzoC0s0L
	 mU8U+V/2iLhluAPjMWsPvHr19LIL1WU5y7g+dyf8LFR9RRRgjI7mSflBM+5JYqIs49Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291469;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zUb6nrraQX3FfX7eNtpihKPwEOZKo6oPuP2Fu6Jn+K0=;
	b=1QcBuhCsgSXvxgjebrIT01L5eboBP4pQAuN9dYHfDi17UOpil5aDp/yTkUTKIev7nw6w
	 C+OXYP3n8si02N8BH4BqKgkHXOBtMiQV0+zxyv/7ZgfNAN24XEVca1bXjaNCLzgGfWCHH
	 dCJc79CajPtYesImT4nzsmnASlxKBWuR6N7PdvLdRQwBnA5r2H0a3cDfuj7e5X++0isTF
	 PJVGlsn3K9ZsA/BlQcS6tKbt6Vddw+399Ml1Sg/TSralVoTKKHDBj7JeWCmKtnhhrqrNY
	 4Lb38gDBkQT82Eyv2MG5EqxdxmMfI7YgWs7NAR4XL9aAMlJVX5rcpk/oL4JemF/QC5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D13606A322
	for <sched-ext@lists.linux.dev>; Thu,  3 Dec 2026 09:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D13606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0b4b582eeeff11f19a56ed5b684f684d-20261203
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:894a05ab-6283-4a4a-a41c-436de7b15549,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:ab14220e2a190feea3561a9f65aae753,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0
	,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0b4b582eeeff11f19a56ed5b684f684d-20261203
X-User: sunshaojie@kylinos.cn
Received: from sunshaojie-pc [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <sunshaojie@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1072688370; Thu, 03 Dec 2026 17:50:59 +0800
From: Shaojie Sun <sunshaojie@kylinos.cn>
To: Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shaojie Sun <sunshaojie@kylinos.cn>
Subject: [PATCH v2] docs: sched_ext: Document the isolcpus= domain isolation restriction
Date: Thu,  3 Dec 2026 17:50:44 +0800
Message-ID: <20261203095044.805668-1-sunshaojie@kylinos.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203080337.732449-1-sunshaojie@kylinos.cn>
References: <20261203080337.732449-1-sunshaojie@kylinos.cn>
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

sched_ext refuses to load when the machine was booted with isolcpus= using
the domain flag, which is the default when no flag is given. This has been
the behavior since commit 9f391f94a173 ("sched_ext: Disallow loading BPF
scheduler if isolcpus= domain isolation is in effect"), but neither the
sched_ext overview nor the CPU isolation guide where isolcpus= is
described mentions it. Attaching a BPF scheduler on such a machine only
fails with -EINVAL from the BPF link creation and a single line in dmesg,
so users have to reconstruct the reason from the housekeeping and
sched_ext sources.

Document this in the sched_ext overview for users configuring CPU
isolation from the command line, and cross-reference it from the scheduler
domain isolation section of the CPU isolation guide.

Signed-off-by: Shaojie Sun <sunshaojie@kylinos.cn>
---
v2: Fixed the inaccurate task affinity mask description pointed out by
    Sashiko: the masks are not left unrestricted, they are just not
    confined to a partition the way cpuset isolated partitions are.

 Documentation/admin-guide/cpu-isolation.rst |  5 +++++
 Documentation/scheduler/sched-ext.rst       | 18 ++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/Documentation/admin-guide/cpu-isolation.rst b/Documentation/admin-guide/cpu-isolation.rst
index 8c65d03fd28c..cf7751bc1ae2 100644
--- a/Documentation/admin-guide/cpu-isolation.rst
+++ b/Documentation/admin-guide/cpu-isolation.rst
@@ -116,6 +116,11 @@ Interfaces
   less flexible alternative that doesn't allow for runtime
   reconfiguration.
 
+Note that boot-time domain isolation is not compatible with sched_ext:
+loading a BPF scheduler fails with -EINVAL because the isolation is not
+enforced on task CPU affinity masks. See
+Documentation/scheduler/sched-ext.rst.
+
 IRQs isolation
 --------------
 
diff --git a/Documentation/scheduler/sched-ext.rst b/Documentation/scheduler/sched-ext.rst
index 0e97fd019994..89a8a6953414 100644
--- a/Documentation/scheduler/sched-ext.rst
+++ b/Documentation/scheduler/sched-ext.rst
@@ -60,6 +60,24 @@ by sched_ext, while tasks with ``SCHED_NORMAL``, ``SCHED_BATCH`` and
 ``SCHED_IDLE`` policies are scheduled by the fair-class scheduler which has
 higher sched_class precedence than ``SCHED_EXT``.
 
+Boot-time CPU isolation using ``isolcpus=`` with the ``domain`` flag, which
+is the default when no flag is given, is not supported: loading a BPF
+scheduler fails with ``-EINVAL``:
+
+.. code-block:: none
+
+    sched_ext: Not compatible with "isolcpus=" domain isolation
+
+``isolcpus=`` domain isolation removes the isolated CPUs from the top-level
+sched domains, but unlike cpuset isolated partitions it puts no further
+restriction on task CPU affinity masks: a task can be affined to both
+isolated and housekeeping CPUs. sched_ext has no notion of such a
+partition, so it may place that task on any CPU in its mask and would
+silently break the isolation; the kernel therefore refuses to load. Use
+cpuset isolated partitions (``cpuset.cpus.partition``) if CPU isolation is
+needed. Boot-time domain isolation is reported in
+``/sys/devices/system/cpu/isolated``.
+
 Terminating the sched_ext scheduler program, triggering `SysRq-S`, or
 detection of any internal error including stalled runnable tasks aborts the
 BPF scheduler and reverts all tasks back to the fair-class scheduler.
-- 
2.50.1

