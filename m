Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369653;
	b=lkt/yXH12eWycVeM6rpcPOA1LCGyZ2TytVrarJNUCT6DCKRCG3Ld+CAtnnTxobX9QA/Z
	 D36X/k4Y+cKd431GPpIas/izHXz9WuxZKJ7aBU+X3cTUdMcSEZ7PUrZe9rBkftv1QWV6X
	 89zTPTcgv5fEm8/h2uvB9aKGad0qhWHlDKe+3AHbynWMHJ+8bANFxs2mRA+bdeiuqrAiw
	 44yQy2v5ue2BlP0r8wQGKFjEXMaEh3NNmAqnD13M3MhzOLcJPokk2pYVUsQ7F1Gh5tKYE
	 wPoEWKTxA6wnJyxx5+VvFfEWyZQVLkTnlUaPYh3dFU0PEmqtDINkDqrp4D7xz93KNdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369653;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xJ1h1UaErlQs3UXT8oYQZgjy1stgcTOORdJ18KdVxi0=;
	b=4qb5VVaIWJny36CQkQ+K3tr9xp+ueqXE+9P/NOIwWAMQnLRhqObJnhp3TwLrCnz7L50x
	 HtoeKK/9ckHwAH/sjpJmfICs/v2zo0KkhYQgg1EKhDILIVn0leim5N+n5bwXNKSIO5xK7
	 5bBrBJ9E2gGGehiY8ADnab7mNxepdKdlJvuBYJIFh14tKZIkj268f/AGUqVHBjR3yT2qD
	 PmIdjbDhcHHUDzBPW76ubc/4A4mH/eXTQft/UWGU8QiACOQ5xXuaGTTkhD+atENJ+KN6o
	 wwKM2r6hdlfiiFvu12aRcHv7nnJqprL+vYbHE1+3K/kDMm9wO/gV044qfxnoLneC4Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hrs1d8bG;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE57606A31D;
	Tue, 15 Dec 2026 21:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hrs1d8bG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=xJ1h1UaErlQs3UXT8oYQZgjy1stgcTOORdJ18KdVxi0=; b=hrs1d8bGlyVqjA3d5OioXjS6Ok
	t9/iFqQBdDubooWYHS9VU/ot1NiyConrJIfwP6P3vr2QsSOWJra5uGLlvQc7wjRU6DS80BPca9BLq
	hF69tk/l6H44XB7F+3pXo+pqesE3ykf356/MbCEfv1/zDAfFjOjxYjeB+Jsk2DCVpFlFOf9X4Co7t
	rOBBETS1OvVmVJy903YxbWixd2TtCiAyMBpbsscV8YFFOFxU+UitsqhBEnYJi4oOuj0HBqpyA/VSJ
	SmBg5Eln+42ZGeR1e7xw1CK8l/rm7IMDmeHFr5uY8ImT1//EX24j/wvu74kqXP+GHXcnZZuazI2Mw
	gevqKEVA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZx4-00000005x0x-1aLS;
	Tue, 15 Dec 2026 21:20:50 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 7A35C300324; Tue, 15 Dec 2026 22:20:49 +0100 (CET)
Date: Tue, 15 Dec 2026 22:20:49 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Tejun Heo <tj@kernel.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] sched/core: Preserve WF_RQ_SELECTED across queued
 wakeups
Message-ID: <20261215212049.GC2982931@noisy.programming.kicks-ass.net>
References: <20261130130447.2225810-1-jpiecuch@google.com>
 <20261130130447.2225810-2-jpiecuch@google.com>
 <aw2qhkq7hgv6fsP6@slm.duckdns.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2qhkq7hgv6fsP6@slm.duckdns.org>

On Mon, Nov 30, 2026 at 06:55:34AM -1000, Tejun Heo wrote:
> On Mon, Nov 30, 2026 at 01:05:57PM +0000, Kuba Piecuch wrote:
> > ENQUEUE_RQ_SELECTED tells a sched_class that ->select_task_rq() was
> > called for a task wakeup. sched_ext exposes this flag to BPF schedulers
> > as SCX_ENQ_CPU_SELECTED.
> > 
> > When a BPF scheduler sets SCX_OPS_ALLOW_QUEUED_WAKEUP, a wakeup can be
> > delivered through the ttwu wakelist in two ways:
> > 
> >  1) from the p->on_cpu path, before ->select_task_rq() is called. In this
> >     case WF_RQ_SELECTED is not set and SCX_ENQ_CPU_SELECTED is correctly
> >     clear;
> > 
> >  2) from ttwu_queue(), after ->select_task_rq() has been called. In this
> >     case WF_RQ_SELECTED is set in wake_flags, but sched_ttwu_pending()
> >     only carries WF_MIGRATED across the wakelist, so the flag is dropped
> >     and ops.enqueue() is wrongly told that ops.select_cpu() was skipped.
> >     This also results in undercounting SCX_EV_SELECT_CPU_FALLBACK events.
> > 
> > Fix case 2 by preserving WF_RQ_SELECTED across the wakelist in the same
> > way WF_MIGRATED is, so that ttwu_do_activate() passes
> > ENQUEUE_RQ_SELECTED to activate_task(). Case 1 is unaffected.
> > 
> > Fixes: 3539c6411a7c ("sched_ext: Implement SCX_OPS_ALLOW_QUEUED_WAKEUP")
> > Cc: stable@vger.kernel.org # v6.15+
> > Acked-by: Tejun Heo <tj@kernel.org>
> > Reviewed-by: Andrea Righi <arighi@nvidia.com>
> > Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
> 
> Peter, would it be okay to route this through sched_ext?

Sorry; I had confused this with that earlier SCX_ENQ_CPU_SELECTED fix
and marked it done with.

Hmm, yeah, you take it through the ext tree I suppose.

Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
