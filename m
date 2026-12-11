Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998314;
	b=N60ogCL+N4wi3tJuHi6jFhZoqLL5s50CD3Q7jDauhy20IOXLiFImGjuBP4YlzpslzTYz
	 x3h+4kmpPyZbmFWptFXow5ikdIUXOLaiF/iQxXB1OuwPQZpOL0zUWFom4beW3RSZ1w+pv
	 nu1cS4fklEJdws21X3zMsmaGtN/fGf+YjS4kMhqbEqbzyPXLo1h7o14Hh08JXZ93rO0LT
	 G8ALPp6GhmEWY3WZlzSg2f+PiFHXoSCYQ3r2lRPc8ZN181zogOKVmS+CrBA95QFVQQQ+6
	 N+Ly4OaxVun66Hs086xqrlHY1htGJPq+xSCZxcmNEC1L/MBNagrbgqi6OelEtgQWM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X79JIj7LVOIu0cN0OajkH7SoCoh/Hir8ARNITntmmHc=;
	b=LcDZW3H75OLTx6GiyQscnRzXY0HC0qemv2Q1dTbtGb14jWjim4hiBIl9DFIjQaCIV053
	 tb47zvXmkvvfseZ5CLK4aCqlm0rkoQVcSruUGZcizKtfxnxlYYViwso/9iv4R1MXqQIc0
	 87vpzGO7991cc1pw2ulC+/gY/As1hrAomRk3VPY6d8YwcTIK6Zl+lGvwLmKW7RHo7OKUa
	 nHeSJqvPLVaejtTMtmfZQC4+u9P5a/wrfmGZH8qouawBeekjSQRuB8uGMhSXj1fRWxb87
	 +DB7jN9c1/b9YUXUdYQEoN3hjCBm4T8i3Bjla51HI2107aekK6OjrAg/nwwOhQBe1eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Dc+s83/j";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F5B60A2606
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F5B60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Dc+s83/j
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492f0a1b685so493035f8f.0
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998312; x=1797603112; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X79JIj7LVOIu0cN0OajkH7SoCoh/Hir8ARNITntmmHc=;
        b=Dc+s83/jaHimwjnHIXS2EsQPW+qVXlkZGnkgD6Bfp8CQJbsSrEYcBCyVgUSHnjZvaF
         10mKiLMQ6eICN6BEoUdH3hgapU0cZESRAZ0lxu1SNpzTs2/tGuEqFF9LAfCsWWiCsE+f
         d94J1VGUAt5lM35wRfMD1YqyGeVqTsM+5iek5FZThh3TJ4W6Tf0C7e8vy0fP9bSCHXEP
         yev/AN8kDx7nfjQSpR6nn83NLIq/YNkPBvuTW6337WDFc4H8vp+08rtRpKgD6JTtzezK
         chF+36StD7aaxz30XiTtOuSYr7TtMLlERSryP3kgZEj5jyz6CyIRP13g3zwoYtmWKpcK
         Oy5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998312; x=1797603112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X79JIj7LVOIu0cN0OajkH7SoCoh/Hir8ARNITntmmHc=;
        b=N/bk6PtL3Jwr/uEr+euSr6vsouD39WCVWxDk7dFZU6wcfyhOCga1Kx8rI0KMJo6omC
         p0Dth5ogqFN10pTpCrNENHuWrY+QeMeJtjTRc/wIGMOhpYxaJoQlrZTQr6Cq56p8eli6
         wdckRmFNXRCy4gOkXCvdZPUQv2nFaGPvi4WEGZBKMOowLtfCkOFJKmOXvn+Sc96tWFuQ
         WDIxuRU7R1WffS/V111pBcsy1nIlMN+Dsfl4FYWp3f299RFxFjprvxvsVEVB9QPWVpH3
         KKdhzQZs+sLYbe4Hn50CZE2qsFZcG5y38NHOQRYhoig7cZLN1cx06R8o8C0wZuEFuLyn
         Np9g==
X-Forwarded-Encrypted: i=1; AL+hErFbqAHvHkZGOH+QRTdy3tyZCjvHoXact5A3XFwuNp3YhphqxSw00etCKdI/SAf6BSgZ4aBfYd1p+qA=@lists.linux.dev
X-Gm-Message-State: AB4q+uE35Ru+v8e68KpZNcs+WfLo7ctAbOG/AggnwnsulzA1wQcopQcf
	z03dRlAWp/ZAVT8z3YKfh6J1enu7Pk9a24KMoyUs9Hxv5f/kfUFsp0uebPk6WUPW6Ks=
X-Gm-Gg: AZFdTZcPpCITctJZfferRDv1oudLVPgJPMu/0tjjbXzuHnwsSlONorw2t+L4v5RduBt
	qTfO42P1q0qyEp8O3mmHSWpfptlZep3QN8J+xBX8jDn1Oi5SQfl34bibmoVyqhCKSOp3MvppDDS
	Xu0HglCuIbs8BaJ0E2KaCZ6tqCdaoM8eaGIIT/eFnnAdQqllpjd2W3daVq6q3Gi+APsZGNTB0x6
	E3On+AkOjGOHc66NQjALMk+yaoGzF1t0unbMLzLC/w30ynkXyoh9624BZ8A9iuOnVHJmc47D1IZ
	yfgZza35ONIpzMO95kVdqQ41RqLp3wAmyPL2HWFvyLpFGAQ3a6RjwZKVxe05X5E8NIEr9vb7U87
	u1KUDTR5XjcRjebBI/r+BCOyVAb4gUiq4wW9O5v+NH7Hgiwkumbj8zkDqbVgOA4beUt7+CoTqo/
	AA1CKI6GvT7pRFBLEiCAHcJgjb0uDhTV1mSt4eTz4XEv0jsjY0hRRrUoQsmgwPzLgTwZeVpteOs
	inv8kNOP53pdvF48GEM99NqhtYeTck88xve8qIad8hdpcv4r0udxrHO+sg360jA/Dmyy+K9U1qR
	tVCkJln8W6OMrTwdIuMa3XY0gVs5t6mcYjOhTHtcuEi/dA8=
X-Received: by 2002:a5d:4bc7:0:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4e33d64061bmr3752870f8f.31.1796998311998;
        Fri, 11 Dec 2026 06:11:51 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:51 -0800 (PST)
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
Subject: [PATCH 17/20 v4] energy model: Add a get previous state function
Date: Fri, 11 Dec 2026 15:11:15 +0100
Message-ID: <20261211141119.1442608-18-vincent.guittot@linaro.org>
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

Instead of parsing the entire EM table everytime, add a function to get the
previous state.

Will be used in the scheduler feec() function.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
---
 include/linux/energy_model.h | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
index c909a8ba22e8..89cf109cbca6 100644
--- a/include/linux/energy_model.h
+++ b/include/linux/energy_model.h
@@ -224,6 +224,26 @@ em_pd_get_efficient_state(struct em_perf_state *table,
 	return max_ps;
 }
 
+static inline int
+em_pd_get_previous_state(struct em_perf_state *table,
+			 struct em_perf_domain *pd, int idx)
+{
+	unsigned long pd_flags = pd->flags;
+	int min_ps = pd->min_perf_state;
+	struct em_perf_state *ps;
+	int i;
+
+	for (i = idx - 1; i >= min_ps; i--) {
+		ps = &table[i];
+		if (pd_flags & EM_PERF_DOMAIN_SKIP_INEFFICIENCIES &&
+		    ps->flags & EM_PERF_STATE_INEFFICIENT)
+			continue;
+		return i;
+	}
+
+	return -1;
+}
+
 /**
  * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
  *		performance domain
@@ -375,6 +395,18 @@ static inline struct em_perf_domain *em_pd_get(struct device *dev)
 {
 	return NULL;
 }
+static inline int
+em_pd_get_efficient_state(struct em_perf_state *table,
+			  struct em_perf_domain *pd, unsigned long max_util)
+{
+	return 0;
+}
+static inline int
+em_pd_get_previous_state(struct em_perf_state *table,
+			 struct em_perf_domain *pd, int idx)
+{
+	return -1;
+}
 static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
 			unsigned long max_util, unsigned long sum_util,
 			unsigned long allowed_cpu_cap)
-- 
2.53.0

