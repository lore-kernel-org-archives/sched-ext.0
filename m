Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998285;
	b=YzYa5T9qgUGITPS594pBMD4Q1zyCFn8Tz5uV4/8fjeWkojZQm0VVYRQU///78IgITvAN
	 h7Xwl5I5KTdV+gVYcFh0lFlZL6C7PzVaL+8KdMDUfdLZGc5oeKpjzezxuMwHPRhLQR+S0
	 Ajphq9xqsn5+tb1pYMFBSLt0PUNW3IFrqmdvc0BAihXiFkcbWbTVtk5hRWzdmU7thu8es
	 lSORUToCu04YvbryDYN04KugCuvF7FPGGcHe/EjLjeOx+uUhdiXmSAu39b3t6Mk7XsGKS
	 uQWo9yg/gimj9tgnRIWhZsFWivlNK+m4kh5v2yjBZ0iiK2lH//GSA9BEakyCJKS7Q5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nklRf+NxWwZ82milxC4xSDMAd51VkuvZY//s7NwKwdE=;
	b=z/RDzKB6pN0tZudhhH07XrNyGETic2sCCu9GRmhf/bsvMxO3JsZ6JkaV5kdHEAaQrv0l
	 HvvP1MxLyXFyUYtIt8z+i/g3kjjwuaaWYIn2pFUuwewn0/nUJ1+JyZcb17ZhJyNoBekXn
	 YWCPaESEdMr1/gmmAZGw6wczDcE0KCJPq1U1xfxCzhRksyJrGrBT+BW/fE5BcIqU8qEzY
	 GzKbeUpDin4DqeV52Q4uK+G4tnVe5chchmqx6fad4+hQ6SJtNGPklwPzvuKvoGq9YINrI
	 hquq9lZhnLkZ7cWUcL8XzwBXXewmJkP/ck59CS4Zpdh23kIkww6SZd7bk/wLywSY9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TJgh4z9o;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94D7606A334
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D94D7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TJgh4z9o
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e09aa5264so512774f8f.2
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998283; x=1797603083; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nklRf+NxWwZ82milxC4xSDMAd51VkuvZY//s7NwKwdE=;
        b=TJgh4z9oXAT94QyH4vcvzQIC1zEXluBLgq6OaWLx0YCjk12K1Iop6X2ZunAP1BQe5e
         TwKkuJuzoRdKz2McWxKZvDl25OKHUDMjAk6hmLb9WBDbf0y061Qygc9Bpr4OMhjiuVyy
         OqfeSyOHWvik/oMi6LQyS9wkXVoFCrqGufaoUjarGxsYnxJVgqUAEx7JA6DUBA9EAeK1
         PO2L6EBw1FThryXtObs4bNPwYaCXmTPrrdmv9Z5gEG+URLBa2PUPxE3w5b349uwhx0Me
         1vKbUPFbEmtpI15XOW+7Gj4nCQQhxVE3Or3p3Q6OpgE9FPaQu2KEXKFosIO3alsvZelt
         EyQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998283; x=1797603083;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nklRf+NxWwZ82milxC4xSDMAd51VkuvZY//s7NwKwdE=;
        b=LQyEkWnCRoRBZwI8N2SHPfW5z8anMIZuKUm/f2icF2ceMp3WwdtILhgQZQfeGD1tCL
         N1A+WpGicnDG5FymtY92m33TV+H0rSO6LftFHti9WXReJhSNH87V+6WjW8xi5yvbq1IN
         webbGh989LgR8Ul5MsJ4+eo77c9Z1T0aUa5erHoMGzOiCkCq0te4ttRZP3QrK4pVsJcm
         +wZiGuoEFrpcNiNgehDHgD7OD20se6rDCo8aPXGybRI0sAxVihgwABR6w6/Vs6yZrKs9
         AVhXiTZyoulLtcq8vbWN/hBOK5AuURBBP4gISJyStx5VGJaZUmjINrSVL9hagvEgK35z
         6MRA==
X-Forwarded-Encrypted: i=1; AL+hErHyKB4Cb6b5kPtiIfQFUWEKlsut5A588Km2VUvzTyOAsKnH7Hs81Ppk0mRcGy+kSHXMSAAMkCVctxQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEWGZ2Ky4bHpfdhWScNrXVz7OQeGuq2qZIfZ4ETa2OOIQzpBlrh
	AN3mZ4GigQL3uJgmHabAG2KD0nxM6iZcDs6tGbwQSDnpQthv8/0fcP5vXN+WGcIR+nM=
X-Gm-Gg: AZFdTZffcxWVSzNJ0a6nixP0Va7DaGxaCHbhIgE+11pFqYazZ+NBergUI6hDzJ0BEZ7
	VPYLTAsmSO5K1Mkh+2aF35VxPdiybat0PIvhS/Y29kvBmMF6h9NSSBwav3MKhpDyF0YGeDIe1Dr
	rFA6RQJtCu2/i96uapJFk04FNsRg16ia4Jp44Va2448VuO1rD5SDG8cYWZ/6plieMGsASty6ccc
	9+W2Uh2a776zSo0uNtVCB4mgF3UJb07a4UbI8oHEsAC/xBPdrb/ucj6/NehX2nY9Iypw+tf+USv
	uvuewF+LBHwwqhNZ/N7HPjpiBMkCjhBHhS1QXqnXxg7AhI90bPlbUdUtg9PL85xQE+rbvDUuPJ3
	Ao6m3sXFLb3BvoWKUpEBJockVggqnFHPhVejQKtX5bKemyW65W1fzbh2/ZYUoG8jIXZYMPNMCrl
	i8n4VlVl+BdJomyZlcoNr8IPgLkB93povafawQKZGeI4nTqu04gHWwm0WhS/E5R2GpTFSRZmukX
	idiBrEfGt0udy/NOiOng//Ee/w/4MLaSwNOgzIbnEyYkVolXmkm0IN55oB8SerAD1znjchm7QPq
	IYeknptTQZ7foaKj8MIAbwzXHKpJ/vr2F51a0A0XZu0yj9ZIQ9gV/q9gIwFV2582CLs=
X-Received: by 2002:a05:6000:2309:b0:4c6:5d10:b9d7 with SMTP id ffacd0b85a97d-4e33e3b4553mr5265849f8f.53.1796998283082;
        Fri, 11 Dec 2026 06:11:23 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:21 -0800 (PST)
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
Subject: [PATCH 00/20 v4] Improving latency of short slice tasks
Date: Fri, 11 Dec 2026 15:10:58 +0100
Message-ID: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

This is another round of scheduling latency improvements which fix
some remaining corner cases and start to fix somes cases when multi
short slice tasks are running simultaneously on the system.

This patchset gathers 5 different parts:
- Patch 1-2 are small cleanups
- Patch 3-5 implement reset of positive lag
- Patch 6-7 take into account slice when selecting CPU
- Patch 8-12 add push callback for fair
- Patch 13 pushes misplaced short slice tasks
- Patch 14-15 add active push of running task
- Patch 16 pushes misfit task alone on a CPU
- Patch 18-19 rework feec to take into more inputs when selecting CPU
- Patch 20 adds short slice support to EAS

More details changes are available on the Change section below

I ran my usual set of scheduling latency tests on dragonboard rb5
- cyclictest with a 3777us period and a 8ms slice alone
- cyclictest with a 3777us period and a 8ms slice. 2xNR_CPUS rt-app
  tasks that run (8177us) and sleep (17777us) with a 16ms slice.
- cyclictest with a 3777us period and a 8ms slice. Hackbench with
  1 group using thread and pipe and a 16ms slice.

Each test is 130 seconds long

For these tests, the default slice (sysctl_sched_base_slice) has been
set to 16ms so that all other threads do not disturb the results by
preempting cyclictest or preventing it to preempt at wakeup. These tests
are named *short* in the results below

I have also run the tests without changing the slice of cyclictest,
hackbench and other threads (i.e. 2.8ms for all). These tests are
labelled *dft*.

NB: period and run duration have been chosen to minimize alignment with
tick or other periodic activities.

- Using schedutil cpufreq gov (EAS enabled):
scheduling latency (us) for cyclictest
                   tip/sched/core| this patchset
slice                 dft  short |  dft        short
99th Percentile        90     91 |   90(  0%)     94(- 3 %)
99.9th Percentile     664    138 |  153(+77%)    119(+14 %)
Maximum              2964   4039 | 3043(- 3%)   2426(+40 %)

scheduling latency (us) for cyclictest and rt-app
                   tip/sched/core| this patchset
slice                 dft  short |  dft        short
99th Percentile      3171     66 | 3287(- 4%)     65(+ 2%)
99.9th Percentile    5496    700 | 5367(+ 2%)    827(-18%)
Maximum              8064   4764 | 8286(- 3%)   3747(+21%)

scheduling latency (us) for cyclictest and hackbench
                   tip/sched/core| this patchset
slice                 dft  short |  dft        short
99th Percentile      4573     77 | 5960(-30%)     69(+11%)
99.9th Percentile    8739    648 | 9564(-10%)    684(- 6%)
Maximum	            18705   6235 |20324(- 9%)   4386(+30%)


- Using performance cpufreq gov (EAS disabled):
scheduling latency (us) for cyclictest
                   tip/sched/core| this patchset
slice                      short |             short
99th Percentile               56 |                56 (  0%)
99.9th Percentile             63 |                59 (  6%)
Maximum                     4221 |                86 (+98%)

scheduling latency (us) for cyclictest and rt-app
                   tip/sched/core| this patchset
slice                      short |             short
99th Percentile               64 |                63 (+ 2%)
99.9th Percentile            581 |               104 (+82%)
Maximum                     3650 |              2959 (+19%)

scheduling latency (us) for cyclictest and hackbench
                   tip/sched/core| this patchset
slice                      short |             short
99th Percentile               74 |                66 (+11%)
99.9th Percentile            721 |               174 (-76%)
Maximum                     6363 |              5018 (+21%)

The 99.9th percentile are slightly worse with EAS most probably because
of the reset of positive lag. Eternal positive lag was beneficial for
cyclictest which doesn't do anything while running and slowly decrease
its large positive lag. Now its positive lag elapses while sleeping and
cyclictest is enqueued with a null lag most of the time. On the other
side this reduces cases where long sleeping task with large positive lag
can preempt or prevent short task to run first.

For testing cases w/ multi short slice tasks, I run a new rt-app test that
wakes up simultaneously 4 short slice tasks while 16 normal tasks are
also enqueued. All tasks wants to run 1ms every 7777ms. The 4 short tasks
have an uclamp min of 512 to target the high and mid cores on my system
(1 task per core)

- Using schedutil cpufreq gov (EAS enabled):
tip/sched/core
			Task-O		Task-1		Task-2		Task-3		
Average              |	1103		1164		1122		1044
Median (P50)         |	1248		1269		1267		1091
90th Percentile      |	2496		2495		2495		2495
99th Percentile      |	3615		3613		3617		3181
99.9th Percentile    |	3715		718		3721		3714
Maximum              |	3729		3814		3804		3717

+ The patchset
			Task-O		Task-1		Task-2		Task-3		
Average              |	53		53		72		53
Median (P50)         |	53		53		53		53
90th Percentile      |	53		53		197		53
99th Percentile      |	55		57		207		56
99.9th Percentile    |	61		1088		211		1079
Maximum              |	2114		1090		1093		1102


- Using performance cpufreq gov (EAS disabled):
tip/sched/core
			Task-O		Task-1		Task-2		Task-3		
Average              |	662		685		51		51
Median (P50)         |	1221		54		52		52
90th Percentile      |	1271		1271		52		52
99th Percentile      |	1279		1282		53		53
99.9th Percentile    |	1291		1292		54		54
Maximum              |	1291		1302		56		56

+ The patchset
			Task-O		Task-1		Task-2		Task-3		
Average              |	57		56		57		56
Median (P50)         |	57		58		57		57
90th Percentile      |	59		59		59		59
99th Percentile      |	59		59		60		59
99.9th Percentile    |	716		60		61		61
Maximum              |	1091		61		1096		570

On tip/sched/core, the 4 tasks tends to wake up on the same CPU whereas
this patchset pushes the tasks which aren't picked on another CPU.

The significant improvement of hackbench has gone with the removal of
decay patch but still some tests show slight improvement

The test were run with the default 2.8ms slice to check for some
performance regressions

- Using schedutil cpufreq gov (EAS enabled):
hackbench             tip/sched/core   this patchset
 1 group process pipe 0,847(+/-4.7%)   0,806(+/-2.0%) (+ 5%)
 4 group process pipe 0,721(+/-4.1%)   0,674(+/-3.8%) (+ 6%)
 8 group process pipe 0,682(+/-4.4%)   0,635(+/-2.2%) (+ 7%)
16 group process pipe 0,660(+/-7.1%)   0,646(+/-5.3%) (+ 2%)
 1 group thread  pipe 0,902(+/-3.4%)   0,875(+/-2.8%) (+ 3%)
 4 group thread  pipe 0,869(+/-7.4%)   0,749(+/-6.1%) (+14%)
 8 group thread  pipe 0,746(+/-8.6%)   0,662(+/-2.8%) (+11%)
16 group thread  pipe 0,655(+/-1.6%)   0,651(+/-5.3%) (+ 1%)

- Using performance cpufreq gov (EAS disabled):
hackbench             tip/sched/core   this patchset
 1 group process pipe 0,789(+/-2.6%)   0,808(+/-1.9%) (- 2%)
 4 group process pipe 0,705(+/-2.3%)   0,660(+/-1.6%) (+ 6%)
 8 group process pipe 0,653(+/-2.0%)   0,625(+/-1.8%) (+ 4%)
16 group process pipe 0,619(+/-1.5%)   0,601(+/-1.2%) (+ 3%)
 1 group thread  pipe 0,872(+/-2.0%)   0,856(+/-1.1%) (+ 2%)
 4 group thread  pipe 0,829(+/-1.1%)   0,741(+/-3.0%) (+11%)
 8 group thread  pipe 0,738(+/-2.9%)   0,642(+/-3.9%) (+13%)
16 group thread  pipe 0,645(+/-4.5%)   0,613(+/-4.0%) (+ 5%)

Changes since v3:
- Use the current cfs linked list instead of a dedicated plist for
  checking the tasks to be pushed.
  I haven't ordered this list as also suggested by Peter because the
  periodic load balance moves tasks in the list to try to not always check
  the same tasks. This might be considered later on if needs arose.
  I also use a max loop number to not overload sched_switch.
- Removed the decay which was applied only on local wakeup as it was
  creating an unfainess compared to task migrating at wakeup.
  It might be considered later when both can be decayed.
- Cleared not only positive but also negative lag at wakeup as a task w/ a
  negative lag at wakeup when it prev cpu has been idle means that it has
  been dequeued before the end of its delayed dequeue and its lag would
  have been cleared otherwise.
- Fixed some cases for taking into account slice in select_idle_sibling
- Fixed support with SCHED_PROXY_EXEC
- Typo and comment fixes
- Reordered the patches to gather pacthes per functionnality

Changes since v2:
- Remove min_slice comparison during wake_affine which didn't provide
  benefit at the end
- Added reset lag when migrating
- Fixing stacking on idle cpu case
- Tried to cover all the comments I received in v2 and more while running
more test and reviewing the changes

Changes since v1:
- Change decay_entity_lag to take into account cfs load but not
  migrated task yet.
- Reset lag if the CPU entered idle while task was sleeping.
- Move lockless min_slice in struct rq and use usigned long
  which is enough for slice which stays in range [100us:100ms]
- Merge min_slice rq selection in select_idle_capacity() and
  select_idle_cpu()
- Add push callback mecanism for cfs
- Push short slice tasks that are not selected at wakeup
- Update feec() to take into accoun slice when selecting a CPU

Vincent Guittot (20):
  sched/fair: Always clear se->exec_start when migrated
  sched/fair: Cleanup task accounting
  sched/eevdf: Reset lag at wakeup when prev CPU has been idle
  sched/eevdf: Reset lag at wakeup when migrating and prev has been idle
  sched/eevdf: Reset lag when waking up on idle cpu
  sched/eevdf: Add per cpu cached min_slice
  sched/eevdf: Add min slice check when selecting CPU
  sched/fair: Prepare select_task_rq_fair() to be called for new cases
  sched/fair: Support not wakeup case in select_idle_sibling
  sched/fair: Support not wakeup case in feec()
  sched/fair: Add push task mechanism for fair
  sched/fair: Optimize push task mechanism for fair
  sched/eevdf: Try to push short slice task on a better CPU
  sched/core: Add rq flag to tick parameters
  sched/fair: Add force push task mechanism for fair
  sched/eevdf: Try to push misfit task on a better CPU
  energy model: Add a get previous state function
  sched/fair: Rework feec() to use cost instead of spare capacity
  energy model: Remove unused em_cpu_energy()
  sched/fair: Take slice into account in EAS

 include/linux/energy_model.h |  109 +---
 include/linux/sched.h        |    1 +
 kernel/sched/core.c          |    7 +-
 kernel/sched/deadline.c      |    2 +-
 kernel/sched/ext/ext.c       |    2 +-
 kernel/sched/fair.c          | 1166 +++++++++++++++++++++++-----------
 kernel/sched/features.h      |    5 +
 kernel/sched/idle.c          |    2 +-
 kernel/sched/rt.c            |    2 +-
 kernel/sched/sched.h         |    4 +-
 kernel/sched/stop_task.c     |    2 +-
 11 files changed, 851 insertions(+), 451 deletions(-)

-- 
2.53.0

