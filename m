Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126587;
	b=AY5drhI+g5Awvi8rhAYyq83gA3ywuRWaq0JbPy3Nob5nLSDzhpoH4QGyjc3rqyRCg8e1
	 sroDR4dahNitB0S8yR1SrD09BMHwlyOrQULIj0+U6hQZlz2B4a2jVITuWUXpQBYGrBf69
	 fzv2DkvHQICrpNrMWlUs6c/9pkz9Qcb/jNFNnMv4iHw4pcLV0luHO19usHRUifd3tWML8
	 +VgtKHV2oiwLrJhZRZ5N/gEwvtJ8Nd8A9ifz00EZ2G5NTkQkEq9JHtvy47ywAwI/S2/cr
	 ZE5IL0zbSKTkscWRi7NQ34vsiDzJftFnvS0uFDfbGLjc14g9+mk5K9LyATFPhzODpHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=djL8EB98gwC1yMC5g/VrBLEBvvkhNifU1t0looozubc=;
	b=UPHfrcWgY9hKk3MiGqLNV9k/1h9ss7p01LOY57IXvt2MhtxOhHGUQgOmDWumRATWxSbW
	 vLIZjtyy0XAt/0g0VH7V4buNDuNh2uAGsfqTW8mbcjMf1flwTFEaJxa31tfQO9BhHXkkG
	 AEzAtfR6zHcZAt2eqVfWzvLOUaNXivt01a0TL4Y8BwfW+1NDerZWvmyNhtCU9XZEtq626
	 WJ06aAzIIb5vxPtpW/9KG29GRHF+lBVqLQG0tm2EKNEExa5mBP7ia0ovuKMv/K6GKH41e
	 XSCD3yRDK2llAdODu/YwdrIPxueItWE1frMaUy/KkF7j90Goks5yDo+FOjqH4QQQpvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fRpfydXe;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87607606A31A
	for <sched-ext@lists.linux.dev>; Tue,  1 Dec 2026 12:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87607606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fRpfydXe
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4ab855a8c21so9447348f8f.1
        for <sched-ext@lists.linux.dev>; Tue, 01 Dec 2026 04:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796126586; x=1796731386; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=djL8EB98gwC1yMC5g/VrBLEBvvkhNifU1t0looozubc=;
        b=fRpfydXeaJXWJJVfkT4ncwSp6L1mo+A+rGAbE5j++jBDBhyXvKbcQerqjhIMqFLpij
         9FArrSnBRc9SMCogInQjOJ0u07fMAdFbfH3TMrT7mLWGygxjUPuaIxu2w6e9JjX79tnV
         b/w+Y3TeGPVqQOtmXOLWzT4crgEg+TuukNCKffmTXAuQJJkMifKOZn6xmhzY33qhZDdz
         d6SiidxswnVqz5tPb7+AoFQGwz140TyNHOFtp65Mlc4W1ik3s1f54a0XbQEAl6mA6+YN
         sXz3RR4vPnBIU1UgUWYUryVKwvDj5k07v9o3tIezIitQDYraC5a2nYYaiC7FRj1ivWzS
         XUzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126586; x=1796731386;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=djL8EB98gwC1yMC5g/VrBLEBvvkhNifU1t0looozubc=;
        b=r4wESMQQ1sKKAyhNWRhlvlGB1rA1L/aoBKdtrpcsZV1adgPmOYmU/yDvFDoNfQyUXp
         TVOeYqCIXwOXQ5zzl0olp/yEVMZM/ku/AAzy/8cp8LMke3k95kDhSUwFJYbcir5Q8koi
         TclQgg2EZezqp/zl3sqSEraohyQGb/7WQWO4OpldTj1eJBZitXM9+VQFw4sapZdKA+qR
         dMx2YF8WhcfVqrU5BISc91mdf1bhwTwGnDYkd+WrlEzKDIMFJ960+Z2w7uUQZi6FJ0B3
         xp+aH0HKxAemAAR/Crf0dpMIBiIJXqxITMGG9OzIl+gynqnWzhQ9KGfRf6iCRGFu+0M5
         09CQ==
X-Forwarded-Encrypted: i=1; AL+hErHXStUYGu9w0KJvf1XoBCvmyiGE6WRabylXn0qXRbOjl4/zP9uFmQCc3s2IJUz63Grntk7SxFCDNuQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8PtBQji+zCMd1c6jrztvPMLaK6vyak0RcAoffUiOYPbx9VY6pY
	XlJXhrusSWtc2XVC953loVq032BVnQBPpECU4Yvtp0vF8C1A7hcysq4Jto9FXVZM7iy1Mp1q4Aj
	/e7XuDxcOfSg0Kg==
X-Received: from wrnx18.prod.google.com ([2002:adf:ec12:0:b0:4ac:bfdb:6808])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5f86:0:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4abb4f5a324mr68986442f8f.45.1796126585380;
 Tue, 01 Dec 2026 04:03:05 -0800 (PST)
Date: Tue,  1 Dec 2026 12:03:02 +0000
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201120123.3678974-1-jpiecuch@google.com>
Subject: [PATCH 0/2] sched/core: Don't count voluntary idle picks as forced idle
From: Kuba Piecuch <jpiecuch@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Josh Don <joshdon@google.com>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In pick_next_task(), core scheduling increments core_forceidle_count
whenever a sibling picks idle with rq_i->nr_running > 0. That mistakes a
voluntary idle pick -- such as a sched_ext task parked on a non-local DSQ
while pick_task() returns NULL -- for cookie-mismatch forced idle. When all
siblings voluntarily pick idle, core_forceidle_count > 0 with
core_forceidle_occupation == 0 triggers the warning in
__sched_core_account_forceidle(); when another sibling is busy, voluntary
idle is billed as forced idle and triggers forced-idle-only paths
(queue_core_balance(), forced_idle_rq(), sched_core_idle_needs_pick()).

Patch 1 moves the core_forceidle_count and core_forceidle_seq increments
into the !cookie_equals(p, cookie) fallback when sched_core_find() returns
NULL.

Patch 2 adds a core_forceidle sched_ext selftest covering voluntary idle
with an idle sibling, voluntary idle with an untagged busy sibling, and a
sanity check that genuine cookie-mismatch forced idle is still counted.
Without patch 1, the selftest triggers:

  WARNING: kernel/sched/core_sched.c:262 at __sched_core_account_forceidle+0x23e/0x260, CPU#0: swapper/0/0

and fails with:

  ERR: core_forceidle.c:449
  Phase 1: voluntary idle counted as forced idle (obs=1 fi=1 zero_occ=1)

This series is based on tip/sched/urgent because
commit d2583cb03113 ("sched/deadline: Clear stale rq->dl_server when
core-sched replaces a pick") modifies the same loop in pick_next_task().
Patch 2 touches tools/testing/selftests/sched_ext/ only; please route
through whichever tree is more convenient (or take patch 1 via tip and
patch 2 via sched_ext once patch 1 lands).

The patches were written with the help of an AI coding assistant. I have
reviewed the patches and verified the tests run by the tool.

Kuba Piecuch (2):
  sched/core: Don't count voluntary idle picks as forced idle
  selftests/sched_ext: Add core_forceidle test for voluntary idle picks

 kernel/sched/core.c                           |  15 +-
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/core_forceidle.bpf.c  | 176 +++++++
 .../selftests/sched_ext/core_forceidle.c      | 490 ++++++++++++++++++
 4 files changed, 673 insertions(+), 9 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/core_forceidle.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/core_forceidle.c


base-commit: f4eb2ace3efdd8b6e3b0946bbd316166edb1a51e
-- 
2.56.1.839.g22a8290db9-goog

