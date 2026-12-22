Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959289;
	b=uf7r8PZzRTL4Yf3j9Ajl1OueyUX+Ceq6/LK0nhB8PGb2sXAdHxp6/ZdwXNFAaMQ+qV0e
	 OnAYHAxDJTxHDpdz2yd0vXZUuWm4W2SzKtZHMkJY6BsfBdhPjTj68FNAg25STNoNTIHCr
	 EQJVDxE7g/WP3tniZ5xnFqSTZ3z0Juzu98brgZLTIPtpT45vojl8tO5l+uK7IXK5Fuh8C
	 WDGQhQuyNGkKPZ7sYKVExM17nm6b3gw9BpUgtaaR2ROE71fzOsXRtAGpPsCFVTFf2a/kc
	 1zFAErKapD7/dKtB8SWQYtL1tYwYR3Xa/fdqEyEFyfkQjFFxg9Q+nO8f3vJrFmmZ3dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959289;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c7S35Db9cxaas5xZu6B4uNkqsqT48p8g96beS1nbMzg=;
	b=UDylw2L7/olqBqwLIIEdmzqvCN9QQaYNfXHjNVPk9ai0HiBNTSMe4Fxv+yzfJijrFiFv
	 NuqAiAcsYVBtlPypF3lB03wDS0q5FP3DvZiFDPfXLNV6tQeJ8Wt6gJTmxsT6W3lnCwBVC
	 UcNU0414U9EcAeoC3HNP/pVtQRGFlZ3ezCA3nXpj0eAVo7a2A2iGJcI37Azs9DtUApx2M
	 /8OaQWYQ3R1FdehnJ8Pge2j1EKUhK+Bc6WR6Y01PC+J2kk4FrZwjW1amyzfDOQZLbPKxP
	 bFk4VNKB9IwLOxCE7myamZ4wBgRHCqy7L0hmz9e5aoYVcdqiB+vKbXRsOINWFEUiclA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYqCgBJx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C03A606A31A
	for <sched-ext@lists.linux.dev>; Tue, 22 Dec 2026 17:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYqCgBJx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC0C01F000D9;
	Tue, 22 Dec 2026 17:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959289;
	bh=c7S35Db9cxaas5xZu6B4uNkqsqT48p8g96beS1nbMzg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iYqCgBJxzm6b5ME5Zxo/0dRGe9dBLgbRYXg4lT61tZQNPffDNzvOgas2dvXqcA6KC
	 7CdNFiIaud/okQpJ8CLhZGj8NLb1gzAvjabVnIMOFPr1YHsnlTeF9zkJ3crp+0tvmh
	 QqAhseHXSdoqANywhR8MEqzd4Jfg0BaVb44rFK7zrzB/fGjmHvavh6pVXHNwK/+z8l
	 wuqQJp0yYI242xzkfuaJsT85sbBF8VVNXo2NQW1pQx3qFNFuuIK9es49Hxa5AuTJKL
	 NnmfyYYr39YTWEmp1Y0vqm+Iw/d57ytyvzHjczME+bCoNQoebAUdBoO05cC2AB+xlx
	 pb1z2/xTzzJPg==
Date: Tue, 22 Dec 2026 07:08:08 -1000
Message-ID: <2221c7cb2831a004510790d3e12bea38@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: sched-ext@lists.linux.dev, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH v2 sched_ext/for-7.6] selftests/sched_ext: Fix select_cpu_dfl idle check
In-Reply-To: <20261222161223.19160-1-cheng-yang.chou@linux.dev>
References: <20261222161223.19160-1-cheng-yang.chou@linux.dev>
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

Applied to sched_ext/for-7.6 with the Fixes tag dropped.

Thanks.

--
tejun
