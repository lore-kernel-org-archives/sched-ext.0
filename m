Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439877;
	b=yprHQEn+og8CGqsSrO7SOBVEKQQnrIlq4eEEghpzw7PExper3sIPKDGa+Hqq/P7Jfns6
	 uhdApQ57UTySYR0FwAsxIeAmBNuNkXnXXeXzkosRwoyRPF78p3sNwq8VVW9LgA6FA/FEo
	 1p8St+8xyh6SUmK0ffAj7SoYuRPyjQUx5znAgvvwjk5dxvToRp3yf5Oz0sanf5CJlWdrq
	 m/Y6sHfB+WMSU+mnWQj4ZFzNa7U2fGQOdaG/r+TFw0E4E6zM9ZOV1bZM9pukNXhHVML/i
	 nAx8u5sxXtJo4W3DBUVcx8Gg0BVmzCzfZizgzaEwNEout2r5NW9EOcf9czpZducn1mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sjNfUSUyst1BJXDI6RniyNV7CcoTzWbDQJRYj6Ar4EI=;
	b=NXV5znHzty9pcP4dXCgveCfl1xFU8EXhJqmby2LZHaRsfLadPCZmmCpAorwblNPL+Xiq
	 Nvn6HFwl3kw0TMLPnvCn+RHaKSnrCZA5sirfgz+jFnri7PbvFfbyZNsjDqBY2N5VeLwqk
	 pq0Fr+e2ddxUFelLBr6iugaSVFWZTTm8r6VeFRL4N6uZhIhQqdXeXDQU0S//A7Ta5iDVx
	 VPRtL27ZG9JKvW+hQj8gejoAl/TkMLsdXXUKqFXXj6sTPAPQ6gv2p6NNno/7KxkYJRbe3
	 bnQD3X1XkUoyOuUhWk3EAIHCzj6PZDXNe8QhxizuRudIbkicQTs7DQ3UH+LEiY5WPDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z2knCa/P";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0351606A322
	for <sched-ext@lists.linux.dev>; Sat,  5 Dec 2026 03:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0351606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2knCa/P
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so2112636c88.0
        for <sched-ext@lists.linux.dev>; Fri, 04 Dec 2026 19:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796439876; x=1797044676; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sjNfUSUyst1BJXDI6RniyNV7CcoTzWbDQJRYj6Ar4EI=;
        b=Z2knCa/POUtScQ/l9LKUjEk85hG4tdT/w92ybfYYBPEOcW5J5Al+dbMf0/zh1PKtO0
         7x9wteDOXK9+I4fvloEm5ZPTjUX0wKuaQNxXR6zDouR3+FAe5gIkf7CpIu3F1MJshGE/
         fpikDSzcHgtbr9iWXEae6qmyJAtOYsQKNm63EjB11viDuFVv3iKeXePdTvT4somp0PcM
         u8DI2uq7zq+JioCVmUM0UN9bQxC63AgOoL/Mxm/kOdiLKf5B+HefYC4N9T211Btgq0W+
         7ER4pu7idbEO/TYySq373yN1fsqvVNO1uHlbD3R4sM4CacAs8dClYQQuXiNyoQrS5CLJ
         JNkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796439876; x=1797044676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sjNfUSUyst1BJXDI6RniyNV7CcoTzWbDQJRYj6Ar4EI=;
        b=daWQyDGz/EaRIMMSdE6ougTXEL6aVriaPmRInocfgtqJBrkaE0gEGWvklqCXVBsPwa
         nyK8cIXdQipEOUpksqgtIKtygg8X+yqQUpWpTs8vDJWLGnv2EQncU5SuCLUZVDFJ7StT
         fOB2/Pvay/kcN9d62CgscFPDxgg5isZu+xUL2Ib18pxv6+4bZRDtRFK7tmI57U3FYcaK
         EOHBtT0dr1AbTS+o7jk+8km79Ma0WQa7fhvmUyYGSqgyL9AhyrMTJN4VQBj8fNGVR8RR
         lnpdfDw7orNRcgtsmNPZTsur6naVJiOgHgkAjEwmIQkFvWG8FcYeZzow1hISTtzbckbt
         20TA==
X-Forwarded-Encrypted: i=1; AL+hErG/6bqmjxz1rAVj4o4f4SsvYbEt1USdBVW/tERruDZeV5ImWudYbKw0Rlpka2IlC+fZLvpjSzs7vi8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8mIaJ78/wdLtEikrExf3huZwPP1DMSwdNMznVuKqcQ1jfSAp4T
	qe6mUSD8yPsQlXfmWTHTO6w3C6AWFBLu0GkWvXrCDT7+kyn4VgkExCuh
X-Gm-Gg: AZFdTZfppVBMJ0P8ZX7JovR/ifoSRnv7RJfazTmBkB/kkHvHdbBb0nemvyjM4yr+Vml
	M2xnAPQDvBGvfUbhbsAd3YQObb4dc6xQcxEHjffz5l7bHNwxPmJSM36gVw4JahXgHQyUxYoTjtk
	F3Vp7NZ8bcDNghyLN/+jX9xmRoPX/yoHGscEma+5WwGG/9kpnr61iDrHCQYf+dieFZNAurZ11zB
	X2e1sw2hD6llyjDnvfqlCjvsCsJMjdIM80SQ5iFzGJk6HG76cx6H1JJElKGxdbegYzOsQNSR1B9
	Lo39rUNSB24r3p64ZmvbT/7R4Bq69YCxooh+5jqsDcquZgk4dXLkhqOq+4p/fdMeFyPTSuNQWNd
	vGvKAuUho/v8zftWXcX5cnyCd7ttR84E+lxqGCdm2Q06I6mKaM9nWdgDmgMSUtdAUfpC6KGjA3i
	NxXgLxG9+5rTpWayxzKxfCrQxtBX2n/CGX2O5Q6OtSPLusNd2pvStoZ4P+QXr7vbGF5dQEIrHM8
	ue5DMgbEh6OoyqWtoVt88p9CNvjB2HSBfdseKG2inXt9Q7aNgQFHwwkyp1fygA8i+SRWPtBkjij
	MZJrsW6q+D9QHtmNrb3WB5CmdFqi0WtrhwpoOaM1hv6zI3pHJCq9lqxMEd7zBgJYbQ==
X-Received: by 2002:a05:7022:5f06:b0:1b5:49da:b969 with SMTP id a92af1059eb24-1b5d710f57dmr2767411c88.36.1796439875905;
        Fri, 04 Dec 2026 19:04:35 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm11495765c88.7.2026.12.04.19.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:04:34 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Cheng-Yang Chou <yphbchou0911@gmail.com>,
	Barret Rhoden <brho@google.com>,
	Josh Don <joshdon@google.com>,
	Hao Luo <haoluo@google.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH sched_ext/for-7.4-fixes v2 0/2] sched_ext: Fix two races between fork and scx_post_fork()
Date: Sat,  5 Dec 2026 03:04:25 +0000
Message-ID: <20261205030427.933980-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This version addresses Tejun's review of v1. There is no functional
change.

- The comments now explain why. The one in switching_to_scx() is
  rewritten, and the old comment in scx_post_fork() is folded into the
  new one there.
- switched_from_scx() reads the task state once.
- scx_rehome_task() tests the state the same way as patch 1.
- Rebased on for-7.4-fixes 82cd5232be43 and retested as for v1.

v1: https://lore.kernel.org/r/20261204012744.195571-1-hang.zhengyang1010@gmail.com

Hang Zhengyang (2):
  sched_ext: Don't enable or disable a task being forked on class
    changes
  sched_ext: Don't enable a task twice when it migrates during fork

 kernel/sched/ext/ext.c | 48 +++++++++++++++++++++++++++++-------------
 kernel/sched/ext/sub.c | 27 ++++++++++++++++++------
 2 files changed, 53 insertions(+), 22 deletions(-)


base-commit: 82cd5232be43ff25236c47d7c9126b3f0777359d
-- 
2.53.0

