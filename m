Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616216;
	b=wcGNylmZshTn2ib5GtKKCgg1Djb8dzj2Tvjri0s5n6s9pqt14pmIGOJe33ncidI3vjp3
	 22nWscKiBWwIDokGu1pMlCXsqjbq7qCMob62jz3MC0NTPSUTYRsem6cNDGum7zE+FohML
	 VunsmdcG9Tm6MXx99e6c+ryjP+uHPMR1N7Jn3YjwT4QWN5o35X4Dg4Jx/v6ZIlDhuhCBS
	 +KcnwazJGCSU4fFpCpS+gIm1O0SAum7P1CFAatD7RLGBtIUKM1YsRDFnx6dQexqK4w01J
	 SpnJ3qHv9uoA5G4Irs9wdwNOpLhTMdMylWu5yorUl94TYNVcGGuWl+O5dattWBBYxCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616216;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=60a0/HLjQTWhu7YxyY2UEEVoE9Eqcv8bbTKkNoYxrVU=;
	b=XY8hTfrztHwrbeGu/DzaHyTobIBax+kkQidw/DjVeLCKi2RLoz2UGYGu5lUU7+gv6aHC
	 UCL7fssPeOXwPd2PYN/xWeXrHYD6hbATPhsYZBEc5NePfmhagXKzhv++AjQ/RNPWt5sOy
	 vT2A81Rj4B9HjNAA/O3XGnAhwWO9/xwKf4d/LZjboW9OKgV8tIzhEltDO3hxhJFOM7OMW
	 j+cN1t2YaHR76SuAe6AUjwxgu3IHHhGMqCzpObf+ueAFxV2hFpdI6YfRut151WACyt/dq
	 7YLvVqTzMZwaXzkFwmxuC5df8Z0qUETtttct69I+VJ6fFQd0LqQR6u3+VygHXh56z8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkF4KbSe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5BD606A680;
	Fri, 18 Dec 2026 17:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkF4KbSe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095FD1F000D9;
	Fri, 18 Dec 2026 17:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616216;
	bh=60a0/HLjQTWhu7YxyY2UEEVoE9Eqcv8bbTKkNoYxrVU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FkF4KbSeaMKV6tnQTKl7cFf6jPq7Zw+RljRY0gTMkLV+x7lFHYhgzwTvRpbWCe5Br
	 WvXxgBiLHdLsLb8HKuYQRfME4VQUIblkbBYJfSWaWcNzJvOuf6OPPtaWz+5p7x6vJD
	 JBlgAZ5YL8ee+td2nXYXA3tfjY42yNAbf1/Ni5/JPV16CKvQCmCT1/z57yRK+nLE6H
	 rhXUzSI7/k9mIHf1fr+jDA/ZBCUuJoNmUaYKa+NGdgTTqUm5jGCaaoOwiil9lpwPfY
	 v4ae9NFtHQBM8Mj226BVw3tfJYZW8h75Qz261oTTtAskRepWL7fudI/jp4g7B7nqbi
	 mbqBCsMOlR4Uw==
Date: Fri, 18 Dec 2026 07:50:15 -1000
Message-ID: <b9a6633fa54d561563b6b1bd241ecb20@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, Peter Zijlstra <peterz@infradead.org>, Emil Tsalapatis <emil@etsalapatis.com>, David Dai <david.dai@linux.dev>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND sched_ext/for-7.5] sched_ext: Expose WF_CURRENT_CPU as SCX_WAKE_CURRENT_CPU
In-Reply-To: <20261218174055.1964442-1-tj@kernel.org>
References: <20261218174055.1964442-1-tj@kernel.org>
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

Applied to sched_ext/for-7.5.

Thanks.

--
tejun
