Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998292;
	b=CdKBew1NB3BeGflEW4nlFyI9rzPZX5y2vWU5ycrX32CGlu5esjNagd66C4dn/oOJ0KTs
	 KNAKJ9NYOggTsFZnS4eK1Y/dghx2yNX9IN0Qlpxh8f2nQeMn+zAHAtnraYgMukwiYsTzO
	 4Eid7vtADPWlS1niSMoI/L9gj1ff/n1jjiDdw7/ffDu3SNTlbmUpZcmqnAhp9fxKP5PvZ
	 jqpgGw0MqRfMZ6Y71QylLA5wOXm+Kwt+lppmLV4wJoh6BuikwYNQSzPZFeKFweqULJLBQ
	 dfWMMfz39IpKPJ+6X5tf3FJ/XjZZsJvptUgglrry2tifM0SPx0vUadBnzPiDDoWwFeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9DCg8hhjEiMLC2i0f/iN+dnw0QXNhmKGPfphHIGyvxQ=;
	b=YbvLamYHh6Na4toK9htNebl66vX+mQ+BPZWigzjt4tOXMKTulY+z/QVaui0Bwzeem1N+
	 ZOPU2UU/hacdTStQZc9Z/KfsGIwPwlUy/yUcQQmZO8sxaayhBhY/DM4K5z2JMVobcX5bN
	 09ZMSEso9OJaqYqIodK19q902tL3w4Z3mtZzPnILeMTbzSEPZGcUr8rGDeqQ/63yTNKRI
	 aKNhvc5BcCQdyqNxnZSiEmGlctnN24lwn/pii7KOWrNE5j4AuYNXNyg/fhTaZx4/1SZ9s
	 sR2pTCBbhJH+bhUes4wl0g4JJCRf+dBStNUQ5nTrxEUYB6/CU1dJ/7KMDZnzxWfDO5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FoSyo5FB;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5572F606A688
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5572F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FoSyo5FB
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e09aa5264so512851f8f.2
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998291; x=1797603091; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DCg8hhjEiMLC2i0f/iN+dnw0QXNhmKGPfphHIGyvxQ=;
        b=FoSyo5FB/Taj5kVaTiWDGTXlKPUwxJ/CUjDiM/v11ybWFS/jHftEBP/cel7PgeDiDT
         zF9OQ1oddx9n84cD0gXm4yj/YSjcTjtlPi7W+pohe7UDsb7Hso6yYU31dGKym3Q6nYb1
         5gw02IUpohIkWZJdLA7+30Z3Uq1tRwdLiESkTCJAtsMVoClpEdZecVNhfHF+nspQn2oS
         nVSBolp9Tdv/KufMUEiu/OS5Ao4k2E3sgWipsMOXW6MkvfBf0/tZ3wvalJaapXT5iZhy
         gHqeh3QNFihpQOC4ej1jKc9/tnbfBDuFa6cmBH/1YHzgpfWiRfWI2zi2sEcuBffcxqzd
         wgoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998291; x=1797603091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9DCg8hhjEiMLC2i0f/iN+dnw0QXNhmKGPfphHIGyvxQ=;
        b=0NKq4KBZVuzGDZNoqVClSIWGBK/XZjCUzVfqSst6cktiLcmrsXlXikApQKut7TBUJw
         VQixUGb2uLe9aXu3ZxrTVVrg6iwRfHSz9tQfw6qd5lTrgPnY/jmUi3H2kA1itxV3pfwL
         7y2ItnxN35KdQA7Kq2+ALLygkM2sZUYXe8MtEO6U2j9ZN8iwSffrhj8HIdSs7cohZOGM
         NxhiA3asbsr0egGsTdPYNsuGHSpBv0Ozo1GYdMpeJfnx9rNxZ80phttyhWCzXr4LImHq
         M63RTlXJ/pGjEuCEPzbR1udkMiaoF+6BOsA+IcXZuVdHjCRTQD0g4q7hkCKNX5risrj8
         fquw==
X-Forwarded-Encrypted: i=1; AL+hErHi1Fj1tDYOHhKMmtB4zUzZQiR9nhEwcZwcaNqquHtcchZp/hSs3UrTLdxp+mH7HY5y1kYGP++aVP8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFtUykTkO8UwtWmqZ8U4Ca1pNUiQ+W66eYKYz5esZw7s8XGCfeo
	VCbYM9au1ua4Zk4Zj1/xV2bkq+AhJgNQFZnOxB1mQtc9MKd6e3ZWAKsh6oijm6SeFq8=
X-Gm-Gg: AZFdTZejE1ZD3BjNEm6ZQgPzipgbQdDnCU7d0ZHVSGPSssAoYxOVtpzRI3K5SZVXtIS
	ttqgZHcWl2K4YdOLdMD1AyosvIBgqlShF153jpDRCFvY2cangey8ghAzzcKUUyQ4fweLIz5YcKW
	Vdc+Uuuymu2Z2vicV7CQOYePsdhiQW+9b4/iABf3KdAIaxquu/J6uvvbFB15Jyr2w+wlquSdnYX
	JUW3COoMV3okZnsfunc24oTlr0Vly6ks7M83j6LsK64eH6U37E0x/bG6Ab/bJatKgyWPSSkPRhB
	fWJhsqjNibIQhpqMgiJB5lBAivO98gHzJmG8/ltmONLqD9VPqjnrLxW0P4Q/wIvh9CvPv0B5LVq
	XyviKIQYlWrq6d1xCt5RcD3VtzFLu29Ru8QCEU3lmIl5nkjS/Dh5ICHKaG6lBwJkggXD8ER7bf+
	vXrf56aDxBsj4tidkGLJnKYPS8RKqs3blSrWxYfBPDK+2s+0dC5789mHngreQgsyHYJrEeTrLVE
	66wSg1ehp3XeH3joJX14sztZAmRsQBC6aO2+nepqmiJIQJY+FWTR273R1bKq4QGqB4BVv4IUDH0
	rA2qLFM3zeSXOrPqZu52UmUmBkohVSOGfPlHd4RJi8QTT2LYb6lEtgSZXWm7IiITsKw=
X-Received: by 2002:a05:6000:454f:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4e33cca1122mr3835640f8f.15.1796998290561;
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:29 -0800 (PST)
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
Subject: [PATCH 04/20 v4] sched/eevdf: Reset lag at wakeup when migrating and prev has been idle
Date: Fri, 11 Dec 2026 15:11:02 +0100
Message-ID: <20261211141119.1442608-5-vincent.guittot@linaro.org>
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

When prev CPU entered idle while a task was sleeping, we assume that the
latter received enough running time and the lag can be cleared similarly to
what happens for a negative lag.
While migrating the waking task to a new cpu, Check if prev CPU entered
idle in the meantime.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 6a7c7f1ce772..b0bfa5d98760 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -914,6 +914,27 @@ bool update_entity_lag(struct cfs_rq *cfs_rq, struct sched_entity *se)
 	return avruntime - vlag != se->vruntime;
 }
 
+static __always_inline
+void clear_entity_remote_lag(struct task_struct *p)
+{
+	struct sched_entity *se;
+	struct cfs_rq *cfs_rq;
+
+	if (READ_ONCE(p->__state) != TASK_WAKING)
+		return;
+
+	se = &p->se;
+
+	if (unlikely(se->vlag == 0))
+		return;
+
+	cfs_rq = &task_rq(p)->cfs;
+
+	/* CPU has been idle in between so the lag has been removed */
+	if (se->vlag_seq != READ_ONCE(cfs_rq->idle_seq))
+		se->vlag = 0;
+}
+
 static __always_inline
 void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
 {
@@ -10098,6 +10119,12 @@ static void migrate_task_rq_fair(struct task_struct *p, int new_cpu)
 	struct sched_entity *se = &p->se;
 
 	if (!task_on_rq_migrating(p)) {
+		/*
+		 * Clear the positive lag of a waking task before migrating to
+		 * the new cpu.
+		 */
+		clear_entity_remote_lag(p);
+
 		remove_entity_load_avg(se);
 
 		/*
-- 
2.53.0

