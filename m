Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028947;
	b=JZFAj+rZWhFtWaGBCGkaAltwZ9jFvMgJPkmu+NgbQOMj4h/Hl+nvDhv2w6CP9UdW4Mbt
	 Q+ZvLw6t9zvRMLNX378M633cFTJujMfr/i3gE29S5sPZFMRO73FzmI/ZKyt9WwAito0OH
	 kWCRMwRTcyYLVqBoph/STWB+3HMBE8qau7gEpF2zjqE2XSbuS5X4PTn6SYFYpHU3TPI4J
	 nHRa0KG2q5vJTeLzoe/DteWFEuEklAdnTa7DyVRRRw8YfKtxVvDzSlbmsMFGcxW1+pBH/
	 yDXfbF/o1HLND5fDychTN+7yVdhAUN5yHPBroVVJ+vBaQBPD8SXlFWpQSqiBZ/j5Vrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028947;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UucTKMb5MvN2oYPH2DM1TSkKOhhZirhZavew4Y5jG4E=;
	b=aFCTp5NSIT84e6Gl8ht8qPHhTzp0BYZR0EF0FWv9Ev4Bz0ymnjKJz0NBIBcxA2Ibew5/
	 1BXW6I8WvYhGuiopO7cvTggPjpVajXtTCxXoo1PAke8+axkxlUTCS4PUduxAcWuUqj+d+
	 Ks0LYBg9+ozaYrmDHFTSK2qtiNoOr2h3XLN9tTBGniYZaDG57lSoOVZ7AUW4iUVB53p/B
	 ZgEer25hDQ9jnplFhs/q8bv523ERWBjdlD8ccEH3z6ZToniyFh7s8KrVqOMRdQ1x/QyfR
	 klif7kKWWV4s49APkJ3V/GtDORnULNw0vcXP2vJVEmJAOFqGnVjek0YWAusuEXQgGjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ht6IPm+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F244606A31A
	for <sched-ext@lists.linux.dev>; Wed, 23 Dec 2026 12:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ht6IPm+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B900D1F000D9;
	Wed, 23 Dec 2026 12:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028946;
	bh=UucTKMb5MvN2oYPH2DM1TSkKOhhZirhZavew4Y5jG4E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ht6IPm+7Q45Bt2BGyyiU237q4DST30FXLwpd+3cAnmRJ8AWxMdqE0si0qitEMOdZg
	 e0Fzw7mZr1GTqliqmu4awgTwiNDY+qcnwBemEdM2jzvWwPq7hezfTZQLeZA9z1iXqR
	 n5fzEijMMQBHIu7Jn9isIoDRt1Zgs4nLCd3ozdyhj2xhDmKC0fyQ/OynCF44JTuHds
	 DMn+jFxd/Do0N8jCzsWrvK+TV40CgcXvFURYo73YYgzqhbPNfqLtqQHqYAp+q2MdNu
	 c4hZuf2He6//d9gJaUN1ijpz81bOQk3DkmulLQv1DdPQGt1v2f9YSv27xytUmwxvUS
	 5jxAWDr6NCY6A==
Message-ID: <sashiko-outbox-286088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH sched_ext/for-7.5-fixes] selftests/sched_ext: Fix
 sub_caps_kfunc failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>, sched-ext@lists.linux.dev
In-Reply-To: <20261223122046.11075-1-cheng-yang.chou@linux.dev>
References: <20261223122046.11075-1-cheng-yang.chou@linux.dev>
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
Date: Wed, 23 Dec 2026 12:29:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/sched_ext: missing Fixes trailer for commit
  222a47a64742
--

commit 35b411a0a00cec905c9c1552e5445bc819ebe252
Author: Cheng-Yang Chou <cheng-yang.chou@linux.dev>

> selftests/sched_ext: Fix sub_caps_kfunc failure
>
> libbpf no longer resolves scx_bpf_reenqueue_local___v2___compat() since
> commit 222a47a64742 ("libbpf: Resolve kfunc variants by prototype"), so
> the test program is rejected with -EINVAL, not the expected -EACCES.
>
> Call scx_bpf_reenqueue_local___v2() instead, as compat.bpf.h does since
> commit fb54cf39d92b ("sched_ext: Prefer ___v2 kfunc names in compat.bpf.h=
").
>
> Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>

[Severity: Low]
This fixes a selftest regression introduced when libbpf dropped stacked
kfunc suffix resolution.  Should this include:

  Fixes: 222a47a64742 ("libbpf: Resolve kfunc variants by prototype")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223122046.1107=
5-1-cheng-yang.chou@linux.dev?part=3D1
