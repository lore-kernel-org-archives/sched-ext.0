Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839936;
	b=BmggJFxsivI7oQdNtcf3eFIrt1Qy8eoS16f/4hXLIVkaU7+gEf6Z1PxqxwjLIBLaaayp
	 Dc8MUEuDuCE87PnfG4C14PTbVRvaAQIBIsWKg0gIGnwUkTvLeKvlp66bCAg118ywJM9Nm
	 Ar0+FtOpkMxyEk45/RRcFpNKo1sj5HfiCjUGnFHDHAoM3p7LFl2rd7EKH2whYi1swLeWL
	 ziyeXknBThIQoBYvF5bar0asCpq49h8tJRxIPziuguaxjwe7Kw2kp2MxqP7PczD9bDNbf
	 IHhYT/MDx7reywFxR3V2VW9mp7s1BW/wK3tHFXWMoJhWST8hvOdoZxxXNb3zQsNtFGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j7SJIRAEY0+YrZcBYrVIkBnNABECLX6kBpjUGh1OG0o=;
	b=zT3SiUHuuMf8m1v+YGCNPfauAXKDh+s2+kbJhrLqXFn8qMgZsJjhC19qVABntKBe14UC
	 bC0GmuDAC5ywNsRFTLXXikW5gM676av68eWR5z0ixBRTq9/XtyglaU22mbHWBqpMTzA1T
	 tuprUSVCMHYO1Jv6yMAf5S7yWgx9KnCuu6FN14izUDkmGlLW2XQ5tQS9Qb8NPT6xVKJI8
	 bljB1AxMQ+dWPSiMErsMAKE+0DnYzcQOgPBkCGEyY5nYB58G6xtvkKhtz6/eylSZtJnDX
	 eDmxWTfoA34l/6y4LZmykQ2RaKBDwXH6VnvnriALwYLkIk4v0mF+9jySzxTxuygSQzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhpNUkA+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D583F606A31A
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 18:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhpNUkA+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612F41F0092B;
	Wed,  9 Dec 2026 18:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839936;
	bh=j7SJIRAEY0+YrZcBYrVIkBnNABECLX6kBpjUGh1OG0o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YhpNUkA+R8PZHIbfBZ4YIYavZmy1FEAIkyLiwltyLBc1pzPqXTthASC0Kd6aj1Qfv
	 CBu02irygygnPK8kNGbMa/fMlnZv6FmFUI7Z39KdN29cgRTi9b/4rXtJSzWg9EnMr3
	 NXuOjMnIKGi6J8bN+Gut4UC0jpABC7Jd+wJ7Snu/A3L/3jfDPFRdFT+5a7QqZFfBQo
	 lRRzQ47MFsrsS2iy7/kXtBBlw8JOPPK12tpyhBS8rBc+Ml+jDm3taauTNZpoZojQvJ
	 2DF2d2unxI9cweu8DEMzVnUj7V8ASTR1mK2e/t5G2SW6PlmJC8krjRq/NYedpZuFUr
	 tdGILXDuyy6qQ==
Message-ID: <sashiko-outbox-259334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 5/5] selftests/sched_ext: Add immed_strand test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuba Piecuch" <jpiecuch@google.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261209164840.1867875-6-jpiecuch@google.com>
References: <20261209164840.1867875-1-jpiecuch@google.com>
 <20261209164840.1867875-6-jpiecuch@google.com>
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
Date: Wed, 09 Dec 2026 18:12:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/sched_ext: orphaned RT child retains bpf_link FD in
  fork_task()
--

commit 900425c55989011b8d5dda4466e93cadf41681b5
Author: Kuba Piecuch <jpiecuch@google.com>

selftests/sched_ext: Add immed_strand test

This commit adds the immed_strand selftest to verify that SCX_ENQ_IMMED
tasks are reenqueued rather than stranded on a local DSQ when a higher-class
task takes over a forced-idle CPU under core scheduling.

> diff --git a/tools/testing/selftests/sched_ext/immed_strand.c b/tools/tes=
ting/selftests/sched_ext/immed_strand.c
> new file mode 100644
> index 0000000000000..ac98b58002009
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/immed_strand.c
> @@ -0,0 +1,476 @@

[ ... ]

> +static pid_t fork_task(const struct task_spec *spec, int *go_fd, int *re=
ady_fd)
> +{

[ ... ]

> +	if (!pid) {
> +		close(fds[1]);
> +		if (ready_fd)
> +			close(rfds[0]);
> +		if (read(fds[0], &c, 1) !=3D 1)
> +			exit(EXIT_FAILURE);

[Severity: Low]
Can the forked child keep the attached bpf_link file descriptors open if the
test runner dies before cleanup()?

In run(), both the tracepoint and struct_ops bpf_links are attached before
fork_task() spawns the SCHED_FIFO spinner (rt_hog_spec), which loops forever
when period_us is 0.  If the parent is killed abnormally, the orphaned child
keeps spinning on sib_cpu while holding the inherited bpf_link references.

Because immed_strand_ops uses SCX_OPS_SWITCH_PARTIAL, once no SCHED_EXT
tasks remain the watchdog will not eject the scheduler, leaving it attached
and blocking subsequent sched_ext tests until the orphan is killed manually.

Calling prctl(PR_SET_PDEATHSIG, SIGKILL) followed by a getppid() check right
after fork() would ensure the child exits and releases the inherited
descriptors if the parent terminates unexpectedly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209164840.1867=
875-1-jpiecuch@google.com?part=3D5
