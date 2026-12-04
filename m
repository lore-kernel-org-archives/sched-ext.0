Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404440;
	b=U2Nzmv+vbAkDnSgZAvgQoRfpNjLswwTZVz1e5xmHYue7k1VnVGxRVNT85rVOvPhLdVC0
	 T3GAvqqdnFtqsIdaMu4NV6hTEtDqzK6CF4VHZuqs4WvkzobYi7bldpEsLD1f4lR9lMUuZ
	 3PQGZgQMbNwSttP3gA4B+aw42sPeDYLVUtWDeq7FeH1pbXxXZVtnjBzS7AtWXtvhykg1n
	 7/6SdHkLk3mkCCyZGI+sePwmGE+xy6F0MschPQUQ/YWu8ctOOR3bxKCMsBy2WxNBBvVH4
	 o8wqhSGkLxJaUOl4DP5In/tfY5eLhewO79/n/4yo8ohmd31Phl2WYn/gCkP+rMkVWow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404440;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aj7e+28ARbSewZog/xnHSIfRBPC4B9gOJP3vfvemxAk=;
	b=NbA5iVdf9mQmr8W11ri8ZE5IZXzrYg7vkj9Tk20VprIvGEr1RmqKTtWwm20s1+RkSkHw
	 xTdpPZ5oZc9GEZGRblCkhPNT5WNMCuQri4rGCCTIJjXLTb6wWLmw3jcufeATIt4wHEBWX
	 FvWk4ova5bHkKuyMn6DsiNc8pY61eTE++up37ipwOhqVUTS7r684+yDFxIzikt/2qY2Nn
	 TX50vsPv20dZ7L6h6EqFtvn7OqMWZtB4RC8V6voRajx1afknqt7vqzyWuqHokHKvn7CdX
	 ZHplTqS3zJVSiKQwi6f9VLqHdA9zWYCs+1kXLuRLdfSOBl6xo18PsZ1yuDzbdA9tf5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZaK7k/38";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7E8606A32C;
	Fri,  4 Dec 2026 17:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaK7k/38
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 641271F00A11;
	Fri,  4 Dec 2026 17:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404439;
	bh=aj7e+28ARbSewZog/xnHSIfRBPC4B9gOJP3vfvemxAk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZaK7k/38KfQ/F7WvGNFqHkGsYo/CiAU0Eno4jq1AwdN4tuJrAeuhVwOlOIViCSfQv
	 sbpTvKaSqsVakya4Kpvp/hUDltMos0DyuoJb7vRJKN7NP4Fk2BkwVtV8DW9pmgsRa6
	 j/ztE+ULJwFixFgi4l6MqMhUfwwBiLCXZnx69x1OavJZzDzxhipVjf9VTadM4vBDeW
	 nAphmR+TumZuB+TZqS+SNFXMW7TNC/E04F6c5WP4H1iJQ08HqAiNXCzWGWSgUTkFn9
	 9EFU6sW8VQ+jYObrGVWcfl3mmOeeUXFD7yk8m8CImLGEji2GbjdL5KoASsWdhOwefY
	 tpV61ajaEdWuw==
Date: Fri, 04 Dec 2026 07:13:58 -1000
Message-ID: <479190828ef22bb4af9ca7580a77abc1@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
 Changwoo Min <changwoo@igalia.com>, Emil Tsalapatis <emil@etsalapatis.com>,
 David Dai <david.dai@linux.dev>, sched-ext@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] sched_ext: Fixes for v7.4-rc5
In-Reply-To: <6d3898fd23bd2d67f573f5dc5018094c@kernel.org>
References: <6d3898fd23bd2d67f573f5dc5018094c@kernel.org>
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

Hello, Linus.

Would you prefer selftests to go through the development branch instead of
the fixes pulls? I've been keeping them together with the fixes they test as
that seemed more logical, but the volume of selftests is getting higher and
it may make sense to separate them out.

Thanks.

--
tejun
