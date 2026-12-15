Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372579;
	b=N/WLYFEdNg7wHW8jD6XJOutJ4wYFjxDmud9v8hw4ari+5DFWrL2BfnzCKoBBZFoBVa8G
	 52KQ8PQoOJ4gwX31OE2/1PZzNv0/HhaDJUYEzlOX1+KYq9B/tYssvTA/xwepjtUnIqqn+
	 Th6EaMfTTpmtNEoz/Gd33FEqMSE2TxRxiVYh1WcnNtkcv93lGrnJWQSUtC19wxq/GTUGt
	 Ypq96CVQhQgym/b5vbVIeVWPzd5X9XwB88rptlozuA/ZpgoQYOUfkYPJykVlo4YgVmVQt
	 +yI3CnYmrthoniGQq65LhQFYhKumek8BmMPd2fGBoMbdvfm5ehNoospl975hSZzlvGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372579;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HT9eNEr7uzlEIBoa8RIFAxrZtq3167jYeRPhMzcV5xI=;
	b=SXI6rV9vy44GJqSUloF0fjfWbpzUwh7s8dBg8bfPLhUKY7GDR7HeL3PkGnB1esV60HW6
	 We5skooZyi8D+P95TYh9zdIb2xfiWoec77eiRpEvXK3qBgo7RYU00h0ZCfkwpNQ6Zw4tF
	 0oec/F44ku5XrrGNJM3JHOz0jT8LVMtN9BodbO2SAmAKhnavXiPyWeKmfFgHKQSVHd9ub
	 cSruJ4PlPqCrEDystVs6Fuh7tZAOUBBJ21+cVt2tsgsxvQain3o+7IffsyMRFd/uHlY84
	 yD0/C3jNJZy3B2HVVZzOnE9yISLHBIYlwPZrefwfTc6QB4GBPox49qhFlOAde9tTkxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDAmbnql;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8F4606A31D;
	Tue, 15 Dec 2026 22:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDAmbnql
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086D81F00936;
	Tue, 15 Dec 2026 22:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372579;
	bh=HT9eNEr7uzlEIBoa8RIFAxrZtq3167jYeRPhMzcV5xI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JDAmbnqlnRDLS7uudidJstanscHqror1nM8l6Pmyn+RIbrmnTo65FSJqHkTt6B+7r
	 1iFQtBypJ4mTC36bil+YCPT3TML74owxJyfRyc75gfyshitz8E9rxTgrEjF3rV6VH4
	 OiR3c/d7PzBpXL4vX0SPxNIuNJrMKz1J7QuydcbUWPXEejaFT5TgK/JRz6+8WnVH22
	 Lhr+E3Vz8Y9FUfq9knERBi0L7qln3oqKchG0qascZ9VqfoZ05u2fqvaRETgli/v02t
	 xivJr995sXxLM3jwWeEwgA5mMa4AQG6pNa3MUXLr01xcgpVXuRrp4Ahlz6WD6kTfgH
	 L1n+YPudRDsrQ==
Date: Tue, 15 Dec 2026 12:09:38 -1000
Message-ID: <9eeaf4acce23248536eb04a0b7e33001@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Kuba Piecuch <jpiecuch@google.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCHSET v3 sched_ext/for-7.4-fixes] sched: Fix SCX_ENQ_CPU_SELECTED for queued wakeups
In-Reply-To: <20261130130447.2225810-1-jpiecuch@google.com>
References: <20261130130447.2225810-1-jpiecuch@google.com>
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

> Kuba Piecuch (2):
>   sched/core: Preserve WF_RQ_SELECTED across queued wakeups
>   selftests/sched_ext: Test SCX_ENQ_CPU_SELECTED with queued wakeups

Applied 1-2 to sched_ext/for-7.5 with the following tag added to patch 1:

  Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>

Thanks.

--
tejun
