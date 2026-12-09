Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788353;
	b=V9hKdIepZpZyNnkf4bX84yaSoElQUY3wOikW0eaD6/w4VxMz4QdkUPK26sapFzcOAHT3
	 DrbodnDqeCDgDnXwotl+Qql+cyGcJfXdo+7p14qXzvj5QmwEYIqGzL9JDmA9iCS5USIjh
	 ua8XI/Jzsn0/DqArtxt0itz6xLmbtv4TgvI5JirwwXAPFluzjBl3iBLP+ZwtIGvQemS7Q
	 6kLJ50J6Cn2K9374GD8eFW1A9EZ3Rr9d1PqwzKLQxK7Az0OleVazEbD12A5N5VlGQfeVA
	 K0qgUYKyFDUf9I0KlOTES/oFHX59A9bZzal+7+Q8LuC1PUnXlw5ESve/9CTVYLt8APA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yZuhrhOT5ucDAk5DG7OOifyplB+DhUNSGZ+j+Sjnl5Q=;
	b=lqO3Azzzk25js8xYeC9oxcJFm3iVMazg0hq6mwj4KOtWDoNrakUUKjEJA662ihWtWJlb
	 EOM4VDFZ+XewlBW/tX1Eql8iBcx2lM9rrmcm2rpMFySAuuHjTogon9icz8GOFSnc/OV5n
	 TDf2jozIo1YFFEq+X8K4RjfAoXRxFrgYeH+I7rqKnDl+fw6cPtzkYPdykdCDEcIS2BvO7
	 lC51m49V1QlKnXY2QPsVwfV1dKYLVoWxny7KzVmDcEmox/klVGBjIn8yTIo0JxwLu2Y28
	 aWyWJaHNbhaqGnH0WLv2Q4n8ERO0a5oUsYFFXpR7155qlyaFY8zNmP6hvVIhkZ0C3xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m03aohqB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0896606A320
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 03:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m03aohqB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BEF51F0092B;
	Wed,  9 Dec 2026 03:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796788353;
	bh=yZuhrhOT5ucDAk5DG7OOifyplB+DhUNSGZ+j+Sjnl5Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m03aohqBjzK2QAGT/5ViqZKjupAasgwEgnbmtXZ6fOYEAB9bCHoKKi/Cd+iPCujEK
	 aQTQ/EnpYy8umywPM8JtnJCn3mDEdS2ihPMyI44CbgpSnffWhoh08NEncbJBBoOKRl
	 56oVAtf5LFgFbybq72oYkaEZARlqCRu+H0uVa1HOWZ1v/yKljLfIAhR6+dNlcUtsZ5
	 lMMMNcz2z/D7rsoONcv8h8HadVdaYvdBJRcqBxU4mojoaVs8kLt3+R7W9kEVcdmMFa
	 /mwoKNtsGbyqIPGfcyjtZOefsjj/YoTQt9zoSvzzvi4yhZQl7dMbzftQFvESYC+oFX
	 Ow+T94vNt/xCA==
Message-ID: <sashiko-outbox-258001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] sched_ext, sched/fair: Flush removed fair load on
 scx_switched_all
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Huang" <penghuang@google.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261209033523.680024-1-penghuang@google.com>
References: <20261209033523.680024-1-penghuang@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:52:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched_ext: one-shot flush in scx_root_enable_workfn() skips
  throttled cfs_rqs
--

commit ec02ecdc1077428736a7528b08bf168c31fbddaf
Author: Peng Huang <penghuang@google.com>

sched_ext, sched/fair: Flush removed fair load on scx_switched_all

This commit exports __sched_balance_update_blocked_averages() and calls it
once per CPU in scx_root_enable_workfn() after enabling __scx_switched_all
to flush pending cfs_rq->removed entries to rq->cfs.avg.

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index 2fed78e6928ed..b9e6ed8ea5854 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c
> @@ -9117,6 +9117,10 @@ static void scx_root_enable_workfn(struct kthread_=
work *work)
>  	 * back to the RT class. The matching ext_server attach already
>  	 * happened earlier; this only releases bandwidth and cannot fail.
>  	 *
> +	 * Also flush pending cfs_rq->removed entries on empty cfs_rqs
> +	 * and propagate them to rq->cfs.avg in one pass before
> +	 * periodic fair updates stop.
> +	 *
>  	 * In partial mode keep fair_server attached.
>  	 */
>  	if (scx_switched_all()) {
> @@ -9126,6 +9130,7 @@ static void scx_root_enable_workfn(struct kthread_w=
ork *work)
>  			guard(rq_lock_irqsave)(rq);
>  			update_rq_clock(rq);
>  			dl_server_detach_bw(&rq->fair_server);
> +			__sched_balance_update_blocked_averages(rq);
>  		}
>  	}

[Severity: Medium]
Can this one-shot call miss pending cfs_rq->removed entries on throttled
cfs_rqs under CONFIG_CFS_BANDWIDTH?

When a throttled cfs_rq has no queued tasks, tg_throttle_down() removes
it from rq->leaf_cfs_rq_list.  If its sleeping tasks exit or migrate
while it is delisted, __update_blocked_fair() skips it here because it
only walks rq->leaf_cfs_rq_list.

When the bandwidth timer later unthrottles the group, tg_unthrottle_up()
re-adds the cfs_rq to rq->leaf_cfs_rq_list without flushing
cfs_rq->removed, and sched_tick() no longer runs sched_balance_trigger()
under __scx_switched_all.

The stale rq->cfs.avg.util_sum then stays frozen, which still inflates
rq->lost_idle_time and stalls rq_clock_pelt() in
update_idle_rq_clock_pelt().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209033523.6800=
24-1-penghuang@google.com?part=3D1
