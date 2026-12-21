Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871089;
	b=lkN3kU1HoO1AzfMIPtnZbfnIjpHGqZ+xMj8ojRCVSiARBouQ/ECqDBHyjHSpcCnZuBx5
	 GBqD+CFO83GAuTwUIZZvgFfMVIQwOr4IkzU6jAZGfYw8WbnGjtl4VhhKdUVKPSwgkCmJX
	 Ogvfn0cdVhxTwJaAXQXA4GAudgcRXdG7YlTysrGOCHngYoMERRfrgVFGX3Ij2cJHwEuMw
	 PLU6EyRvXHYQJYJsQtmkr78mXMqf83ys8MXZ+FoBk6sbthKwOSLGk4RwssBh1jS2vnnu2
	 mjkZVGWD5Qc0oCaEhCenIBheDxGHV4ARvvHv/eW/OcwbVnZARtmKbRb7+7cih1IhnsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871089;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ot3GVQB+mgGSFyeobaorARLBpMkSlbX5TVJiD5a1QRE=;
	b=dKVJbavearGmYGYUjSm2vZ+VQ7r7WKzIke/R3IRnkvhXagOfyCd3l7kcrdx2KmnNJyzP
	 BJgInq+fH33ElDDBEV/3yvoQEZtwQwp2WSxE2iStGqLD7oi8h9S3VNtIQL1r0J2hMFurv
	 vPFEqBy24OyiQv25f6OHxnMUpW92RQ3lrkuSU7VGanmrPK5ljHunYxkkPZGYuLKhd2TPE
	 cco8skFaP1lEL/vx6d0HtJyk3epLPmUCyZsBZrGocW0ngcgozJpGvi/oQGJU4BPwB6UE7
	 ZgRJQi8KfqL5WvL2OJwTbFrtUnCVZ/rjEQJVvN56ehuDB7O6ebSHn8fDn44+qMfDR0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ld4SMp6f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C6460A5BE2;
	Mon, 21 Dec 2026 16:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ld4SMp6f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACB4C1F01542;
	Mon, 21 Dec 2026 16:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871088;
	bh=ot3GVQB+mgGSFyeobaorARLBpMkSlbX5TVJiD5a1QRE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ld4SMp6fau8TFuexjtzCyIWzSgzYRNbs6TD+yGLLuAm1PWEBWxfYa7zDGJr5sTqF9
	 EVsgugAUX3Y3DWesLfXm6MvJiQ/2rkuJNxW9+PmMoahW6DtBFnn0+OE2xBk62b6DBa
	 uL8GgDY6ByewTNT9uvzaWeSiyMOokdubzWy6EMmMNTFtHUApfJEtRxMkDBRDpB3sOw
	 Isbctd1+yVtjbE9UBGQ4CbjjW3AqUDNk1fzBUArVimeHrBPRSTBN2BLjBRQuDtKdYm
	 AWr++npNJ08CB1idTgERqihj/LDUX2RVCABkx8eI/GN9GYUpUVZmAUFdeDgCRWXRXn
	 WPRSeVnmvcdFQ==
Date: Mon, 21 Dec 2026 06:38:07 -1000
Message-ID: <e4ffd0e239ccfd8d76239fe536942aea@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: =?utf-8?q?=E6=9D=A8=E6=98=8A=E6=98=8E?= <yanghaoming@kaihong.com>
Cc: sashiko-reviews@lists.linux.dev, sched-ext@lists.linux.dev, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com
Subject: Re: [PATCH] sched_ext: Suppress kick irq_work when !scx_rq_online()
In-Reply-To: <cd731767b90e2168e57f6f8ae0389d8c9942982b.e8fd5347.5935.4a29.beb0.1996f2557aed@feishu.cn>
References: <20261216054940.3383549-1-yanghaoming@kaihong.com> <sashiko-outbox-272263@kernel.org> <cd731767b90e2168e57f6f8ae0389d8c9942982b.e8fd5347.5935.4a29.beb0.1996f2557aed@feishu.cn>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hello,

On Thu, Dec 17, 2026 at 02:57:17PM +0800, 杨昊明 wrote:
> Yes, the v1 gate could drop those legitimate kicks. v2 therefore changes
> the gate from !scx_rq_online(this_rq) to !cpu_online(cpu_of(this_rq)):

I'll wait for v2.

Thanks.

--
tejun
