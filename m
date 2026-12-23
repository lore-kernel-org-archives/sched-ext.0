Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066518;
	b=VcSnCDk5E3N4c4pCrah+ynsL3Dwp6Pd/162QDe3cLmTPUJ8FaJV8ugtq9DXtCDoSgof1
	 5dOPD2YdrJDOZb48UoTiITCdkFQbDgIAHRWvDIEqRPW5pZhigdWh14FxP2AXppj/RLBDI
	 5CwVRVwpJ4bnwIIhKOywfutG5JHyG2IF9otes05LHeHzod0TcL0GqOJOO9dwPwsyPKoSi
	 vJZFlF4N2sAGRd9eIliAEgSRuTVR5+Ngwt0d5iuCgdWnfLbrhqoz7oTqlw1oRbtFxfcuI
	 TwpvcYkPvfaW6TMYH/UfkgZoU8a4MjK8wqL2fLfFXvjmfcZzKCIQLcFBXuYQaamZU0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066518;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mjKi34PvEQiu1T6S3oCiQBNJ/c3Zjoje6LvI/e8YYbM=;
	b=vucBShgFq7SUncJiPtzudnfvRYu0Ii8CajTPAxNXnDvUDLqCtm+O61UrfWN+KNgbE7o9
	 lpx6I9bee7vYNKxNTlyP0+bvhtS/fv59HUqmuy07Qq8zQu8bbbThFV66+HFrmRovMIzpm
	 sdyAkMmki1E3Sy0Y0UzKXs3zjKbZlKgG/4/LsiVgyfW2es7cgbVWkQ0Tw2sOQxM5e85JJ
	 mZdGyf4za4HxTFJaqHPas2KiM3bh5TWSNFw9T30gnJN9bXnQ2Okpq8Mibf0Sof0wg6Uki
	 ZOF+HTL7fUkpq8CqhDd1f3fR6l484RX5q8QSlyumgJr5IQIKBgEHOoXRFltQAmPqi7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xh0xYkGY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644FE606A31A;
	Wed, 23 Dec 2026 22:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xh0xYkGY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 150661F000D9;
	Wed, 23 Dec 2026 22:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798066518;
	bh=mjKi34PvEQiu1T6S3oCiQBNJ/c3Zjoje6LvI/e8YYbM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Xh0xYkGYXmBmE/+1q/i4sdXwT6V2TDxjnVj+82rE7EU0rjB6FFkNdcSK1IdvpG7E0
	 MugCeXBBF+ydwNd5X2JdzWhp+tfrVmPti9IadajND3NmxH0Z5AHgUapJwOrmtUy+C4
	 4jSZMZ8kW7Lu121wP8d1xhaT8hXPIcC88aOIzONkubKTuZhG6KX8L24V3IlCZTqqxZ
	 lomcsU+hxT0a2wCl6OXjCyJ4i78rQIajF0Vh6XqzmuTaHn5kKHGeOztoABvflLIZhb
	 Ss1ciVnl28MiricFJpbTwWBgIT0v/bprxkc9GjyqM/fcwvZOSq2SBhjJsk4AeWuOp+
	 SFvMyrGRt4ImA==
Date: Wed, 23 Dec 2026 12:55:17 -1000
Message-ID: <22a54279ba705e0b247d864a25e7ca5f@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Changwoo Min <changwoo@igalia.com>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev, Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7] sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
In-Reply-To: <20261223130259.311038-1-changwoo@igalia.com>
References: <e82a9c7e76c6b9a004b4fe8d0773c7e1@kernel.org> <20261223130259.311038-1-changwoo@igalia.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hello, Changwoo.

On Wed, Dec 23, 2026 at 10:02:59PM +0900, Changwoo Min wrote:
> + * qmap_exit_task(). The field holds the value of the sched owning @p, and the
> + * ops called for @p run only while this sched owns it. Where qmap can see the

This doesn't hold for @prev in qmap_dispatch(), which is what Sashiko
reported. scx_bpf_dsq_move_to_local() and scan_shared_dsq() can drop the rq
lock and @prev can move to another sched before the prev: label is reached.
lookup_task_ctx(prev) then returns that sched's value and core_sched_seq is
stored through it. It reproduces here with a root and a sub qmap and tasks
moving between the two, but only rarely and with the window widened.

I'm worried that this is too easy to get wrong, and too subtle and difficult
to reproduce to debug easily. I don't want to push it onto each scheduler
implementation either. Would it make sense to have the kernel also keep the
owning sched's id and a sequence count next to bpf_priv, updated whenever
the owner changes, and have scx_bpf_task_priv() do the safe thing? It can
read the sequence, the value, the owner id and the sequence again, and
return 0 unless the sequence is stable and the id is the caller's, caching
its own sched id on first use. A scheduler which knows better is still free
to read the field directly.

The reads would need to be acquire loads for the weakly ordered archs. An
acquire load of a task field written in inline asm loads fine here from the
ops' task arguments and from a DSQ iterator's task.

Thanks.

--
tejun
