Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954798;
	b=kZV3aLEaHBMs1yDygRO7dI3annIKbyhsHRTMIPcxTgVzFBs61eUXT+1zxgLgPJ0APqO4
	 nkRZxn5BvkzjDdq67ytSMpwuRLqIn1SHY7wB4KTlsh4dXnoO3b27wG4Q5xCCzQ/qFiZIK
	 FvWpgnyOomTfMIwVB305a8eZujWxKd/LDK60Uenvtp9KDQCf8Nsecey26s0daJbigRKGc
	 mDwL1oez3BR8krCXlN5oR7/NKl+aqypJoYHdJWuu/PqGLpqzaq1Y4Bck3yQdoWt6RmPOR
	 7zMyLuAdHiO1clfhjfknk+MOsKFODTWP465xY3lmjAGAnx+7cxSJzdHyGVTaVBd5ytQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954798;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Y/NijpdvIswVspht+Cnfp0Z8wFQqBmnd+h718BIUmAo=;
	b=FM6LLMoRCbUFpj6Vtv8VQ5yepPG0Tf2WPVUEuYFVt9dtr9cNoSW9IJOt5n4RshRyq15G
	 qYcIU5mS/VMaqfi/3dVxFrRrOG1jeUws3JgVQDPxa7WPJ1lret/olYbzZ43psOxpF5nbx
	 vrPS7oF95jdkwbAdxrSEBCvLpj7qjsaMqtF2A1K6b3y3Tfo0709bfcXadCYKk43e6nUgp
	 R7+X4RSDt0tAv2Nv1rW5m7FLVddL0nqxIjS0AYv2DuOxwdRsf/VkG7NOJsqL7EEDFEZE6
	 zyvGsK21P5a8fgSPhUgT5xkKJlc0UsvlD9S3+5imgIO++09/9Qm6VS3gRs42/lX7AvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Cv5c/iTu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2245B606A334;
	Tue, 22 Dec 2026 15:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cv5c/iTu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9241F000D9;
	Tue, 22 Dec 2026 15:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797954797;
	bh=Y/NijpdvIswVspht+Cnfp0Z8wFQqBmnd+h718BIUmAo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cv5c/iTuI0hVTvGmEFM30wqM15+GEzPq63i0kDn5Yl3AUb3InUqP1b6RXqFphj1V+
	 oQs5meKyFTlJpCHNtVFlKtDHWrg89RAAECwnkIxa/Nq5yzP5/qGGFoyudeSUKF2Ovb
	 aM4cBIdnx6r+NvrpXwaGha3G2AHylq8cizqQ246YCzY1FSAlPn4lVKjlTjAPW4iBLI
	 UjxibXK6pihvqluZFoMtQfJ44XCuKnyWQB60hx7VDRJvq5uoRtI1tI/Mpw2IL8ub72
	 +aIqqlaqCv7rGHOInP2/nd4GB+M5QA6osT4qrYxvqvI1Sct441wV7NtYDRs7q2yWCx
	 v7LUR90mASg3w==
Date: Tue, 22 Dec 2026 05:53:16 -1000
From: Tejun Heo <tj@kernel.org>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Barret Rhoden <brho@google.com>, David Vernet <dvernet@meta.com>,
	Josh Don <joshdon@google.com>, Hao Luo <haoluo@google.com>,
	sched-ext@lists.linux.dev,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched_ext: Sync cgroup weight when disabling cpu.idle
Message-ID: <ayqc7HXbXq5ZlAbc@slm.duckdns.org>
References: <20261222063641.340607-1-keisuke.nishimura@inria.fr>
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
Content-Disposition: inline
In-Reply-To: <20261222063641.340607-1-keisuke.nishimura@inria.fr>

On Tue, Dec 22, 2026 at 07:36:42AM +0100, Keisuke Nishimura wrote:
> Writing to cpu.weight updates both tg->shares and tg->scx.weight to keep
> the cgroup weights of CFS and sched_ext in sync. However, disabling
> cpu.idle resets tg->shares to NICE_0_LOAD without updating
> tg->scx.weight, leaving sched_ext with the weight from before the cgroup
> became idle.
> 
> Call scx_group_set_weight() to update tg->scx.weight when disabling
> cpu.idle, so that it matches tg->shares.
> 
> This issue was found through random testing. I used coding agents to
> help write this patch.
> 
> Fixes: 819513666966 ("sched_ext: Add cgroup support")
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>

Acked-by: Tejun Heo <tj@kernel.org>

Peter, how do you want to route this? I can take this through
sched_ext/for-7.5-fixes.

Thanks.

-- 
tejun
