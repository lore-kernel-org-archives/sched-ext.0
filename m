Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613961;
	b=3mVTmjN/zfSfjvP7mvTufhdPQbCQZvG5AKjGbWo+w58fFPQgvDmwWEJAY9yJC3KKNTY0
	 Gf+zVCtmF2hEoDU7FbK7rQ4FlIofCToM7E80l0dThhZ0R4pdpxLIb3KSYgXHz8QUhTty3
	 9idbAEPm3ZdKMgD+CtNUO2PQJEMg4oE4XaoJIOwpkMG6TKnNqMB3avxIymq6pYlRnYTNX
	 MsinEj3qKPw/1X7eWa9dRgfOwMpFYB/gWeRXqKt8S7LWVbKJt8MHyXOGbrCme7UPbDw8+
	 isqxCfpqp470SCUuy+03vV2CvlNBjAnDAVJI3Ad4K+kG1fNjm4XymMwbg9UfQyaiYGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613961;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VBpbWWu9efr/Up/7s9T/ANq68yl/ai882hVaregEogQ=;
	b=jqAZeXtnggOxyO+LeCqjYXN2DiJrLf1z7/NoVFT3kSLy0B4MVROr2LGUb7nHRcQqbU6W
	 LSDSKBFPaDRSjQPslkojcEAVs9W0ocdLcq/eQITo1K1wz/8uzEyDvAN/vuiew8c/wJVkJ
	 QKcn0phT4AMbytrfL9McCvLJwKUywST5HYXsWy/81NlzUq8FxeMXcMkT5OCJLpoBeZBRy
	 D47pAYtqCba25mChJ7+dpAtjzM6p02rbzsCZrP0CDn8PvGBrm5OccWEff+boGx2mYqJNX
	 +di3z4n4iTMVXrwywABEwdaBcWEKipRBf7c6Umft4bSVChW7chNMgqEcW3BfrN3gn1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=od1KCVNn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D705606A32D;
	Fri, 18 Dec 2026 17:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=od1KCVNn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E011F000DB;
	Fri, 18 Dec 2026 17:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613961;
	bh=VBpbWWu9efr/Up/7s9T/ANq68yl/ai882hVaregEogQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=od1KCVNnu0FFHSCnj5+2L3iJreMUFoqIloYMp5/opJvjdn6/crCEfdDSVb9MDUjAr
	 LXDq1UvRKbmi/vUjf9Zx8/5ggxfb6aYBAypuFMrQnXoXglnUt6NzgsASA4XAeqhmTK
	 Hr6vSgpsDkHvxfjyuLmvrca0EYCQFiY/abDgnZLDonT5kfDDfoH1vr3kq9OZU4wGEU
	 IxoNxNkD9JE6W2biHCRApzVcuEHJtYdIyxKnPiSy2Y8QbE2AuyT7HnHjSkSVon+Wer
	 h/rO9SwDUhP6KxF1/zXysD7gOr9T7tPz2sCE28KrWETzhFK9/WGP/Spk2ezTq/MHNH
	 skwocLdz2vosw==
Date: Fri, 18 Dec 2026 07:12:39 -1000
Message-ID: <a0d324ebaede74bd8d5a0cea8494a946@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Kuba Piecuch <jpiecuch@google.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5] sched/core: Renumber WF_MIGRATED and WF_RQ_SELECTED consecutively
In-Reply-To: <20261217162921.665049-1-jpiecuch@google.com>
References: <20261217162921.665049-1-jpiecuch@google.com>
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

Applied to sched_ext/for-7.5 with the following tags added:

  Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>

Thanks.

--
tejun
