Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944184;
	b=jc8L5w3HxeTW+FDqw0qER6Qy+ADOnSrKN3FCevz4RtAK67LqcwDP1i9edezQm/oopFfi
	 IBnO6Im8xqXNwll031iynZ+KtT0O9bhZMsCWrM8/mL/LTShX0F1EGv9JkK9i7NKMVLUlh
	 LEX+OjBpbZIY7Ncsl6LkHvn0/9YW6vuNtR70/dzJmyMrzDbnSoEZ40GkA9mbSSKC8U+LU
	 i+/UJoejbYh/7CKMkRunSEkyzdKSutt8EoF67qIBZGosBxxW0omewaVeuwZiFNHnJ6qZZ
	 AZmlH0jGoP/igXNc6z5t9CdP7jSMlwC80ei+OE4I7EY3u1qe0F2wUh/THArRCa5bUHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944184;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=taVWfQrcz9kjom92WE9uiNBMXb95C5wpxMOxOBjAb9E=;
	b=Q4H5YDHKt0Hl7EvalnZhRy/BMXKYONvUi8e7waXFfN00CpLL2qNTXjC0vvnjZiEPDPGu
	 EqmksZgem5A4iMpTezuww/eMr2LHX4nXBRPqY8FfPPyEL+8QW2+oVBZwUdAH2f1vOG+Jq
	 ZxA9w6RVPqM6rjU9JxArTzZL3ikO+vr/5xwcw6IFrtqN4RIDAkm+2HOWWRQJVgB8aImYO
	 HZUoFwhHIs4pUAz5TdVmLFTR7Ela7WY0W04mJS+Hf5wPYCZPs3MmFHty1hYx0+WwTwMX7
	 RYaGaHQ9JGAyZ5tLTWwqbbn2GMyI/1jVXRB8DWOAy9dtdvHNkGVmcsmWMHQqKZMdvfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EE7606A336
	for <sched-ext@lists.linux.dev>; Tue, 22 Dec 2026 12:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EE7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 10be3404fe0711f19a56ed5b684f684d-20261222
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME
	IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SN_TRUSTED
	SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD
	CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ebe8b638-cdef-44c1-aca8-b99330bf31e5,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:ebe8b638-cdef-44c1-aca8-b99330bf31e5,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:4313bc7b48f4777949e33c0efa170865,BulkI
	D:261222205616GPA1AGOA,BulkQuantity:0,SF:10|66|78|102|127|136|153|865|898,
	TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil
	,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:
	0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 10be3404fe0711f19a56ed5b684f684d-20261222
X-User: sunshaojie@kylinos.cn
Received: from sunshaojie-pc [(114.244.3.119)] by mailgw.kylinos.cn
	(envelope-from <sunshaojie@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1632094948; Tue, 22 Dec 2026 20:56:12 +0800
From: Shaojie Sun <sunshaojie@kylinos.cn>
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Shaojie Sun <sunshaojie@kylinos.cn>
Subject: [PATCH] sched_ext: Document SCX_SUB_MAX_DEPTH
Date: Tue, 22 Dec 2026 20:55:44 +0800
Message-ID: <20261222125544.345111-1-sunshaojie@kylinos.cn>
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

SCX_SUB_MAX_DEPTH limits how deep sub-schedulers can nest, but the
constant carries no comment explaining its meaning or the fact that the
limit includes the root scheduler. This makes the off-by-one semantics
easy to misread.

The root scheduler is at level 0 and a sub-scheduler's level is its
parent's level + 1. scx_sub_enable_workfn() rejects attaching a
sub-scheduler at level SCX_SUB_MAX_DEPTH or deeper with -EINVAL, so the
hierarchy holds at most four scheduler levels in total: the root plus up
to three levels of sub-schedulers.

Comment the constant to document this.

Signed-off-by: Shaojie Sun <sunshaojie@kylinos.cn>
---
 kernel/sched/ext/types.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/kernel/sched/ext/types.h b/kernel/sched/ext/types.h
index 943d8d429a2c..4fc93dfb12be 100644
--- a/kernel/sched/ext/types.h
+++ b/kernel/sched/ext/types.h
@@ -55,6 +55,12 @@ enum scx_consts {
 
 	SCX_REENQ_MAX_REPEAT		= 256,
 
+	/*
+	 * Maximum nesting depth of the sub-scheduler hierarchy, including
+	 * the root. The root is at level 0 and each sub-scheduler is at
+	 * parent level + 1; attaching at level SCX_SUB_MAX_DEPTH or deeper
+	 * fails with -EINVAL.
+	 */
 	SCX_SUB_MAX_DEPTH		= 4,
 };
 
-- 
2.50.1

