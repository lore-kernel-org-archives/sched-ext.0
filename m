Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998316;
	b=Vhgmab36083USotabaFv4wOEchtQ+fgPmqaHrOsgXsGRTehZVud9x47IhJa4DMzuBJ7r
	 RZ9l0SAiFLC2Av3ccncbrA3TPFOurd1qkM0DN8mSKgb9aP/GLOE9oWxFyG0/ZXlh1SePK
	 LeMLIT0nFzjVnOkcDmA4QRfiJJffzNXwTYBlgPMvCYUqhWlWEUi6yGfbklvpRdm3nz7ZD
	 IIzF/X+Ss9QhQbZ6pc9FOQjUN3G/QIcz4jnwH03/CPWLY80Z2pzUfqGY2ydttgpz+1V4n
	 8saxA9L3XqZM6RNYyzS+kpc8feodIODbN6hXnl+G1AsLDR37BavFD0Xtv4+Xi5Ampww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1AczkvEVMwyiADmz9Aen/RP9scTy6HPzxTwLuS0NkCE=;
	b=CNRFwncdZNXhm4T4guVjTZEi+Dvh36e4cDtJJ3FD2jcLTJvaSTgBukIZNPo5tfaPeyKK
	 aE85dahsi98wY0RAoTfSqzpk6aE6ZNkr3YpmPO+TI7C74Eh8CSjBB/6eck1i09+TtjYZ7
	 rVcv17zwSOOSdJej+Mo8BeSv6ternW+RjJ4LlHPT5YpEnZ6Ow/qKaNn5Yvl25aAE/+THw
	 8zwxp2GEN8oLtlBVyZ7LLrDTh6BuDnXrv7mm+I/oyztbM2Ciw7BOJIxSrceOYqSOgRGli
	 E/qzXG3fxSYNLRL9QmLri4Gd/XN7csM5BI+VyRm9vMxLim0TrQXL0jWOIrIjMElIfXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="x/Lmu1tO";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D711B60A3810
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D711B60A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x/Lmu1tO
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo493106f8f.0
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998314; x=1797603114; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AczkvEVMwyiADmz9Aen/RP9scTy6HPzxTwLuS0NkCE=;
        b=x/Lmu1tOzvKtrpdk3kCsjzmmLu8GSXxvmvWQHUs4xyaYc2wRGsxyEEYL9mBmJKnWkK
         XX9HaXesdgg2X1s8ogWmeCqiaYatD1fP/LS61+okeW7fEkLI9iR5IIbb/uhM1kU5EIuE
         Sh+rKxeI42tpWsl2EKH+Xz8PmEQTURwR2b9VTUw2YHG2dzi7fiYyFshOdI0S6226jZvf
         uJxsEqKIHYlLaI/5Csi/zeP+ujQ+mmDVqaB/RF39nxUxenXKZvO+S7ijcquVp945zAfQ
         VjOsIpkVpzNuPhmVCwPKAKfLP/rLmMh2x14MXsFnTNjQxIUueH8Sb84TEmk9isi2JnGt
         CEIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998314; x=1797603114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1AczkvEVMwyiADmz9Aen/RP9scTy6HPzxTwLuS0NkCE=;
        b=ja1HsJHKkZLadOsu4M5Rx3wEC8wSP+ZoZSa8tyldcX4nipXAUrELpEfhPjFhYOyqUr
         +OdUOLypOl//MTSAmLQwWurwCqKXYHCwIALNIcAVsQgx8sqYHfyKZcT3gg1X2ZlN6ZYD
         yEAEI3LrUy78q3Q/igNTVhDy9yObgSMa0mF0iv0+Rt+ArG3ZR3wJkCHEc8qpIrHrNznm
         tj7VVDjcrF4623z7SgG7jzNSA+Hfy1SJFxH8wm/3nbHmYv7cRXhtUN0t5XYmw21WTk/v
         DT++s5mc4pwHI7Z6fA7IAFf0W4LptuRwmibb5uA5FXjfw3BRlU8xAS8u+PXnqXqq1ome
         3pdg==
X-Forwarded-Encrypted: i=1; AL+hErF623GVAw2DYYXIlxvZcISQ6NF6j91I7UrunI8HLahR07df0VTL+3bmzqWYKe6aoN6EQD7Q+Jb7fhk=@lists.linux.dev
X-Gm-Message-State: AB4q+uE4E2aRoBS6i6sdqqGOdQTy1WvNCc0wKx2u84vFchUdjskNsBMB
	VGxWOl1oafEewRqhkT8kj1yxx5GYbKmLhpVRaGHf3rcvIGfOcyN5PrEgiKdqWLZ704U=
X-Gm-Gg: AZFdTZe4sQbiM6WlL/z01vKEX7Jual3nbaacxr/aZa/CeE/CwKcNTi4f1LoLTIFaOpn
	rh7779NlQumBZrV5f05aD1eF0Yv17QuA/mUWQ62c1gAoaaW4ZxgSDN3RyqvEDmEnoKP9x49AHs4
	W6fLjjLgwmH78rCV+XEw1S90vg4TdkAicsnQ4AeMJn5Slc3idYYj4KcOSzmfW+2EIddXcn7ChAr
	Zdq+waCa3iwsRxsdvTMFZoqz3ccCMdzaheClLCd0ZzbgySUZLzi6Pn9hzw3phhc/OPHMT6BYaOi
	12NSTDd7/NFXTk/QV0l0FpbfrTNGi0WL4DRIjlAV2knDwXuzWL0lLzO2ggjtR05TlazjZTJHx3v
	MAB3m3bpWqs1urA8wCTuPxLO8MVG8nr1CuE0EqmE/fcHiKk28MkfZxjukRttioAVJc0Io3DBd/D
	aa+yvOWJKtqRSIQbKUB2Ksf8YvwYg9MqZ6dLCVGvOYmuTzfIOO0XcSInUl2ycl0Qtt6GHI4/BpM
	Z5NdyV49qZzQUy/c3c8ARxw+A+UMU7/cKL5iGbD05p8MKArow7AoINdVCwozRmvNPrFAJZbR4x0
	cyzb9+lUYHZAZyw3q8IHy7cPhJgGHtwfLPEnXC3sQoQL+Q==
X-Received: by 2002:a05:6000:2389:b0:49d:f98f:4666 with SMTP id ffacd0b85a97d-4e399546fabmr4147372f8f.11.1796998314156;
        Fri, 11 Dec 2026 06:11:54 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:53 -0800 (PST)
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
Subject: [PATCH 19/20 v4] energy model: Remove unused em_cpu_energy()
Date: Fri, 11 Dec 2026 15:11:17 +0100
Message-ID: <20261211141119.1442608-20-vincent.guittot@linaro.org>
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

Remove the unused function em_cpu_energy()

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 include/linux/energy_model.h | 97 ------------------------------------
 1 file changed, 97 deletions(-)

diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
index 89cf109cbca6..c4f9558b58d1 100644
--- a/include/linux/energy_model.h
+++ b/include/linux/energy_model.h
@@ -244,97 +244,6 @@ em_pd_get_previous_state(struct em_perf_state *table,
 	return -1;
 }
 
-/**
- * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
- *		performance domain
- * @pd		: performance domain for which energy has to be estimated
- * @max_util	: highest utilization among CPUs of the domain
- * @sum_util	: sum of the utilization of all CPUs in the domain
- * @allowed_cpu_cap	: maximum allowed CPU capacity for the @pd, which
- *			  might reflect reduced frequency (due to thermal)
- *
- * This function must be used only for CPU devices. There is no validation,
- * i.e. if the EM is a CPU type and has cpumask allocated. It is called from
- * the scheduler code quite frequently and that is why there is not checks.
- *
- * Return: the sum of the energy consumed by the CPUs of the domain assuming
- * a capacity state satisfying the max utilization of the domain.
- */
-static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
-				unsigned long max_util, unsigned long sum_util,
-				unsigned long allowed_cpu_cap)
-{
-	struct em_perf_table *em_table;
-	struct em_perf_state *ps;
-	int i;
-
-	lockdep_assert(rcu_read_lock_any_held());
-
-	if (!sum_util)
-		return 0;
-
-	/*
-	 * In order to predict the performance state, map the utilization of
-	 * the most utilized CPU of the performance domain to a requested
-	 * performance, like schedutil. Take also into account that the real
-	 * performance might be set lower (due to thermal capping). Thus, clamp
-	 * max utilization to the allowed CPU capacity before calculating
-	 * effective performance.
-	 */
-	max_util = min(max_util, allowed_cpu_cap);
-
-	/*
-	 * Find the lowest performance state of the Energy Model above the
-	 * requested performance.
-	 */
-	em_table = rcu_dereference_all(pd->em_table);
-	i = em_pd_get_efficient_state(em_table->state, pd, max_util);
-	ps = &em_table->state[i];
-
-	/*
-	 * The performance (capacity) of a CPU in the domain at the performance
-	 * state (ps) can be computed as:
-	 *
-	 *                     ps->freq * scale_cpu
-	 *   ps->performance = --------------------                  (1)
-	 *                         cpu_max_freq
-	 *
-	 * So, ignoring the costs of idle states (which are not available in
-	 * the EM), the energy consumed by this CPU at that performance state
-	 * is estimated as:
-	 *
-	 *             ps->power * cpu_util
-	 *   cpu_nrg = --------------------                          (2)
-	 *               ps->performance
-	 *
-	 * since 'cpu_util / ps->performance' represents its percentage of busy
-	 * time.
-	 *
-	 *   NOTE: Although the result of this computation actually is in
-	 *         units of power, it can be manipulated as an energy value
-	 *         over a scheduling period, since it is assumed to be
-	 *         constant during that interval.
-	 *
-	 * By injecting (1) in (2), 'cpu_nrg' can be re-expressed as a product
-	 * of two terms:
-	 *
-	 *             ps->power * cpu_max_freq
-	 *   cpu_nrg = ------------------------ * cpu_util           (3)
-	 *               ps->freq * scale_cpu
-	 *
-	 * The first term is static, and is stored in the em_perf_state struct
-	 * as 'ps->cost'.
-	 *
-	 * Since all CPUs of the domain have the same micro-architecture, they
-	 * share the same 'ps->cost', and the same CPU capacity. Hence, the
-	 * total energy of the domain (which is the simple sum of the energy of
-	 * all of its CPUs) can be factorized as:
-	 *
-	 *   pd_nrg = ps->cost * \Sum cpu_util                       (4)
-	 */
-	return ps->cost * sum_util;
-}
-
 /**
  * em_pd_nr_perf_states() - Get the number of performance states of a perf.
  *				domain
@@ -407,12 +316,6 @@ em_pd_get_previous_state(struct em_perf_state *table,
 {
 	return -1;
 }
-static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
-			unsigned long max_util, unsigned long sum_util,
-			unsigned long allowed_cpu_cap)
-{
-	return 0;
-}
 static inline int em_pd_nr_perf_states(struct em_perf_domain *pd)
 {
 	return 0;
-- 
2.53.0

