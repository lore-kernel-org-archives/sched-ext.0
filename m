Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536408;
	b=ZitVOTtC3IOexM99yVPd6vOSYDL81ewsHXwymENWcRz888lRm5W2Gklw/pO/sWBWGWd/
	 C4fepwedE9SA85qaZi/h+N7bKyV9mudF/dElmwIFRj2fhp7CecXW3f/SNyoswMAU7Bio6
	 SHZ6ohrQIlYWDuuXRiIatptTV6c0Dej2bzRdI4E8kIBuLP4P0U0O/f0aX/DAaJnNOEFby
	 gfIPN7liYc7O2ZxVW9VCdJBtkazJRH3dAKmCIgdcMYR/1uLZuDEsk3fuk9ud9Ebd3JLOZ
	 Y79tXTJU+NznTj74sRyRloFTCHuYtV2f2ZlgxeKw82hveLRvveTuByqCFsl+C75xNPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=pB7pxorwKaeV0Qp3o/7pzWQUfRB7gBPRkhlJmezuXGk=;
	b=BSOtCRH3GYjo4vARQk6viBx9K43tokh8MxA2ddYvGxy3uZNZJ1CDD5Bsh/K/MauQepye
	 6g3DosgqBCL5nsNYq+p2kBhB9PzdgQzADIZF3J4ORdDkj1jkPHMKELs/Od9BDuDld9Cji
	 PIGDBDs51vI9TxgAOspwguKwXPMob1OyNJDBLO9FbeOEPfQCiPXFi6nxLm6/rB1QE3bQn
	 pnYVlI9virL4Wm7uep4N+gIetFrmBoZkSHCuFO0UiAsd7f7EBT9NN8/ynnXGbjWJCpqph
	 otjhZPCYWkWP2NJ5KzCkxz+tpdQkFHpkSBcM/5xTfU4VfKLApDqovnx3wLVPXJLETzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOYKZ19j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66813606A336;
	Thu, 17 Dec 2026 19:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOYKZ19j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B5F1F000DD;
	Thu, 17 Dec 2026 19:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536408;
	bh=pB7pxorwKaeV0Qp3o/7pzWQUfRB7gBPRkhlJmezuXGk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bOYKZ19jEE9LGs+8XNazGtmK2FMvpd35cYJUxnFmXqpqTkM3f4s+yBFDtdX7zDVAZ
	 ePVwEzsMHKlsQ77e8f4a/kv+s+niafug+G/zD/ou/4+averxH7vWuymq6ogSiLmVxZ
	 Qeg+3/cpGcIuqxp0hD1Jk7T1M48HuwEqqgReiK0HHfmjCI4YZg4TQyr5E3Ny7IS6Dq
	 CGFFoxyWhevxZ+maZIlgjpt0C+CxSATdxLECIQanLZoCNqsPNyMvQ0yK6zTNbe0kDp
	 +Se4i5zwEpRC5PsRBWW9Aleq3txUK0KqkXEMCXE1ghTNx9br7vornT6bntRyMIDObg
	 gXG98ZS0A5ROQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D94380823D;
	Thu, 17 Dec 2026 19:40:07 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v4 0/6] libbpf: Support kernel-side kfunc
 variants
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179753640674.665179.7526611740215110909.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 19:40:06 +0000
References: <20261210203257.11814-1-ihor.solodrai@linux.dev>
In-Reply-To: <20261210203257.11814-1-ihor.solodrai@linux.dev>
To: Ihor Solodrai <ihor.solodrai@linux.dev>
Cc: ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
 eddyz87@gmail.com, memxor@gmail.com, alan.maguire@oracle.com,
 emil@etsalapatis.com, jolsa@kernel.org, song@kernel.org, tj@kernel.org,
 yonghong.song@linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 sched-ext@lists.linux.dev

Hello:

This series was applied to bpf/bpf-next.git (master)
by Andrii Nakryiko <andrii@kernel.org>:

On Thu, 10 Dec 2026 13:32:51 -0700 you wrote:
> A kfunc prototype change breaks BPF programs built against the old
> prototype. For example, 8fe4dc4f6456 ("bpf: change prototype of
> bpf_session_{cookie,is_return}") made this change in v7.0:
> 
>   before:  bool bpf_session_is_return(void);
>   v7.0:    bool bpf_session_is_return(void *ctx);
> 
> [...]

Here is the summary with links:
  - [bpf-next,v4,1/6] resolve_btfids: Include libbpf_internal.h in main.c
    https://git.kernel.org/bpf/bpf-next/c/c32dda23965e
  - [bpf-next,v4,2/6] sched_ext: Prefer ___v2 kfunc names in compat.bpf.h
    https://git.kernel.org/bpf/bpf-next/c/fb54cf39d92b
  - [bpf-next,v4,3/6] libbpf: Resolve kfunc variants by prototype
    https://git.kernel.org/bpf/bpf-next/c/222a47a64742
  - [bpf-next,v4,4/6] selftests/bpf: Test kfunc variant selection by prototype
    https://git.kernel.org/bpf/bpf-next/c/a48e8ea37bd7
  - [bpf-next,v4,5/6] resolve_btfids: Reject ambiguous kfunc variants
    https://git.kernel.org/bpf/bpf-next/c/60c6de221a1d
  - [bpf-next,v4,6/6] docs/bpf: Describe how to change a kfunc's prototype
    https://git.kernel.org/bpf/bpf-next/c/f67456851cee

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


