Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766084;
	b=G4zal6xn/JrsckTK4HQY2Kc7laBpFx/6hNSwlwMUq8aXqg9P2+2WGzF7B7e6EAEydOPW
	 0ul5iSG3BHLPLFvIuFSE0TPXkoJle5mZZgq2Y85sggocgdFAPqOtuBikit4LB00tXq6us
	 1CtUIMlLasai7g5ZNmwGW8j87bsHwbyO8RlvHuapb58kJr/9JE3V7/+MoInIU09foeGWP
	 vtbxxN3onzzfy8F1myXpX5OP1P+aHUx+mwFxqMMD/78DogAkItLOc1NMlcEjvxEHbK/Vf
	 mhaqvTxLofL6fwoVaoenrPvTDmQCOldEfnWU3rSYPnB77Kb8PVVjZeyPlJ8SiRYeKPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cwBDpLT0agowKb6z1Eqnm3JtiGvnEQeTGkLxycEGKtU=;
	b=y72AP/zyaWbZm+NWDOCmCkq/+Gdx1KJDNTN4Ps3fxY+5+NKrwmWlidW2lp+O+sDUPQdH
	 Pg1OIgYiU69aY+TgNKC5/Cn8y2YWNy5Hx6YaH72zk2y+owdIZXHjgFFtioL+ybr/hd0tc
	 DdyyfXwABZpHwnHYqT+xjEib4vPL/uZmest2btoxfXpXrWYScm1pUoNlhJ9opREsg94lh
	 Aasi/xi3z1TDBB3sHpP1Iag0cd2bZ3p9vDYn58+uB5jnXD0QB7mWvLEz85No7ImoyiQj1
	 CeXdsowVUHxvuS6bLG0yE2sNLxGKE70QKB1f2cncOOSsETChl+EK8YGWm7ohn8qDH7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J/1yvqWq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF77D606A31D;
	Tue,  8 Dec 2026 21:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/1yvqWq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35DA71F0092B;
	Tue,  8 Dec 2026 21:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766084;
	bh=cwBDpLT0agowKb6z1Eqnm3JtiGvnEQeTGkLxycEGKtU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J/1yvqWqoOXPs24MstFyHZBnQcXqv2O5t3k2kwtEWoyszMLjmPzOp+xfay9C03TGq
	 Z2FlyVw9BDRnPctH9a0esFPvCVIzkb+a0a2lo+VXtKShkuJBjxhbkA2OymnSZ5nYEH
	 VWwlXOZNlymNwFky5tXK9Bl9ZqcpYggrdNqLXWtc5fMYn2KNLmuVThTZRXy3Kfl6cJ
	 7CdB70Sryrf61E7VdpcPNasKF6jYAt6gXhfpU7iZntW9Q2Whq2eQh1J6fPsVJfgtHR
	 sn0LivpTY9ksVpC2BEsRaFtD2BJHO2HZNfo6GYDvGGGMAZhLSZ7eq47ZPqnOVDKouS
	 S5JL+zphnQSnw==
Message-ID: <sashiko-outbox-257540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 3/7] tsacct: don't read the leader of a
 reaped thread
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, "Rik van Riel" <riel@surriel.com>, amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org, dianders@chromium.org, sched-ext@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261208195337.14861-4-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
 <20261208195337.14861-4-mason@kernel.org>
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
Date: Tue, 08 Dec 2026 21:41:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tsacct: unmarked RCU read of group_leader in bacct_add_tsk()
--

commit 7d8cdb7c70009185e79e5895fd1ae1fe7e2d8ee5
Author: Chris Mason <mason@kernel.org>

tsacct: don't read the leader of a reaped thread

This commit wraps reading tsk->group_leader->start_time in bacct_add_tsk()
with rcu_read_lock() and falls back to tsk->start_time when pid_alive(tsk)
is false.

> diff --git a/kernel/tsacct.c b/kernel/tsacct.c
> index 48320684c7c01..d8e941674fb13 100644
> --- a/kernel/tsacct.c
> +++ b/kernel/tsacct.c
> @@ -30,8 +30,10 @@ void bacct_add_tsk(struct user_namespace *user_ns,
> =20
>  	/* calculate task elapsed time in nsec */
>  	now_ns =3D ktime_get_ns();
> -	/* store whole group time first */
> -	delta =3D now_ns - tsk->group_leader->start_time;
> +	/* store whole group time first, or tsk's own if it's been released */
> +	rcu_read_lock();
> +	delta =3D now_ns - (pid_alive(tsk) ? tsk->group_leader : tsk)->start_ti=
me;
> +	rcu_read_unlock();

[Severity: Medium]
Can this unmarked load of tsk->group_leader race with de_thread()?

fill_stats_for_pid() calls bacct_add_tsk() without tasklist_lock.
Concurrently, when a non-leader thread calls execve(), de_thread() updates
tsk->group_leader and leader->group_leader with plain stores under
write_lock_irq(&tasklist_lock) while pid_alive() is still true for both:

CPU0                                CPU1
fill_stats_for_pid()                de_thread()
  ...                                 write_lock_irq(&tasklist_lock)
  bacct_add_tsk()                     ...
    rcu_read_lock()
    pid_alive(tsk) /* true */
    tsk->group_leader->start_time     tsk->group_leader =3D tsk <-- data ra=
ce

write_lock_irq(&tasklist_lock) does not exclude rcu_read_lock() readers, so
this is a data race on a dereferenced pointer.  Without marked accesses, the
compiler can tear or refetch the pointer before reading ->start_time, and
weakly ordered architectures lack address-dependency ordering.

Reading tsk->group_leader with READ_ONCE() paired with WRITE_ONCE() in
de_thread() (or annotating group_leader with __rcu like real_parent) would
close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208195337.1486=
1-1-mason@kernel.org?part=3D3
