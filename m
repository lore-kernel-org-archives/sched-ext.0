Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616175;
	b=HYSkgceoDUtgHs9KZwqimb+iDywyploHzqDnzPXPTApsSsCvq3L2z1cWyA3ZzlFi6Vjv
	 24C9nXOdq/v7JHDT+zvwuoFhq4Sy18QswJwM1DBKXEb/EaODbb4CkemrxZnkiZ0mym57N
	 T/9xBFVoNiBkytuWtP/rXsgPgAf/oqwRXXoHZjey6DrKp8yQ9spcX17p4e46oaTezrT1s
	 WivEwytUNwJCHhLiTJJPdwCccJXeE3ZunuPvCQ7hZS59GkKYXgNDFUoukeZkL2Ba5KO5+
	 bxHRTVrNdI8a9vLfsM0d3m7AcWAwSSVMpLX/ErdQLfRy0DaHoFazKYl51o5d/TnBi9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aGC1myfE7EYrAjMmhe4P3VWGcophCZVRW/BmPSG7dS0=;
	b=yyUPSuYHNcFemJ7I97YW+WnVgIoqcwCuFaEY8AzvmsnC2Bku0Ozgiql61LTskDoyxpZo
	 jgB5FGRL6/Wb0/5QBt4hTa7gfG6UJuzEfWLfeVavgRIqtXiKZA6fN4wEoLLsFGE3LyxPr
	 IcDLZVa/8BDFDtoJJXnpxR1jE2UYrEDhxpIFuKMZo0Jle0dfD8RvUTXHxipHNt/YV7eqG
	 LkMgmdWSitsiPfedV7FtlTlIa8aLSTVOkiz0HFyb5ulWrymAP1ivnIuYNLVDzc54htZen
	 QObx4Mh4SLXtCVw2KlCJvZuGdzLw3bDSTZlq1kzxd8qg9bcemf7Lh4DvXHGGkHntw4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9fQELm+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CBE606A32D
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 17:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9fQELm+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D6F21F000D9;
	Fri, 18 Dec 2026 17:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616175;
	bh=aGC1myfE7EYrAjMmhe4P3VWGcophCZVRW/BmPSG7dS0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g9fQELm+dTFEva1aJWdtIHbE0nSuenQ4q33npZbQ0TcJmxN3CfGj+RDZ5/OHo/H+D
	 yltUhhRQJKfxwIl7wPRmQTpPEKBePR4groz10839IcmI407NntLBMaSmZ0rU0zaKrv
	 Mf+YdB/82vWCh54hGtNKpMBWo7VHH+2OIjxiAp5wUPxuURxH2h0FewnkHrbJ/oiTP1
	 aXgfe33eeBvwWxEjAYwmQMrz1jlXWwsEBrIYWadT7ahdnnMpqr02ETSEJ9udNzaBOH
	 Pz5fp9eOr2fLJmlSikSQWWtjCgarnywo65183UX+UwV8LVX5PXMqAULpGjZY2btL8t
	 zOXIs+buY6WBw==
Message-ID: <sashiko-outbox-278333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND sched_ext/for-7.5] sched_ext: Expose
 WF_CURRENT_CPU as SCX_WAKE_CURRENT_CPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tejun Heo" <tj@kernel.org>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261218174055.1964442-1-tj@kernel.org>
References: <20261218174055.1964442-1-tj@kernel.org>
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
Date: Fri, 18 Dec 2026 17:49:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched_ext: commit message cites missing commit 5d3b64b97096 and
  wrong value
--

commit a3312bf3aa69b07c5050ca944b0fddaa7fa07697
Author: Tejun Heo <tj@kernel.org>

sched_ext: Expose WF_CURRENT_CPU as SCX_WAKE_CURRENT_CPU

This commit adds SCX_WAKE_CURRENT_CPU to enum scx_wake_flags so BPF
schedulers can read the WF_CURRENT_CPU value from BTF.

> BPF schedulers that want to keep the wakee on the waking CPU for
> WF_CURRENT_CPU wakeups test the raw bit in the wake flags that
> ops.select_cpu() and ops.select_cid() receive, because enum scx_wake_flags
> doesn't expose it. 5d3b64b97096 ("sched/core: Renumber WF_MIGRATED and
> WF_RQ_SELECTED consecutively") moved the bit from 0x40 to 0x20, which
> silently turns those tests off.
>
> Add SCX_WAKE_CURRENT_CPU to enum scx_wake_flags so that schedulers can re=
ad
> the value from BTF. On a kernel without the enumerator, the bit is 0x40.

[Severity: Low]
Is the commit message accurate about WF_CURRENT_CPU and commit
5d3b64b97096 ("sched/core: Renumber WF_MIGRATED and WF_RQ_SELECTED
consecutively")?

That commit is not in this tree, and WF_CURRENT_CPU in kernel/sched/sched.h
is still 0x40 rather than 0x20.  Citing a commit SHA from an unmerged branch
can leave a dangling reference in git history if it is rebased before merge.

Also, if that renumbering commit is merged ahead of this one, kernels with
it but without this patch would lack SCX_WAKE_CURRENT_CPU while having
WF_CURRENT_CPU at 0x20, contradicting the note that the bit is 0x40 on any
kernel without the enumerator.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218174055.1964=
442-1-tj@kernel.org?part=3D1
