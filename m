Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798069388;
	b=zszsYPZzNC8T1aSxonMlDQWqQdCu7aRbH7V2V1bss9xcBfHsiZhmV9Zv3D4At/cxbAbM
	 xlZ67eBM3EbVDi8mYUCBCJvb5Iev0/r26bY2GmbKDL6Z92r1rmrPj5kHAh+y2zmvbOHPe
	 zRhf7Iy1gw21ChEqWCvXtR6rH4tLMfZTOCZtu68NxkwoE+uSqdYXN+5rUWxEVbaSovfN5
	 4uGB9PYMsn1Bg194ngTHwzzdOPDaZ13P/THCSA7eTvht8HMreJpTDcU2Y9ExfVVJSAG6L
	 GGncO2fJA+hgIZVeSD5HN9P/Pb+HOkuZqWQj6+yzTRINXQ5apnQFh2B+SPzKgiSzvKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798069388;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y7og/m05y5zbSV4rJq4NGKp2vVu1g354kEgnq0YogvI=;
	b=tSxE5sKURZBfhvNM5kYuwOj9rpHjTo4XShg66up1Korj6MJR2uns9+ehOIfYxl2XEJep
	 RdOz7iuY5KvkzdZeYB8gfgl6k9aQmJCcTlSXCJlj7nGa41iQvc521XAnvAOgr9TD6ZAr3
	 0Q2q8/+Q+7pKHO0tBACOu5j6kqSfLiEzoXTrX1436z/zkMjUJ1Y935jYAzqsSilLkjq9Z
	 isbMy31TSycCOTus/yZ7Rw1pG3qO0/bvibIbY9c0J/++00ODchlhmnEv1FEyIKhCywWzj
	 GOFDmJ5By0Ln5Eh7l32A3ZOMzeXIpzdVWaHZI2faearLHhvIBudxeI5tGEBA+DjaJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aKC9/wB8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D21606A333;
	Wed, 23 Dec 2026 23:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKC9/wB8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060F91F000D9;
	Wed, 23 Dec 2026 23:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798069388;
	bh=Y7og/m05y5zbSV4rJq4NGKp2vVu1g354kEgnq0YogvI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aKC9/wB8lp7yofSe11/oRN2zCdmSbfYnEkFsKUfypYs3DqLO4TuYhYG+YJhCKvLlE
	 gVqbiQbhHwRHGy8Oi8/qSCDcFMN3DqYB69Ro7e+SR/LjaQ7HxmsSQSU0cyaLR2oSlb
	 cELlbAtWXldRXqxAqPVeiChcyqAq9nvdL4tgG6HeyQGyBceq7bXsI3A/gtA9pr9JoF
	 FKjX1gGBeCPSIMQg0iYyUUYPOw/hlg2LgT+APZwl+rjam0Ud573nNW1FxraUi13uep
	 dfQL43Uvcpqn9uepl4EVaUdT9o0byZDyATys27sr2HySK8/oMLyZ1VmmEK/dr+jKSi
	 0wdAhOnyPSRTg==
Date: Wed, 23 Dec 2026 13:43:07 -1000
Message-ID: <50d3166d0deb27373a2bc60394e0eba6@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: sched-ext@lists.linux.dev, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, ihor.solodrai@linux.dev, jpiecuch@google.com
Subject: Re: [PATCH sched_ext/for-7.5-fixes] selftests/sched_ext: Fix sub_caps_kfunc failure
In-Reply-To: <20261223122046.11075-1-cheng-yang.chou@linux.dev>
References: <20261223122046.11075-1-cheng-yang.chou@linux.dev>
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

On Wed, Dec 23, 2026 at 08:20:24PM +0800, Cheng-Yang Chou wrote:
> libbpf no longer resolves scx_bpf_reenqueue_local___v2___compat() since
> commit 222a47a64742 ("libbpf: Resolve kfunc variants by prototype"), so
> the test program is rejected with -EINVAL, not the expected -EACCES.
>
> Call scx_bpf_reenqueue_local___v2() instead, as compat.bpf.h does since
> commit fb54cf39d92b ("sched_ext: Prefer ___v2 kfunc names in compat.bpf.h").
>
> Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>

Acked-by: Tejun Heo <tj@kernel.org>

The sched_ext tree doesn't have 222a47a64742 yet and, without it, libbpf
resolves scx_bpf_reenqueue_local___v2() to the old
scx_bpf_reenqueue_local(), so I agree that this should go through the bpf
tree.

Thanks.

--
tejun
