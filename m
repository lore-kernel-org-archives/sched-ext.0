Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275582;
	b=zOiZG/vbAhK8R0vR01xwXG1FlonL/KXaJKBcy0MqMEQ372t7TtW2IFvmVZ9MqCnZ7UVO
	 tAvRYFvM1M/NTSHNLGX4gwVmqL/pENn4qHQXHGVA4RHkK5iOYDe5MdEZJX7EZQ7Xonls+
	 xSk9c/MpzClOFdcv9vUQGUzZ9AsdESe5z4GaIekI44i/ezEv6GL2JprKtQdl5E8IB/WOu
	 JE8Dp5ikVeOUcPhd5ss+iVqlbVcTA55ff1IiVlDlpIKzNC5BSJTy3D7usT+enGRNTfqfH
	 Osey8DCmWQ+pxHMg6TfR0MyBNsN17ZEND/0GZzAkEyFQxmw6f0EwphuM0SoC3ft/wUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kC1Om9nUUQ9g1YDrF5JGHlXq56qKNSQ2PW6vd07dODQ=;
	b=jmNBvOWsohJhNZ5DUATabclloHovDGRDoVfz1WfqT0Tau9zn3xRFfhejDNp/YAxvbvpu
	 wwmd2hD324R8x//pn/NI2RGT9AVzebimGmSJ9LYkQwhiWzSdnnq01Ew7x+W4ssw8xB+Ge
	 xal1mL1hCjvmNhWJjwGtrEJlnaFPIjqkqeXeT0DMjGjw+SoEmPnKjUpgeK5O7GLJV84vk
	 S9+NjTOK++oIgv5kBZ/vR9GKLSwqr7Y4VjPv7znWSGb1ckg/GaJODmapy1cyz3jJvgent
	 HI/+e6tQShiR3lJb/s5CeDqAUSH9Z8rstKpzgrRXILo7ECuUa+YByyKURg6Lx6YxmuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcDsRMNl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2E4606A32C
	for <sched-ext@lists.linux.dev>; Thu,  3 Dec 2026 05:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcDsRMNl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18DB01F00893;
	Thu,  3 Dec 2026 05:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796275582;
	bh=kC1Om9nUUQ9g1YDrF5JGHlXq56qKNSQ2PW6vd07dODQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lcDsRMNlAWStE4OL8XCQr5s82VvvRSOyGFoYij/k/kGP00SV3oo4Z5bR/wYWKaFkY
	 7F1rq/my5PwxIOF5ZGutJc0eYBUBmW9JI+gWjz8M6OdcfEKL0fsl6qDqELXcMur7RI
	 d0rUi6QKsrOLw+u14aNTo8n0NN/zwTHGh0hT8SvJUvZIoJobP6O2d7cah8R+2qvR7/
	 bto7DoIF0ZqkN8cv3q/7ueS4oRxjhtDK4NsxQzoK/BGlPNLIUpa1H04JJfYu8Fubzo
	 vpBtZQz2TAEhJI0q3Y/x1vsjGjTzLW9g+OE8CJR6OWwYrT0xFyWR0nBl9lbjktI5sm
	 Ur1IceMGndk2Q==
Message-ID: <sashiko-outbox-247196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/8] selftests/sched_ext: Test p->scx.bpf_priv across
 class changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261203045618.982539-8-changwoo@igalia.com>
References: <20261203045618.982539-1-changwoo@igalia.com>
 <20261203045618.982539-8-changwoo@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 05:26:21 +0000
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/sched_ext: leak BPF skeleton on load or attach failure
  in run()
- [Low] selftests/sched_ext: SCHED_FIFO fails with EPERM under
  RT_GROUP_SCHED
- [Low] selftests/sched_ext: SCX_EQ() double-evaluates side-effecting
  calls
--

commit 2808488ab5be9ddd62f306578e0441c81a3df090
Author: Changwoo Min <changwoo@igalia.com>

selftests/sched_ext: Test p->scx.bpf_priv across class changes

This commit adds the task_bpf_priv sched_ext selftest to verify that
p->scx.bpf_priv is set on ops.enable(), cleared on class changes and
scheduler unload, and not inherited across fork.

> diff --git a/tools/testing/selftests/sched_ext/task_bpf_priv.c b/tools/te=
sting/selftests/sched_ext/task_bpf_priv.c
> new file mode 100644
> index 0000000000000..7500fc5a4992f
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/task_bpf_priv.c
> @@ -0,0 +1,147 @@

[ ... ]

> +	/* Step 1: Switch this task to SCHED_EXT */
> +	SCX_EQ(set_policy(SCHED_EXT, 0), 0);

[Severity: Low]
Can passing set_policy(), probe(), and waitpid() directly to SCX_EQ()
execute them twice on failure?

SCX_EQ() in scx_test.h expands both arguments a second time when
formatting the error message.  If waitpid() fails with EINTR, the second
call can reap the child and print equal values in the failure log.
Storing the return value in a local variable avoids double evaluation.

[ ... ]

> +	/* Step 3: Switch this task to SCHED_FIFO */
> +	SCX_EQ(set_policy(SCHED_FIFO, 1), 0);

[Severity: Low]
Will switching to SCHED_FIFO fail with EPERM under CONFIG_RT_GROUP_SCHED?

In a non-root cgroup v2 group (such as a systemd slice or container),
__sched_setscheduler() rejects SCHED_FIFO with EPERM even for root when
rt_runtime is 0, causing a false test failure.

Because task_bpf_priv_ops uses SCX_OPS_SWITCH_PARTIAL, switching to
SCHED_OTHER exercises the same switched_from_scx() disable and reset
path without requiring RT group bandwidth.

[ ... ]

> +static enum scx_test_status run(void *ctx)
> +{
> +	enum scx_test_status status;
> +	struct task_bpf_priv *skel;
> +	struct bpf_link *link;
> +
> +	skel =3D task_bpf_priv__open();
> +	SCX_FAIL_IF(!skel, "Failed to open skel");
> +	SCX_ENUM_INIT(skel);
> +	SCX_FAIL_IF(task_bpf_priv__load(skel), "Failed to load skel");
> +
> +	link =3D bpf_map__attach_struct_ops(skel->maps.task_bpf_priv_ops);
> +	SCX_FAIL_IF(!link, "Failed to attach struct_ops");
> +
> +	status =3D steps(skel, &link);
> +
> +	/* Restore the policy even if a step failed */
> +	set_policy(SCHED_OTHER, 0);
> +	bpf_link__destroy(link);
> +	task_bpf_priv__destroy(skel);
> +
> +	return status;
> +}

[Severity: Low]
Does run() leak skel if task_bpf_priv__load() or
bpf_map__attach_struct_ops() fails?

SCX_FAIL_IF() returns SCX_TEST_FAIL directly, skipping
task_bpf_priv__destroy(skel).  Since task_bpf_priv has no cleanup
callback and the runner executes all tests in one process, the skeleton
memory and loaded BPF file descriptors remain leaked for the rest of the
run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203045618.9825=
39-1-changwoo@igalia.com?part=3D7
