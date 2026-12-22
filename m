Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958047;
	b=Urtjikyde+7dI662KHmDc8ahwzdmvB/JfK1Jj6VxbKuwFcuhyI/EKDl58bOhyUg0a25m
	 BV5z737HhJN63oH7YJFncZ4+WUk165xp95h18FvcdqDTDM+D2Fi0yat8zX9VKUE6LLeT7
	 N3w8v+M8sP6XGxoXtKrpx5fiTCq5id/kuxkJJJdtw4hhjY+XvzVpVtU5cCJVwq74U2JiH
	 S3b7xWa31ZLO58zz2Ivktu9Ton4UEsnl3jUvyG/p2hQ2AUR896N/70yxyVVEgWOe/BK2v
	 FB8NUSJi6m6ulo2SUw3IvBD8I/a2gHkPTeWTzBRg5PbAHyrDB6M0uxHZUhqJFr0//Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958047;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FpDsY0uDzkptl7+fO/aXJk9KodLz+vp9BF2Iw1DM8JE=;
	b=oIwjwudfYMCC0LSuxJIF9el95eLIlgJfxpK4J+DAFTS3yUwaffuYLBTuNcPoDrv42ETH
	 tFhlwAn52SLf2rcdk6zdeffVdW1/jWbbl4A/D5xzSIRjcqV10FKQhlBMvLFz7HXT+OcGI
	 +9hCRW9OEqsW7iQMbcQWVVdJzg/DXqYAG6CCy9HVGkAmYpNHfdrXEdg33cduWZHrDeOUh
	 mHv6sh7M6eg3WOmPcZp3PfAib9c54mwnByvjSyuaaqLcC0vDgnGS5jxooJWkg5pug1qDf
	 Sjmk6f++k+/Kmw27EKtFYOvkqChAtKF9OqEx4CIocvRVvaC1e0LTqqwsOaNxu4XKH8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Eb/KsBuM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93061606A334;
	Tue, 22 Dec 2026 16:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eb/KsBuM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042F61F000DB;
	Tue, 22 Dec 2026 16:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958047;
	bh=FpDsY0uDzkptl7+fO/aXJk9KodLz+vp9BF2Iw1DM8JE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Eb/KsBuMV7xcI+aO+1gF2I6zLbZPVedIv2XoCCs7LU/V9e1Oux1M07RGm9Lp74sok
	 Qpwn95QSUf9qhdgHccDf4b5StEmn0ovI2YxQVqTp79Fm2W4OT4Ynp+29iJpYttrbPX
	 IW/n38u2Z3N7ck5/yKOKNbFnWy22/RNjXrnCBySkSLeq183i5xu4/Vse4wnv7q9g6G
	 voWa6icMhmDkcJlEXKEikoTU0HpGEyT5Um3aX02FTxGPSoldL9wfUBekMfzYmez7nc
	 crNJ7PwG8JLUpJFGlqNsI1ACHr9e1nf0+qScMFj2e5tTEz3Jgj+Or/PmwkoqTozMoB
	 luT45tLJDqUwQ==
Date: Tue, 22 Dec 2026 06:47:26 -1000
Message-ID: <d7a1cb961b4f3cd02129f2923fa4231d@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: yanghaoming <yanghaoming@kaihong.com>
Cc: sched-ext@lists.linux.dev, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] sched_ext: Avoid queueing kick irq_work after CPU offline
In-Reply-To: <20261222084026.40129-1-yanghaoming@kaihong.com>
References: <20261222084026.40129-1-yanghaoming@kaihong.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Applied to sched_ext/for-7.5-fixes with a stable tag for v7.3+ added.

Thanks.

--
tejun
