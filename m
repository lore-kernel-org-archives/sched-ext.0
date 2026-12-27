Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798334036;
	b=ZtxvGXLeFFgFrT1LMk/cKxET4eYs1DLPUOdr+BXRTkGgE7JnRj+04L/Pno7ooJ3vSL4Y
	 KtYmUoidF0Tsj/7dhBwBlrdjuBH8SQDYgz1MKJmFlaBj/ex6g9iIziIG/sqXsdp7bDqmd
	 ZF9uV3Ws20tHANSB99Lmtidc9q/OwFW0ZtB6KPRdET/l/y2Nb5oALc44+7VZ1m9GlUSq1
	 VOkg5CZFJ/JvMA7W/mTPVHdAE+kEwWbgM2O7sdLDBgL69zxEUYMuEKQQf78TbQ5FwuZNx
	 OHes7Fz2bXYKJh9vXTCF9bJZdRf+Ko2E5kPtbjh2Mi75HbwuS2WlqdMEJZ2ElkVT/lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798334036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ekbM6u9CiuvPPdQmf2cePt0u1aDctpTaL6oYhy8apSg=;
	b=b8UgWqtYu9ZrKmDiaU2MB0IS7W7UZhwWTPHu7kQpISBLcgoOBTj6uxPypQtMMXQUVjvo
	 snU/Ynjgdx6VZfRwFhYgK6H+VGUNm5SONKEq16Ml0sGvkZ7ThYhzsmQRRBOwmMFY+dMU8
	 M4sevZ4p0PPnhQLWXThrnaYohqc2sJWAernQBBZXqLDgW22Pgn52EKHZtwrtnmzSC7FOh
	 LTxqfPu8g2QRdT4VuZVxEE+rmzhyMvd8KSqzkfZl6TSQuxKp+6D7HVSE8Sy+lZVXbw3eJ
	 ztA2pkrBaNAjUATO0LNZtzj77r7hR6kn6fXyKn6ZY5Y89Y0vvjr6jxqAFs0Dx+fAvqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcQU8DA2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E146606A31A;
	Sun, 27 Dec 2026 01:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcQU8DA2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCC841F000D9;
	Sun, 27 Dec 2026 01:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798334036;
	bh=ekbM6u9CiuvPPdQmf2cePt0u1aDctpTaL6oYhy8apSg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KcQU8DA2ov4sqdST45dGELFPBoF2bLn7JhPL89vmnvVAKWiaTo+lttmwWbD9nv4Df
	 K6stJK/xDszI6xZgEGTElQgh3FdLjAebSIRYC4v6XvesQ7bucq0t8CWzJ1+5inD4HN
	 d5abEO9kflrxiqBCuNO4lHZe0S4nHnDSvaeaUrOHfrsRymCKCWqVjrpQSgpyd26DAW
	 lKVPZzVYjw9IWi7oGp/BYvskZx+K7yHQVzu8fiSRUcl1f0/rScLcS+cW0K8h14t6xy
	 YOpmLBN+7GIvhNOdnC8hgGV/T0KbfJpcntzyie8cLMYNHh0Wc4GdYwW4HkHsQscSM7
	 z9zNOg6y6ZTxw==
Message-ID: <sashiko-outbox-289307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] tools/sched_ext: scx_flatcg: Document the sync
 wakeup stall
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahdi Alizadeh" <alizademhdi@gmail.com>
Cc: sched-ext@lists.linux.dev, bpf@vger.kernel.org
In-Reply-To: <20261227010357.231-2-alizademhdi@gmail.com>
References: <20261227010357.231-1-alizademhdi@gmail.com>
 <20261227010357.231-2-alizademhdi@gmail.com>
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
Date: Sun, 27 Dec 2026 01:13:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched_ext: fcg_select_cpu() comment contradicts cgroup DSQ
  invariant
--

commit 41148db9608598017032a564e1299f6f5f4885da
Author: Mahdi Alizadeh <alizademhdi@gmail.com>

tools/sched_ext: scx_flatcg: Document the sync wakeup stall

This commit adds a comment in fcg_select_cpu() describing how
SCX_WAKE_SYNC wakeups can keep a CPU's local DSQ occupied and delay
tasks waiting in other DSQs.

> diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatc=
g.bpf.c
> index 1d168d492203c..9849306b0af55 100644
> --- a/tools/sched_ext/scx_flatcg.bpf.c
> +++ b/tools/sched_ext/scx_flatcg.bpf.c
> @@ -327,6 +327,13 @@ s32 BPF_STRUCT_OPS(fcg_select_cpu, struct task_struc=
t *p, s32 prev_cpu, u64 wake
>  	 * If select_cpu_dfl() is recommending local enqueue, the target CPU is
>  	 * idle. Follow it and charge the cgroup later in fcg_stopping() after
>  	 * the fact.
> +	 *
> +	 * On an SCX_WAKE_SYNC wakeup, the target can also be the waker's CPU
> +	 * while the waker is still running there. Two tasks waking each other
> +	 * can then keep that CPU's local DSQ occupied, so that the CPU doesn't
> +	 * call ops.dispatch(), and a task in FALLBACK_DSQ or a cgroup's DSQ
> +	 * that may only run on that CPU can wait for a long time. A real
> +	 * scheduler that does sync wakeups needs to keep track of such tasks.

[Severity: Low]
Can a task in a cgroup's DSQ really be restricted to that CPU?

fcg_enqueue() diverts every task with p->nr_cpus_allowed !=3D nr_cpus to
SCX_DSQ_LOCAL or FALLBACK_DSQ specifically so per-cgroup DSQs only hold
tasks that can run on any CPU.  During an SCX_WAKE_SYNC stall, a task that
may only run on the waker's CPU would be waiting in FALLBACK_DSQ, not in a
cgroup's DSQ.  The commit message has the same wording.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227010357.231-=
1-alizademhdi@gmail.com?part=3D1
