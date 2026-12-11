Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001963;
	b=drgyN8imVbVZ0NIItvAIUnCrFNqPQZul2ATD3n8YLVTTb30ZRV+akOYTnyNSH0AjEh1u
	 RCjYpvPcyN91JvBLtJ1jq1I3vu6GC9pZiwxIfITbsNsDw+ja4SwSnHE4VKUQNrYTejamX
	 HbuII5q2/D4/HWLmY2fRjY6fj1AviVgHkendQP4DAFtQA2uwAjqOpLRgGw2I5SJuzjn13
	 jBiwSscK1wB+mH2nSV0Z4x7NsB6PXnGuhvGrVM6Hr2iQPZ/A5/r9rsHI3sq6bc3aC2neT
	 Co1TzSvTbYhYYRvMZkUXxlLE+sKd3vh15WSs8Dv8G9cajmE5Skr58dJhmDQssI+UrQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hfCaCji8TjEhK9/U/88OqoNQhj2gwvZDdHA8MDqIaTk=;
	b=eMWbtLRaiugTIXhW6RzyJgpoelUUfop3SULI4kYgVb9SBLnL8KW+s/8QCGz7fA5D3/Kg
	 YN9AzBvuUR3dWITRoEIKWWOUSzX/fll0oFJShP2AJkLo017+X3DgkoDsKrYVfak7uYTCd
	 4vGtN4c8az+HJJ1+hvK+xoLRWNSCo+Itoe4jDAtMw3nzl7weReDNLThilwenBYmge/5BJ
	 qwwdSMr0Y4oTrDUF/iVfFzYa/9ZzjZXiLLyU3Qa65eCHE49hIWV45vDTqzh1Qrw9e/1Hv
	 xsBAQea/JK8VA9qiEdf/C5TYBI6h57MMgsy91HXyZ0d9cT0Iiakzqplwf20qF6vIIPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fukrKARK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788A5606A31A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 15:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fukrKARK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF66F1F01562;
	Fri, 11 Dec 2026 15:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001963;
	bh=hfCaCji8TjEhK9/U/88OqoNQhj2gwvZDdHA8MDqIaTk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fukrKARKxkA2t2IeoMsQAeiOmhavZqBRKemGsMQ3g92d4MwmdK5fVxlY1yx/f8bgL
	 KCnyCEqGfP0MjBs7TWAGDdrt77hgHn1naphoxIEiReC0G7D7RMv4sgG0H7d3u4Yfce
	 6deB6xjlTlAjaCLikbdtHkBNNC1Y4qUgWEb+MS3T3hfXPhuQS7lVv9RSubiGmzh4fD
	 qu5tGW2QSC/uuZL9KKhxRmA373WylU8bQwBWg4AKQ1BZPKrW3Dnwzb3DKADCwg2UdG
	 Jxg5Ux1S0GarSGhR4MMYp0xAoZtXdQlFLi5+g5SSnLyWDqVcCflKsPGxTo7fhmOPkq
	 ZquWhrAHLAyrQ==
Message-ID: <sashiko-outbox-263792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 20/20 v4] sched/fair: Take slice into account in EAS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-21-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-21-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 15:12:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/fair: update_best_cpu() compares min_slice when both
  CPUs are idle
--

commit f38c012c28401c2b6efb1e87d0e37a9533d7178d
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/fair: Take slice into account in EAS

This commit updates update_best_cpu() to compare the waking task's slice
against each candidate runqueue's min_slice when breaking ties between
equal-cost CPUs in EAS.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index a2992dd75fef5..2f9cbc2005d9c 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -9931,13 +9931,22 @@ static bool update_best_cpu(struct energy_cpu_sta=
t *target,
>  			    int prev, struct sched_domain *sd,
>  			    struct task_struct *p)
>  {
> +	unsigned long task_slice =3D p->se.slice;
>  	bool target_idle =3D choose_idle_cpu(target->cpu, p);
>  	bool min_idle =3D choose_idle_cpu(min->cpu, p);
> +	bool target_first, min_first;
> =20
>  	/*  Select the one which is idle */
>  	if (target_idle !=3D min_idle)
>  		return target_idle;
> =20
> +	target_first =3D task_slice < get_rq_min_slice(cpu_rq(target->cpu));
> +	min_first =3D task_slice < get_rq_min_slice(cpu_rq(min->cpu));
> +
> +	/*  Select the one where you can run first */
> +	if (target_first !=3D min_first)
> +		return target_first;

[Severity: Medium]
Should the min_slice comparison be skipped when both target_idle and
min_idle are true?

choose_idle_cpu() returns true for both completely idle CPUs and CPUs
running only SCHED_IDLE tasks.  __update_rq_min_slice() resets
rq->min_slice to 0 on an empty runqueue, whereas a SCHED_IDLE runqueue
keeps its task's positive slice.

When a task with a shorter slice wakes up, task_slice < get_rq_min_slice()
is false on the completely idle CPU and true on the SCHED_IDLE CPU.  Since
this runs before the prev and nr_running checks, update_best_cpu() picks
the busy CPU over the idle one, causing unnecessary preemption.

A similar inversion happens if a longer-slice task is concurrently
enqueued on one of two idle CPUs between choose_idle_cpu() and
get_rq_min_slice().  Guarding this check with if (!target_idle), as in
__select_idle_cpu() and select_idle_capacity(), avoids both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D20
