Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862711;
	b=so7MUVg5Ug0EKV9DmnRo22PcthnSQaABMIBE+idOud2XtFPkcLbOurp97stRj8bzPkAI
	 XHQFZXM/IxpMvtQYMjjNSu+c4VagYqnUty7oJTq76s8gpn63Yy7a9oBY8zmGqfXYzkVS5
	 zr9vPpftyssEGcXIYB305bzJWl7r6LPPw+VR3q/QnyHh14cpIicYGKL2SdLqGG+Ew9oOJ
	 VW76pKHAaazkQzWgiFOMo6yuRihbLN0f3ZCc3GNjgmEW7xwmsI/j3LCiLWpuCee2JqKgy
	 0SCVB4whKX4zv8X0IzywOWfOF7W1oO7BZ0duzUIYmEuQqIE0SW4YgQ/bIVOAq9AIhmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862711;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=MTvcV9V/VqAAUxyRGjhEZtLY+WDjtYrRvK5rY6YL8SM=;
	b=CHf7WbZigptigGwZuyGQe4qNCFpFOVv0WAyOgYYES9+CZNugPBEo6L7dB4XwVIT384r7
	 3a0wE+q1AuMxDwtLnUh4tyFw0cBvU2PrDSVSXrRbYk7giY6DQb9AYnoATaf9JoC0y0QOU
	 WMNmxl//HDT7sj4lsr90InLAhO8xt1ubFWFn3beieKgcQbzCCjq8SWjktRqgNDDj6C1LI
	 sADcjhPbGNCEtheQxRYOUU68f09J1OsusgWEhuRz53yQbGD8OQqkefecPnE4o9+KPm3mm
	 iJ5oYGaHmzLZmwncSFj/1sfnzBNc6kICrGz9RDyposR9EJ/pXN7QAOsC1/OsTKyivVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANPSbmvm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C17606A31D;
	Thu, 10 Dec 2026 00:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANPSbmvm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0CA41F0092B;
	Thu, 10 Dec 2026 00:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862710;
	bh=MTvcV9V/VqAAUxyRGjhEZtLY+WDjtYrRvK5rY6YL8SM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ANPSbmvmJo1VOi43Jeh83zx8M1DkXKPIfCxdsylRMdUGJkXhF0+m+rGSXr2u1XwN8
	 RzxJyzN46TocgnYGwBU3WMWisZOi1l7nVO+qOvil1SpaZuge6Tfet0+RqJegqRp/fR
	 iXkmFdWT5ioz43WK07BW1tEE95HM72JnmJg3Li05acfrGfCSgTjhRvycIuAblW52T3
	 RAoiZPvylalK9MaRG/8xbephWQDjGs882s7TVpwRezy3jvKCGIZyaEvA39VHb5+TRt
	 01BWLtP24dYArq0GCyt5wYU8xESmatGl0ZDKIkAT2dieJEBv5Hz0ucsCyYRUOGUCbl
	 aehbUvH4zE0nQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3EA9380AA52;
	Thu, 10 Dec 2026 00:31:50 +0000 (UTC)
Subject: Re: [GIT PULL] sched_ext: Fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <6276fb7baf7a4ab50e0e717d781fa512@kernel.org>
References: <6276fb7baf7a4ab50e0e717d781fa512@kernel.org>
X-PR-Tracked-List-Id: <sched-ext.lists.linux.dev>
X-PR-Tracked-Message-Id: <6276fb7baf7a4ab50e0e717d781fa512@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tj/sched_ext.git tags/sched_ext-for-7.4-rc6-fixes
X-PR-Tracked-Commit-Id: c65f28c86c4b80643df67e5835c2f6fc3e9dbefa
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 1746acc780bfdb79d27e0dfbba66c6a737d89396
Message-Id: <179686270934.2720135.8357787732174535226.pr-tracker-bot@kernel.org>
Date: Thu, 10 Dec 2026 00:31:49 +0000
To: Tejun Heo <tj@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Emil Tsalapatis <emil@etsalapatis.com>, David Dai <david.dai@linux.dev>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Wed, 09 Dec 2026 13:44:37 -1000:

> https://git.kernel.org/pub/scm/linux/kernel/git/tj/sched_ext.git tags/sched_ext-for-7.4-rc6-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/1746acc780bfdb79d27e0dfbba66c6a737d89396

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
