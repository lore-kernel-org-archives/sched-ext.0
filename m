Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278973;
	b=xq6mUsQF/IM+TdBxqEAwQrb/LSbyUnia2/AjdD648R50t35kSeluxyvnsxbaDQS7mGMp
	 zLZRxHjpepDr5zuTyK3yxbtrs1pFPeNzH9U2eB3SfCuYBVq2AQjkUkJe/gndyuR0MUh2w
	 TCVRtVQVJPedOlTllJKjzW9Lv+1kRq46ux0bzfZDWY1Da/NuCNW7yewBVvczs5v5//oyl
	 Nc5+13GfVcTRr5aE1v5zTzjaKUXqm85/2S/ctMwZUBS9DwssfyDsxte3PfumJfV2Yxwt9
	 xd4/OVLYZUoN9ies1YYMn/DL0Qd2EdIPWpgwu7yQeaIpZEZnF2nw8w1+ftbpL8IS1lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+lKls4rWDc8Ys0LPWaWgcMJLDeZqpKdVh3usmH94zlk=;
	b=kLikdiX2MwLUJ758ofQspGiwt4UvRsffzTTofiF3vAHFUzvP3n6Xi0dEKMEFEmTMWcEr
	 jwZMOeaafV/IOzGYX2roOdW0FPDh8s4EN64eQi/Z6SoyNX8Uq9/41V0TmSU37Na3vUa9a
	 JOG2XDupm1Xlrhw/BTNIWZap4LcMlcXFOPphsIVqwkgRICIp7+bUhnHrrHg0RCP2stu/+
	 X6/GdxCkq2AtP3yTKlxhzbqRGeYVC8bipwJOQA2t9b5YUJgLiPE2RHqa3kmBExe/ui7/X
	 qqDd6DtNOWeVfHlQnJrspI8zKzMRDLRg83fhK93Aa2sUENgE3PKGh8TAjNZ+/VbgKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNPMaDbA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5DF606A31D;
	Mon, 14 Dec 2026 20:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNPMaDbA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69E271F01564;
	Mon, 14 Dec 2026 20:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278973;
	bh=+lKls4rWDc8Ys0LPWaWgcMJLDeZqpKdVh3usmH94zlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cNPMaDbAHSw/0gv9YWe6ra++HFiSELu65Zgewahp9TqcuCuxxsXFjJry9K5i+ClrD
	 N2NKxH/Pi+tBjZdqukph3TORNQ4RbIfGFTttc4glPuG+BrZP09XK2oxcC0SKHj4fn1
	 ZP0xgxYG9ZWIyNY0RtVtjhMUVE9viJVhbC9nTsvRBPr9ETvh931pIEMxvZjcovJP6e
	 Kl4H1/m9/GO8cQmmtCurQw6w/Mbw8f/VKkWnRPWjjA2YvpItCzJfSycYg1pKxdcatV
	 RjBl3S1fxNNyUiqvgGKGr1DBeBZT4P3YOVPYmfLCTYnFLspO+hkb4xHijaoNuu55lJ
	 19BuxiRJFy85g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Kuba Piecuch <jpiecuch@google.com>
Subject: Re: [PATCH 6.18.y] sched_ext: Drop unlocked scx_rq_clock_invalidate() from scx_root_disable()
Date: Mon, 14 Dec 2026 15:09:14 -0500
Message-ID: <2026-12-14-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214142726.3217537-1-jpiecuch@google.com>
References: <20261214142726.3217537-1-jpiecuch@google.com>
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

> scx_root_disable() invalidates each rq's clock before taking the rq lock.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
