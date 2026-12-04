Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407588;
	b=kI5hawr47rkkgMsGnmsExn8L3eoRzVMFF6WTHwZcBEHmM0XZpYIK2yVDfePW1bZ2Tbfr
	 0tWlULDMGi2gL2g9iOHkIhl6t6Y0QZT/CPrPEFmNnmsHpGfniS09l4Nh9shd5oop8RVGy
	 /NJjVHgoQjSbSuJEPs6TVdVi63y+JqGqHnrJ+JvuaOgIlkg03MFhGVjhV21HDTLKOfDUE
	 xtHwThvVXySQV8tktyKYxI5nbvCJxMJZ+tJpq7VEfUrB3vNo6Ubkh++iFSaoqDyvU4BA6
	 KTJZXINi0oUHO87EJQdjwgDlPEX0ELMXQ8hHTrIwDibQqWayY8DmJmJLayNC7jY3aWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=idzwUJRGg+bN5wqy4SDIv6dcmb5odI60Hqvm5xmF8Jc=;
	b=xrevgDLZq4L02muHg1UpEhj4Gkj5m+lctWMeimra3zZ3e04CWsxWQV8n9WF9FFT4q1te
	 Q950dnsWB0oxLefJPXdM7/FuEDI841vHiSeR6lUEJNpXG5H5w4LUiQSFWxNng4XEQxt0o
	 hNLxJcOepmBZK65bbyF6ZPsKaoxGNLT9i2x0LUKl5k9vtQ2E2dDG4yacCNsQrMg/1M2RM
	 4okFO0hQdCF8ZefjNKHMiAkA3vbaIWtjkcXaUGZJEzaHqG6t1JiWd0d0oG9hbuNrRfMGp
	 /wdCWbK8ckY9Q7yWl2wSOeRF43KATGaDFVDNl875u4ZHpPktwhCvMBb0lTb1dvq3f0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=M5TN+TNN;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99160606A683
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 18:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99160606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=M5TN+TNN
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso1394805a12.3
        for <sched-ext@lists.linux.dev>; Fri, 04 Dec 2026 10:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796407586; x=1797012386; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=idzwUJRGg+bN5wqy4SDIv6dcmb5odI60Hqvm5xmF8Jc=;
        b=M5TN+TNNWdrxJalftUPiHi+BZU3ZbUPAQRm1OTB1xIkOZ0Q45L5TfpvTox/Vm0Jyfo
         QmMKl8CMcfb5r+LtPfEyXaCAYAHEVve4GhSzJSys0IB3d7qSBMYu1VpCFNG2fEtZ6d4L
         dFuhatYaN1D3/5dZy0kJua1aQO6NgBUUm2Fao=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407586; x=1797012386;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=idzwUJRGg+bN5wqy4SDIv6dcmb5odI60Hqvm5xmF8Jc=;
        b=GLQc0NMQMHPowPONBX/pgL+namvWw+CPUzQbgQIPEdC5Ut+zqH8ISUvHbMqYhqLpQL
         Bd09D0KfzK6rHPu14FwLNAI1IJSstNYKfBUWM8JRiDyR1SYjqL0yEpJk0pPlDPBLDT6H
         4YIqi+O2GJnHz4i/GWtSmM64+7VMyhxrHNDZUJ76Kq+sD8ADhBCMBXk7f/2pVTbPsMgH
         wwGxT4UPCdHLZaVyqmOPsTPs52Jg21HXD7FgidswltVmOWbI5ptTux7JMiMW2Wjxh1H7
         2KevVyucWBdS7ztI6AIdImDNPLdzTMXhtj57ZlDT7RPw9XMZ/N2hTU/bSaO4ZReeUgr7
         72bw==
X-Forwarded-Encrypted: i=1; AL+hErH5ejJVP9D3oiIJ5ve122AextJu20JOD6/4CW0rZeIk9Ciih6eR8Thb8POFkv4m0F9V2koC+SyeDkk=@lists.linux.dev
X-Gm-Message-State: APuU4Z8eQRVQzB6KLD6mzZgBzNnY1wqktTKa1PljVxp3VunC/aqG+tcp
	n0YSb1g2a/b5LHPIm790BdSNK4pxNPArEdBiZ4HaWhg6VZr7WL1TqYgUYelDnsLEP3pg3h6S2QU
	lOHosc3k=
X-Gm-Gg: AZFdTZdfYds9cS+r74DpWkucs2tiZlYpBD7Q+M2F0rACV+tZgegkfBgDVK57yuWtTqE
	PS0m6XOgLda8UXu8hecF/cNKtXH/Pdbog8ydA0EU7ca1bsltBt++/WnFZoAJfMUewEprIW29i8t
	0sAJeWZzu0Aqr/PBhi7n63xX6fadxxglDacPXSuQrJ+6klhO3QGBD2AZrTPApa8G+ragTv5fhpx
	oEVj48qRmugvmSlfBaWq03Lt0F1uMVXsdz3zQMCxpphv5arRoCC8CbcxjBeWvuqSR1M2XX4J0W4
	BXS8qygvdG9YBFaxbfBugvojzaJ89+97/znSJgC2QejPa31SGHPrycfKY3ga4eOydd9q6fT0gQH
	EsIJee1pPCIFRJDXZ7+tudQn5zPvrh6AjFDWdpAyMfi/s73z+/NRUDkBm5v7kYJecIGnf4Pyo87
	i1kPQ0Mev4Qb5ke8OuCcLP07YO5Tbm8XcH8STYnKNK9xSUdnJgPTXJIC1/PKyD4RmUfxI5orMv/
	khLKOQuPOA2rEgFH886KBfYc4fU8BDkv0ZguPjozDJySGUwxHyyd39BQo3DK1pztbPcA4tCu1x4
	K2GbBwBcxxT+B1JF715KcHO5ZjQ5bYg0SStTEAJPbro17zzokcVc1DT0Px8zOev1gM1BnUiGh5D
	JnIocBKBXuQhXwT2Cwzca2z4=
X-Received: by 2002:a05:6402:24a2:b0:6b5:5530:c9af with SMTP id 4fb4d7f45d1cf-6bcc125cf74mr1690755a12.15.1796407586053;
        Fri, 04 Dec 2026 10:06:26 -0800 (PST)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com. [209.85.218.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa4343sm1166864a12.6.2026.12.04.10.06.24
        for <sched-ext@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:06:25 -0800 (PST)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5118deebcfso213332766b.1
        for <sched-ext@lists.linux.dev>; Fri, 04 Dec 2026 10:06:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFE2xGZzSn6yjfXTZ58paPbQSTD/JWZ8zRMytSbZFYBw04sCMGizUM8RUklk4Y02pBgXO8K/8QaNhc=@lists.linux.dev
X-Received: by 2002:a17:907:3e82:b0:c50:d92b:783b with SMTP id
 a640c23a62f3a-c52621bfbb1mr207648866b.10.1796407584545; Fri, 04 Dec 2026
 10:06:24 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204093507.424049cf@gandalf.local.home>
In-Reply-To: <20261204093507.424049cf@gandalf.local.home>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 4 Dec 2026 10:06:07 -0800
X-Gmail-Original-Message-ID: <CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
X-Gm-Features: Aa3M54pPd1HCMXcxH0_EkZW_nKV04R1_K2FnTIlA_SK5FjcLlllDPONn79PCYTs
Message-ID: <CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, 
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 06:35, Steven Rostedt <rostedt@goodmis.org> wrote:
>
> I didn't write this patch. Putting my name on it is exactly the same as
> going to ChatGPT and having it create a picture and say that I drew it.

Not exactly. I think the real issue is: "who takes responsibility"

When you paint a picture, there's no "responsibility" involved. It is
what it is. It has no other function than being pretty, and there's no
"maintenance" of the end result.

That's very different with kernel patches.

When you send out a patch, I think the important part is not how you
generated it, but whether you take responsibility for it.

Maybe you generated it with claude. Maybe you used 'sed' or
'coccinelle'. Or maybe you craftyed it carefully by hand and it's an
all-natural and organic human-made patch. But regardless, it's your
work.

And yes, I can find patches from you that were generated with either
sed and coccinelle, and you verified the end result, and you sent them
out as you.

There was no 'Steven Rostedt (Coccinelle)' on those patches. You took
ownership of them, and responsibility for them.

And that's exactly how it should be.

Saying so in the commit message is obviously fine - particularly if
you don't necessarily know the code and cannot vouch for the patch as
much as if it was code you actually know intimately.

But I don't think you should try to foist off authorship on a tool.

Tool-assisted or not, you are the author, and you hopefully take
responsibility for the patches you send out (or commit directly).

[ Or - like I quite often do - maybe you generate patches that are
*not* meant to be actually applied, you then say "This is untested
garbage and I'm throwing it out as an idea in the hopes that somebody
else will take responsibility".

  That's my way to explicitly *not* take responsiiility for a patch,
and make it clear that it's an idea, not a final polished product.

  And that's also entirely independent of whether any tools were
involved: typically those patches of mine are all very much
hand-generated all-natural organic ones and did *not* go through any
tools that checked them for correctness. It would probably be better
if I did... ]

                  Linus
