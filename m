Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355201;
	b=O2TKIxwPKfyTgvtDI1uqQxEXLfL4yphbbkki3sVNqAYLGRfynylgMrMVrMkpiFe7RqZz
	 eYC19FTCWDN9KRUtBxqUY3QuyVzQsUcxVn+sMid+nMaEhtASzrq035yzZG0RPeW1Lhblf
	 j2zZEp8v26bxEHFajtc32Bwd0YONQpw2T0VSSMR4NjZD9jQJvyN5JavXUbRYqkojqHSHX
	 dqJnNLWDxNWCjnLNulsdgx1TgBoJQSHB08DdZ7wO5V5gmD+LF79QRrm+OzQU+Z2Np5+lT
	 vsxDfYeMOvY63uqM/Y5I+yGSjYS96Cc5Saa2XY4ykIlwy8s/r/8QMwH5Ohde5kfh+Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355201;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=982aNpYc0t4pEwI/la4uKQPjlrY38PXWXhMcmqcr1KY=;
	b=5evWbqtOd2aKsHHF9/OFs/pnM6I8/6WAfyOirW2SNAI4sNjMY2A9ltfZ/O/tL/8fLgg+
	 wrwwToSKmEu76x4sTs6WrEFMVq7MWMChL4AxvftdBrIGwzgNrbjSo6hfHUMAd/AB5LUHX
	 IoouA6oZW7cwgitNxuArGv+NeLggc3IZzrxjpxaJK+Je/wuYGUQ0IteUG/MQo6vUiJQup
	 JFRLE5/GH8FVzyQsm2+kJiYalAM2fRQiYooExjEnfta6eTjaeoCl9lmEHLfUos3aGK0t6
	 BF0J7fq4vgx5Is27vKkgbfyGkNLNIhMat0Ri24SE+b/f9sfaKaPFe0kKJBZCdJf4wQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnrN4jeM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8FD606A31D;
	Tue, 15 Dec 2026 17:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnrN4jeM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B28321F00936;
	Tue, 15 Dec 2026 17:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355200;
	bh=982aNpYc0t4pEwI/la4uKQPjlrY38PXWXhMcmqcr1KY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MnrN4jeMhCNQVW7EBUIQ03M5z5bRI4PAZ/830UOmjuc91yB5wGhEr/MuMKs4IOk0a
	 9k2hZdJTOccmCsekf996sw1+Cc4uNbRU60KlqKWNGTN8h/0IfT8BHfFU9cX7xBVOJm
	 u35ZtsIY2+eAgTasJ+ADo/6JAzLCkLcJKyFsyZnXiOt2X2B7kLDHlCBhPyLJcyFWF+
	 zYfhbXyySi8b+SBrgMOnuUsyhnJvbOMavdQP+h8Nt344X/xTyx3Q3ASLTcvTzOECvy
	 3QRZyNmtxqZp//uQC0N1MTiCyZbzOVL86nYISMty2bpr58RjbNJ1hb/E0FoOR3ZkB8
	 dgYqyVHzTQ53A==
Date: Tue, 15 Dec 2026 07:19:59 -1000
Message-ID: <aa0f9d9e832efce97acaebc4656e8dfb@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, John Stultz <jstultz@google.com>, Andrea Righi <arighi@nvidia.com>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH sched/urgent] sched/core: Don't lower rq->next_class in proxy_reset_donor()
In-Reply-To: <20261102192907.2177529-1-tj@kernel.org>
References: <20261102192907.2177529-1-tj@kernel.org>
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
