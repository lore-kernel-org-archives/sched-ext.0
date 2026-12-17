Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478921;
	b=sqzdIKS8Eh6jjctMKjPHxPRJdu990e8Qv6ZLGc9bvhww3qPMPoFLDHSp/7QiR74jsO55
	 qxDKKAbrymkl/6fG9qr11dbYS7WyDCnhidv27i+BBSFyTDAmRHbKborMAlD4JOQAKpQ3S
	 zGkCzh5lyXzBRW4FNwh1hV0T1AEwpR5vqIQ3+RuoNbl4CyCw6Voqclqsz5yBrB3u/cTzq
	 SpOLdssV9KTqVOdCMr6KimTYIp4mxgvPoA0+mKKDaIeCGHsp30ShwQcqlucyphva22kvA
	 tmoR1BYt43FepE35NC7Gl/iJPEp5UN1SEES0aaf4uljLcXA/FDCoLeTI3C0fdNhpYlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=47rfLw/n81q5Yzj9XTfboLvbdQziVhLNKP7A6jt1Bpc=;
	b=OhDgXpM7jSb9JQkJVq1rgsl/vIlQ6T+EIKFZrdOB03MJNVVCYRm9dnjS/hqFEHD4UULi
	 Gc8LseYAq5apC981mM1DFlbHRlRbEXNCrdKtqTZtBc0OKB78Fo3/hbIUrRwUTs4oiDjf4
	 WO6z3qYiHiNcBnQezD+v1aCUe1c1ObEF3r6f8LRnF8Qcn1kPNorotNvka1kxKa8zTLGDT
	 PF1b+OHT1L0Vsvek5MiB9k2Zs41qlDk1TYbgkl4/lcxMoXmKrVn7NumKoUoQNBZuVQGtz
	 woL0BDDudcc6W2OBy7/PCbn39qpyqYinjjUWME7QoGtyJbMMXSDEmx1H2X5kEB3FxgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GvzK9MdN;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686E0606A320
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 03:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 686E0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GvzK9MdN
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so297196eec.1
        for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 19:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478920; x=1798083720; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47rfLw/n81q5Yzj9XTfboLvbdQziVhLNKP7A6jt1Bpc=;
        b=GvzK9MdNXfG13AeOAIllBL9q4IdKddrkmEXprj1Yp81O4+VMzqdNNKH+yfFC/f07Nk
         vXnT5PYJysBw/GMxggwl7zErUd7GzJxYO/jgw/QMUJi5xyAPazwYUOEhpZbircIxLOg8
         67ZRhCXiok1UvxbfYJU5GkACbpgkS/hKTHWSrzbDDe0PqWZ41Sjq8nCB8ywtdCqcXQvp
         EwPcL7767CpiLz3lcSkJSePa64OMqRWj6ClTqgw/YAAXwcqolclsUlrSbp/ZoQOApBTW
         Fsnq+AeLBB06ZfH5Z0jLkuY2s4QXFx7q15e/EUJDSIoyXPPWwv0GoBJDKF2v26CzZBoN
         DmNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478920; x=1798083720;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47rfLw/n81q5Yzj9XTfboLvbdQziVhLNKP7A6jt1Bpc=;
        b=SS5QBi86yMJ0/1KZCayX6QcjVX8JJfsRgSSRwdRuCQKfLJbOpr1qBi8HB/J2wywNB7
         HYIoQlBkVkUpcAa8ED09uySp8NWrEN/Kw1ZoN0DW3EZHOylYGuwvmYopWxQ+Gb30FDod
         ZPMGSZNEyqEpuWhlrbfhR7yEY9b2J0uJ1fmuzafkP48LLI0HNv73se23WQvosRxAMgUX
         FWpWyyRPNzOouZYfOEd6WcQd4spN0UNNiYjXtwtFEqGlnf+dSYXjSKrRUbHiJNP5+Nzx
         gsTVnb3KGjwU6BlOQq7L4awvyn5jHPBZ1Lwh1K+P/C9m+RRMl1WfLXsbxzy6rzL2OGQG
         qd3g==
X-Forwarded-Encrypted: i=1; AL+hErGceTy8BmRx2pEs+g+ZmUrkhKXpj1nnvbOpgpwYT85YSZhaWqmy4vcpCYpX66UN0m+I4khSMS1VT0E=@lists.linux.dev
X-Gm-Message-State: AB4q+uFhdpkeC8n3SWkRpSfNWkDLtuShi/PuH9VLo2Qhz6fukAYJe/c0
	cXLv9WisZhJM3P20Wd4e5nKNNTW4zizAYK+tvjYJWukM6Lux0UyRdKd6gYIQOxVfm3CERAIQpTe
	/knp8xxWYHmde4Vc86A==
X-Received: from dybic53.prod.google.com ([2002:a05:7300:c735:b0:387:27c3:7fd9])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6147:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-38a72215163mr646040eec.1.1797478920034;
 Wed, 16 Dec 2026 19:42:00 -0800 (PST)
Date: Wed, 16 Dec 2026 19:41:56 -0800
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <cover.1797477291.git.penghuang@google.com>
Subject: [PATCH v2 0/3] sched_ext: Fix proxy donor blocking on class switches
From: Peng Huang <penghuang@google.com>
To: Tejun Heo <tj@kernel.org>, Andrea Righi <arighi@nvidia.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, sched-ext@lists.linux.dev
Cc: David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, linux-kernel@vger.kernel.org, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit be8be8acb268 ("sched_ext: Block proxy donors before taking
control") blocks retained proxy donors before entering sched_ext so a
blocked task is not carried across scheduling classes without sched_ext
admission.

This series closes the remaining class-switch gaps into ext_sched_class
and fixes two latent issues exposed when blocking proxy donors across
all class-switch paths:

1. Avoid calling proxy_reset_donor() in sched_proxy_block_task() when
   p == rq->curr (for example during a mid-__schedule() rq lock drop),
   which otherwise hits WARN_ON_ONCE(rq->donor == rq->curr).
2. Defer blocking a retained SCHED_DEADLINE proxy donor into
   sched_change_begin() so switched_from_dl() still sees
   task_on_rq_queued(p) and runs task_non_contending(&p->dl, false)
   before __block_task() clears p->on_rq.
3. Replace scx_prepare_setscheduler() with scx_prepare_class_switch()
   in both __sched_setscheduler() and rt_mutex_setprio(), keyed on
   prev_class != next_class && next_class == &ext_sched_class (and
   guarded against SCHED_FLAG_KEEP_PARAMS in __sched_setscheduler()).

Changes in v2:
- Add patch 1 to guard proxy_reset_donor() against task_current(rq, p)
  in sched_proxy_block_task().
- Add patch 2 to defer DL proxy donor blocking into sched_change_begin()
  so root-domain bandwidth is properly released via switched_from_dl().
- Replace scx_prepare_setscheduler() with scx_prepare_class_switch() in
  __sched_setscheduler() as well, fixing the scx_switched_all() gap
  (RT/DL to SCHED_NORMAL/BATCH/IDLE), PI-boosted SCHED_EXT false
  positive, and unguarded SCHED_FLAG_KEEP_PARAMS class-switch path.
- Rebase onto sched_ext/for-7.4-fixes (c65f28c86c4b).

v1: https://lore.kernel.org/r/20261122042605.2996910-1-penghuang@google.com

Tool disclosure (Documentation/process/generated-content.rst): an
LLM-based coding assistant (Gemini) helped review the series, identify
the prerequisite edge cases, and draft parts of the patches and
changelogs. I reviewed, verified, and tested all changes and take full
responsibility for the series.

Peng Huang (3):
  sched/proxy: Don't reset donor when blocking current task
  sched/proxy: Defer DL donor blocking into sched_change_begin()
  sched_ext: Block proxy donor on all class switches to SCX

 kernel/sched/core.c     | 80 ++++++++++++++++++++++++++++++++++++-----
 kernel/sched/deadline.c | 11 ++++--
 kernel/sched/ext/ext.c  | 14 --------
 kernel/sched/ext/ext.h  | 24 +++++++++++--
 kernel/sched/sched.h    |  7 ++++
 kernel/sched/syscalls.c |  7 ++--
 6 files changed, 112 insertions(+), 31 deletions(-)


base-commit: c65f28c86c4b80643df67e5835c2f6fc3e9dbefa
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

