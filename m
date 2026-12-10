Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910143;
	b=OY2E96FdCajl/YH5FSLNfK78IuG3h4e2vn1TxvYocVrI3mHY6ANXEDRVYHlZ2EUoAUrV
	 PlIQ42lSqXHtosj+7/aPlQWRx96Q/F1wCg8zuW3xUhlI6vkKLrbOvzJW0XD2KPBCLvLbo
	 V+iqYh29Otib0jiGGvLc3PK4J0jojb4fJDXIonaGnmcJ07TwcwFRVpJnJkJfDq5IC7+hu
	 2ypn70kfM/O06d8RVYZYIG5IGpeqSWlTmlFc7XhSPa1VlD6OYg71bqRlB4FROw0A2D9XQ
	 5joKZzyljRfzbZfTOwk9T84o4L8DqA6lkOwBwKbspa9ts9YZ9hIntHgJsOszrUK764w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HBZWRWjZU9K0O2JK0IkWmsVnVbDYD+VuWLJcvbTJ5bg=;
	b=PAmGIdXB8AAxahkgB4MLQe6Pg5DGcGxTxVzBN20d3Svvsg6NZbw2dVXgTKUmfRYCcMsB
	 VkZWQZlisx7n3d1LKdjX3OBMk3HqbjPrrvfXXHSkcfjGrc0nboaPciBu7YN750YtaIPF1
	 JTGqpFiomoULUYxAjFP84zZrpf6M2GlqS97GQ0Rzi4jA3oQlef99/VqOcLNqywh3j+a9N
	 xKzDk/ypf0ESaOkhaWNYYMO1kZjX7K09j6rT9kkFfPSBKSgVUWOiqE9IvCG4gUlxX2zYS
	 ml9AFKInsVvr3iL2EMtVVjaQC32LBSJJ55G/hVih4Il7Snsm/aJGxDSTJoYdddREmvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJjzoX94;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A61606A31A
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 13:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJjzoX94
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso6388405ad.0
        for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 05:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910142; x=1797514942; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HBZWRWjZU9K0O2JK0IkWmsVnVbDYD+VuWLJcvbTJ5bg=;
        b=uJjzoX94l3iMyC04eILOwPS+1bSkz0LwChBzu1OhZlf5TU3+etQnWoOCJ4q/YXZXhP
         U+ELMnEiUOAsDoA/015lYOEisR7m8xCjrumR71C/nGZQzkSBuN9apOSxnmHe8q3thd+S
         f4kHZOM0B4sOrfy67EbCeQyMn9RJ847mQDlvQko8ZGUrH2RW091ght6j2WrTGAlUG9Ia
         GI7nI0yLJkZsCJVeQpJgIAHz3JBFIIeJyt8Bdrcm7AeY+pzbWA4AinKv/Rba16jCseQd
         AozmHde9r7v6iETHdu+nKPuU9HGQKATUP6sGgQkby3YM2hoKNTZveimdiS0N+gEmQ4qv
         Rh6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910142; x=1797514942;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBZWRWjZU9K0O2JK0IkWmsVnVbDYD+VuWLJcvbTJ5bg=;
        b=y9BJrqy/mtNFbEk78yVgPTA2z958WlAEZZ0zXmrq4rqaTw1xE7ougmtRr0lh69cFhc
         huizMgC9OVA095MMrEPAsX+YaUxTFprXkTXDfK4Nb+gq7fSSMjamyMMDF9pncED0fmDI
         P8y6bK7a0nHzOzqNadpIlAuQPxuyFzo9/+hO0W7K1jhrLnjP/VtHPo5nSk30USCz+NPb
         yXXHzUeI2nr7KPRYcwq9rIbeWrAydm8qgWDJ2nux6BIhGBOrwPlVx4A/xEiZkwZ2rTIQ
         SyH4sJcBkuYNem7LjDbCPLZcADps2OFNujReEL944HGiodYDS3jkCmQ1aMPBZhENE8FS
         Y3IA==
X-Forwarded-Encrypted: i=1; AL+hErHpl9v0TAGRZvylHIkrjH25nfBSZNWv2CpplnD2rBZZ1m+vXHzrRZqYX8dOkGQ8YcrSX9Jsfxv4Y8Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uFUgLOjUxMQZbKpKJpk8vpZnEU6ceJ6YFHw1wU6iUjGKOSlfsar
	rx5JXr5vGgM9HSNwhi7U+capnc3udRadsU96ov7obu0I15ZltTtcHNOT
X-Gm-Gg: AZFdTZe5LAE3MZpRpYt7n+ojFzPg0BtG0RKtYIScJLBJumDZv6GtIsrFbkYHF2R3Rt1
	LZwG3Q8Jwc9wuFQxNWeOl9dvjxB/cK9ZXhu6tYxsEDc4gI1NxqOOgI/Z5etMn34IBODFN/RWSZA
	0MA8VxpqtYpxV4RXOWzQEKZXBVMqZ9yRjNNE2JX/Udo09i39K3l5t8e++q85X0AOIWBaMyLaf6o
	sbjL/R0F5USiBp3Qule7UFhTvIgvxS35iiYdwBEzFBsoCf3EXf98MSjlZkewgawB5BMl5b2ky+9
	xSNw6ER8ytD8qT0cNbElEJuoPxL9pX2PtQu9MTY1HldHNSUlWesyhdDNxTQN29jItIBD9r1xAxu
	K7s+B1kk6mDVTpQvFYEd8LEXqwVISqL0dNZQFO50hfbmAtSE0IZqA5m1ItpUqexEdw+RLFoDAvm
	PR6IZaRReEc7UTs6HAwY+Jc3MMXbZpIT36pKAeG5xwAw2GeD1JLBc6vUxmGRVVGnfimxAuupbce
	U6+F+IobZZijdZqb8nExEDKuVm9RrXA9bAxv8YPQYqLK78ABfXHQYZ5XYQNwADHKAKCr9QgAz5b
	5xAShljfua4OJaWJT/VtNVyHcQNhZu8OlSXMX6s1JE0BrJyLoZG51pOwuzUQB8VU3siLUd0PYnD
	MiinkiWQjDDc3mvb4uLxnjHVqV/1mk5xTyxTdaHmnIA==
X-Received: by 2002:a17:902:e944:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f45734f355mr21798305ad.23.1796910142030;
        Thu, 10 Dec 2026 05:42:22 -0800 (PST)
Received: from cchengyang.duckdns.org (36-226-209-114.dynamic-ip.hinet.net. [36.226.209.114])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331b65sm41304745ad.8.2026.12.10.05.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:42:21 -0800 (PST)
Date: Thu, 10 Dec 2026 21:42:12 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Mike Rapoport <rppt@kernel.org>, sched-ext@lists.linux.dev, 
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <20261210212707.G974e@cchengyang.duckdns.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
 <20261209223202.G67ae@cchengyang.duckdns.org>
 <axl4ShrTL0u6GhJg@gpd4>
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
In-Reply-To: <axl4ShrTL0u6GhJg@gpd4>

Hi Andrea,

On Wed, Dec 09, 2026 at 04:48:26PM +0100, Andrea Righi wrote:
[...]
> > > > Hi Andrea and Mike, any thoughs on this patch?

Oops, I meant "Andrew" here. Sorry for the confusion, and thanks for
the review!

> > > > I do think it's a real problem and can easily reproduce it on an RPi 5.
> > > 
> > > fake-numa is a debug feature. Could be that the real problem is actually
> > > Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
> > >
> > 
> > I found this patch [0], which explains it right at the beginning:
> > 
> >   "Obvious question is why? Short answer - it can bring a significant
> >   performance uplift on Raspberry Pi 5."
> > 
> > So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
> > which the firmware passes as well.
> > 
> > [0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/
> 
> Honestly, I'd drop this patch. The fake-node CPU masks expose the CPUs
> local to each node's backing memory. With 1/2, node 1's CPU mask would
> be empty on the Pi, so numactl --cpunodebind=1 would fail with EINVAL.
> 

Yes, I also noted this in the v3 changelog [1]: binding tasks with
"numactl --cpunodebind=N" no longer works.

I see your point, but I still don't understand why the emulated nodes
should list those CPUs at all. For example, on the RPi 5 all eight
nodes list CPUs 0-3, but cpu_to_node() returns 0 for every CPU. Doesn't
that look strange?

This was added on purpose in commit c1c3443c9c5e ("x86, numa: Fake
node-to-cpumask for NUMA emulation"), but the changelog only says it
is necessary, not why.

Or, Peter suggested removing fake NUMA on x86 [2], since QEMU can fake
NUMA topologies in a more consistent way. Could we do the same on other
architectures too? The RPi 5 does seem to need it, though. I'm fine with
dropping this patch, I'm just confused.

[1] https://lore.kernel.org/all/20261209153749.15475-1-yphbchou0911@gmail.com/
[2] https://lore.kernel.org/all/20261209154039.GV2883950@noisy.programming.kicks-ass.net/

> Let's also keep in mind that per-node idle masks are opt-in. If the
> extra scan matters for a scheduler on the Pi, I'd handle it in its BPF
> policy or userspace loader. Leaving SCX_OPS_BUILTIN_IDLE_PER_NODE unset
> uses the global idle mask, which already gave 135 ns per selection on
> the unpatched Pi.
> 
> Thanks,
> -Andrea
> 

Got it, that makes sense. Thanks!

-- 
Cheers,
Cheng-Yang
