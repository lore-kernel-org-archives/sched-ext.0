Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397556;
	b=eIWITExSY7iDmXdE9Q2BDzG6SbpyQdWTJLmhc7ODPrJMvy9tXn8Yh0iR4QQ9VjpfzAZD
	 clQLyK9mf1H2ooqGJin1jzllmou2k7PsykYQIkZaGCmuqYReinuScbXnmGGmKah8wTGEk
	 Vgl+GOHGacqLZ9W4JQQwNugs70QtFZQLtk/hZAA/RMjya8PZ63IjC0lgeFUUEMDR9YQDy
	 o16QWb7e+BzDb4aHaCtsNVoSqFJmYHMCoGx9Wd5mtS/u8Hp+FhNt1sv1PrxZUmlwcMWJH
	 qWc7cJ8xg36yHuAvJNpPgmTWowPh2pV23J8djRY7nGhs8HbIC7G7ctPYVD29YZZtwYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397556;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GZ0fYCxil/ZPZyNxvXOt4vMu6Z2dQ4EipkSAcoUquuk=;
	b=HbEzHnfTl9D+kDdVgSyrlOkfAyTGwUGBvDdZ+2hi0RJKLYBF7TMdcomu+Hz9CzxRUnSW
	 xSIw6GW4wNzJrLojjvGaDoBY18i02aRkXjFsWWOX1/z1gIwyKYfn9Bbwik+SyLIsye/T8
	 ezH06Q4YqhPFb24aCrTXZDvLTyL9AqFpBR6VyLUldKMMyROMgykDpolr+MpLifhmUN092
	 EOQ/aLd/QbxmW3E/l2Np4XiwX6g6WQ3cMkdZe0sd6VDjLkCYq4JAqodwG3Cn19IErF0qJ
	 iRPp1H/FHDokGlVHsXJTb3MD6J3I2VXZYqILDVQfeO5oPJKy+Vvfk9CPXpcYfrMMmhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXZenTnK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAEC606A322;
	Fri,  4 Dec 2026 15:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXZenTnK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA69A1F000C2;
	Fri,  4 Dec 2026 15:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397555;
	bh=GZ0fYCxil/ZPZyNxvXOt4vMu6Z2dQ4EipkSAcoUquuk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JXZenTnK+SQl2cWZsw3pk/No+EsHn/IagSkWkFo4epPjjTCJIrfThNboePcnwbRfl
	 eY1+pSYeN3zK2RJ5xdC06jemtdYD/D580sFblTwyFBiH34ShtbjecqRUN3LdBh7qnk
	 Tyllb/6ijlPFJ7b7Cjt7CV2uj/SuFgfVDLMppdXETgXyBN6KWaL12UTdQSdso/bmIF
	 6EmP5nqmX1yTCxmKeCYgW7O3fpUuKMcHAfnymvqCG/mk/+2ZJQbUpuE4MhyJdYJ+Md
	 e9EgNQzCR2wU1cfhIP4CpLJD6puNRRRstng/PZVgm4SUk1nfzir8q2MVp4FCJBBOTA
	 bwtO7Q61kL5Zw==
Date: Fri, 04 Dec 2026 05:19:14 -1000
Message-ID: <549599e5e57cf1dd1ba47338c52261f2@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Linus Torvalds <torvalds@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice under SCX
In-Reply-To: <20261204093507.424049cf@gandalf.local.home>
References: <20261204093507.424049cf@gandalf.local.home>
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

Applied to sched_ext/for-7.4-fixes with "# v6.12+" added to the stable tag.

Thanks.

--
tejun
