Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001482;
	b=MBkhpCwj9Zzqj029lL9fLCj5Y/VlWPRHaowOLQNSPXM25XAgG+O5NlE48nzZfX0drmFw
	 dXNvfQN3DJ/AxKL4/CfLALAYOEDVJw426rP4W2Y042Q8T9N+hTfx5pu7ud4BlLriTFWFd
	 sSegpFRIHQuj88x8MNpQ1g/1abtp4HbWM2wkvdDZyfdoW+ASRzb8pevQyBEaNj8yTpKEy
	 ibtSVahAFMKsOuhSoLwFhv6oJt+zJgq1+Lkwc1qdRWA9TbsxSTJt7Tyb5dWsuGyjN0ldm
	 iZ2bnpba+lD7wnJDM90mDL0QmG3ShlM9tpywAMnxJQRe6umElkD1d/GjuRu5FuSDVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2hyBgG1UtHHBS7iVTrPN7bqcmu7Gn9BEx1IlbHc1xe4=;
	b=idNh8qPntj7xLUG8UxWuPT/qdVxAgylHzgMnESTIwDBOF2p/826vbIvD5mkFDQMZDRFz
	 ImLpch4wkWKVRjwxa4nk8g0u4LliPlvWLNBeY0SvkiHxEjkVhPmu6X62XQYTlqcV4tGCI
	 bst1kUctxEMNq2QVwIhMqysU7hIwMbE95z6qfB3Owvxw1si409vpVJQTGkw5ScvQ8Wt+Q
	 qaYmvRVFz08KTris6rcpuuO7qkVhZsBrI3DmCe5NmTKAgE0lyxjjmoMhAwBkhBQEhoQOc
	 Hlq3rGjj9GNTpWkdxIIxUdnlAiViaeRltlv5b+nVGdi9NvjpZLmAq25PUEV/S7CAgKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyM88Zex;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57A4606A31A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 15:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyM88Zex
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F30E1F01563;
	Fri, 11 Dec 2026 15:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001482;
	bh=2hyBgG1UtHHBS7iVTrPN7bqcmu7Gn9BEx1IlbHc1xe4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JyM88ZexrnFiY7SI5hsRiBw7iF+ZYQK10qnSzEgt16TGyhGSvNSBNESd0Xml+1/SB
	 UCGd+1yK9OOU/gpL1FBz9FG1ZbMA8uAwlKOdD0eQmJL4PcDDvxdhvoaVWfZmxKA8Ny
	 n/OeXBQa6hftb5hATTupnbmZ+igm2I18EpXlURv9mSJAohyLrXXWZ8rsOv37oOhBko
	 na47gCTPjzlbbGNDAKv+GIGFrV1tNyH3fKwt6gF9EHZrsVOF9mB9ERw+CsFpszf3Db
	 FQtEJXdNcZz324+LeBPLkJwKd3gQORLSZWpsH1w+7Ic91BBQXLxkCWJzLHKQ7Rbwlc
	 KzF4s7xpfBZJg==
Message-ID: <sashiko-outbox-263772@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 19/20 v4] energy model: Remove unused em_cpu_energy()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-20-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-20-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 15:04:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] energy model: stale documentation still references removed
  em_cpu_energy()
--

commit 5f059748067611d64c8c2899ba8a7af1262a72e1
Author: Vincent Guittot <vincent.guittot@linaro.org>

energy model: Remove unused em_cpu_energy()

This commit removes the unused em_cpu_energy() helper and its
CONFIG_ENERGY_MODEL=3Dn stub from include/linux/energy_model.h.

> diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
> index 89cf109cbca68..c4f9558b58d1a 100644
> --- a/include/linux/energy_model.h
> +++ b/include/linux/energy_model.h
> @@ -244,97 +244,6 @@ em_pd_get_previous_state(struct em_perf_state *table,
>  	return -1;
>  }
> =20
> -/**
> - * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
> - *		performance domain

[ ... ]

> -static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
> -				unsigned long max_util, unsigned long sum_util,
> -				unsigned long allowed_cpu_cap)

[Severity: Low]
Should the Energy Model and scheduler documentation also be updated to remo=
ve
references to em_cpu_energy()?

Documentation/power/energy-model.rst still lists em_cpu_energy() in the
Section 1 overview diagram and describes it in Section 2.3 as an active API,
pointing readers to include/linux/energy_model.h and Section 2.5 kernel-doc
where it no longer exists.

Documentation/scheduler/sched-energy.rst also still states in Section 4 that
the Energy Model framework provides em_cpu_energy().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D19
