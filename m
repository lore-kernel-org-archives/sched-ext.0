Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944458;
	b=QyQwPyECPwD5utBU4LWjD0U2j+Owhvk6KirFq5GrBm6EWFwPnubmBIwGM0X3sB48X+uY
	 NoURR1trhfl0sVIWNJiwV7T3maMgEWsmoE2xsZislSuDhwdrDGUR2vx5PyjLGsA+6ABfK
	 9cIPEK+cQumdlmEeWzIqbg4lHgAoG/vXzUgxNy7PBOA5pDu/xEcdJXDYT1V6/jL2P3DBm
	 21sCazJddqCLbk2mvuBOPJUk6vPa/3RIICuoE3TYb3He2WBQPTyEVqycLOlpbiQjnNH4g
	 +vJDjXDwgp+GB0al/BVpxSiUvQmyFV2XTV+up1j6ioGdEGC02SG8zSFUd5R1lph1cIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=baYSHEiUI2W5H3YJnLTPJW6pMESTxe5oCb6We0qFn4k=;
	b=2bnLikLZ/ilpiYt+pTGgC0rl3J6ihHL7s86TQ93VRNDGhSPJsfZ5GtpG9e8Vj4C8mIFC
	 pyQsV6syQM0ysc4VRoeUZpT4YstYiGq5gPDwSE4hJh+Cr9qPKGtFj1cykK89nYdSPT/i8
	 K91xDmwc5tLpWhlkRgZ8NTh4cbpbIFwJ3bwqVVhZmj+i6kHDXYJojJhhq6SHV75WvWMA3
	 vvXDWVRcHEzCwc6OUi9t80TMA354Hmf5PPEHwS4v/DAZ8/dqKxC1l1HH182oQJ0K+NQrD
	 zsQqfCqRoxrwTJQMzjSYQNCOa6uhtmiIoiQaYfGU7tvN3AFLIjNzlVU6K93X7gaVQLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGqvDOCq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77921606A31A
	for <sched-ext@lists.linux.dev>; Tue, 22 Dec 2026 13:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGqvDOCq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 876951F000D9;
	Tue, 22 Dec 2026 13:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944457;
	bh=baYSHEiUI2W5H3YJnLTPJW6pMESTxe5oCb6We0qFn4k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FGqvDOCqP2CjPQYTxiymIK6Ax2tr8VsSRkmUTAGmtNh0K/k9IEykh5lmERJzmy0KU
	 RAyiXEHmMoL44pP4yuNkFR+q5Zli9OEFb2tTYJWi4WO5A5b3aJmOfkzoKBXEMUWTKf
	 JZTJ++Dbj6b7x4W/qoHRBQ1BAPXzaAp3vzY8rEn0LvSQ9LJ0C0kIhoNf6gqrDodEZH
	 2WRz2m0XCi0UuAowQ6NIsxiwyqiYFA5N1sOeOrdufS6q7sCuzbdJ1GfqNiiWM2OfOo
	 MgBE4Q23C3Icbad7w/lf/RyoLekgrOMs7kYgCja2t4asZTYpx1FEB2dlx8MtMBXvva
	 jd9ZZ1B4rRF/w==
Message-ID: <sashiko-outbox-284333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] sched_ext: Document SCX_SUB_MAX_DEPTH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shaojie Sun" <sunshaojie@kylinos.cn>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261222125544.345111-1-sunshaojie@kylinos.cn>
References: <20261222125544.345111-1-sunshaojie@kylinos.cn>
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
Date: Tue, 22 Dec 2026 13:00:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched_ext: SCX_SUB_MAX_DEPTH comment falsely claims -EINVAL on
  attach
--

commit 65508268358c4f13a61af4019cf71f7eaafbec0b
Author: Shaojie Sun <sunshaojie@kylinos.cn>

sched_ext: Document SCX_SUB_MAX_DEPTH

This commit adds a comment to SCX_SUB_MAX_DEPTH documenting the nesting
depth limit for sub-schedulers.

> diff --git a/kernel/sched/ext/types.h b/kernel/sched/ext/types.h
> index 6450e94cc8405..8ba7dd870c7d4 100644
> --- a/kernel/sched/ext/types.h
> +++ b/kernel/sched/ext/types.h
> @@ -56,6 +56,12 @@ enum scx_consts {
> =20
>  	SCX_REENQ_MAX_REPEAT		=3D 256,
> =20
> +	/*
> +	 * Maximum nesting depth of the sub-scheduler hierarchy, including
> +	 * the root. The root is at level 0 and each sub-scheduler is at
> +	 * parent level + 1; attaching at level SCX_SUB_MAX_DEPTH or deeper
> +	 * fails with -EINVAL.
> +	 */
>  	SCX_SUB_MAX_DEPTH		=3D 4,
>  };

[Severity: Low]
Does attaching at level SCX_SUB_MAX_DEPTH or deeper actually fail with
-EINVAL?

In scx_sub_enable_workfn(), exceeding SCX_SUB_MAX_DEPTH calls scx_error(),
sets ret =3D -EINVAL, and jumps to err_disable.  There, the fallback
scx_error() with ret is ignored because exit was already claimed,
scx_flush_disable_work() triggers ops.exit(), and cmd->ret is set to 0.

scx_enable() returns cmd->ret directly, so registration succeeds with 0
and the sub-scheduler is immediately aborted via scx_error() and
ops.exit() without returning or recording -EINVAL.  The commit message
repeats this -EINVAL claim as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222125544.3451=
11-1-sunshaojie@kylinos.cn?part=3D1
