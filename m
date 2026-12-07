Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796602935;
	b=f7swTKlrsgvKFhKjRpZnht2C7MBf3etgIDeB3VuHKwgBYg8KGk3aFm6WCHFTBE2hrQ3i
	 uN4S9TvcTuTGDKUq2wc2QB1oopOIwYdyb2vZIwIW0H34aZ5NLPcb6YjaEfr26m2iCW+Lo
	 vqoK+kfSPzPxMbBCpEvmC3F6G8b2IaOBLUFbHRjtfYt/ZOz8WU0vYYxsxhhMHcsi4ZfOt
	 roFyCAEoxD8chb2ZEBXgiaPnUXNS+alAWj7FnIc1dMOypPm40cSbwfm/cePKJM/tFC9yt
	 iWwYiO0S6xFih7sKk3sUHeT0sExA3TH05wi4WCXRnkSr2ws07134WXuRqoMhZG9ZfQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QUf8Gve/4kmJOCoPIKPTf8ktCvaCBJbfR0a/93ApoFs=;
	b=0Ad+K/tmL+5ylgBRseDlUT4IRFcOoRBK/CThu4gzVgs9jCbO3EvokZ264tjGIWlUNy32
	 cRw0DjbHTDsfGPkDbmPta/q0Hev0OzQyfCSQcNYevtsz2AySaJ0Omo8cx20j5FdS/S4+S
	 11oMUUKjaJPXQwkNnaEn0BLexTs2wKH7qPzBRBVGXDgPPEBMdSdDJBLuvtE1n+HCCAhRA
	 ErfWNQy7x5FGoaEHXxz2heJ4DChFn9Ya27vNbEGeJk4x5zvBli8oiVRyeCCkMGC2hgSdy
	 JqaEy3OWpZHETqIGc02ZqWgzNjFyUUgP2GAxmnbqKYx+wZmzpt8Ifr0wloWfzhlL/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=WXRpHjMM;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890A1606A31F
	for <sched-ext@lists.linux.dev>; Mon,  7 Dec 2026 00:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=WXRpHjMM
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5545be03dcso127301066b.2
        for <sched-ext@lists.linux.dev>; Sun, 06 Dec 2026 16:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796602933; x=1797207733; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QUf8Gve/4kmJOCoPIKPTf8ktCvaCBJbfR0a/93ApoFs=;
        b=WXRpHjMMVD9R2qxPrFg886BNHHx0exbPf8pXEhgW8gYRcYLrQbbl+2OQ2thXhb6GnN
         Fmmp40sV3J4cU+EQNbYqhPgJK6JKM9I7DQPYr5exQOmDdFU+DxxZqZZ5LJE6Y+XjslaO
         ZaazH9+EC1EGJUHvO6OLok/7YgxkH0n5hDVf4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796602933; x=1797207733;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QUf8Gve/4kmJOCoPIKPTf8ktCvaCBJbfR0a/93ApoFs=;
        b=MaVjY+3tVGc0vl/c4is0NKjjFska19L5UU9fihK6Nqzh7Wr+EmW2YyLXYpcOB1Cbb8
         KOSHnbOIY5pfFNFwcx/wedE1OV7naqnHvVQUr6nZzu+Ozf0HCCMj5kS5gBdUTMHZBlnp
         737oYi3h+O46TSLQ4qmkJMKlS9H+KDCEnsQ0KWaMZT9NxifduYtaqlM+9sKTWVql2FvD
         rOhMiGz48V8pCcQNUIqETEVA+Rr9B1icp26qu7nmcqn/3pMEZX1xv+P7DiQvirG6wWmC
         zIBfERQbB5QIDjlFlORpZUcXA7yVqPFJRhvCeXyTKebgQPKDnTxhsVK4EXzrOp4mvlQ0
         P1dw==
X-Forwarded-Encrypted: i=1; AL+hErHzKqm4WH6Q0gIT8Ndm+Mgb0YhGJyjwCHrCA8wCxqEPLpe3CU7IvPW9exGrO6SvOMn+kJpy5FhYk9k=@lists.linux.dev
X-Gm-Message-State: APuU4Z8kuy6rrvHPVMihct26qsNLi5mQLjNMbLt7pPeCk2Vg6Hs2Rrw+
	RdRhfP8UlU4TnnRPH9L8ygyRZctDDPqtXNHtTcRqMP6XhaoG+xg5QqabYImBrHnTFwZegxKvvzq
	dKT8ErZg=
X-Gm-Gg: AZFdTZcGfnMFJRMSI0ctTwnQ4S6WSv0Tm7BVarMSDXH7zwFYnrL2IYey2a1/5DsuZoL
	X/b/suZ58VRcGqNP1AGjyZ7kKUJ84lgpABtgMKI+rzxNYyN53ndvn4Ohbn9c+qar/TGcC+1fMHZ
	yvDKjheNGRvRkKjvyfsLMiU7eBGZnxDg1L0W4MvxVtKHj5EG+y6+yIpjLMeGFx90ZhAvc2Gw7lm
	LnWZnDNpSv6cCGdkf3wVLYf43YxoXkPVXNlI3Z8n0GkoSIXmNeD4qpjmjOmMANXD4zbh04JBRx4
	s0et3KhtCl8+UjrDnewCv54sIIY1luGrYUKxKr5Lpl9DrofBenrXQnLAGX3kRLrt512Uk4EswSK
	guztlLHhEbYvrKyP3z5BniYk8mNHe2A2zj/vaOcXlHONoMj8POP1vLifz5BSk/vC/Xl1YmCgeFe
	8v3d5G3nf2ATnYKcpyApx4RECUkKACP6R1Rb3LOgHNaRu/xvvN0bsRB2YuA6S6K34L9cQd5dBZz
	IdEAAgDJQBWU8WF5Dp+9q3IgHmX7eRM3LOayQvL7nPuAa6xmHH6O1kxxqfHQ6t2OiCQEeMihVwm
	HpmFEe4qy+owUzp7V+5WNCUbrJtFXB3V9Pq9QZsMndtwEKgQ09hJ8APHpQDnPPveUWNEcaiWnl4
	WXQ==
X-Received: by 2002:a17:906:c3ee:b0:c52:7613:9b3e with SMTP id a640c23a62f3a-c5276139bb0mr311615466b.18.1796602932845;
        Sun, 06 Dec 2026 16:22:12 -0800 (PST)
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com. [209.85.218.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5536c7e210sm169867066b.73.2026.12.06.16.22.12
        for <sched-ext@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 16:22:12 -0800 (PST)
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5276c2a802so179333766b.3
        for <sched-ext@lists.linux.dev>; Sun, 06 Dec 2026 16:22:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZZSx0neMUw3/89YI0WG7tyyzDpmLVAol87heRmpoldpG7Mzx/s94pWeJ5UF1hF4PNSTiqWzPuB5M=@lists.linux.dev
X-Received: by 2002:a17:907:2d22:b0:c51:3cf8:7d07 with SMTP id
 a640c23a62f3a-c526246ad39mr511933466b.29.1796602931945; Sun, 06 Dec 2026
 16:22:11 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204093507.424049cf@gandalf.local.home> <20261206072525.GA1047183@killaraus.ideasonboard.com>
 <20261206184055.541468d0@robin>
In-Reply-To: <20261206184055.541468d0@robin>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sun, 6 Dec 2026 16:21:54 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
X-Gm-Features: Aa3M54pVOLH0N_D3hhY_02qt1nHrqgYf8XVopefp965A9vJAoQNK0n5Ye5ilIFA
Message-ID: <CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, LKML <linux-kernel@vger.kernel.org>, 
	sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 15:41, Steven Rostedt <rostedt@goodmis.org> wrote:
>
> I don't find it negative. What bothers me is that I do not feel that I
> am the author of code created from AI. It really did all the thinking
> for me. I was just mentoring it. It found the bug, it created the test
> case, it verified the bug was legit, it created the patch, it made the
> change log, it made the commit. All this while I just watched the token
> counter go up. I did have it make a different change than its original
> one, but that's what I do with junior developers too.

I really think people need to just accept that this is the new reality.

I realize that some people are still in denial, and think that LLM's
are hallucinating and making stuff up based on random pattern
matching, and think that they are just doing predictive text entry on
steroids.

But those days are gone.  Sure, you can use weak models, and you can
give even good models bad input and bad prompts: garbage in, garbage
out.

And nobody claims they are perfect, but neither are humans.

And yes - those LLM's are still technically doing pattern matching.
And you can argue that the steroids have just gotten much stronger and
bigger.

As do you. Every day.

So the important thing wasn't that "the LLM did all the work".

The important thing was that you reacted to the problem and asked it
to do so and got the result.

And yes, that's different from even just a year ago.

Welcome to reality.

                 Linus
