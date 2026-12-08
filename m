Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693851;
	b=Rzy9m0EiUSGxuXDkG20NJXkCLl54EF3VUHGBZSW9HovxI+NMsUIORS4iBYp5veAF6W5F
	 HIzg/bcr0EjJmNhQgEPBiE0JtwUWi+05N6F8YQDKPSe9AoJuZvnsWqW3RdrQagUeBaCkC
	 l4V0n0KaGYcrohGCGjqKPJ6x5t5ey43nOF7+dZLFaTl97QVbB0RkKvcpfPIiNSr3A0KLs
	 dr65ra7192y7b6Z5n2lYCgfJmOGbGG7iKvr6RqlWMcAfGP5owRycBxqhUGvUmOO5A7Aj9
	 Oz/8d379nDfD5cxMJW0JcN8zL/J1tjGTbgNRmfJSy4fswZqdVkkngb9v/kINF2JGe2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693851;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pE5/z5ZrIxWIoAgk8fFm9am3/28HFS8caZgS90U4Gbo=;
	b=1qNOSTRfF8rKsmQ/EN6fNkW6klsrLMIzGCA+cCYIc8qh9MocKR3xRJlPwwvgOq7KDb3b
	 SsXvWQcWIA4L/KYDMT8jCBbEpLEGto35YylbjVW9r+6EmLtL9KSHzl+1BvfArIdKaWhoj
	 5DsdfBSsX8+Fb7DBsFiudNFbCLIP6LMLzsftRgGzrIiBZkWRS5ffwHRkX/k6xE3yYyp0r
	 Hyil2L3mbSiG7yVj9jlBYL+GC2kmwWaMausB61dfZcYYVCvPZLBcMsBAnJdxxioy62Okj
	 boDxxiPPek4cIA01Cv58Y+qDQJpC8oN2xl3RkTUHRadbu0iFyXuyYTQoJUS1/fMteRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZzrfE2u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2617606A336;
	Tue,  8 Dec 2026 01:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZzrfE2u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1479A1F00A11;
	Tue,  8 Dec 2026 01:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693851;
	bh=pE5/z5ZrIxWIoAgk8fFm9am3/28HFS8caZgS90U4Gbo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EZzrfE2u7nfbA41D37psiIFjDDxSjbbHDnnWel6vh/r277zh0uTq0umc114RM/wes
	 uX6vkbrQd1/FJtOyZqAReQPFcVS7VGgKYQ/gN7frOCqC+ubg4WZKLSooMUioflBNAP
	 abJcKaQeqgVHvyXKGkh8K+6hPNHwS5Qqf/A6DUf7+5lfPyMiPSp7IJhWkN4KfcwPjT
	 Jhvv7AyXcAWOBMQgwwqwqVZaNoSB75zit6ZZfGaiLi4LSDt19fShZZU3vW1aoOdozN
	 2MllcTj4rhb81MYP1L/C8QVGaLjqBCQmJCxT+XOHRfG6iZPSCsRM6/tv31X41IIpUP
	 QUMMfl25VqBow==
Date: Mon, 07 Dec 2026 15:37:30 -1000
Message-ID: <90637c4072ae2acea9574e77aaaf8256@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Masoud Aghasi <maghasi@disroot.org>
Cc: sched-ext@lists.linux.dev, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.4-fixes] sched_ext: Fix watchdog not detecting all stalled sub-schedulers
In-Reply-To: <20261207124356.3756630-1-maghasi@disroot.org>
References: <20261207124356.3756630-1-maghasi@disroot.org>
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

Hello, Masoud.

On Mon, Dec 07, 2026 at 12:43:55PM +0000, Masoud Aghasi wrote:
> Continue scanning the remaining runnable tasks and online CPUs after
> requesting a scheduler exit. This allows independent stalled
> schedulers to be detected during the same watchdog pass.

I'm not sure the watchdog should trigger multiple times at once. A sched
that's missed in one pass gets caught by a later one, and if things get bad
enough in the meantime, the lockup handlers kick in anyway. We also don't
want to overwhelm the machine with these detections.

Is there a practical case where this makes an impactful difference?

Thanks.

--
tejun
