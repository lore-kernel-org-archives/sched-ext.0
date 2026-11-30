Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057957;
	b=0l9vs+TtGU9Yv5fswFJKwmM1OV7z3SYJ3EuMsPyzeufDYlf3JzX3kRQJXBfTZaN85/uo
	 sQQqmZlDdyaXb8cLHms8sthvNs8B3hYL/EE47dhOk3Z9BHBoituikmUblEnSDJCMcBw1P
	 UWECTExkUlcFP8Nnp6mR+1ZMcKE4dzDAAEO9kHRaqkTxjhLseGDoCvmkP5t6ZvJkWCq7P
	 wVVOMrRXL/qprvqY51fKUyoJFQmAusuupORRz67LCw530U2KKoZTv2d7izjM0l83IwxmM
	 qcC/pnh6V437aDIxU9Cj9l+HKdjejXQJN1I1RIzyv6X3/gu4927eVxUuzJlePb1H0CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057957;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4yxSRtrI95aIHul9JFCkriuvirrQh9O0Gu9mZho++lk=;
	b=lp2gA2PUEI6MBSdPSucQqpSGM5irJhjUzoYYYZGC6JyOXXmNsum3zyUrG5a4eOMeusNL
	 fDwYtFWYwZOn88zizzW//S7mZevv2Gni9liFvqM0C8QyCUVwisYPmrcr32UUP2XFUv5bM
	 5AX8qilsangQhPmNO+jlcECYbjks/bAPdACV2wrVXqtiZ5EBSJt3uLVLO/gSa1FoPxf6n
	 IiLWpWjV9q7wkCPptnNZjBtwu4AgI6z6H+LSifsKYO57mbDrI8QzldI50aHXKjpGKFgUf
	 8nYyc1b02FC+L0wIIlYMFDbR7l2J+0lcnmu5WSL7Q3A7Q8FSQZ8o/aXMNY7ELnUbPsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKIW0z9j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3746606A320;
	Mon, 30 Nov 2026 16:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKIW0z9j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239351F0089C;
	Mon, 30 Nov 2026 16:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057957;
	bh=4yxSRtrI95aIHul9JFCkriuvirrQh9O0Gu9mZho++lk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PKIW0z9jxWckhgdQ3tXrqZyPBxycsGKRe772ihhAtCf56xQjmzVyx6bFEaWJzuWkx
	 0aZru+u8lXoA8ufyHrnYuPWfonT9G5nzgg93HDvJentqoeL+F/EFPAWN72WN8YrRFK
	 lnPouxeNvJYfrhf9pp4fcxv1uZw1ZmFD5F/TE9EPsDPTPBJZUuMGA8LwsYL8RamDP1
	 Y5rBB91ewK3AJzLQv2CtZ+Yt2WhDgzMarskR9tdUCr2pZCqb2FQVBuzhx+f3eVDpSo
	 +oDFVRe1Lnd+TdI2tLnooInJ0hEUwznDvECJq6miXl8mNRa6NEiw0/yltGeohZhku8
	 U6zJY6Docgy4A==
Date: Mon, 30 Nov 2026 06:59:16 -1000
Message-ID: <a42d3cd8429def15460dfdfc6f456d9a@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Kuba Piecuch <jpiecuch@google.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCHSET sched_ext/for-7.4-fixes] sched_ext: Reject rq-lock-sensitive kfuncs from ops.sub_caps_updated()
In-Reply-To: <20261130155148.2948874-1-jpiecuch@google.com>
References: <20261130155148.2948874-1-jpiecuch@google.com>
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
>   sched_ext: Reject rq-lock-sensitive kfuncs from ops.sub_caps_updated()
>   selftests/sched_ext: Add sub_caps_kfunc test

Applied 1-2 to sched_ext/for-7.4-fixes.

Thanks.

--
tejun
