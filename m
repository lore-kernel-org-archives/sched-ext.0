Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355202;
	b=mYFv7o6U/BMbdWaS/TOpzMQCCGa06sSEz7zml3O6nwwBAJ5QMaCke55AS1Dfc0NOl/1v
	 3bwKix/F/E8F6Yka5AbiQIlL5UOMM+uYTxQzn0DNGxm7fHDj76MhP9EX1VqwPubQnpa92
	 JhAI7H71HK2P74UfUSFRrk86EgHH8T508t47XJcxdGDaCSmpC0QuA5jv28qfhRLt8juMs
	 Pi5o9HOhBeiQ5fieWC8eAU2upOORabjy7aOupBLcyHfuArgLyq1t7JCCRfscSWN4iJnGJ
	 r79Hbdl+gSD7G2XIwLH/WO1wILenJAeuR9qR756u/imiWwdij87Ic82qIErtK1kWhog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355202;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=982aNpYc0t4pEwI/la4uKQPjlrY38PXWXhMcmqcr1KY=;
	b=35M0Z6XPb5axs+mKGRhSqZQeOn8I8a8qc+j7CCUk5e9Ba1FzRkRmxo2imQPkjAu8vP4U
	 Rk3REFv0mN1Y3sISO5f/xAxDVv9WB9wxVNoQPD35G0sKQFkMg5h6H9l11yrOwDbmJ2YxL
	 JqP04ZGysyBeWbTt2fzV1aW0wEhtWHhgZiVSEnEL2+N0yA9c54fbiEolipSMKMlU3t2Eo
	 bWef1yWrPTssD7la2IcbUyUZIVD1JLbnflKpkt/HjiPgFnmsH+lUqkhNU0CzpBpxcf+cs
	 UoC2aB5nArYHoxwZ+AO1csO0iMkiuwCqfKWWgr6Ec2tIgfursq4ujqFhp0xmi/bAZ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpggOYDQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6AB606A32E;
	Tue, 15 Dec 2026 17:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpggOYDQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CACD01F01565;
	Tue, 15 Dec 2026 17:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355202;
	bh=982aNpYc0t4pEwI/la4uKQPjlrY38PXWXhMcmqcr1KY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UpggOYDQTNmt1xr2YEUZuYH7YT1XV/5biSSrGgDvZCJEkgqc6H6sHkC0orBIu1Has
	 CMgGvBCGv3aUKNfSjiv6Cnh6TPkwAk7bX2ariBziGEQyTM17K6aC5uFJrivaYrVfhF
	 betN/KQkDzTEBi3VVmBmA3lC3R6riBDuHYLxRHln/vvLLHz7o5FbHw7oyq1D3cGJlA
	 Bf2FJkJEPSuJRYzymVK4HFaoLmxQ9GVagKBEeOjcEUYHeTZ7aB2ucjoUY1CvrCibCP
	 dNZQjN5OygPfqd1MwtCUbSA/Oi4RqQMsqLw5RJZuZK5RxP38Ar9Scgb3aC+bey9peG
	 an8BfU3Zi3fYQ==
Date: Tue, 15 Dec 2026 07:20:01 -1000
Message-ID: <2994b4b3c3e5aa6b1a78f4fc240fb3b0@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: sched-ext@lists.linux.dev, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Emil Tsalapatis <emil@etsalapatis.com>, David Dai <david.dai@linux.dev>, Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, Joel Fernandes <joelagnelf@nvidia.com>, Hang Zhengyang <hang.zhengyang1010@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCHSET sched_ext/for-7.5] sched_ext: Start ext_server from the tick
In-Reply-To: <awmlUc3KmK8uSQoz@slm.duckdns.org>
References: <20261125103420.2785659-1-tj@kernel.org> <20261125135723.GD2668804@noisy.programming.kicks-ass.net> <c3516afe34fa11bb42976188b7546233@kernel.org> <awmlUc3KmK8uSQoz@slm.duckdns.org>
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
