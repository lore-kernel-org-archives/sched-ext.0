Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832377;
	b=o3yguvmaMUifcgGiHjtX8XBsB3aUDPGfFqZPc2tDJ7VlXh+TuQyFWignZfD6RrglxpSv
	 dfVfuhEDXYrmiN9SaOcYBouqqwXKN6djd0VsX6U8w00V2NpTmnlkal76fnTaRlIcDUErc
	 1nCBHJ/dqRoH+fSRr04r36fKVaIGj/o2ROQtLiNHcAFdKIT4op84eTHBkF+8Obd2+lkSg
	 ijML+FJZvByAzhisYLbuvNgCD3i0gYIusK+nXZ4GpZ9zXQMaz4sZibJ0ESL9Kvo8/g6q2
	 Ena2ota+f6UVnQUbO5FXpMXd1hptNnRgX0pc5QdYn7UQLFj8ziywW41vQ46FJFqYsRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832377;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FqLPBpvhshyPIG9qf6oJn7PGYF9/Orgy7HRZExpOUAo=;
	b=CgA5fqSl5rkPRNTF2NBo5GnfFzA6SaEzDCEI8gpI8EWFH7QVfpABRTk7bLtNAtZ/1QjQ
	 4vBgEPsJewg0Y28iixNuduTCWIiqS3UfJirXYO7/wLAUdKqryOUCsoBRQ2eFWVws2wtqM
	 H50AyNT3NItNoKlecISj0PzmIuWNyF+oMTdfyt0dk4TxtuvsxxC2aVJbvyAIutYgmOycl
	 nHg/OctcUO/uT3IAtxbppCjZT3RXA2+hZg/t4SeweyqqP/ubZwJ6WVaN05jif6FH8cQDL
	 O3Nl86uUwUjS0YkvDXDiGk6dW8/i1etXhP3dQrFW4zoTU97ZTWJSeXB2RX7LyhQQuVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYUtP9Sy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AC8606A696
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 16:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYUtP9Sy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6641F0092B;
	Wed,  9 Dec 2026 16:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832377;
	bh=FqLPBpvhshyPIG9qf6oJn7PGYF9/Orgy7HRZExpOUAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UYUtP9Sy+4/ZuWFK8QAAO5E3hqmonXX7LbEa7Kf1NFuyBEJQ26JZKsZmvFDAi4dWj
	 JQIAOvOI5X2x63Upd4HpeG0hSazxvkqhCqc2X0kE65tcQRMKCNPLeW9YegUhcDmmvN
	 yq1fSWcfmc4dUyr5e1u0h3HVl+Yb/z7rX+wgKNZnZZEokz+fLSyf+YzVgYsPHMlPAf
	 YrMrZJZRiXf/2Spcwxr3QSAAWmn83VC0lKDWL1zRLLqupyXC+YCwvnjasKVGOZ29kM
	 gaOKtfqlLybmhXW60OaaRo+KkO4Vu3TdamFyZt+jHwEZbZDscXtrHVOzp0ExyP0uuL
	 tSBgmfFRQfPfw==
Message-ID: <sashiko-outbox-259137@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/7] selftests/sched_ext: Test p->scx.bpf_priv across
 class changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261209154450.1281432-7-changwoo@igalia.com>
References: <20261209154450.1281432-1-changwoo@igalia.com>
 <20261209154450.1281432-7-changwoo@igalia.com>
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
Date: Wed, 09 Dec 2026 16:06:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched_ext: scx_bpf_task_set_priv() clobbers bpf_priv_oob
  across schedulers
--

commit 3ea9848158b497b8cf453e0a1ddf9ab4b1d2c87d
Author: Changwoo Min <changwoo@igalia.com>

selftests/sched_ext: Test p->scx.bpf_priv across class changes

This commit adds the task_bpf_priv sched_ext selftest to verify
p->scx.bpf_priv across scheduling class transitions, fork, and scheduler
unload under a partial-switch scheduler.

> diff --git a/tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c b/tool=
s/testing/selftests/sched_ext/task_bpf_priv.bpf.c
> new file mode 100644
> index 0000000000000..e03b0a2b3b7b7
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c

[ ... ]

> +s32 BPF_STRUCT_OPS(task_bpf_priv_init_task, struct task_struct *p,
> +		   struct scx_init_task_args *args)
> +{
> +	struct task_struct *cur =3D bpf_get_current_task_btf();
> +
> +	/* The target's fork, with @p the child */
> +	if (cur !=3D p && cur->tgid =3D=3D target_tgid)
> +		child_tgid =3D p->tgid;
> +
> +	if (!is_target(p))
> +		return 0;
> +
> +	__sync_fetch_and_add(&nr_init, 1);
> +	if (p->scx.bpf_priv)
> +		__sync_fetch_and_add(&nr_init_nonzero, 1);
> +	if (!scx_bpf_task_set_priv(p, INIT_MAGIC))
> +		__sync_fetch_and_add(&nr_init_set_fail, 1);
> +	return 0;
> +}

[Severity: Medium]
Can scx_bpf_task_set_priv(), added in commit "sched_ext: Add p->scx.bpf_priv
for O(1) task context lookup", clobber p->scx.bpf_priv_oob across schedulers
when ops.init_task() sleeps or is preempted?

__scx_init_task() sets current->scx.kf_init_task =3D p across the sleepable
ops.init_task() call without recording sch, and scx_bpf_task_set_priv() only
checks kf_init_task and in_task():

kernel/sched/ext/ext.c:scx_bpf_task_set_priv() {
    ...
	if (current->scx.kf_init_task =3D=3D p && in_task()) {
		p->scx.bpf_priv_oob =3D priv;
		return true;
	}
    ...
}

During self-migration in scx_cgroup_task_migrating(), sch_dst runs
ops.init_task(p) while p (current) is still scheduled by sch_src.  If
current sleeps or is preempted there, __schedule() invokes sch_src's
callbacks while in_task() is still true:

scx_cgroup_task_migrating(p =3D=3D current)
  __scx_init_task(sch_dst, p, ...)
    current->scx.kf_init_task =3D p
    sch_dst->ops.init_task(p)
      <sleep / preemption>
      __schedule()
        sch_src->ops.stopping(p)
          scx_bpf_task_set_priv(p, src_priv)
            current->scx.kf_init_task =3D=3D p && in_task()
            p->scx.bpf_priv_oob =3D src_priv  <-- clobbers sch_dst
            return true                     <-- sch_src update dropped

The source scheduler's update to p->scx.bpf_priv is silently dropped while
returning true, and p->scx.bpf_priv_oob is overwritten with sch_src's value.
When scx_set_task_sched() later switches p to sch_dst, sch_dst receives
sch_src's value in p->scx.bpf_priv.

Recording sch alongside kf_init_task and checking that sch matches (and that
the caller is not in a nested scheduling callback) in
scx_bpf_task_set_priv() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209154450.1281=
432-1-changwoo@igalia.com?part=3D6
