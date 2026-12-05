Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796454112;
	b=qBRiSVg+RYnXY019nbfrElb9h1ZwlyNFHzZ6d9nlXufOcEpBe7DGksaScbYPEACJyNi+
	 e49oXz2cSqcJqvX28z3gInaEfLnPsCSoFi+Z+OAuoatuZREbfxOvJObueGAd3I+x/Sjqa
	 BjTQVrQWP2WeVYwcPrCJxrfsUpWfnmHcg3ydfhsJF1cOzzENxioqbN3uk+VK1EGsZqMN/
	 q1rLqAuDyjGb8nrP5Y428fpq/ck09FBMR+96ga65wdb6l3B22g0Q01W8cZVp+3TiysR97
	 aK8exf/vzyhQ0csFNNxd/T0UfhufbphIbq+enUBuaX6jim4u7S0MIj7Sc9Fmw43EWvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796454112;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Epc3ThN5c1Gl9H8OzjGqy/7sa9q8634V0I2R1KnruCU=;
	b=Xxn01JH1/GKSAIQZzwx62z1psytvboSRMpKE1VXOKHZykn+zlFqy7r+FYq+OEPqvPsrk
	 3rbBOXGC59oDHbG4OoC8xUHLfAXt1LXd8+yxFu7moofK2QaZq2njSeoTCpwSRohBbC0dO
	 rQVqxQQ+ElgE1Ri7eaZSnUbXwdgd98d1ZZucqT0/NSRN4Elwzs384gxDL8yAhYLO9F+nl
	 dovdbepbfWYn/tEkeV5Kj8HgGZNkllTdqYGoQcpt1RKqRM5ieYRbd0Ko6ajc0xNXHbtaE
	 2xFdhvUhY00N3oHH0tCt4ji0I5v1Z/voq7kgGmM9To+WulFRR9lTRYcOcfzymMuuHUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3foWK6q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66536606A322;
	Sat,  5 Dec 2026 07:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3foWK6q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C11061F0092B;
	Sat,  5 Dec 2026 07:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796454111;
	bh=Epc3ThN5c1Gl9H8OzjGqy/7sa9q8634V0I2R1KnruCU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=l3foWK6qFMnVHverQZ5vzmvkoqJ4fTOR6aBB8plCOuv3HLB7I8IAdlGgqwSjPj22U
	 pltaYAa9aMyaADfQKuJXRtrjLfmtiGGJ83UQsdNExwUCT/qi5wzZTG2TyUrH4L953/
	 /C+VIOOUy0G1uKZdrFrVt19U6Shsvi1AVV8GTMEhVq4VlyM9Lq/r90Pycgw3JBya2c
	 ASRpWdRDQFupaVC/5Xhi+cOcXJ/oLaVEIUr7kKZuXF5tVXEwR2aEsR6xVctgkWM/9H
	 EdBeipTEiP1jINsMWkqphL9M1THPclGKo2T/AGRaaSWJc4WbOehtR1r+8Z6rNC0hBQ
	 DP18k4Lk/vMGg==
Date: Fri, 04 Dec 2026 21:01:50 -1000
Message-ID: <b3b830f49083984bb14defdb8e0c343b@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, Cheng-Yang Chou <yphbchou0911@gmail.com>, Barret Rhoden <brho@google.com>, Josh Don <joshdon@google.com>, Hao Luo <haoluo@google.com>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.4-fixes v2 0/2] sched_ext: Fix two races between fork and scx_post_fork()
In-Reply-To: <20261205030427.933980-1-hang.zhengyang1010@gmail.com>
References: <20261205030427.933980-1-hang.zhengyang1010@gmail.com>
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

> Hang Zhengyang (2):
>   sched_ext: Don't enable or disable a task being forked on class
>     changes
>   sched_ext: Don't enable a task twice when it migrates during fork

Applied 1-2 to sched_ext/for-7.4-fixes with the following tag added to 2/2:

  Cc: stable@vger.kernel.org # v7.3+

Thanks.

--
tejun
