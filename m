Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615330;
	b=CmvUdDH2Gyo3zgR+JHwgIGqSdPQi3EbBoFWbxmvwvFwRK2IfqkwumWD3vE3C0QUpTmUw
	 QCGQl5cc0TzgZf0a4kEHPOF5jxI4vGsj1SRgLfpGdtvt1bZgXgF0gZZZTlOSw+zYuJs/E
	 hcCXXtRaWyJh1VK/VQQBuznW8ycPzjOJbYtg43eLeSWyS8b2eyFFY79W+VG312Dv5iVI/
	 0arHISy+U5puph/G4gbufk4HghPHeEtQV9+kQsXamKudqnoapT8ymtRmNY5oy0eiSh82d
	 ExXywaI2vPf72Er1uJTR8bwriEVq4yMMdwlmBJTzYkdK+VaJa9+CbaYmfo2PRuEVWpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615330;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aVWps0iMqWTnr1dqsdecL4G88JyK4h5tP/QkYLP+/gk=;
	b=liYXL9V4oC/4+X7IcyJz1w7AFPrVWRGWYKFKMZk1mPOOUMhtmW9V5QpOu0vOdYUm5SPc
	 TabmCwy5mwS43/Vs7fh0hATylDBovva93X2Q6JGWVKQt2z4q9i4AsQaJlCEs7IyTbApWh
	 brFyuc8HBHn/Y1DupcgOXuQN966pR4A/YtWNfMDZ+YwzsRPmVPLwuAYHUvTkCa8dHoWNv
	 any+BZTZ/1QDe6oYw7jwC1pRJeXqTA6UNuzKGUlKeZRIgaidIW1ogXwo5WPjrrUmJ987e
	 PIJlf+sY4hyqz3rS0StUNTY5Cg4yWbxtuePRIrNU9+6iJPPUFykm6Gm7zXI3VSyh0IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=No6fUi4g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B059F606A338;
	Fri, 18 Dec 2026 17:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=No6fUi4g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37E351F000D9;
	Fri, 18 Dec 2026 17:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615330;
	bh=aVWps0iMqWTnr1dqsdecL4G88JyK4h5tP/QkYLP+/gk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=No6fUi4gY3VfNBRZcjcT2oEY1VNEJs7SlMqVLfs0Lt4WBU8trOH9BatpKe0XBu/Rz
	 C8IE73b1QFpdRHNK3Pq6tzUaEXGuxVnzW7Mjgk013KLnEfo5jYHThpX3D5nFAQWJoh
	 9Fn0kVGNo+J0u+5LOTW94rZNN8AAU/Uu+Q+l7+y6ZDvCvWIzZcWrBmswVnaA3+Ejii
	 3NZ8ngHqx+xfC1tld3oP6CKDcmSlvZTzNzcjeIvlv8bu+pUkURb7bajsPPUcMH0ejH
	 CMxNgFN+FWFJL/n0F/SQeLTenbugmdkmohQYI7/XwNwzVfE4IbFXzffzd63xGXIGNI
	 /b4KjL626B35Q==
Date: Fri, 18 Dec 2026 07:35:29 -1000
Message-ID: <623c31de3a0cb08bbb168a2a44009b9a@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Mahdi Alizadeh <alizademhdi@gmail.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Emil Tsalapatis <emil@etsalapatis.com>, Josh Don <joshdon@google.com>, Barret Rhoden <brho@google.com>, Hao Luo <haoluo@google.com>, sched-ext@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/sched_ext: scx_simple, scx_sdt: Clear SCX_WAKE_SYNC in select_cpu
In-Reply-To: <20261216200009.99151-1-alizademhdi@gmail.com>
References: <20261216200009.99151-1-alizademhdi@gmail.com>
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

Hello, Mahdi.

On Wed, Dec 16, 2026 at 12:00:09PM -0800, Mahdi Alizadeh wrote:
> Clear SCX_WAKE_SYNC from the flags passed to scx_bpf_select_cpu_dfl().
> A CPU it then returns with @is_idle set was idle and has been claimed
> for the task, so the local insert can't land behind a running waker,
> and the CPU calls ops.dispatch() again as soon as its task stops.

Wouldn't adding a comment be enough here? These are example schedulers and
don't have to be fully correct, and it's more useful for them to
demonstrate sync wakeups. A real scheduler that does sync wakeups would
need to keep track of the tasks that can only run on that CPU but aren't on
its local DSQ.

Thanks.

--
tejun
