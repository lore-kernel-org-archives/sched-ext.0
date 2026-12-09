Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842121;
	b=nXiWfRvZGA1zcVC3UfMRr14zfQRMB/BjEoIUfwGo5M7R6Ivq4+JXRuzhXdXk08Erq9SJ
	 0uS5mz4TCR3IwU3AxBiT/O++WR8pj/MCYg0Q2B3gQN7t5V8aKDx7QZ6VriuG6f5Cf80ls
	 MrJj8P9ioPhMJty6ErL1XagaajdohFrxwXnf0D3Zh16rowFWT9UHSokB1ZZRZ/aPac9VE
	 p9QbfLA70ENZKjv7KCQfh5Cneq/wqVbXDQTOQXbxe4NNmUyI5x6Iu+edminJiT6ZtvXVc
	 LOn9EVHqTempYNYLsR1IMCpQ2qqPzDTqsV1ThVgM9KVLXGvlcOcSVw6rlQkkeKLhseA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wq1/uJTHhrwutNtNPUk6ehdzWdTFv6+dHiE1yxAkhOY=;
	b=XaDp/1GOUfDN7QXgm1Y8npd3O7iNsviatUeUUxW21sstVUsg/EMkBvbEAhq6zhUDiUd/
	 SEyWVLm0NpCqQQyANeRpuBi2/o5F81lr75xxYLYvaOulH9npAxs0nF1AsaZfvbp/KUJ90
	 82WW8vLgdEE4UKdSKWq4/mJGUzCAZzMb18ukA7bY9Zaj5uQxyKGztr7wtalwKy2e1Smzr
	 jY8HMHu0b/dy9YAS4Usn2dUG3TR+sHhcLiuAUv7b//EGrpGZjpJkDgFOSj4JwjVDCMW3x
	 ytw6MBmLZ+GOboV2R4K7o8/Dntr0xR+TIa/4s6hLAG84F4H5x/pV1XJznWkmKa934bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oh9JfPOb;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0878606A32A
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 18:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0878606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oh9JfPOb
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4903fc8537aso856561f8f.0
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 10:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842119; x=1797446919; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wq1/uJTHhrwutNtNPUk6ehdzWdTFv6+dHiE1yxAkhOY=;
        b=oh9JfPObvcMr/FsbDdYx3Nsq+uk+Tx9RQ30Ed6wgsupRpsQdfQH7X/6HJY5j92NSHF
         cB64e7/5d/5BpzuKGnD1dt0E/1QlOTBmmPA742Bzz/kzMKMWC37j94BCSjmM7qJ4j6No
         FDUHBK4lUYp5K+4+icPm/wwegCRtk9+ItSZsMjWmvnirJXEP3Ut1426x292yhJLNBTnZ
         zuv02hXqmyiLYeJVeVi7bK1Hw7/dVYyqgQ0LHXVYsBwcFCrWIoETjK+9kHi4jSmBxtU4
         FFInSYG8uH4OiEq2oezNhosmnJ7/VQ+56xDbubOXcnyf2wxcdpUqMik8OA110vJ62r3d
         IC0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842119; x=1797446919;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wq1/uJTHhrwutNtNPUk6ehdzWdTFv6+dHiE1yxAkhOY=;
        b=KFol0P1mM7jK4698bAUB45K5cRTxYJlnfcfBBmehk/ylY2DX44yF9DcXMGcVU25CWK
         TGLxOmFnLbob2d/bp1xHBLyzfUtIkhnpwxDUhkE4TbG7KCWz0ChKFj+Hoo0tHdceAGqH
         /uZokg+KUypni0IQpYblhbi2CtZGG3qLwTcp9l7wW9jTjUd1GYDNkfBz/4pvoTYk0ZT3
         ktAPYzsGIM6NuYuxhCw5viy2rzaTsmXYI3fubXic56QgJguAz+NDrG5NMm3iW12/g6fg
         3BowsdjU5B/i9jj99kajfy/Nfx53YWNKLSLuL7PBkhk4wTf2hY7QzjSxnWikGJEU/5tt
         tr1Q==
X-Forwarded-Encrypted: i=1; AL+hErEcC2zijXx2L25dzKxGNINdmiZU4VBVLfTspEdxeE65EGiTxRnH90kJ2PKz/MQ/s4UlgSMFvTA/vrU=@lists.linux.dev
X-Gm-Message-State: APuU4Z8ng1oy4EcqMz4qImPU1ye7FT3R9yNbyK0kGuJQchZBKoh1ZVQ7
	oY+3M6eLgZpmkdon1bqOY8wurzvJVsYLCjg+AJEnuGxB6onYRuUXM/AG4gLmrCvtaIQr4nuHJ58
	LDrwItncY+GwrzQ==
X-Received: from wmaq25.prod.google.com ([2002:a05:600c:6c99:b0:4bb:76bb:3497])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a309:b0:4bb:a9f7:681 with SMTP id 5b1f17b1804b1-4bc0ecc7b29mr57502605e9.3.1796842119179;
 Wed, 09 Dec 2026 10:48:39 -0800 (PST)
Date: Wed,  9 Dec 2026 18:48:36 +0000
In-Reply-To: <20261209184735.68735-1-jpiecuch@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209184735.68735-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209184735.68735-2-jpiecuch@google.com>
Subject: [PATCH v2 1/2] sched/core: Don't count voluntary idle picks as forced idle
From: Kuba Piecuch <jpiecuch@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Josh Don <joshdon@google.com>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
	Sashiko <sashiko-bot@kernel.org>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In pick_next_task(), the per-sibling loop increments
rq->core->core_forceidle_count whenever p == rq_i->idle and
rq_i->nr_running > 0. That conflates a sibling forced idle by a cookie
mismatch with a sibling whose pick_task() voluntarily returned idle while
rq_i->nr_running > 0.

Voluntary idle with nr_running > 0 is legitimate whenever a scheduling
class keeps queued tasks off the CPU and returns NULL from pick_task(),
such as sched_ext tasks parked on a non-local DSQ. Counting those
voluntary idle picks as forced idle has two effects:

- If all siblings pick idle (occ == 0), core_forceidle_count becomes
  non-zero while core_forceidle_occupation is 0, triggering
  WARN_ON_ONCE(!rq->core->core_forceidle_occupation) in
  __sched_core_account_forceidle() when schedstats is enabled.
- If another sibling is running (occ > 0), the voluntary idle time is
  spuriously billed as forced idle to the running sibling's cgroup and
  triggers forced-idle-only paths (queue_core_balance(), forced_idle_rq(),
  sched_core_idle_needs_pick()).

Increment core_forceidle_count and core_forceidle_seq only inside the
!cookie_equals(p, cookie) branch when sched_core_find() returns NULL and
replaces a non-idle pick with idle. Since cookie_equals() always returns
true for rq_i->idle, voluntary idle picks are never counted as forced
idle, and entering the mismatch branch guarantees a non-idle @max so
core_forceidle_occupation is always non-zero whenever forced idle is
recorded.

Fixes: 4feee7d12603 ("sched/core: Forced idle accounting")
Cc: stable@vger.kernel.org
Acked-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/core.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 514c4b529024..05c29669bff2 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6483,8 +6483,12 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 			p = NULL;
 			if (cookie)
 				p = sched_core_find(rq_i, cookie);
-			if (!p)
+			if (!p) {
 				p = idle_sched_class.pick_task(rq_i, rf);
+				rq->core->core_forceidle_count++;
+				if (!fi_before)
+					rq->core->core_forceidle_seq++;
+			}
 
 			/*
 			 * Neither a core tree pick nor idle comes through a
@@ -6495,15 +6499,8 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 
 		rq_i->core_pick = p;
 
-		if (p == rq_i->idle) {
-			if (rq_i->nr_running) {
-				rq->core->core_forceidle_count++;
-				if (!fi_before)
-					rq->core->core_forceidle_seq++;
-			}
-		} else {
+		if (p != rq_i->idle)
 			occ++;
-		}
 	}
 
 	if (schedstat_enabled() && rq->core->core_forceidle_count) {
-- 
2.56.1.987.g2ec0ab4260-goog

