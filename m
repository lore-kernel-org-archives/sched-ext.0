Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529427;
	b=As3EOHPTZdH3ZL5lh5vpjp9h0R6OARtvksVMP7mNr8MwkQEQBwM9yZa14sOuUk4qJN/E
	 DzbOjDiBVc00320dkplnpyy3MNLECYq6ZRE66KYqeegV3BcmMQQcrb580HtscL8I+qvgZ
	 acwjRN+4wNKLrQ/yY6R7kkCqqwV2E4cia/PjsTbLVcTsWB2iN3cwPAeTP0GEPyBoxmWMx
	 /GeqjeJ5IZzZ4s3y8UUY2rHozEa3e9Z01MaJd9jNmKaBdUQtp6nT8nHiq62jGn+fPNnxs
	 ofyTQRLCxHU2A7JQ73i4UWSZzn8RvvwDHpUiUW3XR61cK92hKRsABt/EgXziPTHOkEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=RdPTZILs9XMRH0FoB987raISll69cHVZya5T41AIydw=;
	b=KdahR3UJXDJKSv6sYQCpMxXoTXIVqk3mwKHiUQU+soyVUbC6XCcEdL2GJFD6hS2U2hfA
	 hWWviPMNOXrB9pmG5g0LYrhmKHIYl6ol+VGhQ+W9/vbay2a50YU/fz5hoWXPZjfpgj0Ql
	 OZeERcJPTgofGTNtB0V7jQhR7OFetxkfFw7lpN5/6kw96XX5gPhlspoXLfYmKDikIzX2Y
	 f5qnWXl1ZeGmdhq8W/Hs2l214fbybwqmIAUv65z4K4jPhj69CR857kTfP57uTPQjtahzc
	 P73YhfgAJwVWrqq/bM+bVk98o1Nn0j/SoqoA0X0peBtb4PMai0DJ//6fzc06fw072sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="T+Uii68/";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A6F606A329
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 17:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A6F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T+Uii68/
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1158546eec.1
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 09:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529426; x=1798134226; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RdPTZILs9XMRH0FoB987raISll69cHVZya5T41AIydw=;
        b=T+Uii68/RMj/4o8EF1LS1lgun4aiCiAfHUzR2pF+V3rJF62n7WRiogJanXJs19t7Ug
         DZ/4Qq+BVXS8NkbuKIg410qJKG1MTm1wXLFmTF/oTP7kloSTSryseQhYslZ6VZmXr/d8
         b3UYf9VtQhbZiKl528djFLPPBanFafNln20i3GbzxP/OWlPWjdc6Cs/i3zcj4zCqTu4u
         3/1SkmPNCBnoEsz3hXHU7B0nBzQQN0PQy2Va/V+tt8jIzFDx/ksPTXdEi14SOSlHEVd4
         m4bxwKxS+eVTuug/186qtgIts0utfeeMBIgS8/TVpbB9+GC/0oRxRhItOjwGMqr6whha
         2Neg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529426; x=1798134226;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RdPTZILs9XMRH0FoB987raISll69cHVZya5T41AIydw=;
        b=LInZjCGy2Q5NCSYtDPWGwFsk+7arC7u8Fv73Dwmn2j/AQdFMAwV40wdohZLRcVCLsR
         C2cSw/4myAk+SDc08gaQ+c/fXKtWQka02i+EYiEJ1Fd6TLU6ti/JQQLyYHdpdFWsW3tf
         AiGpFi2QFLUy3hJmyRcGjg+45ntFMVk5MVFsgLLjk6xxfF5MuDyQWdbVlw0iu1Zs/Z0h
         4BeM6CkVhl0FA0inCYyuGUIMyUxLMC7mwHFhCqjbjWNuMoyimMu4tLmjJNTqaQn1/WQN
         t+qqU8WSOE3dk7mXJ2fjpsUnFVipSoBA3A2b9051FoweL/w/8KEzslwf08eiclTNJaWe
         svhA==
X-Forwarded-Encrypted: i=1; AL+hErG8k6MuR9V/kGcFqY7Cx6+dDfGVjbHk+WJYRcpTWjNaiut1ZXiSu4VieLK/wMwCAfBV5Ca3MNJc8QQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFozaG5D530OxsbNa/LEMzXeXUooCau5En80KRWfer8QNaw12t5
	K8MF8f0znXWrmdp6Z2CAy/d76Q58/LgKNsZ+lULlVyPI9JnUTRUPaI2JmafjVIYwXPTU/J7VjgI
	uF51NmxWks93gWcTFwg==
X-Received: from dycqv10.prod.google.com ([2002:a05:7300:df4a:b0:38a:4162:1231])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:7487:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38a72613d85mr3391831eec.20.1797529425022;
 Thu, 17 Dec 2026 09:43:45 -0800 (PST)
Date: Thu, 17 Dec 2026 09:43:41 -0800
In-Reply-To: <ayOTyR-jZ0G1RyCP@gpd4>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <cover.1797477291.git.penghuang@google.com> <ayOTyR-jZ0G1RyCP@gpd4>
Message-ID: <20261217174341.3069717-1-penghuang@google.com>
Subject: Re: [PATCH v2 0/3] sched_ext: Fix proxy donor blocking on class switches
From: Peng Huang <penghuang@google.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Tejun Heo <tj@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, sched-ext@lists.linux.dev, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Tao Cui <cui.tao@linux.dev>, linux-kernel@vger.kernel.org, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Andrea,

Makes sense, your switching_to() approach is much cleaner. I'll drop
this series.

I found the DL total_bw leak by code inspection, so I don't have a
reproducer to run on your v2.

I'll send the SCHED_FLAG_KEEP_PARAMS fix as a separate patch.

Thanks,
Peng
