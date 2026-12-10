Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872213;
	b=jl9vG/uw3c0OPF5LLsb+6lQYwZUqAtnBV7ul9inBaPteEu0M41wGoApbpzBXYwmWUUO9
	 N3vujEmPpSTtQuHKWRk7m/8cOww3egYqXZl25HZWKnag/zBdOKjpaX5otombDR2qpfCtJ
	 weK5/66uO0AhIcq9bDiKQ8+lpQNDdJtpTL36bakjxVH7BMJeU1Xta8phPIj2lKxwnXsFP
	 TJ07WqxUg74+2u2GC+rcj1EpbHvGZw6j8oa3j11fEsHp78XZKYhVo2IgZB1vGAP8QEDRB
	 jEjxNi4rJK6zS9z89xeGNh13OCNdLg12bIVzfPC3+QNQnXeDdvnhnjSr4mwLq2jlXUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872213;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2yszxzVTRzQdVvTBfSQIb9YQPeMgGI2zkKSxeWUGhrk=;
	b=vTwXYl/kPrAYqT0hVSkiBtZ0o/ImTEsk3gIXHLwNzFvOjhfB11erDuEk3upULxQV6owS
	 XptiyG7arOH4gv0S/r+4SwxQoWEeyE3D1hWw1sU7sJ9zKz1if0GD6WgSm8xrdzDIPr9K8
	 xJZK+AW+vZm+fcTSSD1+iKWQPuXIbI1eIBDiB1UFksoR1eEq/T4AvTNT9xd7za+Gxk/P/
	 fFdPydd8y99sLCh+tg0diEXFesdH5T77TbdQVmMPpCJSfkiuyyiBV/gfJM669Z6QYVVQx
	 PPx6MK+tFOTs3vHld8+75gwbsMBifua9SpUoIA0zW25vAbmA7bBzjzzQ2+8n1GRM5/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2XYQsKd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C40606A31A;
	Thu, 10 Dec 2026 03:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2XYQsKd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A34281F0092B;
	Thu, 10 Dec 2026 03:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872212;
	bh=2yszxzVTRzQdVvTBfSQIb9YQPeMgGI2zkKSxeWUGhrk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=i2XYQsKdIy4y5c861YBB6ng27N3TsGklXYjW4DgiRjpmP5W8gJvTqC9v4CnR6WjHP
	 Vt3poOVAWopKm/e9EpCt1IFg91p2NBvDp8fmPNEK+jKH018mXTtEM0MD2WTboa3xgZ
	 o4L0YCUG4lf1jTU9i0d0owB52M1rXh/jIYPcA/nUgwZ5KT0lRxWVtAjW+D3g9r/O9D
	 vlt7omINnt+8nbDsHc/+iTGVMV2iEdfXT+lDT2R2Y5JpxCyWUW31OExqOl1FM21MUb
	 Z8VI7Rz/xIaz1WjIcUCchLbLvmvU4HfUCJbuawL8wFRTtKrz4YD7c5cpNcb7ugxt6T
	 VX0l0HBdENYXA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B34380AADC;
	Thu, 10 Dec 2026 03:10:12 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v4 0/7] bpf,
 fork: fix use-after-frees on task pointers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179687221114.2793291.6741615734093784385.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 03:10:11 +0000
References: <20261208195337.14861-1-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 Felix.Kuehling@amd.com, riel@surriel.com, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Tue, 08 Dec 2026 16:27:49 -0500 you wrote:
> Hi everyone,
> 
> This is v4 of the AI generated fixes for stale pointers in task_struct.
> 
> Once a task has been released, its pointers to other tasks can be stale, and so
> can some of them while it's still being forked.  Patches 1-5 fix the kernel code
> that trips over that, and patch 6 gives BPF programs a safe way to get a task's
> parent.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v4,1/7] bpf: don't let the task iterator reach freed tasks
    https://git.kernel.org/bpf/bpf-next/c/7a5b6f89ebd9
  - [bpf-next,v4,2/7] fork: make init_task the parent of idle tasks
    (no matching commit)
  - [bpf-next,v4,3/7] tsacct: don't read the leader of a reaped thread
    (no matching commit)
  - [bpf-next,v4,4/7] drm/amdkfd: fix exit races in kfd_create_process()
    (no matching commit)
  - [bpf-next,v4,5/7] kdb: don't read the parent of a reaped task
    (no matching commit)
  - [bpf-next,v4,6/7] bpf: add bpf_task_real_parent()
    https://git.kernel.org/bpf/bpf-next/c/fc489ba89a32
  - [bpf-next,v4,7/7] selftests/bpf: test bpf_task_real_parent()
    https://git.kernel.org/bpf/bpf-next/c/f3e0605bdef6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


