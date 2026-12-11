Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998317;
	b=iRByzKuBn4iclsfhzMqdYNaMlR6cadYTr45jxuKfaPf6cimS9c2SemTouuxm87hBj9g3
	 tpxlVejkz9c6Btqmbe73bitI8aI/ojmMk/JaUKRXJqhhj3NFcLK1f79Uv9oVNoT3HSGAZ
	 S2mGxsuUx1lp9jaC/EdGYT3YlizV8gD5or9FjPhSKYRj7hEZ+WKnKsa/WibNGMSCML4ui
	 efhcWL3ZYNhZac6/RLV+SLaqoWf772yg/hGlhkb8TLZKrlinN7+iQPFluhhMhjA8+QZvx
	 NGaW2rTV8tI5Vl6WlZqKfTCPYk24+JYgciUovqvXz19U/ogy94jwFRf++MyadWIauaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fr8L1WhA3meJGxw/zsMHjG/BYEscwXGUp2JUjmOx8Gk=;
	b=qDbTLdobb1TqN8+S8hmfC2ic2XFm/ULJNyZt5eflGxeBUmnJvBvMgyZBDA9Gv29527qd
	 waW2JT05kupcb6skVS/YnGK2B3f7Dg9vqC4PpVNJ4zKpsfWQH7uh1q9tmp9Vxf7gDbzxS
	 0fJaxvyaMpaZUvYjSwnx5eMR4xGOTHAptmP22r0MUAuT1fd4QH/wvye+yaYyWT//FkENP
	 mETQih/375JeUKoq5tQru/qPNdUoT1QwSOdyxxRHX6svblYDLjoBxOrTxpTbKzLx/FYbS
	 kOSSHlk00ND4ZElTs0cj8LC4/MTlU59nx64QIu9oDi0SxKetj02LNn6lEvhyGLEXwvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="dqXr/CqX";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F1D60A381A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F1D60A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dqXr/CqX
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so776628f8f.1
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998315; x=1797603115; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fr8L1WhA3meJGxw/zsMHjG/BYEscwXGUp2JUjmOx8Gk=;
        b=dqXr/CqX9GTH0Ti2dupwWwCUKl1FOg3cZG9vmgXWaPsHUf9wx2OOCoFhMFopJ2Q5OG
         JmeEMSwngBoeYdbJZmJ/0VTSOQWe0UA1Khh5+7RMSbuZcp7fuNLu5j+MLO9dE4J02Ncw
         +egbWn8D3CrRecVhzepM/dZU1dVh0IzVAEkasDbaFhTFey8Khq84vuGtcBz6n11PDAuL
         TE4s9tROA9kA3nFzJOUFa/qUugSfNp5xgwty45YB0ORROcauIFSme7OqCYO/eOfTrzkW
         hbDNppkqwOYWGqeOnutWA2WUJmG+eKzeH1e1QRUioN4u20FtgdwPvRLZAj3ywDn/f4I8
         6nTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998315; x=1797603115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fr8L1WhA3meJGxw/zsMHjG/BYEscwXGUp2JUjmOx8Gk=;
        b=kbtEMmmafPzF3eDOw3zzkpVtY6LGkE/wiSsnPjojQLlrnrF8EZ1oZhvhTvSp7C2DDV
         EKBj+g7d88Jr7n86XVyR8uyX4Ac4wqznjkXVDOpsGVhRuKtG64vb8CdNEg+vvwjkreJN
         SZsE+GAnfrsfP0U+Nve6qWvxEGKydWh4FSidwQkeGFQVbj3f0fkUFOxaTW5sdZDidqO/
         IpSEVj+Yymr3NitjIstGcbKFHC64UFYZ31cT3D4tDWoATBcRKAhTKFq5jZRnnWm4AUHp
         bA7nqCs5jUz8S7pdnywOfeCulAo1Sq9tCQyk00MXNTDAtfm9fuJedTA/d2mt7qO/7Qkx
         +dQg==
X-Forwarded-Encrypted: i=1; AL+hErEZO3wkZahJQz7ioPNktsDZ/EsI568LO5U7yeIqbShzuJnMJpciizYwJJRAX9AP0cjkdwBa+mLobQs=@lists.linux.dev
X-Gm-Message-State: AB4q+uHBdyM4to6dg5bMM4ofHgiPHhmXrObBFcooRzWqBO1iXWw/QF+B
	86kw8H3WI23swjkX0ygE0EyMLBPkzATZSB20OYNEAuFq9prgyp0St07Dqwpj8OxsmAQ=
X-Gm-Gg: AZFdTZe3/Sog4MG8VlQ14H0+sfzT8C1JKIsvDS6yCo0NIhYm7soqBBptPK+6hyE4ifb
	/6feyFq6PTyIHZNQ9da173+B6v3CcYjWLhpmoEdJcNPlE/IBcTX49WlIacnmcUap9qLbz75S8li
	TJxtAV/AtzvyhOgwhYQiHq2/ltyLFOEYDTunV5fb6bN0jIFuurvj8MfgFCdVmgJv4J/SC8YXJ0M
	5A+gSM30mMndx+gZmJEZi6C1wjuQls4aXdhitsiKAirjoXNgFcd1e2fP6tvd5VeSzs+bOLloSaj
	4G9LayR3157WnQ/hAoKegNj+geq3TulU2x4FCASuljaoK+IR5J0DsDlszxSxRdoIfZtCbaaHfEZ
	RNtihMOxasjmnvYqJGdyHkmS61LV2DwE+pFon3546sqWtX74UyT+AMRboe7WpzMOs0KNsqk/M40
	yUMOU+rGJfeuksav9mx82VtH0Yq9PSU18F+YB87uQhs6ziEhvUN8EGESLjw/TBczUj+ZEQBjrHl
	tc9h2VONjbyWuJsONRWHWMLJ4KL36pGT9nvTaWNsafp2yNaDQBFNFgpeYe+n9KaEeKN1KZX4L8j
	F8nrspEbvkfxr2nhOCRYHl/EHrrzyJA=
X-Received: by 2002:a5d:488e:0:b0:4e1:7006:35d1 with SMTP id ffacd0b85a97d-4e33fac9f50mr3177607f8f.53.1796998315218;
        Fri, 11 Dec 2026 06:11:55 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:54 -0800 (PST)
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
Subject: [PATCH 20/20 v4] sched/fair: Take slice into account in EAS
Date: Fri, 11 Dec 2026 15:11:18 +0100
Message-ID: <20261211141119.1442608-21-vincent.guittot@linaro.org>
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

When the cost is the same, take into account the slice of a task when
selecting a CPU to favor the one where it will run first.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index a2992dd75fef..2f9cbc2005d9 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -9931,13 +9931,22 @@ static bool update_best_cpu(struct energy_cpu_stat *target,
 			    int prev, struct sched_domain *sd,
 			    struct task_struct *p)
 {
+	unsigned long task_slice = p->se.slice;
 	bool target_idle = choose_idle_cpu(target->cpu, p);
 	bool min_idle = choose_idle_cpu(min->cpu, p);
+	bool target_first, min_first;
 
 	/*  Select the one which is idle */
 	if (target_idle != min_idle)
 		return target_idle;
 
+	target_first = task_slice < get_rq_min_slice(cpu_rq(target->cpu));
+	min_first = task_slice < get_rq_min_slice(cpu_rq(min->cpu));
+
+	/*  Select the one where you can run first */
+	if (target_first != min_first)
+		return target_first;
+
 	/* Favor previous CPU */
 	if (target->cpu == prev)
 		return true;
-- 
2.53.0

