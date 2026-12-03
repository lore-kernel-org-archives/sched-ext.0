Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273798;
	b=NywYqV7uN3n3o/wIp3nCTpSKUx/HGLUtoAsxvxqhwipeqsTo9iKCyAJc+wwJgZlwltr0
	 dfmoGva2cOFfcP5Prcz33EuoTd5aHd0X+c++IymBIAc9gc7nvHMgxWCkZUcSDud1qngpP
	 2bTXHRBD/ZtFIVY3ofReiogCYSheH5yh4cg6HzXvF4fIZAcpcZBtzeouVQr1b/FiYhQBV
	 iguFMBllipcbWsM6tCTx+qYvgSF+gqWsHImBm5YAYmIMVBm2Fsvbdjfo4+SST8N/pfC8j
	 sTORH51Pj316pAOdsNXedHr/6Jzn6aEGOD6PJn0p6moluFWZREDBVWobJO9ia6fk/PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273798;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hon02j1wXJzaUxu5KDpB+kGrsutEh/bLtPcT1TKdNac=;
	b=At5HXfkLjKHA/9WTHpilYLPrLFmygKMuk+9U/QDAtRiqeIh39kfiJ41ygwhJTItcjrH1
	 BetMU+vJRmSYzBtJK55FnjfHcgEsns115iPs0RkrIkzd9zRJuJZYqw+VvTWUCCw9xJMta
	 sKsj5tkfCTL9+N+80DwNpjr0fiE2TbpYGwCtZ5lAW38KW1aNS9tcjXZNcaLUnJ2vmaSg7
	 CVHDaghMqJNlNAx2ltQWL7epVQE0sUh97wi7s/oFaoDiZ22x7JQaO7yUt/azccctUcSzI
	 fc1mp9R/du+WFoRX0sJrUygya4kyjU42gR8AQzpyfUZlHCH3gBy+jDJcYhdV4hI1zwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=lvLVewhj;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE07606A33B
	for <sched-ext@lists.linux.dev>; Thu,  3 Dec 2026 04:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE07606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=lvLVewhj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=hon02j1wXJzaUxu5KDpB+kGrsutEh/bLtPcT1TKdNac=;
	t=1796273797; x=2111633797; b=lvLVewhjuhd6+c1NxTcrJLxRL3BJ9aisWOQkfDfHvfCqCvo
	C05ltIRFblxmZi/22YD7aet7jgoMLpAmkiRfrZH8S2C7c1Thguy0xEMZ5Zx5pUaAjrb3LnjFp4jVV
	OWcdhflj3HbfULy7pPlL4hriuYsEahg3i/Mq59ObUDeF57uWYp1FhWdEYKbfk5yyuXHDI+6OmNQ3z
	2w++yOwlbC5Yn9d//q7SpKeTDHHQKTdJ/rXv3b3tPSef9Si5Dm9ev1UsrNHA3dobvFFiCJHlUNaLC
	WM6KDvyJU5LurPI4WZfECf80HvW3M7p6ppYobkALoe/69BmVq89zF+RwN5eBuMjw==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xYyry-00000001TxD-2wcl;
	Thu, 03 Dec 2026 05:56:35 +0100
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
Subject: [PATCH v2 2/8] sched_ext: Mark a task enabled before ops.enable()
Date: Thu,  3 Dec 2026 13:56:12 +0900
Message-ID: <20261203045618.982539-3-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203045618.982539-1-changwoo@igalia.com>
References: <20261203045618.982539-1-changwoo@igalia.com>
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

scx_enable_task() sets SCX_TASK_ENABLED only after ops.enable() returns.
A task kfunc that accepts only enabled tasks, as scx_bpf_task_set_priv()
will, then refuses calls from ops.enable(). That is where a scheduler
sets up what it keeps for @p while controlling it.

Set the state before ops.enable() instead. ops.enable() can't fail, so @p
can't end up marked enabled without having been enabled. The other
SCX_TASK_ENABLED checks, in set_cpus_allowed_scx() and
reweight_task_scx(), run under the rq lock, which ops.enable() also
holds, so they can't see the earlier transition.

Suggested-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 kernel/sched/ext/ext.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index eaa68a1e9198..7e5f58f1d844 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4740,8 +4740,12 @@ static void __scx_enable_task(struct scx_sched *sch, struct task_struct *p)
 
 void scx_enable_task(struct scx_sched *sch, struct task_struct *p)
 {
-	__scx_enable_task(sch, p);
+	/*
+	 * Task kfuncs must recognize @p as enabled from ops.enable() on. Setting
+	 * the state before ops.enable() is safe because it can't fail.
+	 */
 	scx_set_task_state(p, SCX_TASK_ENABLED);
+	__scx_enable_task(sch, p);
 }
 
 /**
-- 
2.56.1

