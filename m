Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278976;
	b=BljaSMilx/v0XwnapoVjODfNs7CRKZdcRpVsWgGQ2WEqXO7ldsXbwvwbFnEJwpbSRSdT
	 33DaCInCN20zadc9EmDZ71mCqAbpqqknm1zNtLH6wo8arfp3vr1H04JKKypZzL8VNfvBg
	 KvS6qJGxQZ0zShMfMicW5/JevnAd1PYHVXUAFMtKX33L3vMr81AG+eOcnrWChpM19Vtwg
	 6qWJetkBDYb+VqmFW29ysk6RHHDxhc2IwANqH8t0Wrn6E3QF1oss8Q9GffsvUV0SEqQzd
	 bhPBKkO5vrMoPVDBNmWAMlAmMJc3aO7abIoukXLxoGGHFCVrynyiOuYh9v8LylWutVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uGFXzeS5OpoOywYGzbtk4nIozd/LfAk8eINWloNh27Y=;
	b=t9zDMPVKp46KRgXFuBW5Z8cEqQSfXWrWciAY6cU4kTXZYJoKzh743NLYsb3nPc9LZ0Gw
	 8rozXXggPLWIMi3NePEEwIty24GPVMNQqte3Cxudbsoi2XfOQ9YGasmOk1koPE5PFKPb7
	 ZBgDBZdSuPx+Rxy1bH88EbjzK2aNZvednnAReyzQcLM9zWbxqTCWcGeDq+BQNA6Y6DWfx
	 B3jbAOudxA4oedpi0GOciax0UHYbhw/sv1mhRxHiT+hdq972xoqmm6S1L7BphnOWektMi
	 Vu35597ticL/ZUtrzjhWtsM8qk2GHhDcyaSlQn53zrfUKafXyEhUs8DIgzfPqin8mrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eaKZQxa/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C340F606A32E;
	Mon, 14 Dec 2026 20:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaKZQxa/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 284941F00936;
	Mon, 14 Dec 2026 20:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278976;
	bh=uGFXzeS5OpoOywYGzbtk4nIozd/LfAk8eINWloNh27Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eaKZQxa/OxmB81IEbkS08C6PYPiaUFiCRYqcmfpSpRvvscylg+x87UWaaL1Mwn3gw
	 UPcWSfWddpzxUA+WuRucVQ/ak/RZ+/qZMRYWsLakfWHZkCc9jDZv4lzSh7FuynWIr4
	 pe6d7Ux2aluBKCKYIPzel+r/ahp48mZcbcWImMxGGW1au5hHmB1UHZFemvw2TuPDdt
	 mxhzk0y2t/i8WpcTOkQDSIzsHDwFz/p6xkOh5WCtS8cYZ6yrZ/KNqrSWZ9MNyhh4iS
	 dFg2dN0yhIcFobe4qZ+GwRtq6lXVhp+kPDQGj4J+uNygsXVTQFTyT/V2WbH9HvyR/s
	 O5tDaIyDE7z0Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.18.y] sched_ext: Skip put_prev_task_scx() ENQ_LAST warning under core scheduling
Date: Mon, 14 Dec 2026 15:09:16 -0500
Message-ID: <2026-12-14-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214141447.2096622-1-jpiecuch@google.com>
References: <20261214141447.2096622-1-jpiecuch@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> This is a 6.18.y-only fix: mainline v7.2+ already applied this change in
> d954004205c1, whose remaining hunks depend on commit 4c95380701f5

d954004205c1 ("sched_ext: Fix rq->core_pick corruption under core scheduling")
first appears in v7.3-rc1, not v7.2.

> +		 * Under core scheduling, a pick dispatches only when nothing is
> +		 * locally runnable and can legitimately go idle with @p still
> +		 * runnable (see do_pick_task_scx()).

do_pick_task_scx() doesn't exist in 6.18, and dispatch there happens
from balance_scx(), so this comment describes mainline rather than this
tree. Please write one that fits the 6.18 code.

6.12 has the same false warning: it carries
b7d9c359e5cf ("sched_ext: Don't warn on core-sched forced idle in put_prev_task_scx()")
as well. Could you send a v2 for 6.18 with both points fixed, plus a
6.12.y version?

-- 
Thanks,
Sasha
