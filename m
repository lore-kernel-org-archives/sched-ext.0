Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365834;
	b=AK4ajQhN9dRZu1maazPRqwsQo7i4TDR6cQD8hCQWCWo0r5iDG6A1JymWgiIWeYq7+NAN
	 idfj8mavMKnD957sX9GNgFrkRkmlDbfPoIItkXXdMLW/9SmKCENcFNpbZwdsgFfL0+vA6
	 b53zD8Sw2aPiYnm6KpprPXrMe54lMWFaBZaRWCyoPW/9T6wneDWFByLv9O3TYxy+d2n7w
	 9giXAsReNJk/MYCe5N1Mstk+BJlGK3dIgji2O+oye7fkpRh8FaDlDQXEjwVqcjEg69PvV
	 zQMBCvMS8L6mWZH/+/DBMy0K0Fr0q62NOEypbqeov2i4Rj3AL/Ijgw86E1OTKF4cTCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365834;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dVpRdUWETO9xO/MKXKvRtuGd3uRy5ENN68ttCEcdmtA=;
	b=t2eQXf6/+Yh6P2E1gPx53vScyAd+Euf0x4r1TC3uCqc51FTIv3Gtxq7Nsp+UmfDnRcFu
	 ziWXUFovuVFvuNhKM7N+5GNF+A/QI/nGlUg0Ps4uBWgzHZjIuUmofcEkUbWy0z2KhKc1r
	 Q1f6qp8NPTPi4tCyZblf3mt7Gb/EEy9Eomf9aYgpOEsjpHDoMiXx5EdAgEYZdTtxJGZTg
	 q5rpHyf8TdVYGV7JgaAhU8jUBlnMmyZozA/YN+sViGctE1s9o6KyaR672kB8uv1u/QhIK
	 NIDdOi2Ch6hXJC2PofpQtk6/8/aGJME0YtiDasjhUGpMKxiNHwp254U2QwZYFaNdCZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GTS/99/C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A33606A31D;
	Tue, 15 Dec 2026 20:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTS/99/C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4938F1F00936;
	Tue, 15 Dec 2026 20:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365834;
	bh=dVpRdUWETO9xO/MKXKvRtuGd3uRy5ENN68ttCEcdmtA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GTS/99/CJ+xTAu17JQuw3/GSiRseJ6ibZbpqYJ+1ALLJ99sdPOCQvL4S4AHwqnX1r
	 ymWGfWmT6nXJnbr+Y4d4fr8pDsZklM2Vm4x77WgZgw0DRbwLEOQ50GnAnTTcAxdmwi
	 yb6Q1JEBukk69+SIAAHySkCm/kEk9w8W3pXJZj/C897q++5anNiDKKj1VSSBJnuRhg
	 utvFU1K8029Fzf2xdJTCNFwBR3I5r3nQOw4naRqC6KAksaKrugejk3SfjeJWX9s4dS
	 OWqez7vhpNL1HPDvEopW69Igr9XLuPizqcHqomO8sGsk281QQ+cAnUEA2JWZhnE82l
	 CiRkwXjkzDrRQ==
Date: Tue, 15 Dec 2026 10:17:13 -1000
Message-ID: <6d941456a1c8938d5cf88b5ed51f0944@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Kuba Piecuch <jpiecuch@google.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] sched_ext: Don't lose kicks arriving during dispatch_one()
In-Reply-To: <20261211190756.2674089-4-jpiecuch@google.com>
References: <20261211190756.2674089-1-jpiecuch@google.com> <20261211190756.2674089-4-jpiecuch@google.com>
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
Content-Transfer-Encoding: 7bit

Hello, Kuba.

On Fri, Dec 11, 2026 at 07:09:26PM +0000, Kuba Piecuch wrote:
> - If scx_dispatch_sched() returns SCX_DSP_NONE with
>   SCX_RQ_DISPATCH_KICKED set, return SCX_DSP_RETRY from __dispatch_one()
>   before keep-last or scx_rescue_keep() runs.
> - If __dispatch_one() returns neither SCX_DSP_LOCAL nor SCX_DSP_RETRY
>   with SCX_RQ_DISPATCH_KICKED set, override the verdict to SCX_DSP_RETRY
>   in dispatch_one().

Wouldn't it be simpler to fix this at the kick instead of restarting the
pick? The kick code assumes that a full scheduling cycle follows a kick,
but resched_curr() doesn't guarantee that when the target is in the middle
of a pick which has released the rq lock. kick_one_cpu() and
kick_one_cpu_if_idle() already hold the target's rq lock and can tell
whether it's in dispatch. Maybe they can use scx_resched_curr_deferred()
instead of resched_curr() when SCX_RQ_IN_DISPATCH is set? The irq_work
runs after the pick in progress is done, so the resched it triggers starts
a new cycle.

For SCX_KICK_PREEMPT[_LAZY], the kicker has already zeroed the slice, so
AFAICS the only thing left is the pick in progress refilling it. One way
could be skipping the refill in do_pick_task_scx() while the deferred
resched is pending, as the CPU is going to schedule again right away.

Thanks.

--
tejun
