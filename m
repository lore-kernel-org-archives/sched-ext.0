Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691421;
	b=afw2MhZH9yoZ2UbbzUuaohO0MRtjqbH8KMIhmvQCLt/FX4EE2FP+tK3sScb0sb2Dp4iQ
	 qOy7B1g2/aQJnQPLp0dpsO0TIz+j/XeXipz3GCVV86sSvjndyqzwieb/YHwReE13TH8li
	 PFRRnY/Ryg3yfVGUYBZ4Ol4Gto+o2KR7Rbhjg4xs74symYYBs6ykg/rnLHoc9EBRk8BMh
	 UTRP4ZwwEB45PnHi1VSHbJ1v3cSX5n03UjDwwA/2Iqjr9PWpeffBmWJ9Ns8lMD5XjZ5dA
	 L7It8vX0YLMrkr5zTKc3n5wb4IirLNoGwkoSW/MRpuOY4EkZaS5inJEkmljK7X/Dm1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691421;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y7SJU9wZeW0fCLN6ZOh7Ia6HOb+TakdVNT2xKc3By54=;
	b=ZPMkiB9HfSpdPT82mmU5ty1X2Nt+YCvTtvTwIU+vwutDqxwt0IhQFCcMClzbs0YQ2YuB
	 Mh2v7+KyqOs8L61Baoeq5q7SGAlTRon/rvK9fXWpWPE8svU7Stc4XHSUeZLDOwPdDY/N2
	 qMtgktflvhB+ZLev209ovq6gowtAkQYDF5WrtObI1D8p2v90W/MoHzIDk59HmGsCfguJP
	 6QBfRcc3LJZZEFyjGd/KYLX3egx3ge5bPBzWIoU26yotudbolVtKfpo/mBLTxNkiYn3Se
	 2D3yjwhg4srNWhVi51+PvX42xAOa5+5+0RwGCOvbe6V0iQEHSBtZL5zP9Gw14fmRb8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gE5EfIlp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA327606A31D;
	Tue,  8 Dec 2026 00:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gE5EfIlp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D27D1F00936;
	Tue,  8 Dec 2026 00:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691421;
	bh=Y7SJU9wZeW0fCLN6ZOh7Ia6HOb+TakdVNT2xKc3By54=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gE5EfIlpEqYLXQXHAqj7uTcpS/MocGEgQqOuIbZL4M/9hl/4gIg8/TaaZqK0N2fRk
	 bKLxqDNo4g0LLOq1g7LU7wyq8tOLg12B2h//V9mSIdRToYTHRWkAHvLcJ2uYL7fLw/
	 Cag9Xc5zrXzSQcMkAFIywjOrNXJ2YHZIZRMuA8FvvYXCfFArrPZ8u2OPRDQmIJjmnH
	 9WGAjzqj8m7KXySM+CZUGJ/1/96JxMFnXDaCNwqHjLK2PyzjpF4GjVBw5K4FiEEcMR
	 +q/yq1U12ZZXthIJc8r5T9Cd2gJ/KARcgL9pZt6EmFcJgrUQiotGyMAtokMZfYKOh6
	 Z2h9OZ714phXw==
Date: Mon, 07 Dec 2026 14:57:00 -1000
Message-ID: <84775a9809aa951d7a3f17063b3695a2@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Changwoo Min <changwoo@igalia.com>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev, Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/6] sched_ext: Add scx_bpf_sched_id() and scx_task_sched_id()
In-Reply-To: <20261206053728.2026272-2-changwoo@igalia.com>
References: <20261206053728.2026272-1-changwoo@igalia.com> <20261206053728.2026272-2-changwoo@igalia.com>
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

Hello, Changwoo.

On Sun, Dec 06, 2026 at 02:37:23PM +0900, Changwoo Min wrote:
> +	/* A sched owns @p only after ops.init_task() */
> +	state = READ_ONCE(scx->flags) &
> +		bpf_core_enum_value(enum scx_ent_flags, SCX_TASK_STATE_MASK);
> +	if (state == bpf_core_enum_value(enum scx_ent_flags, SCX_TASK_NONE) ||
> +	    state == bpf_core_enum_value(enum scx_ent_flags, SCX_TASK_INIT_BEGIN) ||
> +	    state == bpf_core_enum_value(enum scx_ent_flags, SCX_TASK_DEAD))
> +		return 0;
> +
> +	/*
> +	 * Without CONFIG_EXT_SUB_SCHED, which @cgrp comes with, the kernel
> +	 * doesn't set p->scx.sched, and the root is the only scheduler.
> +	 */
> +	if (!bpf_core_field_exists(struct scx_sched___task_id, cgrp))
> +		return scx_bpf_sched_id();

Does this need to test the task state? AFAICS, with sub-scheds,
p->scx.sched is already NULL whenever @p is not on a scheduler. The
exception is a task punted by scx_fail_parent(), but both the sub-sched and
its parent are going away at that point and it doesn't matter what gets
reported for it. Reading the state and the pointer separately is also what
opens up the races that sashiko pointed out.

How about maintaining p->scx.sched regardless of CONFIG_EXT_SUB_SCHED so
that this can always be a single load of p->scx.sched? Then, the
scx_set_task_state() change wouldn't be necessary either.

Thanks.

--
tejun
