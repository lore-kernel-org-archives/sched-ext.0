Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670948;
	b=EzHv2tCFijyNAcZ+8lR/GmJ1ZDr2DsnREkSeFDVQuf9NZEe3FDruvpG7JiUS64qLGNpM
	 NV3XZQvv/VpXpTruXEmrHzIFu1nWlYBaFf0km7JhnntFdwtEPyQVwzaqHL5aDcC3du5+x
	 ifkSzqy8sxgKDeP3l3w7FZ+izaUuU1Z0ZBQv9OwBiqDXEYVBiPGV4qncXataN5N9vaiE3
	 66pGSHxwp6xATWkt2rT2gCYgBHdViyxUwXFt4gN6IHEkfZ4RnzJYXuqKC2V3z2LDaXWQC
	 byqZZhvdeypYWKdBjrdrucV+2I5Bhqy0nPLcdRi+IWnz2BddseZ5HQbfVaiVT5wFtrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zRs4AY1HVxhDIp5Cu3Hc/czB7RbfvVdgcGiwee0Gt+Q=;
	b=DMUdlSXPpgDVF1tWThGF1FMspPH955mUSTiMR5IQEpDYn3izWcKDKUUVfaPkSKnIURw7
	 EOEGHzCUVGXj3DQGxwy3yuMpKfU51zfqBlCi+tidD6vqPfTD8qVFgNdKLoipv6wapyDUg
	 X2hnOhzJil5WllhWoAeqwRMsaybUnhiS4z6B0EbSmiYqCmKB1tTQ6Rdqmg7fktsDLGx+r
	 lG4MNLtnkDj59hl54LhecrNK5sETJK7qhGoiqRN9h0+4AJGwjmwpQTu9i6IgkOAgEy0Iu
	 rhINYEoI7nNyN/fjyGDlwCZlYE4ae/byip8xM0YateksQHEvRqi9y8JANlbcFJh/DZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQDi2HfI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A61606A32F
	for <sched-ext@lists.linux.dev>; Sat, 19 Dec 2026 09:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQDi2HfI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DE011F000D9;
	Sat, 19 Dec 2026 09:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670947;
	bh=zRs4AY1HVxhDIp5Cu3Hc/czB7RbfvVdgcGiwee0Gt+Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oQDi2HfIOONKoanRrmzf8kZ9mgT7uoBamJBkuzH/XqFr/ojP8xELpu5Q5IyCauNpZ
	 mfVLaWXzT9M8a8t+UmyIGDCQguUGg2Uk68O82VaYmLGkxqSwV95gklCyb4lgFTK/kj
	 B+vWfdqPfuQzFVF8j+PhSffxpUt20W2sVKBgkg4vlU+J6J56fQy7oZvfBZ89aujZmw
	 rBkoPY45HPQi1L4RCyB+smjsGtkUsNIGXtm+qcUQUzlA1dB3cURdtp6gcXM4i0QAh4
	 0d8EIS4F9enGVjLa7g+1DdsM5No0dgEpxRC+ZOjw6HDpox6Ta1L9KoMydazE3Kz1hx
	 bBGotqMdSM45w==
Message-ID: <sashiko-outbox-279250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH sched_ext/for-7.5 2/2] selftests/sched_ext: Fix
 select_cpu_dfl idle check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>, sched-ext@lists.linux.dev
In-Reply-To: <20261219084908.48108-2-cheng-yang.chou@linux.dev>
References: <20261219084636.47800-1-cheng-yang.chou@linux.dev>
 <20261219084908.48108-2-cheng-yang.chou@linux.dev>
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
Date: Sat, 19 Dec 2026 09:02:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/sched_ext: ignored sched_getaffinity() error in run()
  skip check
- [Low] selftests/sched_ext: SCX_ASSERT_ALIVE() races with async exit
  bypass in run()
--

commit 42d603d6d0c7e0f4839dae300d6e079d836701b8
Author: Cheng-Yang Chou <cheng-yang.chou@linux.dev>

selftests/sched_ext: Fix select_cpu_dfl idle check

This commit updates the select_cpu_dfl selftest to verify that some woken
runner tasks skip ops.enqueue(), check that the scheduler stayed alive, and
skip the test when fewer than two CPUs are allowed.

> diff --git a/tools/testing/selftests/sched_ext/select_cpu_dfl.c b/tools/t=
esting/selftests/sched_ext/select_cpu_dfl.c
> index 7e342c0cec653..e5fb64296fa38 100644
> --- a/tools/testing/selftests/sched_ext/select_cpu_dfl.c
> +++ b/tools/testing/selftests/sched_ext/select_cpu_dfl.c

[ ... ]

> @@ -49,6 +51,14 @@ static enum scx_test_status run(void *ctx)
>  	struct select_cpu_dfl_ctx *tctx =3D ctx;
>  	pid_t pids[NUM_CHILDREN];
>  	int i, status, nforked =3D 0;
> +	cpu_set_t cpus;
> +
> +	/* ops.select_cpu() isn't called for tasks that can only use one CPU */
> +	if (!sched_getaffinity(0, sizeof(cpus), &cpus) &&
> +	    CPU_COUNT(&cpus) < 2) {
> +		fprintf(stderr, "SKIP: needs at least 2 CPUs\n");
> +		return SCX_TEST_SKIP;
> +	}

[Severity: Low]
Can this silently bypass the single-CPU skip check when nr_cpu_ids exceeds
CPU_SETSIZE (1024)?

sched_getaffinity() returns -EINVAL whenever the caller buffer holds fewer
than nr_cpu_ids bits.  Because run() ignores a non-zero return, a process
pinned to one CPU on such a kernel falls through and fails the test instead
of returning SCX_TEST_SKIP.  Sizing the mask dynamically with CPU_ALLOC(),
as allowed_cpus.c:alloc_affinity() does, would handle this.

[ ... ]

> @@ -71,7 +82,9 @@ static enum scx_test_status run(void *ctx)
>  	}
> =20
>  	SCX_GT(nforked, 0);
> -	SCX_ASSERT(!tctx->skel->bss->saw_local);
> +	/* A scheduler that exits skips ops.enqueue() too */
> +	SCX_ASSERT_ALIVE(tctx->skel, uei);
> +	SCX_GT(tctx->skel->bss->nr_wakeups, tctx->skel->bss->nr_enqueued);
> =20
>  	return SCX_TEST_PASS;
>  }

[Severity: Low]
Can SCX_ASSERT_ALIVE() race with an asynchronous scheduler exit and let
the test pass vacuously?

scx_root_disable() enables bypass mode at the start of teardown, before
ops.exit() populates uei.kind after synchronize_rcu().  While bypass is
active, enqueue_task_scx() still invokes ops.runnable() (incrementing
nr_wakeups) whereas scx_do_enqueue_task() skips ops.enqueue():

kworker                             run()
scx_root_disable()
  scx_bypass(sch, true)
  /* ops.runnable() still runs,
   * ops.enqueue() is bypassed */
                                    SCX_ASSERT_ALIVE(tctx->skel, uei)
                                      /* uei.kind is still 0 */
                                    SCX_GT(nr_wakeups, nr_enqueued)
                                      <-- false pass from bypass
  ...
  synchronize_rcu()
  ops.exit() -> UEI_RECORD(uei, ei)

Because bpf_link__destroy(tctx->link) is deferred to cleanup(), an
in-flight disable is not flushed before uei.kind is checked.  Snapshotting
the counters, destroying tctx->link in run(), and then asserting
uei.kind =3D=3D EXIT_KIND(SCX_EXIT_UNREG) would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219084636.4780=
0-1-cheng-yang.chou@linux.dev?part=3D2
