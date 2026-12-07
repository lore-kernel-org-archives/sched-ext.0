Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649066;
	b=iECwqtxU2Ofa4aPFhOpQcy7hIZIIw+YoGK51/wLx1gCdQgGE59LD21xq1xRujjNangnU
	 NFEvd3PDlmZ4e7ZPZQ8+pkykjCjQ+YrY9Ehg2gICmn4bM6aapJmo01/rtgW/XIp9silGe
	 sHCM1+42SyX2Jlroc1UAXQ8qtLWlIXSrYivVr6yWHCY2SvX2wRzd5ulqexArpj51ziQmW
	 4ClMwQ3IOQTWiPZL3nngNd/wUh/ctznO8+yr52I2ulP+4Fiq8j5BetPdkTesCdpf8QQZg
	 8oT4JhHloM9quzPIhFHBhm07W1kC1P+ic3CV8GNDCfcqZDsBVSme3GaJKB+ch2/AUDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8pDUEBkghY+gekcIYQ8OCUf9aHTYHbJ3lh1ehpFh0WI=;
	b=rvWh8Aq9/nCPRTFTWMFaQT9xfYXDViX/akjbwS9Y0zWPkO/pB0J69TGvXnpDsu9YGIeb
	 /OcMMGndxlVTB9OyKp7Mf10Qdyj+8OMDJct25RFfmORHB/Ie39higpuoHuVnmtPM9Zhqi
	 Vfc40ZW4A5g2ajwuXnseGG2Gx0M+VmJ3Qu6GyPZ/J3Qswo0anR9dQTbCt+a/NlpSPeRX9
	 5aVO80pXFPaVa+3GZT/5GpeA3c5XUtJt8fVPoTWb4BgSv8uhVQTMFyqzlgrma1eJW5R9T
	 i4N74LPv/OObSTmtjeFSJUBp4jUCwAuYTHmz4eQDqp0YZ8JqHyPyemW98MKyIPwlaFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBMPcKLK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4876E606A324
	for <sched-ext@lists.linux.dev>; Mon,  7 Dec 2026 13:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBMPcKLK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED2501F00936;
	Mon,  7 Dec 2026 13:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649066;
	bh=8pDUEBkghY+gekcIYQ8OCUf9aHTYHbJ3lh1ehpFh0WI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RBMPcKLKdpGhNd4vK2tGnKYwFxhhNcNjJ5Eo6WBqUQC87d2xXlfJXfw6lK1KUpmwz
	 1cQZbv0GBuWO2RXZHSZvv3Q0lXWmkvrV6fPUHsbLIz5iXKUCRdkoYU4V3GQsafEq1f
	 J0/mydEbNNQ1tIGsfClyfd+zsbLhp5sByRJE7ZIwRg5/3sOLJJm1N1Uc5DfzUsN3ae
	 ZehJ9jsyLG1jXp6Kv8gezI7nF8/JSSeq4z+HxNTXRxUyZGPoNLlzDqkb2uuTtx4zGx
	 8qz3h+hdTtVneVAnM3woDY2yygcgHvLwvyN0SmboCGWB+YgZhkWFAWtdi4KnTlTfYa
	 0E1C98Zm1O9uw==
Message-ID: <sashiko-outbox-254102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH sched_ext/for-7.4-fixes] sched_ext: Fix watchdog not
 detecting all stalled sub-schedulers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Masoud Aghasi" <maghasi@disroot.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261207124356.3756630-1-maghasi@disroot.org>
References: <20261207124356.3756630-1-maghasi@disroot.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:11:05 +0000
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched_ext: missing aborting check in check_rq_for_timeouts()
- [Low] sched_ext: Fixes trailer cites wrong commit 2c91169377f4
--

commit 554973e1439c03390fdc0fe153849878cc608f4d
Author: Masoud Aghasi <maghasi@disroot.org>

> sched_ext: Fix watchdog not detecting all stalled sub-schedulers
>
> The stall watchdog stops scanning after finding the first timed-out
> runnable task. check_rq_for_timeouts() breaks out of the runnable-list
> traversal, and scx_watchdog_workfn() then breaks out of
> the online-CPU traversal.
>
> This prevents a single watchdog pass from detecting multiple stalled
> schedulers. In a sub-scheduler hierarchy, a stalled task belonging to
> one scheduler can therefore delay detection and exit of other
> independently stalled schedulers until subsequent watchdog passes.
>
> Continue scanning the remaining runnable tasks and online CPUs after
> requesting a scheduler exit. This allows independent stalled
> schedulers to be detected during the same watchdog pass.
>
> Fixes: 2c91169377f4 ("sched_ext: Blame the DSQ's owning scheduler for a r=
unnable stall")
> Signed-off-by: Masoud Aghasi <maghasi@disroot.org>

[Severity: Low]
Does the Fixes: tag point to the right commit?  2c91169377f4 ("sched_ext:
Blame the DSQ's owning scheduler for a runnable stall") only changed DSQ
blame selection, whereas sub-scheduler watchdog scanning was introduced in:

  Fixes: cde94c032b32 ("sched_ext: Make watchdog sub-sched aware")

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index 81018f6fa45c0..18bbb221b3da6 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c

[ ... ]

> @@ -4529,13 +4528,10 @@ static bool check_rq_for_timeouts(struct rq *rq)
>  				   "%s[%d] failed to run for %u.%03us",
>  				   p->comm, p->pid, dur_ms / 1000,
>  				   dur_ms % 1000);
> -			timed_out =3D true;
> -			break;
>  		}
>  	}
>  out_unlock:
>  	rq_unlock_irqrestore(rq, &rf);
> -	return timed_out;
>  }
> =20
>  static void scx_watchdog_workfn(struct work_struct *work)
> @@ -4546,9 +4542,7 @@ static void scx_watchdog_workfn(struct work_struct =
*work)
>  	WRITE_ONCE(scx_watchdog_timestamp, jiffies);
> =20
>  	for_each_online_cpu(cpu) {
> -		if (unlikely(check_rq_for_timeouts(cpu_rq(cpu))))
> -			break;
> -
> +		check_rq_for_timeouts(cpu_rq(cpu));
>  		cond_resched();
>  	}

[Severity: Medium]
Can continuing check_rq_for_timeouts() without checking sch->aborting cause
innocent descendant sub-schedulers to claim SCX_EXIT_ERROR_STALL instead of
SCX_EXIT_PARENT?

When a stalled ancestor hits __scx_exit(), scx_claim_exit() marks all
descendants aborting =3D true synchronously, but defers SCX_EXIT_PARENT to
propagate_exit_irq_work.  With IRQs disabled under rq_lock_irqsave(), that
irq_work cannot run until rq_unlock_irqrestore():

check_rq_for_timeouts()
  rq_lock_irqsave(rq, &rf)              /* IRQs disabled */
  __scx_exit(parent, SCX_EXIT_ERROR_STALL, ...)
    scx_claim_exit(parent, ...)
      descendant->aborting =3D true
      irq_work_queue(&parent->propagate_exit_irq_work)  /* deferred */
  /* loop continues on same rq->scx.runnable_list */
  __scx_exit(descendant, SCX_EXIT_ERROR_STALL, ...)     <-- steals exit_kind
  rq_unlock_irqrestore(rq, &rf)
  <hardirq>
    scx_propagate_exit_irq_workfn()     /* too late for SCX_EXIT_PARENT */
    scx_disable_irq_workfn(descendant)  /* full-machine scx_dump_state() */

Since SCX_EXIT_ERROR_STALL >=3D SCX_EXIT_ERROR, each misattributed descenda=
nt
captures a stack trace under rq_lock_irqsave() and runs a full-machine
scx_dump_state() in hardirq context once IRQs are re-enabled, risking
hardlockups.

Even on a single-scheduler or root stall, continuing both loops after
scx_root->aborting is set locks every remaining online CPU's rq and repeats
__scx_exit() on stalled tasks (which keep expired runnable_at across
scx_bypass()), delaying scx_root_disable() and cancel_delayed_work_sync().

Skipping tasks with READ_ONCE(sch->aborting) set in check_rq_for_timeouts()
and stopping both loops when READ_ONCE(root->aborting) is true would avoid
both issues while still catching independent stalled sibling sub-schedulers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207124356.3756=
630-1-maghasi@disroot.org?part=3D1
