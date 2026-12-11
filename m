Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998840;
	b=u9XLwEH39g8frH97NPygvUkLPT4pIESSQXfkJdG7FEk6rC4XjG8QBYZVIEVJK79lW5O+
	 21bKrxPlZRsj9uNFGgfWcdo0TfZ5DbmsYe/3vvcNqX3UDHSFItj72Ty0n77x5bGr4mLlZ
	 iMQjiyNbIyNwk5SF58mu9yY99LnxaClNRGjEKDNAvWvIr1yujJAnCt4pd0hhMk0eiWwns
	 +qXsfHgUu7Y9FHCQKy9U5DHd99h43DVRoD9wArvWF5GN5CkIuJmnNeK6oNAAnFSJvK6OC
	 GLUq8jkFS01kuhPvh6Q4OeJBO1O2V8ARtLzVIusI5xE6z2nWUwpJ4iODBX+fu3XlOyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7yJyyGVQXaP8FyRqLz3O9WEyyvUr3G92YPhcamDvdss=;
	b=qhS8CwnKiWTscKeq6gcw7fFjJfG5l3P0u4gEq+nLXtvqFISx4GTORrtLJ+blZm6Hrmys
	 6/kX5G+3CXQKudBVI5MhS5FNONPcGv/krVYXGaEAQEvf98JkFu1m8mN3HQW/K02AOu7TD
	 mMQginQDEMoV/8IoKXOfPjpQq+Le048nePblK7yRxg+dcVYFJPsoMMWOOuC+A7Prucip+
	 iMb35T6Ja14DdVedUBEaa7FSvesWR0hSkXKK2BKHljbr0bH/2utHB2hNuGEKAmV969iIr
	 q8etG8wsHgxhqTXlEs0WKshvatLBCtlVN1isulHysFxP/Azlj1HNu4p788oYeGOFXtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXc8mNrZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE48606A31A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXc8mNrZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183311F0092B;
	Fri, 11 Dec 2026 14:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998840;
	bh=7yJyyGVQXaP8FyRqLz3O9WEyyvUr3G92YPhcamDvdss=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gXc8mNrZIJ4kB8oHQZNZ6nMRIIN0peoOhlMen5GlyOrCrgbkSP1iOzmaFgMCC+9dV
	 3gU3vxGEzvkFXnbb3PrT7+WczC1946Qw+ImE9E7agqF7ZHP/A7DwQbPLpqltytnwcw
	 NPHoIbS+WWaoOglbc3tliBLNXGlcV+fCuIAW+gnj0SoC7TYs/7aTJZBhh0fngfO2Vi
	 iXhQZzQ5V9/qZ3lQc3OGJ+tLd0eN35Xfa2Q6s6w1u4nHCzQHr8AntCvVsa8YRrVZfN
	 sc5E4BepBxpJcjHosck4dJkPASEqhtvTGDSd6VMF3UUaqIlZoFzQya6W0XY3tljR0v
	 Loxnv12Z+7gIg==
Message-ID: <sashiko-outbox-263653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when
 migrated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-2-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-2-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 14:20:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/fair: missing Fixes trailer for enqueue_task_fair()
  regression
--

commit a92a3addc1dc4a1ffe8f90af22eee7951d604935
Author: Vincent Guittot <vincent.guittot@linaro.org>

> sched/fair: Always clear se->exec_start when migrated
>
> Make sure that se->exec_start is always cleared when task migrates even
> when migrating on a throttled cfs.
>
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>

[Severity: Low]
This fixes a regression introduced when the task-based throttle model added
an early return for throttled tasks in enqueue_task_fair(), bypassing the
se->exec_start reset in enqueue_entity().  Should this include:

  Fixes: e1fad12dcb66 ("sched/fair: Switch to task based throttle model")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D1
