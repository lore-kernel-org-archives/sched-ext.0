Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408913;
	b=IjeJApnnnW2CZl55xuxTVBgOLjtKK5H5VwRAAxOdxHYxhQBwW9PFQkFkzypRPGeatR+S
	 n2ADbRol7DxXm+LHn3J3T5LipNhZINJGFymoAHJT5mG75cQaro/xpfuWEHMtlRZMzNARy
	 EwjSxElvU0RyR61dOxwMOtqGYjqhIYoy0TZA6/3rq/+EXx+irJDXOYqACDqSQgVgpI8Dn
	 mzMvgDio/uzxe1G5j0XqJe5xAUnR7xwyqDYUSgbeQAp08kuf01ilOJZnwA4tsZFQk7Uaz
	 zhr+XtDJ4PGu+vDxzIPmHOryoOXKDMC4xzUPXzFIHIkeqpYfAuZhHJJpIkcxvMu0OmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408913;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ei8OhFeqLIO+WrVeDni++2ckJDnviIkXBHpaIx16h88=;
	b=qwLNgqM/fLKHAXaMkVKVvgFVn7Ev5zNY3nU4+Usk1TSq9h7bUYUspPX7lVUqccg0GdzS
	 oFUfIh4mgc006Ay13KxnwKAWk/L0ULjzYy0khImPNbS6QvDnGXJMSgRFFQGP+HlfbBZ0P
	 X0k1+DzJfeZeCwlMR0NOTD4+llMpAYuXJtw5KcGQo3b8Hv6WYfkWhoSv1/Cjn0I59naCG
	 szLhKnkwpZBgAVoyzsb46wVfjs3Ilo+idWXINdbpPFXOSI3REgTXZ25+/rbotpXSWtDAg
	 vpj7O1U80maZAeUIq3sweebqbQHDy0+F/eZDrYQXZigt3nY2eXkQa5bVpfEGXh+L/Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEeh3iez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C02360A2638;
	Fri,  4 Dec 2026 18:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEeh3iez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27EC71F00A06;
	Fri,  4 Dec 2026 18:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408913;
	bh=ei8OhFeqLIO+WrVeDni++2ckJDnviIkXBHpaIx16h88=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=CEeh3iez3uPj6osY1T5Zyl7SqShAlHkotOUsBeSm9LREbjNx6saRsE6Dwd+jOGgA/
	 284FeGUzryBoVivxsQqCutOUUj1gajvrCB/AbRnUhEeDHSgBJog6c4ww/0m7icw+z6
	 a3W6zkvZgS69YCDCtACKrcJ8GY2jPLs3XmvCrKELc07x2iQHYOHreVR35mq2k7Vw57
	 FzdYtxdXAmNeDsa1/EZ6ITIvzqwnIBrnhs7QC9J0mQelloQE0Lhc1L3BRbZ+F91tcB
	 ngWcqrykoys3NMOY/1lctrAGgxAyQv+A2inOsPnKHfTHRV9t68+ngm+66K74mhlhTz
	 q0/FYyzolvhVg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C8F73808236;
	Fri,  4 Dec 2026 18:28:33 +0000 (UTC)
Subject: Re: [GIT PULL] sched_ext: Fixes for v7.4-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <6d3898fd23bd2d67f573f5dc5018094c@kernel.org>
References: <6d3898fd23bd2d67f573f5dc5018094c@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <6d3898fd23bd2d67f573f5dc5018094c@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tj/sched_ext.git tags/sched_ext-for-7.4-rc5-fixes
X-PR-Tracked-Commit-Id: 82cd5232be43ff25236c47d7c9126b3f0777359d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 1f9c740f15dae336d5dea23faf51e451e7e9f55b
Message-Id: <179640891176.1800517.7119481311790345509.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 18:28:31 +0000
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

The pull request you sent on Fri, 04 Dec 2026 07:11:50 -1000:

> https://git.kernel.org/pub/scm/linux/kernel/git/tj/sched_ext.git tags/sched_ext-for-7.4-rc5-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/1f9c740f15dae336d5dea23faf51e451e7e9f55b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
