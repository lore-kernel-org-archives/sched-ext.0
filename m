Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055973;
	b=JQSSZBExWu3uQacxsKi2xnSRY607n0+cfTOtc7zaKO3BLKi9Nmfu0rRMAFpKaqXbRoNu
	 3D2toLIXxo4iCSCuGrifgishHDWLvcXdk8oK5NQuxxyhPHyLp/f8f2vvFFzZCYUEht/X+
	 tDkX/qn4xHbqlxEP/8vDwwk2nbThM0IRgzqTxeHZ3dLFSI4MhKkJCqI3dORKwl5dy/6nh
	 GUNdHxz2HRmSDxkrHP5sWnrGUgYjsRayo8VHpfUaH0x1EXdYFnl3Z7Un9pWzwruA+BRMs
	 lLhtAOBko6fBMBgt3Y/BCCUIoHRjTrEVAJsj5s8lzzQzLpX2XyVrthj4Mz+pdSrnIyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dKUwnWnpzGb+NNyQ7Cu/0QULtfofcdyrmzqBQRvxd40=;
	b=Qblu6xqz1qN6q1HCCNt2/e13rr9YswBIGwzH5q6h4Jl+ldr0SUupSO0gDoCyGTCyUd6A
	 adTjT4WMDmVyf1PDgnLHJhZTog2/cQEPj4sj8wTHZPHVfPEd+T+ISI8pPZpiwkbB4HIc6
	 m0TmcTMCm3AhjUoAV9HwQrOC92OeNgY8PRz6wK3Vy31rjIOTH3YzuPSHLLc0ZzLTwJ5We
	 CIat7idg1FTiys+K1IvGVV4UCsawJXCs9ymF8DuaXHnEHVXqELtgoKEb4cyK4Cw5IU0qP
	 2Am1fr3QlaQXRv+YqOcEZSvA1yIg+7qKdsJl+hb6E8nDiaTeFIh8sr4oyijhViMM27Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VxoNJ1tt;
	arc=none smtp.remote-ip=209.85.208.72
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27808606A320
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 16:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27808606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VxoNJ1tt
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6ba4be5f951so7674569a12.3
        for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 08:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796055971; x=1796660771; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dKUwnWnpzGb+NNyQ7Cu/0QULtfofcdyrmzqBQRvxd40=;
        b=VxoNJ1ttE8faeCTYbEEz5NAwIaCvcCqiAYS2aKVKyTU/MXyfgQDuaGtuW1qkSyloQl
         LzLu1obLXudFAJBd2wWDknu4VNcpvFCYXRtClW5+DvWNgIIxs2Yw5FEB3aM/6c4sIK34
         uDaxmKEs6AHDWG8FNH7LgSdo7pOGxaEKJoaBgqiWK2g7fye+5dTU4vdAase7LmmD4Z6s
         NdbyVC74wIC4XC/1n21mQy8PNV0F6ykcaB1Som7L4Lifg9AHzHW62DpAdCQSyfIefrFC
         kWN79aFhgJBZQaY5iIvgpX3v47zPqF8gdY/cRSWSlF6AVpMej4PadAlO82pIMxE31MxA
         lEWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055971; x=1796660771;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dKUwnWnpzGb+NNyQ7Cu/0QULtfofcdyrmzqBQRvxd40=;
        b=j7ro6bctIYozueILECZw2LEiT5okk6+p8MWv21Z+fcfUKHHolrNqXbgN4Te62HUyKV
         G6VtlrqF9oGtBsymcw1N21e10Hg/5sNa6LY4YVLXqJBbMd9UJgBed/gZeRS7i8M1NvoR
         ffwgdBt+QFzd4n9AL5ULbyYlSCsIyyR7tSuPRKKTxKbuqAtMWfHrjTRZzVJVED+cG4gi
         1TVgE/nf3wTlXOdjX/HO9VTM0vvPsT5TD1AF2I8l1/eLPjb/HgEtSqm8ZbTQWs81qlyC
         A0xzThtYwG78/Jdk/J0j5pUp90HerkpIoCqhb9X5qNPpLkbBp79xN9qjWMrpU07T0cPV
         PPqw==
X-Forwarded-Encrypted: i=1; AL+hErHMcvQIWYGLnIaz+fb+upE2VAVYWRBi5LUV8FZr3c5RWG/dR6omuETLBfSN5GoDspKpqxxZHmI2JNE=@lists.linux.dev
X-Gm-Message-State: APuU4Z/E6xCXvKBBD5H1gZbl0m3/zvWFHOq51hVu15iQu9aeHbEbV0+6
	03QEoa1AflcCnKFBxUTH246buyL3Y59mlbvdBrpG5FLF02llyiiTa8Q/jQidL1Tttpi25NCGurt
	kNeCG6csW9464jg==
X-Received: from edb21.prod.google.com ([2002:a05:6402:2395:b0:6bb:6fc1:476f])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:280e:b0:6b7:d55:87d3 with SMTP id 4fb4d7f45d1cf-6ba37ea7696mr21361437a12.36.1796055970981;
 Mon, 30 Nov 2026 08:26:10 -0800 (PST)
Date: Mon, 30 Nov 2026 16:26:10 +0000
In-Reply-To: <2c4bde68cd5b1ad1bbb7a3cc7d3e3139@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261125114932.3198836-1-jpiecuch@google.com> <20261125114932.3198836-2-jpiecuch@google.com>
 <df1075443b0ae279117917df4bf50425@kernel.org> <20261130111711.2673199-1-jpiecuch@google.com>
 <2c4bde68cd5b1ad1bbb7a3cc7d3e3139@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130162540.3997064-1-jpiecuch@google.com>
Subject: Re: [RFC PATCH 1/2] sched_ext: Reenqueue IMMED tasks when a higher
 class wins the pick
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tejun,

On Mon, 30 Nov 2026 15:11, Tejun Heo wrote:
> This is just from reading the code and I could be wrong, but AFAICS there
> are three cases where wakeup_preempt_scx() finds an IMMED task on the
> local DSQ which doesn't already have a reenqueue scheduled:
>
> 1. The CPU is idle and hasn't picked the task which was just inserted.
>
> 2. The CPU is in dispatch.
>
> 3. The task was inserted with SCX_ENQ_PREEMPT or SCX_ENQ_PREEMPT_LAZY and
>    curr hasn't scheduled out yet.
>
> In the first two, the CPU looks to be already on its way to the pick, so
> I don't think there's much difference. In the last one, triggering from
> wakeup_preempt_scx() may be a bit sooner, but that doesn't seem that
> significant to me, especially given that the task was already waiting for
> curr to schedule out, which is the latency the preempt path already
> accepts. Am I missing something?

I think you're right. Put as an invariant: an IMMED task on a local DSQ
either has a reenqueue scheduled, or its CPU is in the pick or has a
resched pending. rq_is_open() only keeps a lone IMMED task in your three
cases, and rq_owned_post_enq() provides the resched for them: through
wakeup_preempt() when next_class is below ext, and through the slice
reset and resched_curr() for PREEMPT. So when a higher class task wakes
up, the CPU is going through __schedule() anyway, and scx_settle_pick()
catches the IMMED tasks there if the pick lands above ext. If the pick
lands on ext (the ext dl_server still has budget, or the woken task got
pushed away), the IMMED task can run right after the pick.

There are two exceptions I know of:

- A forced idle pick consumes the resched and leaves the IMMED task
  queued with next_class at idle. That's intended (AFAIK), and a higher
  class wakeup goes through wakeup_preempt_idle() there anyway, so we
  don't lose anything by removing the reenqueue from
  wakeup_preempt_scx().

- Under core scheduling, the core-wide pick can dispatch on a sibling
  that has an RT task current. It gets to do_pick_task_scx() on the
  sibling through the ext dl_server, which lowers the sibling's
  next_class to ext and runs dispatch with SCX_RQ_IN_DISPATCH set, so
  rq_owned_post_enq() skips the resched. If the core pick then hands the
  sibling its current task, nothing reschedules it, and the IMMED task
  stays behind the RT task with next_class stuck at ext. That's the case
  Sashiko reported, and I'll fix it in v2.

  Dropping the reenqueue from wakeup_preempt_scx() doesn't make this case
  worse. That reenqueue only runs when a task of a class above ext wakes
  up on the sibling: because of the stale next_class, wakeup_preempt()
  calls wakeup_preempt_scx(), and then resched_curr(). The sibling then
  goes through __schedule(), which resets next_class from its pick, and
  scx_settle_pick() reenqueues the IMMED task if that pick lands above
  ext. All that's lost is the time until the sibling reschedules.

So I'll drop the reenqueue from wakeup_preempt_scx() in v2, so that
scx_settle_pick() is the only place.

Thanks,
Kuba
