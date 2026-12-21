Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883946;
	b=jChQ9dtd/LIfmuwyXiLiFNzIEb7AEZHh1frsMFhhRCYk7j2uq3YF9SxYc9OKlBQsDvX5
	 P+k5KYh6MEuOoGmVgD94oXLd5HzOSy988R2q4hTozqLo1juO0fat8UGd9M0ChIBApuHT/
	 BeoE48W6IXFP3x+NvRsCfdcjDFyncSlfpph0WgriSsu0buTXHh+DwqSrwGu1z9Umv09R4
	 0GTn9nonxQAtrIkUJDvtI+qaV5juqA+MdCgv6Vryay9lJB2rWJH7C2c3hgeD/23QAGX5G
	 n0Z/LvyCN94Nbn746LaDdEE5Yb1XkZL6pM4kC+ZwB2c8yJQfJLAbAICaxk8yCuiaiJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883946;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QAzGmlOX3Afh6SDw1XriXvdx3THQxbmwpGSjirA5apI=;
	b=tPhMlkFqpJYqVSOW5aMMqjdQyj77VZ3F+rRNPBTXCn9ovKv+38wp02j2kCjjJnnEkpwV
	 CMmuLHTiXERmu5Buv+Td784BMgskUmyhmnkzaUeLffu5wg1K7FY3U7Ph28pIC4rhRG0yr
	 iRP8Tbs/eAL4BJHWwhtn0soMxoSVXTHvg77GToZ0jNiZsrxK+0Yb4z8lbDtNFSyG9USKZ
	 Tlg7ASisd3sgqwuUp/poWBt2zX1xIHv8PSemR9+E+hWMNcpsDLJxQDsdwYeZKFQcqJNrr
	 DsnPBvo6EzMpVxYAgo2/Z5CAyM9emz66gd30GXNsjOOMY8mi4ZRE8uPMGFpGst233EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIMvrZCm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45F4606A31A;
	Mon, 21 Dec 2026 20:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIMvrZCm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C6A31F000D9;
	Mon, 21 Dec 2026 20:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883946;
	bh=QAzGmlOX3Afh6SDw1XriXvdx3THQxbmwpGSjirA5apI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oIMvrZCmuHfp+c7IrdK+98CkQXQfv68OR1U5S17HkUVxRQ7IkqbIrChcifYiGJUg8
	 wYDtmJ7AQ5VDU4TyQwPcBa6EIR1y8yTaHe95xNSWJ6v13bZr1KYEifQA6nuJ00atCM
	 hgVWiSk59RgThq+ad1PlwWtEaXFgs3dlRvAAVC22h4aPBy3oe7jUxI5IVfwOfzJmb6
	 rMUoSytr/mY8x63+AYVxobN8kTtsQWzFxpE0grlUwwdffRWjOSZmT2Ay748YzqjMC6
	 pGUCunXHoWj8nvEEP7ddIVof4o78HbPE8x3/T2qLs0+zjiZxnt53BPAE8tFmpleafx
	 D+UCLy7mASRRw==
Date: Mon, 21 Dec 2026 10:12:25 -1000
Message-ID: <b935e857a4d24002fd7f4b2f18d6cb80@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Changwoo Min <changwoo@igalia.com>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev, Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 7/7] selftests/sched_ext: Test task field reset across sub-scheduler handoffs
In-Reply-To: <20261221052824.545151-8-changwoo@igalia.com>
References: <20261221052824.545151-1-changwoo@igalia.com> <20261221052824.545151-8-changwoo@igalia.com>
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
Content-Transfer-Encoding: 7bit

Applied 1-4, 6 and 7 to sched_ext/for-7.6 with the following tag added to
2, 4, 6 and 7:

  Reviewed-by: Andrea Righi <arighi@nvidia.com>

Thanks.

--
tejun
