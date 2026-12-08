Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749313;
	b=RL+Xs1L+GkU1DGsoHdxuZRHw4eiMouh6Jhez9DMnTUjix19iDkIs/lqtxu/1PhCeyyw5
	 UNHodz3uFCRXrhQlv5zxrFtt3NiKVVhEksKl5M3MgFaKDBetYLXmwf/LEskcdRygp8k9G
	 Gi09jtJ55gE14BoUIqLOIR8smA1n7H1U65+TY/tnPucF8ILXD8Pk1UU+TJ7AnohcRTyuh
	 1FH9Hy9g7ToVj0RfDibje97FF3hfQID/mPNhzNhBxa9q6Q9Be8nBeEx/2ikmP4U/x1RFD
	 mBCbOMA1H0j9EvWom7CiVKOWJ6aDKFFSTi1cgqgo7eEBC4S5J1HtrjrmUSnD+fNuNTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8ZIVdLS5lTK51e1kIWA0DENJO6Sx8YTG8FDOI3t5r2s=;
	b=XsDHcXBsYrlK9QkkbjgN6zuBgMsUwMHTKc//RtbGc/TCIs8sHMlGXqiE6Sw61LRUw0M9
	 CcXTa/0wmUAaR+ftpEsVkP7NM0bTCJmv3mzdk4hF6695A+JmOlGb3ABPR0uBUHJ3IplLg
	 qia9wLBi/J6u6SpMatjTNf4doxM0/LMMrseV/M6rJyYfPGtA/2D3Nbbg0gT8p05xTEwnb
	 DfPMx7AyVpPgAysWtGPaxI551y069UarnpFzHuuBdihULikfV4RYNtDBCz6clCiMRJwzF
	 onI1MbHSLM7rQgqcFNsZHy8A8BmISJC24fDNe/9cVLg6LKENjgsQBt960DWuAU5eZdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gK/jiKsi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5922606A32F;
	Tue,  8 Dec 2026 17:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gK/jiKsi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29191F00A04;
	Tue,  8 Dec 2026 17:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749313;
	bh=8ZIVdLS5lTK51e1kIWA0DENJO6Sx8YTG8FDOI3t5r2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gK/jiKsiXz4NgfDqzKf5OqqO2ptulpefbI9MV28tzHApEA43UCLqq0azdWUJkLT5q
	 YgG2OTdzskpVza/hldU5N+EZqrzDmho9UmEVUSFTY7vEX5su4q3fs015wUeZbAYpLs
	 UsZLKPxcPoRrtAY/szwLvod1tpm3LQTN9/d+8HXOE6R9b4TCR4m+SK6mIz4WEplFJY
	 bmLfN7E6vA2XvZDj5YiavQAaB4/ppUzaGOGc5aVl2020jpZKNLOcRkPtCJwfeDEUL/
	 pH3oNaXxUJKqCUSRZHQdgxm/KNEr5rqPMGD87KkqYr0qDeaISNTknuDNyEQ/w+5DYq
	 MZR7kUlr1fNkA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Tejun Heo <tj@kernel.org>,
	Andrea Righi <arighi@nvidia.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.18.y v2 0/3] sched_ext: Fix this_rq() assumptions in dispatch kfuncs
Date: Tue,  8 Dec 2026 12:01:23 -0500
Message-ID: <2026-12-08-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208120928.224840-1-jpiecuch@google.com>
References: <20261208120928.224840-1-jpiecuch@google.com>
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

> Upstream fixed this in commit 3dd52416e44a ("sched_ext: Fix this_rq()
> assumptions in dispatch kfuncs"), which landed in v7.3 and was backported
> to 7.2.y (6d1890d3c613), but missed 6.18.y

Queued the series for 6.18, thanks.

-- 
Thanks,
Sasha
