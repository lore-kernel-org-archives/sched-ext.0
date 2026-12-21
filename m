Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887826;
	b=Wt5ZhDwaeXsgj7F2gncVDgXHV7TJdCqe90yECts9ze2+r/drTFdA4vxemUSC7cw7CCcF
	 MbILJ2ACxfWbzEYxuwU3I0Zun4BeN8iAT7gtPuuMWeGfXJ7IZ06v29+COkzhbb1JjyUBK
	 RVP10j/qrNhOHVr5IdxMQw8A6zdC/ZDxLc8m8OYmzw+Ria/fN+0HmFW6cvvZXjskrvFki
	 oR4WaIZxBIWB68Hu//8TEgu1FMQSgivEoYSShZqn+em5xrVijjVzVhC7DBNdJRG16r/v3
	 XBfBeDYHdPpKKtbxDi/fhO/m3M7MYl+fWP+zrnBzGiPsAqckqgX56FgO6pfcjNwZYdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887826;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=Cz0J6cpuj0hij3QDTrd53vgp/RT4DElTW34I/rYSHDc=;
	b=ArAaE14bc4GbStPnHZjLYsspYayq+LU5jrf92g9S5PoLrkIi8TeUgSMTUees7uTa8G1M
	 FtrL3D3DHwpOsdLp3NKdFzgtair+mzwMpmyFw4NoF8Z6GxU/6Fw98XWtWzfjPTlnsLC5B
	 dgQc4mdzdApQ1Sitx0bYs8vlLi8lYeQwkYsRXZLrBM3/LJO11gHs6g9e2lgTVKNBpCbFB
	 hqYRC+5YEeMx4aNtUCvWQpU8NRGs1dcsVr/mL7tPU/3dvbN6G6A8DWhcdT/WpnykM8AjO
	 B8vLC5LWU2U2YkGmJhufjj1M4IVHAjocOAIxospcBsGHx1CJBT3evqGyy4B1Vi7RFRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEfdwpS1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63126606A31A;
	Mon, 21 Dec 2026 21:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEfdwpS1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C93C1F000D9;
	Mon, 21 Dec 2026 21:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797887826;
	bh=Cz0J6cpuj0hij3QDTrd53vgp/RT4DElTW34I/rYSHDc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=kEfdwpS1NNXrji74+UhRMWDWDga8ThMPG5iVh/qyWlvyaTjLtZ2NaAQzqSSLUYDes
	 z5YI4QQnTDYn+VApWqZ1McSpwAvHT+zvVziPDChecASkNit6RtLfNYj6ndlgqdwmMk
	 vEmEgcRf8CsvzaJyWK1gNTGmQ/uNxZ6uKnSG9lbDtAcXIATs60SbC3R5T5FBf2mBGC
	 FgnUJzTuvBLnpKged7lcDVk7aDuQJqo6nKFB/X2QtbWuU0rujdJ/wPIl7D/Oubm1u8
	 1hK3BOsZ3soAih/vfJiTWRQSyithg+LKtJi74yuHFx0yWEbAJb+B9CzH/kfqxPG0Lq
	 tzw5pVlsliUGQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32BB53808236;
	Mon, 21 Dec 2026 21:17:06 +0000 (UTC)
Subject: Re: [GIT PULL] sched_ext: Changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <40ebb1d471935cf59d60a0ea567f22e1@kernel.org>
References: <40ebb1d471935cf59d60a0ea567f22e1@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <40ebb1d471935cf59d60a0ea567f22e1@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tj/sched_ext.git tags/sched_ext-for-7.5
X-PR-Tracked-Commit-Id: afaeb6719b9a33b248254f1fa849dc2b87529f2f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0d1d3648e7331692c29f62632422c39d9555fd85
Message-Id: <179788782489.405509.8190612928290149410.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 21:17:04 +0000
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

The pull request you sent on Mon, 21 Dec 2026 06:58:10 -1000:

> https://git.kernel.org/pub/scm/linux/kernel/git/tj/sched_ext.git tags/sched_ext-for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0d1d3648e7331692c29f62632422c39d9555fd85

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
