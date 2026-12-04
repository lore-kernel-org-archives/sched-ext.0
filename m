Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347674;
	b=vLOjhxxwytXNKj60DL5rc1hBNBLTR9JMZxCB+4iejgK8vDr8bb2wrhuEPO3qe8+OCSh3
	 vaqMoupDv02p0YPFH6fYh8grZNjFlotMMWJ5V6ujUqvDWYWTrdjhJfgL70+DZ76ZjbcA7
	 cfo+MX67fjYRC2IjiQ/TT+0GrXi5kS5tOetaT14QxtDd8I7XYQnDGxX8OlPvlv9i3m/FE
	 iszMW8j7awKtEJaKhtDDJBg16TXZdg9JO2CgbliI+emasZ7yGwxzlJWObHxFH+HJ6kkIC
	 mgDuU6CRob4RFgtFa03oFo0dLemjLBtkhS3aHt9KK0Xhf9MIlJXtpDmKH0JaHLL126w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RxLoHYk5d6CwKwFrMehrW9xAWtdSq5Sz+BoHdYKzjto=;
	b=TZjHEeNQMbhiyEoVgG+zXvzESvOqnPILTNgNhhKLKOKmU1JUHDdHIRBeesg9OLQQaX5M
	 D2Y6n343zl6A2oT+Cioi0mhyBpNN4EWISvpkr74zxjQhab9i1HJ0KBmAPixTduy8G8WCB
	 xweSloEJRNH5qy8nu7v/9zPw6XzT/XqGR7PTIEdw0cAU6VYUfLD3J6TYB7gO0C6l5uKDq
	 bl8nSye6lPaZwyIQiyxwZVQSyM6H1kQDSstZn2gkWSqzHvqz9D2CYvUSpgfAFzjgcz5aV
	 BeZCivE9YUWP9MpgxKqGYHTcIAvpbZd5AstRgejEsokALUIvOzoB1lfCYEdl4f7T/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqqZapQU;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68457606A32F
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 01:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68457606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqqZapQU
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so449628c88.1
        for <sched-ext@lists.linux.dev>; Thu, 03 Dec 2026 17:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796347673; x=1796952473; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxLoHYk5d6CwKwFrMehrW9xAWtdSq5Sz+BoHdYKzjto=;
        b=jqqZapQUrHzbiEG07E+TshMH8PYjov6qeY4SBp80Cx0YVdLw5NplpyZ2OjpfaXrVZp
         z4R8WQahTJwLQgc5SJKhRB8DaqAat+c2iIBx2SjQBhO5XCSOP8lVaj64D2FIzd6CQmTd
         2VI1F7ZjBldwwKdzPTVR+UaTnXCwj8CmOQo1aXiLEAlEE/eP37L0R5iLrcj7I0Hg9S5f
         iHcXyJt76xUbHjvp424LsTCKSO3+pa0IiMsYur9BDeP7YHpuNNa9bqGVXWNKPJjJ1EyN
         cHS5oW5OInl0aP7aT0nJadFNzZ0ADhBWN2niMYLdLPEbJm/qisI+jgNKJxp+0ovPDn4k
         qrQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347673; x=1796952473;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxLoHYk5d6CwKwFrMehrW9xAWtdSq5Sz+BoHdYKzjto=;
        b=2bKJl2KXlzd8hi+SVs9RrmUtb6QUSlmOeesn4PTeTZpr4DIQNd36ySIj1tv/HoPCUT
         BW9MHwgGTlsVZ0w+8Vm6Vga6kPkyBdZXJcwS7pK69ZEsUW7W0o8Z4iIZF6nQB+ST7Ujw
         W2JpgsQclQbbVit1J8S27IQSsWMiWE/EeWZ7X28wCtBTM0djc3hXVReE12Fb/1IhN9Jt
         Q6zQlAiTNzSv9QXxzuQBgf8rS24zr/1+6BEqenuGx1yQsVIrK0bH9jT4d65tTTKrUnyR
         UnWwBPdGvb17LHa80EJgbQkG6m8NVCFsJVNlJp1DL6bDAyMexc+rTWm3Dbvp0ZGk5COJ
         Dw4A==
X-Forwarded-Encrypted: i=1; AL+hErEsZQ5y928eFyv8jvZIGAG0tYrnRayWiwzPV+KLgyzv/bLGmKdOxPrcxe7fSCs+eiocLSMQCtm9EsI=@lists.linux.dev
X-Gm-Message-State: APuU4Z9J0uwfMzVXEFZKioqGesHjZnvSMLZ3AjV4hFZxsEAhuCxQxGqU
	UKo7E4/Wem+uTqPB/WL9VwPQqLZb9KxonbFLDHIyu4ih+W7kWgjmtIM7
X-Gm-Gg: AZFdTZd6Y25dxcCZ5/CruQDLxv/LL2mQDCOJb7uBv+Y5UzRVOpwm+gf61OBW1THgugs
	WzQPgMWrZVVJSimq9AgCGijuyMalCB1nnazCK8l3JFd1dc4R5TzJetCrPob5Iae/27xlJVlNCVz
	hwN1ZXJ3y3liNP8CieRu9o/84fDsVjfAIZ3tUzDzqorrs1dNvR4Y0bwYh02LBuXVdEJN848v+nR
	sR5B7QK2pB0yC6bQyQ8GTVX291z/XJ0TkN2k0ZjMHxDb5OeSiJCy7uJH6/3UUNl8KksuGGgQVhn
	0RC+spfM6bL+nupTjewzEIuIUtEgonid3eCNaJ+fjiYq9C4LMWCt2NZLzaiU65wB8lYSUWohqa3
	to7Gq18PBQi6W+E2Qt0B1tnPSbpHXXTcK6bjz/51ia5Fz4HorfsLpts3x7fsRP/SRq/ODm1M299
	IU224d9bJfrdjhZR8l8WAri9qH6gAFiysCL9AyNewaa7XgwtfqoEEEN8vUbDDZLGSHVpad2nGaj
	yom6BXcF6YS0uS+OIjzJrXvatqMRmwln+WVspDlsUz5x+kq5eYo711S6AGDDSyyY78TTWSmmlzN
	OX1eVLZthzCgFhE2qKjXTK4LI09CaVtZhSX18bA0pQ0cwzIVXqD5Ix6UXnyZi7/R0g==
X-Received: by 2002:a05:701a:cca2:10b0:1b5:cdc4:c43d with SMTP id a92af1059eb24-1b5d70ccb61mr614353c88.13.1796347673284;
        Thu, 03 Dec 2026 17:27:53 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm2376547c88.8.2026.12.03.17.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 17:27:52 -0800 (PST)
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
Subject: [PATCH sched_ext/for-7.4-fixes 0/2] sched_ext: Fix two races between fork and scx_post_fork()
Date: Fri,  4 Dec 2026 01:27:42 +0000
Message-ID: <20261204012744.195571-1-hang.zhengyang1010@gmail.com>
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

Before scx_post_fork() runs, a new task can be reached by
sched_setscheduler() (patch 1, since v6.12) and by a cgroup migration to
another sub-scheduler (patch 2). Either can make ops.enable() run twice
or trip the task state check.

Tested on for-7.4-fixes with KASAN and lockdep. With a debug-only delay
before scx_post_fork(), all seven class change and migration cases warn
or enable tasks twice before and are clean after. Without the delay, 700
seconds of migrations enable 38 of 46133 tasks twice before and 0 of
44149 after. The sched_ext selftests pass.

Andrea Righi's pending "sched: Let switching_to() decide whether to keep
a retained proxy donor" makes switching_to_scx() return bool, so patch 1
will need a return value there.

I used Claude Code to find the issues, write the patches and run the
tests. I reviewed the patches.

Hang Zhengyang (2):
  sched_ext: Don't enable or disable a task being forked on class
    changes
  sched_ext: Don't enable a task twice when it migrates during fork

 kernel/sched/ext/ext.c | 32 +++++++++++++++++++++-----------
 kernel/sched/ext/sub.c | 26 +++++++++++++++++++-------
 2 files changed, 40 insertions(+), 18 deletions(-)


base-commit: b2b011d3d9cd7e01308ba8fa5775dcd1f2f11f70
-- 
2.53.0

