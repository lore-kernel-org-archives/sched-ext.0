Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089654;
	b=MZ8+uL0lmP+MOsxKRxo8s4xwqxdIJ6zaAPgHghI18TtkzMQbGgXGOIEGNuseiLwaKwUN
	 1Lkp8VOhgdzapXfXOXVLfjazTqEIqelh4bkWN3203JN7s18Qb9mgWT8KJroOXULEcAeUf
	 6MSNUlGxREylOYROJZ9nkqweRTwUZJzDqEU7gv9zCVxHKwksSR7mZ8hVqeA5R9VnTy3tf
	 KpVGdJuLWrQPn17/rpX9bqQx8E9vMy5StCLVDYFETvXgG0vEqG5MxUBh2sAJbk9oNNyXI
	 3BkWqGrxPjKAfKQRFir35B23DzdF/jzSRyU8qiSBywE4TeEOJcJrmzS0UnuG+QQbWTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089654;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=g8oRdUIPNrM19I+aRr6Xrjnpls3CINQLfjEu+H+Ojoc=;
	b=avnS8Jsj36dbNAbCQm2B1ufe5ZfAPz3llUDPfYybwZY5D6X6EP1CvgUVEDw7z6H6Tyk1
	 biqCPel63Oks3RvCgYuzkVKce5ponuhmophcE3UFXSskjVDtIBfFEjL9rI34w+H+BR/t5
	 nJx2/ms4TpBB/bvZ2OTqSXieIZQFYO8rLIOcbmOffNL7esK/o6rRvzkrms2WBeoAmHkYW
	 GurjJFw+x2vnQe+vdO4Om63toWYx3TuSrXFsnnPJlwdabkv/+0MJr5qJ4LXufkKh4nTcb
	 9xdk4BH9L00f4TBh3mUPI3SWDJHLZ9ePzPBGT4//WkptPvxwh20hLgxNdwNBY1mEXNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWa7W3GM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37868606A31A;
	Tue,  1 Dec 2026 01:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWa7W3GM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93A3D1F000C1;
	Tue,  1 Dec 2026 01:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796089653;
	bh=g8oRdUIPNrM19I+aRr6Xrjnpls3CINQLfjEu+H+Ojoc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DWa7W3GMVzmv0pJDI7u+ORTY734u3CC2aV5XMP9OYxTrryZ1AK6HjNeBC6y+ZfA2A
	 cROEh4v3AuWNj3rhSVjWSB1qT5unOPOUhFT0UulGrVitzL145r8ZM55VVXucAWa+Hi
	 LflKzy/0WtVZImYctrRiCQwdTTOd9MXoDg77x8a0aOG9o8fVWK+ihtdeoAB3NDF3s1
	 B5AGLghDyQOGQd0icNYbTjaslgRSl5q5yLRWw+ZDoLRJ2ggvLDrbkT1OB2bjm69Iaf
	 7c1gdOfdDqVhhWQwmkvdrMkQZxINBqnaS2TSG8EB03PDWYjT73H5ytX9RPiHv/2BjV
	 KGGFbrwytcFGQ==
Date: Mon, 30 Nov 2026 15:47:32 -1000
Message-ID: <f169fcfeae8226eab4b4abd2223318bb@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, Masoud Aghasi <maghasi@disroot.org>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 sched_ext/for-7.4-fixes] sched_ext: Fix unbounded format string reads in the bstr kfuncs
In-Reply-To: <20261130171947.1433169-1-arighi@nvidia.com>
References: <20261130171947.1433169-1-arighi@nvidia.com>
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

Applied to sched_ext/for-7.4-fixes.

Thanks.

--
tejun
