Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870725;
	b=ogv6+3/Nu/PrVa88AbFL44uuOWI9khO263RHpMqcC5QkrtBibae1tHh4o/vLTdtXvp6c
	 3pP2kKBKlkuNe/SXEbpbfgmJe8hsaCjtsB5NXIfYEH7JKxN0WaZJdwyMlkooR+M0zfrQl
	 261KLxzMd/aShzpYy3UeKqzUSlCgNcy/KldwlhZ68c/PvVqvwpEUIOSLX41S00twfYuGP
	 F9ayyXEIRHsuZy2FQkkARJNV/DazbclQ9RXwGLgkyfpgzfQ6epOkcolY5PzYhAWQSMRQR
	 MZt8VnRBKZA83b4M90En0Akk0MgYTVmTWzOylT8OK8BgaRqGykOkqUk4sU2Kl+mk5Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=j0+F0dCm7NdqA2en4/xZuOVjUUt9ITiSPyy5T8LeLoo=;
	b=ehvk9QmzZ7bBN5rQwW6HDHELGo9zIUeypRhJcwMEwv0aBh4Cqv16PUjjwvw3vXist3WQ
	 LUHf1AbvCb6KRb93gV+e7crJrVRV6/F4aw9awTgbQF/orSchwNcGC+4uQT2Je/5dUyhr2
	 9RmbnufZk7u8dNcQ8Xscq8URTCKxvrC+IAnP2hf0c4tVZiYrqb88EXgRON5whpepRSbEV
	 a9kIWSAvDhz6K2VyJ/26nzssd4BoBbUl00AHRBxx9alsccOouP/+n5mlUYiAQAizfnH8/
	 4rQ9p2eATeHKFHuOfiAmOgZ4iXISWNkqDOASUy7i+4LF/bUggF1cI22BYfbaWim2PnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GflIA2VI;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3AF606A32F
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 02:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3AF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GflIA2VI
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so869354a91.1
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 18:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870724; x=1797475524; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j0+F0dCm7NdqA2en4/xZuOVjUUt9ITiSPyy5T8LeLoo=;
        b=GflIA2VIqNwyexpxzy1udCSQhAQOjWEV4xpEQobzXD7cPNIoLFrVkQNTf0Ds4aIb76
         cSIghwpENt6CzaJiexNEZvTX2CEn134Nv/zwMovyuyMeh5/a8qvi4fWPD/B+XFLY7nwd
         BTGKm0ZF2Cd8SimOJDYRgQ/a84oO1YpTXxoODl1cjo2fMzxGLIRmoeMHnaqUPl48P/7l
         33HYt3/lUIAGmty1NDOj2mqKHD4Q9mR7ogolpTpMvhVi2TC/R5vBbjts5cd6fwbLIBKb
         QAfi/FQS3QxEhklZRCCeWomddExUxZ5Ut8HapLgoEpyZXo653csbbotzl1B5gtKZESq5
         0MvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870724; x=1797475524;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j0+F0dCm7NdqA2en4/xZuOVjUUt9ITiSPyy5T8LeLoo=;
        b=CmV/ANNT4m2L1n4xlWMyymIcED1Pof4oJNM+Fq+3vStPMg4IZaCy3iTz+zD76VXThs
         GL9lwWeKBGq2Hj39I2ELa3HKyCBWD1B3uniCi7MHbqFLaqlGM2eqfsEp25ADoaXCAztd
         pYteZAn/fzUpk+hVV7GFasuLBo3Et14Pcs8NtJOvz6N/us5mUXu7Z2TPtOPNr6JYYVu2
         8WwjDn4fesSqXrhHitRGCcONgKiGCsWkIivPScHUxM4vVNgt+7E6tNpZQCiC1QpLlbX+
         PnrxRppC0S6BfIY6QpQM4v4OwEN2gxmPm59NnBQ0yv7tpgaqIkbg4HUFqNZynXYud/5Z
         BBiw==
X-Forwarded-Encrypted: i=1; AL+hErFuMIyJoe7ON/Q0s/YyCWEHdZlrs5eYJ4mDbWR1Alcxm+7sed0er+cbDWS5s/MAfa+pHVAyS7bUiJc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHZfE+dzXHbGjIM9sUP32JBKwLhUL3DIV0E/IJp9ALjIrW1XjAp
	rZqig/Gte4+ojdabOPpejXq+llg7McHlrgjiM7AU5N8bM7emZ0Jg2JPX
X-Gm-Gg: AZFdTZc1ctmcAXquklhX5ABOtJC6RzSKYjyNrwl9aPTaxlICLCUs49G+KCKQu/K09xc
	ErEI1CnDb4BzIPv0E+cp9KHVQoqvjFDpM6TdTWO2wvBzIyt71irHVM9kxgqD55J8kl8sPaP5NtY
	zgzEIg3p2VkO41z8emPxO8pgZailcWxRYdiZkX1Jfv6knz2xXis0m2EUUo6YGcbwb36fdEKL/mO
	sz9NDQ5jJrlV5Y1KDqjULaTRbEyOqNFbD/vuyesvWKWuubaiZ9LYAhQa5HsZva2m9kywsYjeSbH
	zMb4t4CzQCDpJxPwdkIEZ+lSOt1Vlzof9npv/87RhRtlGv+dctKEAUqelJ0q5cvMQ2xSvRlptDO
	dIWtQmIDQyLv3qRxGeF2RX7e2YSYRIzDl4oYvWzWaaS3XqkO30cr/5XI80Ji6AuRfD1zsLSUAu1
	ndN+6Vn1Q7mDHstAhW2vUo3uJiUbA/ja3c7R0Za7IpONZ/sdaRJf9yH+E1MBLIV/AopnufQbOGC
	WaCjRwzfRLT0I477QxshZUsot/s7Q+VPJDPEPNArluq7sqUWIZYgzKNPVVk93GtMz8KWr+/mnTb
	lWeHk2eryjovBNNPgw4PG12q9D4yMZAQjNeA7kDrqwznsbTkN6Gx/NC8EsmYoZPVcPSTM7Oxlx1
	UWejkOLhhm1MqumDuiEIfyD4ojdzGwO6wRzQ=
X-Received: by 2002:a17:90a:e7c6:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3b86f370f82mr4667701a91.11.1796870724088;
        Wed, 09 Dec 2026 18:45:24 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d0e45sm2749587b3a.12.2026.12.09.18.45.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:45:23 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:45:22 +0000
Message-Id: <DNGPIED00U1D.RS3R2EGEE4H5@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Quentin Monnet" <qmo@kernel.org>,
 "Tejun Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Andrea
 Righi" <arighi@nvidia.com>, "Changwoo Min" <changwoo@igalia.com>,
 <sched-ext@lists.linux.dev>, "Jose E . Marchesi"
 <jose.marchesi@oracle.com>, "David Faust" <david.faust@oracle.com>
Subject: Re: [PATCH bpf-next v2 2/3] sched_ext: Use GCC's __arena keyword
 for the BPF arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <20261209222629.36046-3-vineet.gupta@linux.dev>
References: <20261209222629.36046-1-vineet.gupta@linux.dev> <20261209222629.36046-3-vineet.gupta@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 02:26 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
> -#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && !defined(BPF_ARENA_FORCE_ASM)
> +#if defined(__BPF_FEATURE_ARENA) && !defined(BPF_ARENA_FORCE_ASM)

This will conflict with sched_ext/for-7.5.
Tejun changed the same line in commit 0a5e9cf2525f
("sched_ext: Sync common and compat headers from the scx repo").

Can gcc compile sched-ext?
Is it a prep patch?

