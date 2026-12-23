Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020555;
	b=eM0CySljVQcFu/zPC36uLvC1Dupt7cNMe04wZ5qzuH2WAPxYEmGT9VIHFr1WF0QRK25N
	 I4oaP9DLHQ4sbH2YXg1mO/pUlh+c/s/JMRjDiWwW3+7vyWdjyCf72HxDt4Hso8F2drSGH
	 JwUNUl0AS+dYPKyDrDpYTM0SuHGfHgFnBAzPgtRgVuKKYNJn4zlHWd5wUuwQcCek7SN1U
	 SllvDu3WaEGgXOzeZeskJDaYUrKBd+l5fyXXxALdxai+nMVEdJHfQ7yN5p8gdKmx3sf9S
	 DNEt7aNpCE//zbnzTvvngBkC+fkbFL/y4SpEqTOb6XUKR9WSyfA8A0IdX/UocotqZTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020555;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=4Ib832EKUKCPRu/o3FMYyDoU/VbUHpif5vG/ErVn44E=;
	b=KjHFO6u7lj3G34Ktd/jSnI0if8AJ1yHMS+xPPjNJcwABcP/cn5iBfC0OAcYVFEoq1TA2
	 ElmuCzFcNooClOxUqTJJAPeEw+39M6/bYTqPWYuV467O9xnJeRAj7XqnSZieiZ+0H+rrN
	 ACZ5UXWNRopXt2kkEovyId8mZy4pkzMho8Y+MsDKXMIzGieqxB+AheT1BpptPfRo8JQzU
	 oVj+0z0DBNGnVK5LABBHFlNirkYq3tfM+1EIE5DoAXY7PyQHpOdxZVHOzyAuyobQRgssy
	 v9UJeTmI3/0QjG6eJIu7ZwPAhG9WA8kdSR5tbSVn43I9toe4L5Y1kt/ziQ+A1ZZikOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AC3606A31A
	for <sched-ext@lists.linux.dev>; Wed, 23 Dec 2026 10:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: e346db9afeb811f19a56ed5b684f684d-20261223
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NO_NAME, HR_CTE_8B, HR_CTT_MISS
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME, HR_SJ_DIGIT_LEN
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SN_TRUSTED
	SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD
	CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:0aae0cdc-10ac-4019-a973-5c39fdf9694e,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:0aae0cdc-10ac-4019-a973-5c39fdf9694e,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:9f91eb68dc82bffa4fc82bb82647deac,BulkI
	D:261223180909LBZVZY8W,BulkQuantity:0,SF:10|66|78|81|82|102|127|136|153|86
	5|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil,RT:nil,Bu
	lk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:
	0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e346db9afeb811f19a56ed5b684f684d-20261223
X-User: sunshaojie@kylinos.cn
Received: from sunshaojie-pc [(114.244.3.119)] by mailgw.kylinos.cn
	(envelope-from <sunshaojie@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 451238010; Wed, 23 Dec 2026 18:09:06 +0800
From: Shaojie Sun <sunshaojie@kylinos.cn>
To: tj@kernel.org
Cc: arighi@nvidia.com,
	changwoo@igalia.com,
	linux-kernel@vger.kernel.org,
	sched-ext@lists.linux.dev,
	sunshaojie@kylinos.cn,
	void@manifault.com
Subject: [PATCH v2] sched_ext: Document SCX_SUB_MAX_DEPTH
Date: Wed, 23 Dec 2026 18:08:51 +0800
Message-ID: <20261223100851.539542-1-sunshaojie@kylinos.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <74b1314081f5ef0cfe39cbad962b5042@kernel.org>
References: <74b1314081f5ef0cfe39cbad962b5042@kernel.org>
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
constant carries no comment explaining that the root scheduler counts
toward the limit. Attempts to attach a sub-scheduler beyond the limit
are rejected.

Comment the constant to document this.

Signed-off-by: Shaojie Sun <sunshaojie@kylinos.cn>
---
 kernel/sched/ext/types.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/sched/ext/types.h b/kernel/sched/ext/types.h
index 943d8d429a2c..33d7275d4185 100644
--- a/kernel/sched/ext/types.h
+++ b/kernel/sched/ext/types.h
@@ -55,6 +55,10 @@ enum scx_consts {
 
 	SCX_REENQ_MAX_REPEAT		= 256,
 
+	/*
+	 * Maximum nesting depth of the sub-scheduler hierarchy, including
+	 * the root. Attaching a sub-scheduler beyond this depth is rejected.
+	 */
 	SCX_SUB_MAX_DEPTH		= 4,
 };
 
-- 
2.50.1

