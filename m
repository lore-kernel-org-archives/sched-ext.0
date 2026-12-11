Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998294;
	b=Q8G2f3BmNSHpRFhHq+THYsGwRv/v0jSQgIj3J/hyNW5OFGmnC3cwehwP3S16GfTi4NFO
	 Ds3uG8OyikHNvp2NAUdF+OjWo4+O/RNzkAcfxYfFgQdlei0XypDfL+wTbjCo2iqu4Umwt
	 s/tp55iX7kp23xwCXTFWZTDqTNf2/lIGnV6ndSV3pqU+OQNlRkfeQI+/cxyRK5cmZZMxh
	 T2P5O1Uy6E3LbYhhEX+26OAXIRHYxepsmnpljAfuq/lb8ccbr5FKfiAyY14q09TbnZt2K
	 r80YMnigIT8gfWKgIJQ22mOQAz8SRIv/4I7FqW3A1L5oc/h3OwaoVdflzo+oCiYgtIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GnbCz2cnY8XAAVRvMT5RPXqqYxVozTR0MoNIdxYL7tQ=;
	b=tuIQTGh2Jzx3yNREBazTYDTFjTnVwWoLFU2mUzYYVcrADsY2Z8vaJOA1FoBDS3/jifBF
	 E8WvTy3Q7Cy3SQkj7j+4MvP9zSVDUTXWlyExOtdowP/DA5vsQt0ceJby/nXKC37BOWJJg
	 5PY2tjXTjv1l454UAEzZE5djjHOdp7cAiLaJYFunQd63FIiiTItlpS8v3OAmkbEyYnfeO
	 WKbOzp9V/miIU4mLtougLFxr4+cMyP/RQRRoJNVWDpZ32IOMriu30fq3k15NAnKUS7G+I
	 Pnetm7PJmt5mD38knQ0+ZNo/n/sXsxdZalI4V+GI/tW8IkH8Dv9UT8S5vNAnV9wnaWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eoVqdZ7D;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233EA606A69C
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 233EA606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eoVqdZ7D
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492f0a1b685so492684f8f.0
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998292; x=1797603092; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnbCz2cnY8XAAVRvMT5RPXqqYxVozTR0MoNIdxYL7tQ=;
        b=eoVqdZ7DY99bcFAg/p/VlHL7fGweFFSooXIPARv/QOoHxgXVX5QjZfiJ7F/2eVLqfE
         vJ8xbBN4QCwITrNh0SpB+fPjGEpaHh9gCu68QvkXVRaCBOGqWg1TZ1K1XkdbHBNPP7bc
         l42qQafcalpp02nfRzUI/TrJW8XSGAlGhZvOntGIbgfo3hjwjOWD/u0+uoMzvXso3lIv
         eKWgEBCM7of+aAY88lyy8Z7dsGBo7yQ1gy5+2FZable+mjfAaAhNWjWz7H4dPMQKhFhl
         1Ohu5i8D6guzZKGPDRJGqAMBZku96BzJYPL05t7O2fEXtYRwyE201ZI8koOqzqhBp17Z
         WpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998292; x=1797603092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnbCz2cnY8XAAVRvMT5RPXqqYxVozTR0MoNIdxYL7tQ=;
        b=M+tC/7bKgRGS6cZu5ES1ZcFTaRzkRZgG5Smi/eJiQaHJWLTq2KGqIJlTMh03+UMv3Y
         ujS85VoWNab1czNGNo8SXHDP4eCJ3O3k+chub5exOE9Mkn7qOlR21Knu6vQV/pLTIceL
         igHVcnmWGhPZVbac1cVVoE9WkBHyypS2ri4kjS6NHLzEkaWkT8KinwMkmJr8xLyo2k9g
         GJpDdfmQ13lI1+BFYgbdMDK2Q55EhKxN0QWGIFf4IlFIlG+Gl6fBPfNmOwXQk8oBINFA
         AUT/NnkEW6Su1E11y5+a96o4Q4SrraXAY91riVSFeThBkh/TZoGRU0c/J9JlJiAbX/V8
         NBOw==
X-Forwarded-Encrypted: i=1; AL+hErFNSuoeg0TJ+bb2McPSUN90xUedZH7oW8GfLmzX4KyPcblBU4g+9JIawJaGAEu6+aQuQ6hlLFhawOY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEgQr82J6Hw5JN11fQoDKEKNSxW8jVNOmrdGa1TGyRP373A3KeU
	MVVxTNsw9AUkh8HQDWDe/CNzsJElhy03zgt5CR/HekLWY3B+jgvoqnhrR4wkx+nPpDw=
X-Gm-Gg: AZFdTZec5Zod2T/tt0jVo2NUslnM9MghjF8f9RouktXKb/1npzOFd+yakYNodKJcuiZ
	ZZf/iC/aPM03StvqVzDTUQBdSLhSF41SQtwjMtHSxutfSXq+n819igK5QqlKVgrKCn4MpgXk0hl
	N2t81D2tHRau65/rMlW5m7S6AuvL08v6TRmEPc+BXmIrewZVnb+eG3Rw5gYTShULAkDO9Zt3vbK
	40fSbeAjrnNb6T+E9yiOQd93WceJqtkbzb/FiEaa1Z5tNT56DwdtBxNcXJ49lz+vr9I75MrA/zM
	k9tRLRUbnmxaF2FYF1xSoP5KKUA9E2sqqlEq8fHXafNjKEeNB3BUg1XEa7O7ous/UZx0pvrtK81
	WNRMsp3pE7/8+ATYTc4liaF52tVTX7a7k3rQTG5ZBcGOpNclNusi0aq+9B43Qgh3Rg0AN1unRgk
	Khh99k+8TgDXUDOdqybK3PC3YoniZDRFsjX7NQujEOEQfzj7dRXGfZYYFcuGvXkQ7VOBNX+3Jtk
	hTs44pbMek4d+RLEnXkWwt0RDhAEEWCqiaeeAJXdMSQ91DolaZQZ6vqvReWUxPz1p6jDbrGo1EP
	izjLB4oUkCdtjomF50BMeq6uHh8PynphvOcbZzmInAxT1w==
X-Received: by 2002:a05:6000:290d:b0:4a7:b8ab:df75 with SMTP id ffacd0b85a97d-4e33e0d3352mr4396059f8f.44.1796998292286;
        Fri, 11 Dec 2026 06:11:32 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:31 -0800 (PST)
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
Subject: [PATCH 05/20 v4] sched/eevdf: Reset lag when waking up on idle cpu
Date: Fri, 11 Dec 2026 15:11:03 +0100
Message-ID: <20261211141119.1442608-6-vincent.guittot@linaro.org>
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

When several tasks wake up simultaneously on an idle CPU but their prev
CPUs were not idle, their final vlag will depend on the enqueue ordering
as the first one will lose its lag but not the next ones.

Reset the lag during the enqueue if no fair task has already been picked
and set as the running task.

As a typical example:
- CPU0 is idle
- TA with vlag 0ms and TB with vlag 5ms wake up on CPU0 simultaneously.

Depending which task grabs the lock 1st, the behavior will be different:
 - If TA is enqueued 1st, TB will be enqueued with a positive lag and will
be picked 1st.
 - If TB is enqueued 1st, it will lose its positive vlag and both TA and
TB will have 0 vlag when eevdf picks next task.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
---
 kernel/sched/fair.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index b0bfa5d98760..be48bca84081 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -939,12 +939,21 @@ static __always_inline
 void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
 {
 	struct sched_entity *se = &p->se;
+	struct rq *rq;
 
 	WARN_ON_ONCE(se->on_rq);
 
 	if (unlikely(se->vlag == 0))
 		return;
 
+	rq = rq_of(cfs_rq);
+
+	/* You can't claim any lag when waking on idle CPU */
+	if (rq->curr == rq->idle) {
+		se->vlag = 0;
+		return;
+	}
+
 	/* Lag of migrating task is handled during migration */
 	if (flags & ENQUEUE_MIGRATED)
 		return;
-- 
2.53.0

