Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793221;
	b=IuBicaoArB4iexEEF5qtl8nWt9FbKuNU1iCh7Bs8eDIXXrUXFScoAWz3xdQs4MkZpO49
	 ID6KF74Lt6rtrG7fKxV5JJYUOyXJINtXecU7CAz87nLxlNLB2W/rW9QHxMlwfTT78eWvY
	 ykyU/m9kxFzPVy82ARSEbQaEzM3cd423gchAnR4jrKSqlHKfQtHEUNJ++sD1wq9DlY+7E
	 Ip8tZLTwWD5UF8IV1oZ95fERX/ZZpXEt2kR8iGK1TYFdks+QrbsLIntU/0S0AyY5wZCvp
	 ckcjjMhrQGepUMz1fi1N/wvTzgDX4UwZMzL2zliOUMMimQ9rmt0OVaeGooeye4fuskA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793221;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SUm6ENHMQSV0k7uhJNzXHxWpxb0djFC1dO6aPV1E+s8=;
	b=OieevN2LPmCfm5q6F0wA2m0eYBkkbWMbKNnYcMgXROVJ+2geB6Wnnry+XiByEDU6UecW
	 nCe96L5UvEsNHRot1qmCnLmYuubWSWV97tyFDHSXpFNEujjRfrC9bLcft6CibyZemxP8D
	 aSoMVQMqQQtD7RMmQfnfUKecSOwjDuq33kke1NUnr21zCeN9pqiimKB7jTRzPUXTGaGAB
	 zORP+naoTUsQuo2O7VpjhC/cNiBebL19NCbkVT4eoHsIT8e3HXbXE+Aw2HC/smVTsrSID
	 EjqVDJxM8ZUrvb1VLr1jAoWRMxUemrbdb147udm1mY1Jw++eiEt0gpi2V3GuRoijbaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0Tc6OPy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3533606A31D;
	Wed,  9 Dec 2026 05:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0Tc6OPy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD5271F0092B;
	Wed,  9 Dec 2026 05:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793221;
	bh=SUm6ENHMQSV0k7uhJNzXHxWpxb0djFC1dO6aPV1E+s8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c0Tc6OPy/7MlwLMezmMicR2WCBYYjGV9M5fQdzXWyqexwk1PODAs3SLjpunaJQdCD
	 GgngnDuGhWC4/DMu0jkoYq5hX8BQemv3U8znHOErrVkAC23njNV8yaqErNMMuvWwhm
	 XvoNsXsINkOcVYe6QZjZPc7u+cA0iDRRElbw+hMwaC68i26qMY6VMwFuU9KN0JgDqh
	 3teX6wc3cN7rDMYvnViD6EdcDYwzHLYw9wV3ufezFeAkysNgBrvrl3jA5vbsaHoX+8
	 1j865fTtAivnA3q7lD6BziFJvS2Ny17txxPVusnWhGwkw+k50zpKYg7Qx2tDvy92r7
	 jf0GHjDZerPCw==
Date: Tue, 8 Dec 2026 22:13:39 -0700
From: Keith Busch <kbusch@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
Message-ID: <axjjgk0qbrFKl4h9@kbusch-mbp>
References: <20261204093507.424049cf@gandalf.local.home>
 <20261206072525.GA1047183@killaraus.ideasonboard.com>
 <20261206184055.541468d0@robin>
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
Content-Disposition: inline
In-Reply-To: <20261206184055.541468d0@robin>

On Sun, Dec 06, 2026 at 06:41:06PM -0500, Steven Rostedt wrote:
> All this while I just watched the token counter go up.

Contributing to open source is becoming "pay to play." Most people don't
get unlimited tokens.
