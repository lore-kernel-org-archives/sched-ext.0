Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285081;
	b=LrM5W7DEOwDUNPyXj0x1XC3Lez5yxZ5ga8b3rpyjuNflKLbhXkI6x9U0vRJc2T/XWBWj
	 o3msVIKL4V95vdZYxFnkSDDhMXJIYGw6ONOIO3gL0IJQbMBJCL4jnQsAn/vueg63Pshj1
	 9aD8VA+KzsPECZiVJdGu6PGvalKbtrtW0c5y7byuEhurASxJEhu2zYsYgx9CW2oqkCwcc
	 xVBOBEReTSQKuORujRnIg3F1++xU2CyhyW2ITBjCUJJrY+HLOLKlHPZTvZGqZaYHd9APi
	 lndCidtql/1/j4k2TAG2ctp12EY2Rbnd0CaCERPhDjkL3CYQwlSF1inEXuQVzaVgNsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285081;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P+JCvLy9e6yxJybOhLZUvbeFbAq9uGgsY+DaEqghqKU=;
	b=MgoUc3fFzqkuXSzRvrRRvuwIqXiunQbRWeJvBMXOdXG60RHD6pvr2spZRwFr0ELXw9z/
	 m+nw2+LS3Fh7/PXtEzbfAk0CUrx1sJL0EB0XO0yLsOrwE9370upRkB7fJTGxbJ/9VsJZB
	 yVsabuDMfF2I2K05JRxyWAWEOPlOuAFRnbgeqGBU/gOJlzzSHwz1t0gf+ljdloqLyXOA2
	 PkNVb2GWk5lQHpAwSWHP1QXl3U3gqdCdyJ4THBk4Vb2KFQQrpvqHW8/Tznw0lj5Bj5bgL
	 hlSzAkqUVasn8PjzXIE66XwaCjBhc6fXpPNn1VDFk4/jeDEakCb7t8vr9pGgXcrgrwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7190606A332
	for <sched-ext@lists.linux.dev>; Thu,  3 Dec 2026 08:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7190606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 26b6a398eef011f19a56ed5b684f684d-20261203
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME
	HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	CIE_BAD, CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO
	GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1ad8e2e5-5aba-4658-bbb3-1249b0e79b33,IP:10,
	URL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-15
X-CID-INFO: VERSION:1.3.19,REQID:1ad8e2e5-5aba-4658-bbb3-1249b0e79b33,IP:10,UR
	L:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-15
X-CID-META: VersionHash:7db8b62,CLOUDID:83efd9ccf20a13d4f1f82ab814be62d8,BulkI
	D:261203160426YMNTB9QA,BulkQuantity:0,SF:10|38|66|78|102|127|136|153|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil,RT:nil,Bulk:
	nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,B
	RE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 26b6a398eef011f19a56ed5b684f684d-20261203
X-User: sunshaojie@kylinos.cn
Received: from sunshaojie-pc [(114.244.3.119)] by mailgw.kylinos.cn
	(envelope-from <sunshaojie@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 382948186; Thu, 03 Dec 2026 16:04:23 +0800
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
Subject: [PATCH] docs: sched_ext: Document the isolcpus= domain isolation restriction
Date: Thu,  3 Dec 2026 16:03:37 +0800
Message-ID: <20261203080337.732449-1-sunshaojie@kylinos.cn>
X-Mailer: git-send-email 2.50.1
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
scheduler if isolcpus= domain isolation is in effect"), but none of the
documentation mentions it -- neither the sched_ext overview nor the CPU
isolation guide where isolcpus= is described. Attaching a BPF scheduler on
such a machine only fails with -EINVAL from the bpf link creation and a
single line in dmesg, so users have to reconstruct the reason from the
housekeeping, cpuset and sched_ext sources.

isolcpus= domain isolation only removes CPUs from the sched domains
without restricting affinity masks, which a BPF scheduler cannot honor.

Document the restriction and the supported alternative -- cpuset isolated
partitions -- in the sched_ext overview, and cross-reference it from the
scheduler domain isolation section of the CPU isolation guide, which is
where users configuring isolcpus= land.

Signed-off-by: Shaojie Sun <sunshaojie@kylinos.cn>
---
 Documentation/admin-guide/cpu-isolation.rst |  6 ++++++
 Documentation/scheduler/sched-ext.rst       | 19 +++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/Documentation/admin-guide/cpu-isolation.rst b/Documentation/admin-guide/cpu-isolation.rst
index 8c65d03fd28c..f18360f6f014 100644
--- a/Documentation/admin-guide/cpu-isolation.rst
+++ b/Documentation/admin-guide/cpu-isolation.rst
@@ -116,6 +116,12 @@ Interfaces
   less flexible alternative that doesn't allow for runtime
   reconfiguration.
 
+Note that boot-time domain isolation is not compatible with sched_ext: the
+BPF scheduler load fails with -EINVAL because the isolation is applied to
+the sched domains only, leaving the affected tasks with their full CPU
+affinity mask. Use cpuset isolated partitions if a sched_ext scheduler has
+to be loaded. See Documentation/scheduler/sched-ext.rst.
+
 IRQs isolation
 --------------
 
diff --git a/Documentation/scheduler/sched-ext.rst b/Documentation/scheduler/sched-ext.rst
index 0e97fd019994..6814574efa90 100644
--- a/Documentation/scheduler/sched-ext.rst
+++ b/Documentation/scheduler/sched-ext.rst
@@ -60,6 +60,25 @@ by sched_ext, while tasks with ``SCHED_NORMAL``, ``SCHED_BATCH`` and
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
+sched domains without restricting the affected tasks' CPU affinity masks.
+As sched_ext honors task affinity and nothing else constrains where those
+tasks may be placed, it cannot keep them on the isolated CPUs and would
+silently break the isolation, so the kernel refuses to load instead.
+
+Use cpuset isolated partitions (``cpuset.cpus.partition``) instead; they are
+reflected in each member task's CPU affinity mask and thus enforced by
+sched_ext. Boot-time domain isolation is reported in
+``/sys/devices/system/cpu/isolated``.
+
 Terminating the sched_ext scheduler program, triggering `SysRq-S`, or
 detection of any internal error including stalled runnable tasks aborts the
 BPF scheduler and reverts all tasks back to the fair-class scheduler.
-- 
2.50.1

