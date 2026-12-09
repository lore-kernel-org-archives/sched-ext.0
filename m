Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842120;
	b=4v5HOVmKfXM/aA5axX+axX8X26G9dABdXhdBr9uLOpy9E+iLW9TfOY547iFmZ9TjUA7C
	 xTafIy4G72jM7DUiWMspRAPk1yu34iYYIbntmsAKWM4LGwfhuDMQTcYQ7vlKteZU3Eegs
	 WuKMaCxLzjDls43o6Xiq4M49L/qPzS0H+3DzFIGdd7BB2fKmsq739rVId4VL8tuo0MCuf
	 4xc21NgKop5xW81q6nVt6HBdfwwnOkaya15kEIjaCZWK7UQ+IR1LnpnfNurjaWaUSgZ05
	 g5OrT6s6x9bH0+euYkhNv9QtPUkCeJMl3YG+j2P8ozCE7XLLut+J+7ppunmVlaJ649Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=oGE2JVNB2HZD06RLHARZeDUiV4RCfgo7eW0jAemwAnU=;
	b=eAW4AQp1pBnyqqOyv8RcTBQDk2f7BzicXVXsS4HP9kkgbkeSF2BK9uKAZP2Drm790wEy
	 NJkF8yFqN4hCPrKRcQUvqcXSTB4V9fvpBFrC/+Td04wEnkCapoBKGog5vYs/RvO+hoN8x
	 CDXwPJpa8IrqkAzvNi8jfKl01gYYuDi3R3KWc8Yg2O7syOKAQiUato6XHwcAthcBMXwsM
	 2rW3sidpBMh+6Zaq6OE6tJ/5pzuhXatPuxO8k2KVY57UGpsCfp9d7NITNwAeapkqk5EQx
	 UMaUEX5k8PgQeJ3qlYRlOHl2+Jr2MFjvaXUwsP5RfHPIL6SSpc95u4ESqDUwu3g+9VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SPcn27Bn;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A366606A31A
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 18:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A366606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SPcn27Bn
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a4654add56so7846595e9.2
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 10:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842118; x=1797446918; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oGE2JVNB2HZD06RLHARZeDUiV4RCfgo7eW0jAemwAnU=;
        b=SPcn27Bn+F6RMEs4mHrhi7cq/7mYiLyxVasXcoTUAOYTUZ1XijzgTwH9WeLliTrPVy
         gmme44ny6VBK/5hBiDbfO43XBxZfuHmL3QeKb55Ovp5uELrP4osDEyzIvc8qy/EYGovY
         WbDAPs+UXiLLn6oS/ehX4aNwSGgB3ohpps9mdtzPvUa/kY1W0yys3PWYcEVY65+/qPCq
         FeTKcekx+WtzpvT/Abrl6Ogk3QwzUwAOLEQ5/ln/wEZZc+9TK6sVsmhFrUkpIN2vzAN8
         mNZ32lK2Q/OXi+chPnV7oldATKqs51Ks25wDcthkxC6Bp4eDYnw2xRJWOrbT1CeDjuJ+
         cxCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842118; x=1797446918;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGE2JVNB2HZD06RLHARZeDUiV4RCfgo7eW0jAemwAnU=;
        b=ahfXofmeoNkSDdRdnAdxrhT3wGGfZbFbTFaCx/ra7WlwFiR1+G2CqIfESLRSBfj1y7
         HzkPa/lQgl3SEiZMnHWIMy7wu9r/v6T/k4zDj/zGRPA0XSouSF7n/OfFG01z4ysP/3aq
         Ys00M5c+GQcoWZeZgejTXs3FutsZJpq7GFLu7aXTAAC30KIltctF0li7GLv7pi1Bwe44
         NDMN0uhoPcmN7l75oNLxSMGEQ3E+M/XN/golcGnsR0C4oT/XizvqBliRQCRM1RlU/Bwh
         YPW/FGOS4lH/rBdTX1gSaqk29MoSqJff0VSm9g+pE2XkJ5+R8CWBVZCzBqffFdJFrwVC
         teAA==
X-Forwarded-Encrypted: i=1; AL+hErE/oMaczJsddoaLS9UKsyI7M5xQHUgYzmnn8bMb1nCb+gbmE7vr76+WMwF08h+UafYiQ6SnjXU7hwU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+Od51Xdbr3RQTDoPB7g726cGLaXvyMZqCk2z1nMA0wnKT7gOIy
	AmGpdYh/8xjTQRZloWpdb22rZKNB8Oobysqv+462eB3GYFaNhsLqfuD30qztL4/xAPKoecphV6P
	qDrFc5MBK1q2noA==
X-Received: from wmbc19.prod.google.com ([2002:a7b:c013:0:b0:4a1:f1e1:c6d6])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:46d0:b0:4bc:8dd:dafc with SMTP id 5b1f17b1804b1-4bc0ed1fb4fmr74630835e9.25.1796842118351;
 Wed, 09 Dec 2026 10:48:38 -0800 (PST)
Date: Wed,  9 Dec 2026 18:48:35 +0000
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209184735.68735-1-jpiecuch@google.com>
Subject: [PATCH v2 0/2] sched/core: Don't count voluntary idle picks as forced idle
From: Kuba Piecuch <jpiecuch@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Josh Don <joshdon@google.com>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
	Sashiko <sashiko-bot@kernel.org>, sched-ext@lists.linux.dev, 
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

  ERR: core_forceidle.c:472
  Phase 1: voluntary idle counted as forced idle (obs=1 fi=1 zero_occ=1)

This series is based on tip/sched/urgent (ff8007b7c4a1). Patch 2 touches
tools/testing/selftests/sched_ext/ only; please route through whichever
tree is more convenient (or take patch 1 via tip and patch 2 via
sched_ext once patch 1 lands).

The patches were written with the help of an AI coding assistant. I have
reviewed the patches and verified the tests run by the tool.

Changes in v2:
- Patch 1: Rebased onto tip/sched/urgent (ff8007b7c4a1) and added Tejun's
  Acked-by; no code changes.
- Patch 2: Wake busy_st before unparking parked_st once and letting it
  re-park on SCX_ENQ_LAST so Phase 2 enters the core-wide pick_next_task()
  loop with need_sync set and occ == 1, and drop unused busy_running and
  core_forceidle_stopping() (Sashiko).

v1: https://lore.kernel.org/all/20261201120123.3678974-1-jpiecuch@google.com/

Kuba Piecuch (2):
  sched/core: Don't count voluntary idle picks as forced idle
  selftests/sched_ext: Add core_forceidle test for voluntary idle picks

 kernel/sched/core.c                           |  15 +-
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/core_forceidle.bpf.c  | 204 +++++++
 .../selftests/sched_ext/core_forceidle.c      | 513 ++++++++++++++++++
 4 files changed, 724 insertions(+), 9 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/core_forceidle.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/core_forceidle.c


base-commit: ff8007b7c4a1c44253b9768ad665192e34254a63
-- 
2.56.1.987.g2ec0ab4260-goog

