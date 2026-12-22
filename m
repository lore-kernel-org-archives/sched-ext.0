Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953545;
	b=VZ3PcOX+XbNY085vdohY+BcY5vExAwCAQTD8xW9qVhv4YNPrhs0B5y4iMG3u0tErnRjx
	 4dyXiNguEPivsvlPUocCfWQooZq/qhdtGIQWMMLl2pDt+v/bwR2VoN6ljEwmNGJNZnp3O
	 e3uRSnWH3/jT7Wlk+jNfumxcVm1/FsNYxNrbR72JugM/Yl/UilbgpwX/3B0/8VgthZ31h
	 SeSOUzc2RkmVJQbL095gEzMWnAzMehE58f7HLiyz3aUsEbhKAnfkVqsaFWhrHSg9GRTP7
	 IayyYDuhhr7y3T2RUJQPuNzvdQ5lpV+ijgUJ3i/z78CwxWg3MmfjJpMsMISAike64Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953545;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EnrzIa5ocWWEwLEZ7euQOfqtYveLEMMXlPfGdco8xgM=;
	b=AwiiQDFvwW/aR7u2Hez5LcWDp6/1tCfN2huc8HNI5RBmgVooq8io26sYRtyD3VYYtUI+
	 RpYPO0TmLOkweskb5c6H/Ka5CozHFY8NDyt+V125nu79V9Z4T4cUTLSvEHSFvahqdocAD
	 qozBgPqTbhGg5uDHZCc61Gmt131S4RYkC2zC5KeOo3k4lcduUvxld3ae6kCt9BK60JpRt
	 q9pUuu9SlpLODgWE79E2inljUwXiXQCIcbQ9Jd/EjcnmAjfLXk/eoPkPsk3mJuM+GfR9p
	 /xKnxB7SWAIzY9b2iQmF2aNeTOH7wBgqB5ZJwdaXWrwQNmXZZfAvyE2HpO/2JRyREig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APf3a4UE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F945606A31A;
	Tue, 22 Dec 2026 15:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APf3a4UE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B1D1F000D9;
	Tue, 22 Dec 2026 15:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953545;
	bh=EnrzIa5ocWWEwLEZ7euQOfqtYveLEMMXlPfGdco8xgM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=APf3a4UEbhAK80ICiYSuS1nyIZYwV7OIyMUzYnFp4WmcT84zE5U6RJxAdea4vvKxT
	 6pyBfC4BASz6Pjoqw1bfczAm2N1+IWBYztTwCTeg0kYrOxY9PEeEcbn237vZCo33LT
	 ikmqz8oP4+T0IxC28e7mQqSEkyI9oCYDIAtvyqGbyoeD1LU/vAvQz0wcn9GhYLrmUq
	 FFCmeovHbGNgz8ZWEcsRuUXjbwPlDNz3nI9RrukatRN3em5ODkqMO4GKkMbrTTeCkF
	 5h72WBIHGWYWLdOVuKp/pmmdqVuxQVm8pBVrRCi4x2MmT/7SiZGR2hjle3HQ2Tcs6Y
	 Npt+4dNfLF6sg==
Date: Tue, 22 Dec 2026 05:32:24 -1000
Message-ID: <74b1314081f5ef0cfe39cbad962b5042@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shaojie Sun <sunshaojie@kylinos.cn>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched_ext: Document SCX_SUB_MAX_DEPTH
In-Reply-To: <20261222125544.345111-1-sunshaojie@kylinos.cn>
References: <20261222125544.345111-1-sunshaojie@kylinos.cn>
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

Hello, Shaojie.

On Tue, Dec 22, 2026 at 08:55:44PM +0800, Shaojie Sun wrote:
> +	/*
> +	 * Maximum nesting depth of the sub-scheduler hierarchy, including
> +	 * the root. The root is at level 0 and each sub-scheduler is at
> +	 * parent level + 1; attaching at level SCX_SUB_MAX_DEPTH or deeper
> +	 * fails with -EINVAL.

AFAICS, -EINVAL doesn't reach the caller. The attach returns 0 and the
sub-scheduler is then disabled with an error. Maybe just say that the attach
is rejected? The same goes for the description.

Also, the comment is too verbose. Can you make it more concise?

Thanks.

--
tejun
