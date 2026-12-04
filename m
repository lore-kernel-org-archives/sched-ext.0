Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410652;
	b=bwTgYB3NNm2YOuFC7RnECFglZC3BCvcpG6eVbLfJ63cN8tVhJPr+X/M4m0yYdsAq5Bmr
	 K0FP5Yntg5KRxbdsoiH5UtnhT2WZmbOyYUH7fuHkkhZusV58wEHINj7Z7/mHbA6unmt1l
	 we3chXWW8XI/geSKjXZtUwCcq3vCXls/gBBcfbvr6NY+cMfA42SM6WezDzyY3e0hushOY
	 cbQeoHlyqsqjflNb6zIEVXQb+XlHNFMnaCKL7ixbOQiBkiJDTYyN/Yiif9U4N383m/MBV
	 BI/2a1Mftz39qv2CvG6oIezmZp9s6M5LZ0UQkmPQ3lZuPvwWkRZ+L6WusdaBg1m1GBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=l+g/Ne0xnTO8zJkJ2rYnw4wP8doPHSHVALcMJndam4w=;
	b=o0wZF7Xi9xb0HMN1Up2J3Zrs/302c7pTsYj4eFl4p9NVp5Z7l4bcIaiwb9zz2vjATs4r
	 2yDaMZ038u+/RSe6EX1fqZFMcjnKcXHDkBDrELEUBbR99eLEgqeDifBLcAVqELMbR8Xun
	 Ahs0zkusJ6ZoUCqDJ43c8HXsiKwwgm4HodwKN0N/46GCfShkkb3AwVGl7xiB3Q7cbfFYS
	 /adR3rnGEOi5oYb1ndBMgpS2imXgh+FjE2bY4ZtuEWV89mA2VTmtwbnMYMU2LUA7a/nF4
	 aq0GAqTAxaXaQ+pSPbe4vGWEL0cL3YbkW63ELfbOCzD3t/EhjYQWV0J7jzvb3HYIsHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=VsLbX8BG;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E659606A32C
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 18:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E659606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=VsLbX8BG
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c50e26763a4so219494666b.1
        for <sched-ext@lists.linux.dev>; Fri, 04 Dec 2026 10:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796410649; x=1797015449; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l+g/Ne0xnTO8zJkJ2rYnw4wP8doPHSHVALcMJndam4w=;
        b=VsLbX8BGiZCV1h+F9YkpCNpFyW0ZtSh/DiF5u9PPzilEBlxIYo00qZxHJz8H7eyrUq
         nunva0+i+aCUlUGzhMM71Few3tBLyfuo7DBtPf8L1E/x56nmF80dbUpXM3EIe/1Lnnz+
         THQLA1ijp3GFpnE16AcHt/CfcEhPGsoOS1qb0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410649; x=1797015449;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l+g/Ne0xnTO8zJkJ2rYnw4wP8doPHSHVALcMJndam4w=;
        b=cprmY4MV8ayBskuBAYkbD1xMeG/dfyAoaDIfbhLNmGoNwc1SkVpxba0e1GTnZarm3O
         tFnPxW1HYJaeSZCJglyywpdvLoHJH7jRK2MNWqPd+ZYXdMhA1rmoEZAb/B8lxPNxA040
         1rIEenWAYoYqjBd2lKKU/UHyB3bgFU/wqLFVP5JXYhvBhVOj7Sl2fOqx/TVGJxlnZGUM
         S+mr7zXcuV9XLudccUnBjGBS5RNwe1k0PL1bocGz7vj5Xt+hfJsjj+l2qFAL4k75Df8a
         t+YOnRLu1tjkLqLAq/yOxZzTacMqa20aK8yZf5vowCFb+07sHWQnftVD10MbEzEYuflY
         iCkw==
X-Forwarded-Encrypted: i=1; AL+hErGiF73kiBT2RjG2pRtraGcJH1g77VsMpZHoh/95P6RmbXpVl1f710Hwjwug+UyoGyRNyC/HzCnqdCs=@lists.linux.dev
X-Gm-Message-State: APuU4Z+qwH6gFCvjKELJdu2s2mvLm9u+i7U7I6r226Vao00zMRSSdQXW
	Xq9FftfM5lrxIhEiMmoeKfe05DcneUg6aP7wU0lX7RBSI59q0d9UC4YJA1f/3lsJpqjigAbWOAa
	LMzVcXPQ=
X-Gm-Gg: AZFdTZeLHIiJgtaOlitzJ3bV7hgyhKpx2X33BVSOl1LnaiTpjHZaNsbrEkMX9ZQ421I
	h3MS3mdpb+d14ZX3JWret5DxL4kDQ5EHeygKVKkZiY/HNYQm8K36i4RmjO2uuuy639AwayPNfrK
	dGJ/K+RlW1eQjqWPVxAO+lc7oX8WhM5WIvi8CsvoMW+TyXfZGCbXlGOsrl7mLBcpR/VjJSK2Uct
	B5jsaFOniCDj4D5ij8o3REGXzpdOkTQ7/eLioqQ3/wP36MnSH8oB5Z0P6aG27Iol4rmVXdLqf2K
	8l+1A98UhQRKy9Q1F3CdR6FeArej0SqlWIv0XVfsZYXLs2J126s/pl2TbnCxLtNCdclJUSLai3M
	bI5kntYHpXVytyF2xA8rYTWqJdImcTDagVfqPkMgknLp7BK4KfI6CJiRM7huwBr0Yi2n/0ymNgm
	IWz8aS/xIVq0sbFY6RlsDA5vxMMOuiAUolgG+t+HN0j19xLoBsiRiwCZWXM+1pVfDG2OXRpPxuQ
	pVS6WX1tPFLdgaWnPnwpEoSxp2WJwZxQ1XjWJ8ebzWfZMSXPlzFGjSiYjD5+gYCJU96AFWYbnz6
	G66pzq7Zh/kWXQPDXfzmG8bEw2Lx2mDKjlQXRYmfiC+B/Dsj1WnxZihuUy+4hF6F3hDQGeWJa5H
	g/C4=
X-Received: by 2002:a17:906:99c4:b0:c50:95a4:d2d9 with SMTP id a640c23a62f3a-c5262522241mr197377166b.49.1796410649436;
        Fri, 04 Dec 2026 10:57:29 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c527cca8649sm23977066b.65.2026.12.04.10.57.28
        for <sched-ext@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:57:28 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5188e17487so220880666b.2
        for <sched-ext@lists.linux.dev>; Fri, 04 Dec 2026 10:57:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFqQc9ABbC/+tSsW9xN63rJYKfCZIot83blVAxVnYgQLWlfvMT537JLdrMLz0amOpNToDy6cilzFrA=@lists.linux.dev
X-Received: by 2002:a17:907:3f92:b0:c52:53ea:2383 with SMTP id
 a640c23a62f3a-c52624b8486mr236738066b.42.1796410648768; Fri, 04 Dec 2026
 10:57:28 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204093507.424049cf@gandalf.local.home> <CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
 <20261204134723.235e373b@gandalf.local.home>
In-Reply-To: <20261204134723.235e373b@gandalf.local.home>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 4 Dec 2026 10:57:12 -0800
X-Gmail-Original-Message-ID: <CAHk-=wigKJ7fnNmt_Ree-6jLN0So6jYNhCra=5igksKo1Vi5LA@mail.gmail.com>
X-Gm-Features: Aa3M54o1CKpj3MnAW5_Izj65W1nYHBCmm-owE_bCWyP0t3BbU56WuV0SlBQDDtM
Message-ID: <CAHk-=wigKJ7fnNmt_Ree-6jLN0So6jYNhCra=5igksKo1Vi5LA@mail.gmail.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, 
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 10:47, Steven Rostedt <rostedt@goodmis.org> wrote:
>
> But isn't that what the Signed-off-by is for?

Yes - both legally and in a "if problems show up". But the first
author is special.

And tools are not authors. Not dumb ones, but not even smart ones.

Coccinelle isn't an author, and the fact that coccinelle is hard to
use is not an argument for why you - and not it - isn't the author.

Yes, claude is easier to use and a lot more powerful. But that doesn't
change a thing.

                   Linus
