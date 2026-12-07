Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645687;
	b=LIeq46wIbcSwiQ0eKYCoR2A7V3lIm7/TolwmpMMCy5DbJqhEgaydjGeY5YdI2lq7A7Em
	 5AelPtVQ9IcCSkCHAoNlRgMj6LKCuF6ONjpVWO0FdPvQwW/g8aYSSeN91C860/MW1A9fi
	 LvQj40IpJ935272/Js0TWTfbw3nGiLBL2EFtElNECw6nWbdV34nIjbnKfCgG+2n0fX23V
	 JjVxrSiuDqRSFiMgTY/XNXB0EytiHhb6MtpJ/Muo1LzrLlVSCB8GJLvhApPHnepSIfFSq
	 FfNcvxEwW6JjcX3e/HIEt5d+dGCmkV9zKpjoKJMPNj/AH/wuwByV/OOqYn1RnA2Spdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645687;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=J8Z6BtcCIvUziVZFhMk2QNa6etOuOaylkwOHLAW16bg=;
	b=awyKl2vbHkbK1fNLfWZF0DwU7z/obxSXRo2q43/BgNMdvKKL4Tb53vcssGAcRzQIBiKA
	 CLdwye/N43AI88pKgnyoQp3URxon3MdYVX1ApndOUlOG67wOG4LFF07f+7uozbaw1yRoW
	 25IU8fjT5Dn03MaCK0J2qL+d2/KE4X9T4MvszDoqaKxPYn5maQWzvddwbqNSm87vH4P6w
	 ksmhxof9OXY2jH9xWQItQsq8vKvHl5ayqqFG46NNoNqNfOe+KHwp4R2Dd6ta4ecNjnTKT
	 nYDgx2BLqUPjiIXTgpaizqSzekB9SU4EYXwnhJTbn7qV3gtiDb4h4rVw1iuAXujU48A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b="ej4S75g/";
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0294606A321;
	Mon,  7 Dec 2026 12:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0294606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=ej4S75g/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=J8Z6BtcCIvUziVZFhMk2QNa6etOuOaylkwOHLAW16bg=; b=ej4S75g/GWY3wmcPVo918XdfVy
	my0F+Y9MiLeddAw8hhyox5zPGLVhPZaPxJ+t6MPfRyQMzfSrqpN1YhhlaFJ2ueEPttOSKkdLz4Gl0
	9nfLiXaTncZ5waAIlbLj2/2L8DAIdzhN+Qsx3DRLJ/mIwxxg7vw1q0LHb+uD0i/uWfq0ukz2LDy1x
	bHI2Pv1pfTIn1zRJSMIkFkqWOSwTAFE0WIfHPY8O05vnUI6eDJUQ/KLfvv65eyLZc4QjaPgONcPBQ
	LJVzyosiRX+w4xyMCU3ksEQpczCgmnKLJLavTfCkOaSuRlyjR6cSKVRMdfAj69WCdtVm47mm69Ryw
	wLRWq+Zw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXbv-0000000AjfL-1qC5;
	Mon, 07 Dec 2026 12:14:29 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id D80A6300178; Mon, 07 Dec 2026 13:14:26 +0100 (CET)
Date: Mon, 7 Dec 2026 13:14:26 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>, Tejun Heo <tj@kernel.org>,
	Vladimir Vdovin <deliran@verdict.gg>,
	Gregory Price <gourry@gourry.net>, David Dai <david.dai@linux.dev>,
	Balbir Singh <balbirs@nvidia.com>, Lee Trager <ltrager@nvidia.com>,
	linux-mm@kvack.org, sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] sched/numa: Don't act on stale NUMA placement state
Message-ID: <20261207121426.GP2668564@noisy.programming.kicks-ass.net>
References: <20261124070011.2498455-1-arighi@nvidia.com>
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
In-Reply-To: <20261124070011.2498455-1-arighi@nvidia.com>

On Tue, Nov 24, 2026 at 07:59:06AM +0100, Andrea Righi wrote:
> While working on NUMA balancing support for sched_ext [1][2], the review
> pointed out that some of the NUMA balancing state a BPF scheduler would
> read, p->numa_preferred_nid in particular, can be stale: NUMA balancing
> stops updating it when it is disabled at runtime, but never resets it,
> and parts of the fair class keep acting on it. The agreement was to
> clean this up first, and then build the sched_ext support on top [3][4].
> 
> This series is that cleanup. It has no dependency on sched_ext and fixes
> the fair class on its own; the sched_ext series will follow on top of
> it.
> 
> NUMA balancing maintains the task placement state (the NUMA fault
> statistics, the preferred node and what is derived from them) from the
> hinting faults. With numa_balancing=1 and 3 (NUMA_BALANCING_NORMAL set)
> all the scanned memory feeds it, while with numa_balancing=2 (memory
> tiering only) top-tier memory is not scanned and only the folios
> promoted from the slower tiers do.
> 
> Switching numa_balancing at runtime doesn't reset any of it, and:
> 
>  - with NUMA balancing disabled the state is not updated anymore, but
>    find_idlest_group() and the fbq classification in the load balancer
>    keep using the preferred nodes, as they don't check whether NUMA
>    balancing is enabled;
> 
>  - PTEs armed for hinting faults before switching from 1 or 3 to 0 or 2
>    can fault much later, and still update the placement state, migrate
>    the task and migrate the folio between top-tier nodes based on that
>    state, as if NUMA_BALANCING_NORMAL was still set.
> 
> Patch 1 gates find_idlest_group() and the fbq classification on the
> sched_numa_balancing static key, like the other users of the placement
> state, and makes task_numa_fault() drop the leftover top-tier faults
> when NUMA_BALANCING_NORMAL is cleared, keeping the faults of the
> promoted folios.
> 
> Patch 2 does the same for the memory side: should_numa_migrate_memory()
> keeps promoting folios from the slower tiers, which only depends on the
> memory tiering mode, but no longer migrates the other folios without
> NUMA_BALANCING_NORMAL. It also stops a task_numa_work() queued before
> NUMA balancing was disabled from arming new hinting faults.
> 
> Patch 3 fixes the choice of the swap partner when NUMA balancing
> migrates a fair task: the task running on the destination CPU can be RT,
> deadline or sched_ext, which fair should not move around and whose load
> average isn't updated. Only pick a fair task as the partner. Vladimir
> hit this with sched_ext in partial mode [5], and Peter suggested
> checking for the fair class rather than special-casing sched_ext [6].
> 

Thanks!
