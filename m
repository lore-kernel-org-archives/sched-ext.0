Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054000;
	b=mvXcMAsVk9xaxMprdo0za5+doVBAf4nPwyyeNnZLf9e2e5VUjn/poteBQOWq3FtzqihJ
	 Q37z5FLvOd0ZpMIlVnWnslCbKJXtB7Y/V5IRAoPSk2CQVmF3gWzBa55cx/EahuGQd1V7E
	 bngX2ktsq1eBFGT62N9myjgM2LUIM3NXomGFiGwDiVBPuVX8roq8C7mbl9S4VHhLGotPg
	 wFWuGmzbtoOBu+7nHseaNPzdYVnNH5FIS39wElMUwpHLZR3GFf8mHzLsr2q2UFDS8pD4L
	 N/ltkUAuuucW448sml9Y+YYQgOVtvosxWcpK4uVP4ryjJLUphsi1GrGxg1Y2mllt/rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=IpcnttV5upZRiO5alibXS4h2+JLYiiI9cOHu6kxLhvI=;
	b=ikydpOevavjVUoVmnrRV77ncXr8AjHN7l4DjsjED62GoEoH6MqE4voPGDLdyGT9naci4
	 QccvJZ5+WLP7JKM3rQyY3H4FuT8G7hRmnSXsFE79MpwOIJ6C5vYg3iSkEYOBUS80zKBcr
	 Q+/ryLDB1nx/3/R5C4LWWc5I5Brs9wPTQVKHBl4S3MCZWL2FrIEX4MrXzXHEhF436uE0p
	 8FXilAGL0aonrXVKvJ78Mc7TBG5zoy4dIMquuU0lc6lhK9oYKsXuRHUniLo2+m/F+YXeZ
	 hGx6DQ1B6E92FIr/zaCoYCKvSl1y2PmRZWfGf7N9Vq0XzpsEVDY2E0Rn4pvG2cLrHpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SS1eIBKo;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFD6606A320
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 15:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECFD6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SS1eIBKo
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e4d1e29f3so8740711f8f.3
        for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 07:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796053998; x=1796658798; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IpcnttV5upZRiO5alibXS4h2+JLYiiI9cOHu6kxLhvI=;
        b=SS1eIBKoCup89qF+AICjtnGlqMhRu4lfoRXDd/jb3xPQ5i/xDNAFeiBgYcbHWgLCnm
         tYdNk42uAZLFo231CXMux/LM7eBdojb8MhGHlDMTqnqCDFYtftyJF1DkHB8xv6iYXYEM
         3Ahw2Bs8cfwSOU4499ZaCNgxssYChTG92S3uQ7+hfOfT3ImhfaVKO6RZfjr9zQj9Td2g
         WD/JsZrnbsvsBDySXIL+4CikqTsB+lJfxLW8zAI2uGEQPQda+ZSRbWhzAJ5bo+zm1rHL
         ADJt5KCf4Nvqav63SPDuZBOK/mJRMOSxLZtks3LjPeInaQpc3OQ+GfqZ5N1kCxV9rIo1
         ABkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053998; x=1796658798;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IpcnttV5upZRiO5alibXS4h2+JLYiiI9cOHu6kxLhvI=;
        b=wsTJ9/digHaWHLsMrtLSyQX4Nhik4dOtWv3Noq8X/OVzYnFMfIazhl10zxgZ/XW7Vn
         5b6UTY9bpotZSU2pa5M5lNavP3rAPN/8q/U/mL+KBhIgD4QKciLXqfbV/VDxwVIhvvOd
         uUV/Lc4IuJoYi5RFcIJKk3N60uRZELslh7mRmeUAAC5xNLqyAW/Viezs+CJacSjaVFUX
         dHyR22BxfEFu+2KpUouYNR/pjjs0Q5/3UHM52SvwpDmiba1MTRSEU9aw3DxkMLFBf1op
         S6osjK1AAX/gG4hYfERLyM29ZnoLBZlBUC7Xo+4k9x29jKW+G2Anl+wBB9iTyEtCUj9V
         BU2g==
X-Forwarded-Encrypted: i=1; AL+hErFo7CPC3jpXoJVqbEaxA4XMp72TYKdIhQHglevZ3+IgiJO0cTU9Omg8Klngk3bvpYyvDmSS0vZ2Rhw=@lists.linux.dev
X-Gm-Message-State: APuU4Z9hdzvGginfpQllBnU4V+07NWX9inZ5JJ0RsEkt/iax9C1oD1WN
	q7K2x86DLICcFn1Q4FdRMNdiS3kYSMgRfEMIFYBxFrtJwaG+ealCVc9uL1ycToSqAFRpgV1ep4A
	oYaUAOUh1VHsczg==
X-Received: from wmcq5.prod.google.com ([2002:a05:600c:c105:b0:4bb:7ad9:3047])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a088:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bb8880b7bamr617305415e9.18.1796053997932;
 Mon, 30 Nov 2026 07:53:17 -0800 (PST)
Date: Mon, 30 Nov 2026 15:53:14 +0000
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
Message-ID: <20261130155148.2948874-1-jpiecuch@google.com>
Subject: [PATCHSET sched_ext/for-7.4-fixes] sched_ext: Reject
 rq-lock-sensitive kfuncs from ops.sub_caps_updated()
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

scx_bpf_sub_grant() and scx_bpf_sub_revoke() deliver ops.sub_caps_updated()
synchronously with locked_rq = NULL, so __SCX_CALL_OP() leaves
scx_locked_rq_state and scx_dump_data untouched, while scx_sub_seed_caps()
runs it unlocked. Depending on how the parent called grant or revoke,
ops.sub_caps_updated() either runs unlocked or inherits the parent's rq lock
or dump state:

- scx_bpf_cidperf_set() aborts the sub-scheduler with "Invalid target CPU"
  on any cid outside the parent's locked rq, or takes the target rq lock
  when unlocked.
- scx_bpf_locked_rq() aborts when unlocked and returns the parent's rq when
  locked.
- scx_bpf_dsq_nr_queued() (for SCX_DSQ_LOCAL), scx_bpf_dsq_reenq(),
  scx_bpf_reenqueue_local___v2(), and bpf_iter_scx_dsq_destroy() consult
  scx_locked_rq().
- scx_bpf_dump_bstr() aborts outside dump contexts and writes into the
  parent's dump buffer when called from ops.dump*().

As agreed on the list, ops.sub_caps_updated() is only for tracking held
caps and propagating grants and revokes to children (while cap-acting
operations like scx_bpf_cidperf_set() belong in ops.sub_ecaps_updated()),
so rejecting these kfuncs at BPF load time prevents the misuse up front.

Patch 1 adds scx_kfunc_ids_no_sub_caps (overlapping scx_kfunc_ids_any with
matching KF_* flags) and rejects those kfuncs from ops.sub_caps_updated()
in scx_kfunc_context_filter(). scx_bpf_cpuperf_set() is already rejected
because ops.sub_caps_updated() is only attachable on sched_ext_ops_cid,
where scx_kfunc_ids_cpu_only forbids it.

Patch 2 adds the sub_caps_kfunc selftest. Without patch 1, sub_caps_kfunc
fails because the verifier accepts the restricted kfuncs in
ops.sub_caps_updated():

  ERR: sub_caps_kfunc.c:91
  fail_cidperf loaded when it should have been rejected
  not ok 1 sub_caps_kfunc #

The patches were written with the help of an AI coding assistant. I have
reviewed the patches and verified the tests run by the tool.

Kuba Piecuch (2):
  sched_ext: Reject rq-lock-sensitive kfuncs from ops.sub_caps_updated()
  selftests/sched_ext: Add sub_caps_kfunc test

 kernel/sched/ext/ext.c                        |  49 +++++++-
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/sub_caps_kfunc.bpf.c  |  66 +++++++++++
 .../selftests/sched_ext/sub_caps_kfunc.c      | 107 +++++++++++++++++
 .../sched_ext/sub_caps_kfunc_fail.bpf.c       | 109 ++++++++++++++++++
 5 files changed, 331 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/sched_ext/sub_caps_kfunc.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_caps_kfunc.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c


base-commit: d43078a237230fd8fb6bf082ff285c93d0ccd763
-- 
2.56.1.839.g22a8290db9-goog

