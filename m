Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875807;
	b=aMpBmn86nK7tkA1Kx76v4scSCZL309tjyK0iEVLmGZVRiu/xvCbi5Tegh2w700VHtvmh
	 a9paegGoz1HgcjrZjDDiqZcmd499nSA71dOH7v9XzTW3i1xXfAm/b2Now2PwFGvhYP9pJ
	 zhR1nnmjg6FiRogwoamGw8qRf0R1uQu9MU89ygbUrT5/U78O51AI7KAqO0zuqSFUbYjVN
	 EPJgglwwAjA7oFKR8mATyQkmuKM1zGJOS+y82ZZT9Eob+NAw74myT6GbR/2kMogGzLm0o
	 xxVQw7rzmSkg6RVvNgNmNvPquBdsAHY/eCOP4wGdAj+OkDTneuU8s3ftli1aCwRKqAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BxDJ3TJdlr7Z6bT0hpl9UH5fJXsKK+k7TD2WfqFngKs=;
	b=47TIjThqe2CJkhNQvScNc1qJrUambU4xffFOim8dkD7SxZCE/CcqY8owJXttNKpeP2yE
	 UQ2RqzT6iu8GePGijiXVpEbohRFwaZM2PaVpQKp2qOOU9RzINp5vwVlA7lFCO+K/Me+CJ
	 lfLnHymW0mHN9g3i3/OXKxRgguo1efQ9Ijl3msSs9cy9hCoWqouZeNHY2BoRAQ3gCTwG+
	 6A2ae1PQ5R7kblYVlCUuPYxV4hV00mAJIZu/wD1btfvcbrxHAlwpE478DyJHzhZ9bGeMz
	 T4/9jzVql0MDHDMqEB+VB3wKnp0/+8VNHoEKMih+BZLbD8rMeJPFY3vizr9BhyYjuqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrBZq19F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C25606A329;
	Thu, 10 Dec 2026 04:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrBZq19F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03431F00936;
	Thu, 10 Dec 2026 04:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875807;
	bh=BxDJ3TJdlr7Z6bT0hpl9UH5fJXsKK+k7TD2WfqFngKs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FrBZq19FGyqcnjX/XA6JzxGRq05hzfVrzAL/DDjl413x0JXMaWZlfkP9jfUEIF3JQ
	 O1yBvPrtiOkpIiMvjOdy4Ui4jhnr2s01VF2cNNxqYroM3I6Aeo9oiqnbMQj6SLiVbm
	 Fs++RAJPp+Zsozw5wSdo8Guf/N7XirnF1rFDtaYYTHAvN4M05pU0YkfN/vSeQZ51Dy
	 WogFiDXjJfZAY/COSpA1AMpkInXjCMhQVavqwm012WF0wwoWmBcuCUabrxnhfc/fJ9
	 pcBv88u1kA8+H/+LhROjjevoVRDrZprXZu9/MyD9Gz4Hd6Jm6Mxik0htypX2PfJWJ2
	 mxJP99SlOw84w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B92380AADD;
	Thu, 10 Dec 2026 04:10:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH bpf-next v2 0/3] bpf: Use GCC's __arena keyword for the
 BPF
 arena
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179687580565.2816439.237913146885692492.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 04:10:05 +0000
References: <20261209222629.36046-1-vineet.gupta@linux.dev>
In-Reply-To: <20261209222629.36046-1-vineet.gupta@linux.dev>
To: Vineet Gupta <vineet.gupta@linux.dev>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com, memxor@gmail.com,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, qmo@kernel.org, tj@kernel.org, void@manifault.com,
 arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev,
 jose.marchesi@oracle.com, david.faust@oracle.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Wed,  9 Dec 2026 14:26:23 -0800 you wrote:
> GCC as of 2026-11-30 supports BPF arena, with commit f5701b9ae408
> ("bpf: support the arena address space [PR124974]") for GCC 17.
> It supports this via the keyword based named address spaces vs.
> clang's __attribute__((address_space(1))). To distinguish between
> the two it advertises __BPF_FEATURE_ARENA vs. clang's
> __BPF_FEATURE_ADDR_SPACE_CAST.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2,1/3] bpftool, selftests/bpf: Use GCC's __arena keyword for the BPF arena
    https://git.kernel.org/bpf/bpf-next/c/6cb77df9583a
  - [bpf-next,v2,2/3] sched_ext: Use GCC's __arena keyword for the BPF arena
    (no matching commit)
  - [bpf-next,v2,3/3] selftests/bpf: Run the arena tests with GCC's __arena keyword
    https://git.kernel.org/bpf/bpf-next/c/f12ba71aa062

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


