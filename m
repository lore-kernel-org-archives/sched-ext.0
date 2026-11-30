Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057736;
	b=OLq92NcB4W9kztt+Dw78VFnWaBFW/UeBs/o3HtNU1yEp/uw/jW1fe/JWrjbCQQISrnBT
	 xJZltv9KtHNmGq+bfS1LqJWA73hh0r30AI+k2sNhNFLmWkgVnoFVf3cjlTu3lbdRGMUTt
	 f1SpTBZhJPevX2Rl5pklrI18+UPcfwhsgRn/fxupOS+YtNi+Fq4gpJtTBNjvYiIssqOXK
	 w4RpDivRrHAYddHiZBBZUN4sZK5t70fF2blE6Wx3jSPvy/NvSq6l3QOsVwb/VLlpwRV2D
	 GJM90h5YF5puxrrUCUlGKdGT3LAMqgVU5MuLCtPe1JAh1d8JSylfnEDoQ+s4qABOg+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057736;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LCC+hVgDy34wy5CpAcTUTkGP6nGC5QQLS0d4mMTU3uE=;
	b=JqtSYpgK0iQX83veWLWYm9QCRqURTwDa5HIrNqrpB1nzgL7pcBCsuFPNBHn1aUS5FaYa
	 IgDva10Ghcr8zH0qeJpfr8NYEgrWkWlhnt2Q8/jDjqIEOm75Zb5q+FRGzPn9DTnF5er/s
	 aHC0sUZ57cj1wkzl5Fs79EKql/rhWzAwBNavb1QybvGJeCxJhCvM0qPNMuyiKsaLzZyKU
	 6ZET9KnsGn3AeBIngHjBMXze64+sYBPsAARpZKgDV75jYYTKqpG2nSl539J3UqnEZ+cjx
	 pJ0T2FugFWRY25LCX/LjBkICOEjH7f3qSD+lzayJgRSI70QS8mNUY8Et4YC8/z/m5nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5LUpKBl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12FD606A332;
	Mon, 30 Nov 2026 16:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5LUpKBl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E97D1F0092F;
	Mon, 30 Nov 2026 16:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057735;
	bh=LCC+hVgDy34wy5CpAcTUTkGP6nGC5QQLS0d4mMTU3uE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M5LUpKBlde9Q80KRdTXsHLVNMYapFFDh+eFij8O0zy8FVCvkzeagS3hYA4iOGPu8b
	 97G34t/iAGzK8pK+QC4AyFVmFvpDRSwB2FhXTfpyNXSt9rm+EFnkQEeCbYELkymuva
	 /gjyC8yx25ud7+Hra+0kwEVly/mAqIZEXCH2P86d7GommDbCUAKG+PWcKbub9fYYIG
	 f2URpaxJvZ5cbzk5OoLEU578ma3XwC25HTyVNT/6jwxicJxpR387jJVzj0mpAki94R
	 wzzldmgcAVtMDB3XFHDzfaAH1IYEt3R93Yrxwf4kNxxhzRI2/mCeFgD5M6rgr2jCq6
	 LE3bieTtdVHZQ==
Date: Mon, 30 Nov 2026 06:55:34 -1000
From: Tejun Heo <tj@kernel.org>
To: Kuba Piecuch <jpiecuch@google.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] sched/core: Preserve WF_RQ_SELECTED across queued
 wakeups
Message-ID: <aw2qhkq7hgv6fsP6@slm.duckdns.org>
References: <20261130130447.2225810-1-jpiecuch@google.com>
 <20261130130447.2225810-2-jpiecuch@google.com>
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
Content-Disposition: inline
In-Reply-To: <20261130130447.2225810-2-jpiecuch@google.com>

On Mon, Nov 30, 2026 at 01:05:57PM +0000, Kuba Piecuch wrote:
> ENQUEUE_RQ_SELECTED tells a sched_class that ->select_task_rq() was
> called for a task wakeup. sched_ext exposes this flag to BPF schedulers
> as SCX_ENQ_CPU_SELECTED.
> 
> When a BPF scheduler sets SCX_OPS_ALLOW_QUEUED_WAKEUP, a wakeup can be
> delivered through the ttwu wakelist in two ways:
> 
>  1) from the p->on_cpu path, before ->select_task_rq() is called. In this
>     case WF_RQ_SELECTED is not set and SCX_ENQ_CPU_SELECTED is correctly
>     clear;
> 
>  2) from ttwu_queue(), after ->select_task_rq() has been called. In this
>     case WF_RQ_SELECTED is set in wake_flags, but sched_ttwu_pending()
>     only carries WF_MIGRATED across the wakelist, so the flag is dropped
>     and ops.enqueue() is wrongly told that ops.select_cpu() was skipped.
>     This also results in undercounting SCX_EV_SELECT_CPU_FALLBACK events.
> 
> Fix case 2 by preserving WF_RQ_SELECTED across the wakelist in the same
> way WF_MIGRATED is, so that ttwu_do_activate() passes
> ENQUEUE_RQ_SELECTED to activate_task(). Case 1 is unaffected.
> 
> Fixes: 3539c6411a7c ("sched_ext: Implement SCX_OPS_ALLOW_QUEUED_WAKEUP")
> Cc: stable@vger.kernel.org # v6.15+
> Acked-by: Tejun Heo <tj@kernel.org>
> Reviewed-by: Andrea Righi <arighi@nvidia.com>
> Signed-off-by: Kuba Piecuch <jpiecuch@google.com>

Peter, would it be okay to route this through sched_ext?

Thanks.

-- 
tejun
