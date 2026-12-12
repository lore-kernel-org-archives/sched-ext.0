Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039885;
	b=NHrZP0bRNs6DY79HpZJVwQIlKsGDG23XMrw5vGY6fBT0exV9YgmSFuyjKqZL6bjfr3K/
	 49NRfVulgkGFVpIoM9o2DsHVS/f01asqmrW8ED34lX+LFNsNWKpVyhKYNwpFifH2KWhcW
	 5fIXvsnm2oDqVKxsv/5WHJFNeERWNoVz8BuGfxcB0U8UtzHOviFFNsCV/h54iXP1eHbPe
	 Fmi6AxauMJSiLK8N6rmjNPaswHbhrepe+7lmoSI84BypZcXkikAkaag8gSTM0H9ps4Vzq
	 pkElY4a5avXX1RlyE5uABAcek3GAz79s8vyyuxI/viqNyEU4XmjAZ0i5S41CtolOPtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039885;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y7YrXBfiCTSxFjQiF/2QLdrgt/DXaDgCWp8bXZa9uF8=;
	b=A2vkWnysAGTmhB94ddDViXqu98agMeHLJccvutvGsug2H+mLsxWSmfE2eKHmivZhFiIn
	 bLlEYcip4mTeyYs/8XcpQDpjlDhjFTZ5JQRujkrOfS1Vcoa3v7Y80JYDAHOeheKN862Ex
	 /7Izrsvja48ptfVgr0ZoPEjoyVdYMfTxQoEQI82jVtPz558ysr42Qu6f2ztiYd4LTTCNl
	 E+YoEvE6UumaFQER9vP9v0gltvFxKTMG2vSUm8UtHC6IpB13S6i/XxDs6A8rKeIqaFqNH
	 WIf8VxKcS1+cr9vV2rfTc+bW/7qmvD+HrtYr7m2vFM+7lJnlx42TOB69dTltvYyKx+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=aUTTG3K6;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAE8606A325
	for <sched-ext@lists.linux.dev>; Sat, 12 Dec 2026 01:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFAE8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=aUTTG3K6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=y7YrXBfiCTSxFjQiF/2QLdrgt/DXaDgCWp8bXZa9uF8=;
	t=1797039884; x=2112399884; b=aUTTG3K6/mqFDkopyM+CxoBE73+PK+4BeoQxuwxIL8LaItP
	npb0oW7zsgmEHgPL2jArfxkPZ+NZD9nYAX90mNJmA7b9osC3dsTEDBuPz7maYrPvkGRh18MA0nUI5
	0MSUvM8GVfyLRemfnZQH5ggRFdGRHo8XJJsJ8LkXWD/+ZRRWi3AiswL5hoS5+0WYZ1ZnQVkaYUEgw
	lqzWIE6lyRk8q+TgYXeMJUA8U7fcxnICsdlqEbubprBbI8cYR+XEZB0A98A2nd15mkgd0BzuNzV9J
	p7/6oFd8J4rDplR4uye+jI7eliZhQwoN6n4O8rs2KQuh+X9Ywjs+bECBvuJ9VbKg==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xcCAD-000000056Jb-17z6;
	Sat, 12 Dec 2026 02:44:41 +0100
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
Subject: [PATCH v5 5/7] sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
Date: Sat, 12 Dec 2026 10:44:04 +0900
Message-ID: <20261212014406.2730744-6-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212014406.2730744-1-changwoo@igalia.com>
References: <20261212014406.2730744-1-changwoo@igalia.com>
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

Show how a scheduler uses p->scx.bpf_priv. lookup_task_ctx() runs in most
qmap callbacks and costs a task storage lookup each time. qmap_init_task()
now caches the task_ctx arena pointer in the field, which the kernel
installs when the task switches to qmap, and lookup_task_ctx() takes it
with a single load, falling back to task storage otherwise.
qmap_exit_task() clears the field before freeing the task_ctx.

The field holds whatever the sched owning the task stored, and a qmap
sched also sees the tasks of its sub-scheds, e.g. when dumping. So the
cached value is tagged with scx_bpf_sched_id(): the upper 32 bits hold
the id with bit 31 set, the lower 32 bits the pointer's. Ids are never
reused, so values other scheds tag the same way, including unloaded ones,
never match. The pointer is rebuilt from the upper 32 bits all of the
arena's pointers share.

An arena pointer is a user space address, whose most significant bit is
always zero. Bit 31 of the tag is the most significant bit of the cached
value, and setting it to 1 makes the value an invalid user space address,
for foolproofing.

Reviewed-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 tools/sched_ext/scx_qmap.bpf.c | 60 +++++++++++++++++++++++++++++++---
 1 file changed, 56 insertions(+), 4 deletions(-)

diff --git a/tools/sched_ext/scx_qmap.bpf.c b/tools/sched_ext/scx_qmap.bpf.c
index 3951f1f6e3c6..0191e8e6a77c 100644
--- a/tools/sched_ext/scx_qmap.bpf.c
+++ b/tools/sched_ext/scx_qmap.bpf.c
@@ -9,6 +9,7 @@
  * - BPF arena for scheduler state.
  * - Core-sched support.
  * - Hierarchical sub-scheduling: delegating cpus to child cgroup schedulers.
+ * - Caching the per-task context in p->scx.bpf_priv.
  *
  * scx_qmap is often used to exercise sched_ext features as they land. It is
  * coupled with the kernel it ships with and uses its sched_ext interfaces
@@ -256,12 +257,50 @@ static s32 pick_direct_dispatch_cid(struct task_struct *p, s32 prev_cid,
  */
 #define QMAP_TOUCH_ARENA() do { asm volatile("" :: "r"(&arena)); } while (0)
 
+/*
+ * p->scx.bpf_priv caches @p's task_ctx so that lookup_task_ctx() takes a load
+ * instead of a task storage lookup. The field holds whatever the sched owning
+ * @p stored, and a qmap sched also sees tasks of its sub-scheds, e.g. in
+ * qmap_core_sched_before() and qmap_dump_task(). So the cached value carries
+ * this sched's id as a tag:
+ *
+ *   task_ctx_key
+ *     63-32  upper 32 bits of the arena's pointers
+ *     31     1, TASK_CTX_TAG_BIT
+ *     30-0   id from scx_bpf_sched_id(), 1 <= id < 2^31
+ *
+ *   p->scx.bpf_priv
+ *     63     1, TASK_CTX_TAG_BIT
+ *     62-32  id
+ *     31-0   lower 32 bits of @p's task_ctx pointer
+ *
+ * The arena never crosses a 4G boundary, so all its pointers share the upper
+ * 32 bits. Ids are never reused, so a value another sched tagged the same
+ * way, even one that has since unloaded, never matches. An arena pointer is a
+ * user space address, whose most significant bit is always zero. Bit 31 of
+ * the tag is the most significant bit of p->scx.bpf_priv, and setting it to 1
+ * makes the cached value an invalid user space address, for foolproofing.
+ *
+ * qmap_init_task() sets the value, which the kernel installs when @p switches
+ * to this sched. The first call also sets task_ctx_key, which then never
+ * changes. qmap_exit_task() clears the value before freeing the task_ctx, as
+ * the kernel clears it only when @p leaves the sched.
+ */
+#define TASK_CTX_TAG_BIT	(1U << 31)
+
+static u64 task_ctx_key;
+
 static task_ctx_t *lookup_task_ctx(struct task_struct *p)
 {
 	struct task_ctx_stor_val *v;
+	u64 key = READ_ONCE(task_ctx_key);
+	u64 priv = scx_bpf_task_priv(p);
 
 	QMAP_TOUCH_ARENA();
 
+	if (key && (u32)(priv >> 32) == (u32)key)
+		return (task_ctx_t *)((key & ~0xffffffffULL) | (u32)priv);
+
 	v = bpf_task_storage_get(&task_ctx_stor, p, 0, 0);
 	if (!v || !v->taskc)
 		return NULL;
@@ -1015,7 +1054,9 @@ s32 BPF_STRUCT_OPS_SLEEPABLE(qmap_init_task, struct task_struct *p,
 			     struct scx_init_task_args *args)
 {
 	struct task_ctx_stor_val *v;
+	u64 key = READ_ONCE(task_ctx_key);
 	task_ctx_t *taskc;
+	u64 id;
 
 	if (qa.inject_mode == QMAP_INJ_INIT_FAIL &&
 	    !bpf_strncmp(p->comm, 6, "qmfail"))
@@ -1059,6 +1100,16 @@ s32 BPF_STRUCT_OPS_SLEEPABLE(qmap_init_task, struct task_struct *p,
 		return -ENOMEM;
 	}
 	v->taskc = taskc;
+
+	if (!key) {
+		id = scx_bpf_sched_id();
+		if (!id || id >= TASK_CTX_TAG_BIT)
+			return 0;
+		key = ((u64)taskc & ~0xffffffffULL) | TASK_CTX_TAG_BIT | (u32)id;
+		WRITE_ONCE(task_ctx_key, key);
+	}
+
+	scx_bpf_task_set_priv(p, (u64)(u32)key << 32 | (u32)(u64)taskc);
 	return 0;
 }
 
@@ -1068,6 +1119,9 @@ void BPF_STRUCT_OPS(qmap_exit_task, struct task_struct *p,
 	struct task_ctx_stor_val *v;
 	task_ctx_t *taskc;
 
+	/* Don't let lookup_task_ctx() return @p's task_ctx once it's freed */
+	scx_bpf_task_set_priv(p, 0);
+
 	v = bpf_task_storage_get(&task_ctx_stor, p, NULL, 0);
 	if (!v || !v->taskc)
 		return;
@@ -1124,17 +1178,15 @@ void BPF_STRUCT_OPS(qmap_dump_cid, struct scx_dump_ctx *dctx, s32 cid, bool idle
 
 void BPF_STRUCT_OPS(qmap_dump_task, struct scx_dump_ctx *dctx, struct task_struct *p)
 {
-	struct task_ctx_stor_val *v;
 	task_ctx_t *taskc;
 
 	QMAP_TOUCH_ARENA();
 
 	if (suppress_dump)
 		return;
-	v = bpf_task_storage_get(&task_ctx_stor, p, NULL, 0);
-	if (!v || !v->taskc)
+	taskc = lookup_task_ctx(p);
+	if (!taskc)
 		return;
-	taskc = v->taskc;
 
 	scx_bpf_dump("QMAP: force_local=%d core_sched_seq=%llu",
 		     taskc->force_local, taskc->core_sched_seq);
-- 
2.56.1

