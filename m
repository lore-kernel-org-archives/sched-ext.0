Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355204;
	b=F/MFXBF6gQWFGuL5rNLSYf+ZJUR4IcWFC1CuJj8VFExzQ+/JDyDC+K8Jf7EaiHRSSla8
	 rq9PZp9ACBzdIVC68TIEzc6c50soCW3NwtH2EuEW3xyz31lPi13t5rmRNfFGEDAXhnM68
	 qgBbiOvUCIsbRWPKNV9YFZFWXutehlBYTjWKZS6qZFTmBLrpeixTgGdCyphxhayDWjZc1
	 OI9kzCDPKQQoyoVUEGq1NJtHgERsdkoUJTnjGhKsvEu6DujhL1uJeiSpGngwzGhUSfyGY
	 HGleHZdEw16V700LISZF92LIL7wWPJRVmMF0brRxw/WnckDnrp4kJGARw1t17R6yBow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355204;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=982aNpYc0t4pEwI/la4uKQPjlrY38PXWXhMcmqcr1KY=;
	b=kz5OPSua5/jccq+dc95jrK+F0C4Q51x7GLE2SV74/MKp5T6N/kqPha4j5KkwZuPP6GPy
	 cfkJZZQ0Vzy2HE32wkjkj1Hw7eCDtbL197eOuEqwSSDyKrHMh+6LdJ7ers1Vc8BUlaKSX
	 UdKyJMa70M+R8HhRcwkmK+WPH1/SXH93Uq7zfDJFXufcxZE4Pb51Ls/UKbsCJiFpCGEs2
	 UgwPNAAs9YI2QmeHC4G9otq++bb7n0yQrD/O3TFrbHS+XPQ5gqnzMH6ZJ6A1OiGOUC3wM
	 CT+pYaM2lVLznFVivD+uestBknKp7RTV9/AmG+CZ7ycJJKvnkmdZiytc/xrRbBkPEzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTxiXDzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50950606A324;
	Tue, 15 Dec 2026 17:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTxiXDzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F084C1F0156A;
	Tue, 15 Dec 2026 17:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355204;
	bh=982aNpYc0t4pEwI/la4uKQPjlrY38PXWXhMcmqcr1KY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RTxiXDzSrKnMyGK3U+UGXcLCveqp6VrLRglVgnv/KQ/kCQboP2F1GaKjNyN79rcGi
	 ME0wIWMhCFJMfq3M0JHVtyh+Hvs1EmCqDqfehmnLXM8RlM0nh/JRst3VvyXuCEpbN4
	 DIuSBN6Rp2bS8UrzR7K1Tg33iN2VK7xLZzjkiUuMM/o/lS1NQXVK5haetE04ui9yTO
	 elY5VONcu+BPlu/qoszy3wMVGQO1Q60zZbkqI6AtR8rUtYd7yQ894KeSVFySGMQ2OB
	 ilgMQ7HRnEzL+8/lMksQcjAVXWfVLa7VAEahT823rQsARIlX7LAja+Pt/ncPCPddqH
	 sOnNFUZc/aSqw==
Date: Tue, 15 Dec 2026 07:20:03 -1000
Message-ID: <25da7c8961e590390bb91bbb05bbfd15@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Peng Huang <penghuang@google.com>, Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, stable@vger.kernel.org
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

Ping.

Thanks.

--
tejun
