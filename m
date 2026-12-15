Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372580;
	b=aTS7LB7sVTc+eG6/kVrpYetsnS/PZyZ5t8IeFZAJYLgR+x6xLpV9wlZkCzhgrfvxoiRg
	 Jpd9Z/uBpyVr99U83UFMH2eaZ217y4GBGp471HcEbukDFJ2U1iuV6axAQ5aYeFNPG9q46
	 rr0+9E2sN+ngTzUpR7pvaXvBKAHBNzqE9pDN4HTlNmotSS4QDRMEL9cY4Laoma412MG5u
	 9XGpVWfbxdLb6r8vd8xlP3DI4ZBHxVdHUb+uzRAklBsWLzadK7LoKZaIKpnuQcTDnPOMB
	 feVx9Jp7gZEGbK8OmU6z3cezLAZzqmawpau/to8T7Z5P0Zh7i/1rf+mwAwhEEye4bmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372580;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ecw4Oz4XbLxAkLO1If3qNnIIfMSSOcsrUKTtZ3EqFLY=;
	b=XMnNFX7nqCoUZPsmSHUoUiBfF4PO8Z9oRe0rxPTZUBEySGvpBvRzPUIIRQbyybTUeBqc
	 hzyIhadhcjWbUJaw2VYrt1+IXdstp8+xReWUrOyGnue80dO6kSovKUS890ZlFYb/Flbbt
	 ELCeYLiQz6pQ053dkUrlpvrJPKCPKyQ/pwWtqCqn9N4mPJj18nNA0tlfB4UyVGvhtvWQL
	 zlMOCcY0YmyIu4yerEANSQ6obiQung42tE7o6IFt9CGYRBkfGXdQRTBGZ0HxkQb/P333o
	 uLiU6oX5UlvzqkVQtRP0YyYrEQJq6EIYTFgri5sm1aOKanqxD6HnjA8wwMx9Bza72hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="maBrm/+m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D4C606A338;
	Tue, 15 Dec 2026 22:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maBrm/+m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18FF61F01564;
	Tue, 15 Dec 2026 22:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372580;
	bh=Ecw4Oz4XbLxAkLO1If3qNnIIfMSSOcsrUKTtZ3EqFLY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=maBrm/+muzwnP/KYeCjP+QU3j6+Gf3B+S1DAsBSai5nStPPDK4HZEQErY2ApHuFLS
	 ffnc/rNSfov4OHQN89iit3TffGnac7jqqqiMo/NA1hV08mWE1i6uBiIkEO6sVff9sO
	 0yKI38x66HvDg1kyV8MiHhqOzQBPpNT4M4pUc/D/m05xUKYZZhkr9S42gGeeQDdWmZ
	 XB18XZ0gs5m6GMDo4EcKbhE1KITWqLOSEiIlyOQpXeAvvLdF2BIfPn7QDORO3WXKGC
	 sXngU6WnmUwc0FVD7/zlTN8k93dEJNVr1KnCHl/LZYDRWzBJWdJ5gtQdJTUHnaydmN
	 C3q4R8YULn+RA==
Date: Tue, 15 Dec 2026 12:09:39 -1000
Message-ID: <39f65a26c76aa62f9d63d0b65ecc34f1@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, stable@vger.kernel.org, sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v4] sched_ext, sched/fair: Flush removed fair load on scx_switched_all
In-Reply-To: <20261209033523.680024-1-penghuang@google.com>
References: <20261209033523.680024-1-penghuang@google.com>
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

Applied to sched_ext/for-7.5 with the following tag added:

  Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>

Thanks.

--
tejun
