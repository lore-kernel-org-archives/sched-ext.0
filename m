Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998314;
	b=rNhr7Nz14PTFJR0oJy0JdSdYf9VfzsjOwJl3u7cwPmkDKChFueURFpNMrxYkvvvG+srY
	 TgWlwbHW4X4uKU8JYuJFQnbAc3zFfz1h/011b5EHfE+D1YiP2dApECgDBYMFDrg6YFco9
	 7wg9EhluBieO1CJQkP20YVuhZJCzcc3xZAOjJvXChgR/LVnODsOvJHCa09nYPVYaQOUJw
	 LlV2rFT1UGj6lldAYzi8DoXXriAKyif2f4FKOdsuYO1EtIIQWo3WbwbJ9ub3fJqa+TtT3
	 CLMu34+M06iF1pv9WyWLFS/jNQejJ7RNpf8QR+w1nwg36Q148VMz5k+sYomuU6n8OmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xexEqK5TmELmUSBbhB/Y7GmvYJCbmM2O+Mw8UreMeuU=;
	b=DIaqAjlDFksBGVxDbCDrGBf0+Zgdb0LBwxNl76XokliL1kPJcQx7iW92GiBsGt95vppM
	 WUSulrSaPzl9tOdivx9hoy3Vg5qgYP34G6cj+KdOL6JZeiteayZZYjft253ewli/NEjqy
	 WiX7V3xRX8yQ4H4m0C0Nfxex9sykRdl2dWvSjwEoOqhf7asqpMibx5kIGuZQvQFzMVzik
	 6ZWPI3YH8uExm5a4Xpal0I6SJn3RZHEFlO616vFZdQFekEALwG8fUr0Lt58iiYrlQIun0
	 BFYbZF8586OcNPg0Ay6sLuuoAJ2in1V6h0UiXU/JlNH1wwQgs+PZMzeYT35KWVvlX5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="hDQt/mdI";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F3D60A2604
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F3D60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hDQt/mdI
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e47347279so568571f8f.1
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998312; x=1797603112; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xexEqK5TmELmUSBbhB/Y7GmvYJCbmM2O+Mw8UreMeuU=;
        b=hDQt/mdIbVvU8733MYAixv4lwF1LEMh4hlke/wvlzIXgr+tx/P4PT2oxqhnBbNcGXy
         dCDHYMyK7CaIG7xqNRytv6sMfyg9l4N6DCxMOqm+Zg7H3uTURM9rJxVM3h7boqyatRx3
         +HrTzuuwYEMoPmAXtNO8jNWUmO6lUQHN+AzmyQcxovgQrTar9Oo77yfbShl04bkAjD6L
         00TUSPK1U/x88RzUbfNZVZlmHy93RwisCToNfjOly1iplZ0NCwUwpJjuVCFddRMnUAMs
         001A5h9SO0xLI0TNN73Jix8jKt8tcViLwhzl0OEjT/pM4SXJPgB9zmEyMn80cDJlezci
         QlaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998312; x=1797603112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xexEqK5TmELmUSBbhB/Y7GmvYJCbmM2O+Mw8UreMeuU=;
        b=frVtPvlLXDwnNQxCD4Ona/VNaMoR5IacyypnfvsF7tqulddq0OLTBWD4lJdQ06FO+Q
         L41u0burwEMLJQi+gZGgz/IzU4jetjLK4k3IuE62oPaj+4sMddHdm+CBuvA/ftY5QLpZ
         sTo0c/WFJzLuDxKJeocOFSeXdIGYn1aSYS1ij53RFLIjF1KJ9uy4AaNLCWbUQVQlA+hv
         txbei8RcfE9zSrNiKKBh4xM5xW+mOQAA3two7mPBMVOWVjTDXVGxF5o0LuIRJn3ASZhp
         93+dKsLomfIVKGlnVeXK8KnUY5p2LfrGe5Q38hiTDLW+0WbsbzYRcreYHMOeJXiEXCPD
         wkFA==
X-Forwarded-Encrypted: i=1; AL+hErHF44CsCEU6Qd4sJQ90nliSzdSSF/apcp3SfLOt5ZIynqTaGY2MA6gs5P8fekpGFS79tho0AdNnCmw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHg78/73WILTJJnTsAAmg4t6g8K9/6G/7YSA/wYsh5H5NN8lNer
	S2tRr05+wWmoGcHB8Q7IMaJZX2PMfAR21p/91ScfOnt3NnbVtpk7ot29I5gRSNFF2kI=
X-Gm-Gg: AZFdTZcR5XPQyW5Av9zHhpPdO53sGPshjjFFmQndaU8ACWSdkJHUKpcY51GJdQPsrHH
	9VuD9Ojw12fhXNkEIbZIpIfid/eQJLgT19WbU+0zViMdxu2ewSq/HMQOhGZwce4Z3Uk3M3NuJVz
	UoacyHbpztBeMYCiGVG9a/NdotQJKuGDUuk0V3Gfv2aM0oKU32qrvY1Jgx9C4HMaZ8x1T2b6fV+
	Lt1yPMRo6E0KxgxInp1uxmBTzTNYQ/dxLV2fJkcswJVrW8bsFvIChpPLxi2wfKf+yxqn0O6PaRS
	X1nVXFuYIrggjMejg8EWAmJmuhQ4I2lvO3NHi8FDoTjaB9slZiy+Ew1Zk6IB+lCTkQS+YE42NTT
	H7rF7dZS/TWV6TyuS5/nd4oAK9cmWaOX7awKcrNS2itLSiUJZFDNAoeCH6ixZmaliXKbZvaso+S
	fYyTQ8/1iTro7q2OA8RkCd35QYzyB0tlyAKat35nMxo65u5pRuikZNoSofiYgchtOTN/puNpBbo
	fFgKX09BmJo07rOLoI7hqBQfdQQYAE7XUr06CqYZPGT11RGba7cPPKpdho0p2BL7sRGLy4s17UV
	48pHVwoQvsFjlmiKtBbNDsldYLiIfl0t7Qb1txw47hwSdg==
X-Received: by 2002:a05:6000:1a86:b0:49d:78ad:a2ec with SMTP id ffacd0b85a97d-4e33f0346edmr4559691f8f.25.1796998310048;
        Fri, 11 Dec 2026 06:11:50 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:48 -0800 (PST)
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
Subject: [PATCH 16/20 v4] sched/eevdf: Try to push misfit task on a better CPU
Date: Fri, 11 Dec 2026 15:11:14 +0100
Message-ID: <20261211141119.1442608-17-vincent.guittot@linaro.org>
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

When a task is put back in the runnable list, we check if we should try to
push it on a better CPU, i.e. when fair is preempted by a higher class or
the task is preempted by another fair task.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 9599645b8cb5..1272226c7c3e 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10180,11 +10180,28 @@ static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *
 	return false;
 }
 
+static inline bool check_pushable_misfit_task(struct rq *rq, struct task_struct *p)
+{
+	int cpu = cpu_of(rq);
+
+	if (!sched_asym_cpucap_active())
+		return false;
+
+	if (arch_scale_cpu_capacity(cpu) != p->max_allowed_capacity &&
+	    !task_fits_cpu(p, cpu))
+		return true;
+
+	return false;
+}
+
 static bool fair_check_pushable_task(struct rq *rq, struct task_struct *p)
 {
 	if (check_pushable_short_task(rq, p))
 		return true;
 
+	if (check_pushable_misfit_task(rq, p))
+		return true;
+
 	return false;
 }
 
-- 
2.53.0

