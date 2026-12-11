Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998286;
	b=wkCgEMjC1hkUNoWCH8jOFbqnH52O1IkdvQoY7hKFMwa/hxZsSv1ezopYOGuYVKmplGI2
	 VggxnmGpW/aRvbcgoYEDJbTbo7zybEZpneTe09gIHwXgjv9mIx58XShIwQdyS0LX5UhI3
	 2tPHjbDMlRvtrGDIo1IPCA9nWUvEbhpW1+jfDJP9VADgtvFtEriccebgQj4eqtJNKqyTI
	 woUSXguXUbkKPjFbptlyBl9kUHgfl5Mtir/FwMrWXghVbymqC1NtIi1t2o0Z1R8mhLunj
	 SlvYrVme5La3mYb6HwqO0fJh4nsy/V3lr0D32sNULsHBzXaTDXmzEtrTwnJCHVqOG2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Aaxaol3rd76qBTl863ZOznX0T2wdKJHEIbY7ULzm0SA=;
	b=4fUbqIfY1tqiw4SYxoBFZ9oN9fzOabH7vFq9+E2d6WGcbL754PtpWf3kuMdrFeUEi3l8
	 Sph5CSGqLuH01aCw0NWztd486OEGIe2oA8xcZA0Gm+uT839wiLZYSofimVQcBLfrfOs0n
	 colaWxVqmJrbAybrOl7c7M1S3Gfd5IFkhrnN8p13Uj8+7nDJKcKmpMuOvD0ViL1tBYg4/
	 qiXIly3dVR2kth5laAfoFyBkDiiXKOKXjL++YH+HEuzove49Mj7hv7wihrNP4Tfc1B1y/
	 IpDdcxuH4N7ggmJwAQg+rELR2o8ZiAL4dALGGnISMJx4PwjpnqnGlEs7Brgeddw3lMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Qu+jvs/+";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD105606A33A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD105606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qu+jvs/+
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc20334795so8663855e9.3
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998284; x=1797603084; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aaxaol3rd76qBTl863ZOznX0T2wdKJHEIbY7ULzm0SA=;
        b=Qu+jvs/+h5ZSlcFqD92AtA3eaWb2P0ca05Nei1PFMQ2dyI6eOKLvWgJzj4FOsX7p7y
         0Byu651CSIerxcx0IBGPC6iaa9LMlIquhYWWQGIw4plRJZ4OHf388ggyDV/o4rLceUdx
         Ut6Yz7fRMVFC1U4GngOaasPtoOQaylnxaTJsojQARhDjR2pi5LkMtCaIy/zB4boEAGbp
         EY6rWHF3QqMLqOOkPRNBSlcYaeZDOkkHTmolgtQByLc2xt/c8bWdBNUHM2fpzt1+EOSf
         4weKLAsT37c5eDd//JinCbRdB2kj2/zBc8i2B3ytX7OJp8Plbx+zlHuzzJepNwOiIhQW
         LIyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998284; x=1797603084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aaxaol3rd76qBTl863ZOznX0T2wdKJHEIbY7ULzm0SA=;
        b=0r0cZGTkHNOdY6pv6fNPNmyZqHCzCXszEWHH2CHGt0bhD7FTpm8SH2ZpabtRgMa9L1
         LlkKcRWfZNbyiYrUPYjkmmEI9jg4xtzSkke1NKxixJSsrLWB1/26nwIwrda+FXSxqCL8
         BjMqXh1T/LNtEkMJpoC8AFwaaNatlOLHd+F/jzC8sAg/L3wa+/1pNs9rbp3P+kifZvgt
         7ffw9xhehSM8OCTql52uw4FYEEtCLMhT8868owh81hc5LdhIWGm6r0oqvp6Aqzu6bG7t
         Cm4e3BGj5HAf37mLOsBmQLneNzIqmsKoVy/hq8y+dXvzCM1rh6YKuNuOHGeqtJrT+zr+
         qo2w==
X-Forwarded-Encrypted: i=1; AL+hErENiWQTRTmORJkAWufPmpxEdbi26cLU+DmStwK/KK5vbGks6ON3HZpZDFxMnXkr6rRzXI8dFgPtgjI=@lists.linux.dev
X-Gm-Message-State: APuU4Z+HPI/UWjU0Dsb0WSsKF0AoHHlv8WWTTpSmi4spWYzgfODL2M5a
	mrmgD9Xog8IzcIkfTgQzlmVX9bTkhlx+mR3VnAnDVLCWHK+XUlnBRc2J60pJCA6M3AY=
X-Gm-Gg: AZFdTZfY2attze9YD4b3K6MHntbkSpB6WFiAJxfS/eUR+xVfERXRniUC3ZAA0u6OfmK
	w9QImMJoI9FjEzPEzzRB0GqNzQeXeN0yrNbGKyye9/s1bSH44V+APZzWy/Cgv6y6chjkf9zo9yR
	b3ePOMAv+YOlHdKU96C6f9kuL+pZCsFwTVOEmg1DpMib4m4uC/4YAiSaav6CJPGQXSfCCPGieKT
	qzDk28gEL39sGybAOSeml545VGy2lm1NErJlCL8VVMLOnwrHSS3IUIxRPGxPrYwJeCx0mUUpRDk
	1BO3YiSL6kcoW8qSzfbDIlR+C4BvBJR5bEn5rn8zsTQ0nBiAe+m7GXlljoICerWrvKVMP4doR0S
	OmpGoFKaNW5PK1eQOWh0blDLX7klqyuleyqdoV6kBMVZIWMVFfmBs+2tYE4CcJtzCbl7xfibkqu
	q/mKv9g6u00fCqzpuqNxrFpcaEHqbwGzmFzFXANFMNZhR4ou1i2ex6fgJFPc0w8AxuDvZfBsP4Y
	ikK7q3h/mLpWW9mnNWK1e3I67HiQ7mvpFEglTXBNT/xd5LO0dclyDvLaqyWQiSfy4Eix5dpyIlc
	+O0qKnUhzLlLjs/jHhq9VnVmIqdHM+Xf1h8Wmbmd+IYcgg==
X-Received: by 2002:a05:600c:860b:b0:4bc:2600:b6e6 with SMTP id 5b1f17b1804b1-4bc27ba7409mr50934885e9.31.1796998284174;
        Fri, 11 Dec 2026 06:11:24 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:23 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when migrated
Date: Fri, 11 Dec 2026 15:10:59 +0100
Message-ID: <20261211141119.1442608-2-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

Make sure that se->exec_start is always cleared when task migrates even
when migrating on a throttled cfs.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea90e0c3d0ce..f36aa3f31ddf 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -6589,10 +6589,6 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
 
 	account_entity_enqueue(cfs_rq, se);
 
-	/* Entity has migrated, no longer consider this task hot */
-	if (flags & ENQUEUE_MIGRATED)
-		se->exec_start = 0;
-
 	check_schedstat_required();
 	update_stats_enqueue_fair(cfs_rq, se, flags);
 	se->on_rq = 1;
@@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	unsigned long weight;
 	bool curr;
 
+	/* Always clear exec_start when task migrated even for throttled one */
+	if (flags & ENQUEUE_MIGRATED)
+		se->exec_start = 0;
+
 	if (task_is_throttled(p) && enqueue_throttled_task(p))
 		return;
 
-- 
2.53.0

