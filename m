Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898068;
	b=FNn3YZjy8fq26EcrbQ72ebO8PON48yRGIYIj0neDoOvMbv6JZ6YA2Uer8tKN891FMERh
	 lAIEFkESqvKYOzIIzPVCfdlEESKq4E3NxCNKt3jlaPYn8+D0w6ilk2TVEZTx06gg4cQOZ
	 QX5dRe/ripZn2phLkJpqAaal6zctV2ad8pt/C1+mOIVfwvD4D2SSg8RHxmbBO4TuVSGfx
	 kMJ1F7gTlcwrcKHX++Aa/42rtug7fqmZQ/MtNzhp9Qe6OCgYloi03caIQoIeiOg1P9cmd
	 RVTsu99t5cp553FvY2vYJiqTt9+KvfBn6G0EdYrXh/QYass2WdnMA6DBPT87jMPPU8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yL7iBqhVyg/q6y3vZP8RLxh6RA1o6jb+c5E4FnaPsN0=;
	b=uAEXjTpBa7NLD0fJQlecdx1obgiThkaPZANZxeAR4yK08rCyVmyuA/bafI3f7Fwm4lsV
	 9HFoiop6qzDphid60uQmWpqvtFtg91mddCGaCc/NlpQYdupC0K0G8qLNTiuQpMJooIlF3
	 4nMUf7kMu62hpzLFe+GPccvqH6u3F9GHxHzn2KdNC9N4wuIPlEeXoOh8ig7EofbVRg5WN
	 MLmUa7+BP5fRqoym8NQtC3l1GDtwgya7wX5ij6OcphfSrfYfTNxpw/XmbFTcy5KCwStMv
	 aNb52b8iIWsPXfkalkqamZbe1wkPrX2hB/T6aPU4yVAlXnfxoOH1PAXSA6TMY6ejnDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OHuwJwbG;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61611606A31A
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 10:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61611606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OHuwJwbG
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4beee84c431so675620f8f.0
        for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 02:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796898067; x=1797502867; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yL7iBqhVyg/q6y3vZP8RLxh6RA1o6jb+c5E4FnaPsN0=;
        b=OHuwJwbGBXSbaRn2s9YDf86eRGMo3HlSO/6+H8oamlvC3amnsxGA3np1XHsfreBlFG
         WqbgtQ6emM1wfq/d2YGM6f6LAlmZcFPYg+HVCcrQJs4P9SnSjtqKkWtalmYhlgqzls+d
         haeIYOumXqrQgcZgU5a1ytV9Tt8K6ttBrrngmW48+H6nOvzq+twEQ1PEKJeDKnxzISme
         G1w9vmLdlk17BWFWEbDZbHjee+qHYMHyINl0JezERnYSo0cfsD57P2lMuaUiGE3yAHnO
         hZX15XL2rYiUqxZJYqvc2mB2i1FOOO3ICYUYcy3IgwoAVHWvbUp9nvumdMO49dZHCv/j
         7aLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898067; x=1797502867;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yL7iBqhVyg/q6y3vZP8RLxh6RA1o6jb+c5E4FnaPsN0=;
        b=ZpOlrkAmhKVmamewXS+RjWq1Wcq8cRrzB6NK1vS1lrpwSEF0pX+u9ulJrDBHKsty+I
         dlvfN2CILIHZ+GPDaz+hhz6iynFVTxbJcWCiBJ0baixrH/iPgQnc8HSPvyfiV9mjkRtT
         xLlJ+EUuaMBsUYnbuCZCAKha1mC3rLfumLZbjmxMLLHhFcHnbZxeTjsRAYx3T3/31ZRD
         VLWX9MWNGgjkesrr6CAX3b5HekdmbdwuK/WIps1DxCisPYfWaQO2dTVRIGcKsjt06wsX
         p+NUpZyWopx24ah+Zfrwj6hfWvpoFau2/f3nVYjX79B43EC0I3DcPTAMRAJsSIUiMcf1
         lu8A==
X-Gm-Message-State: AB4q+uE4pijUL/N7Qa/JTKD46b7i7lOJzGZ8SdPFhdeuiKy2ELPor0L0
	QJLFbaSbdDbjXnZJ2TM81Xj1GcvALgA79rHBGACFCn8ADBQRwkixHBUTjq1sXOt6pkQl/dTOIsV
	Un7+5HocZP8wWBw==
X-Received: from wroi11.prod.google.com ([2002:adf:f30b:0:b0:495:fb6d:33f2])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4558:b0:48a:f4d4:e1f3 with SMTP id ffacd0b85a97d-4e1b93091bcmr2435677f8f.13.1796898066461;
 Thu, 10 Dec 2026 02:21:06 -0800 (PST)
Date: Thu, 10 Dec 2026 10:21:04 +0000
In-Reply-To: <sashiko-outbox-259318@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209164840.1867875-1-jpiecuch@google.com> <20261209164840.1867875-4-jpiecuch@google.com>
 <sashiko-outbox-259318@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210102059.1814923-1-jpiecuch@google.com>
Subject: Re: [RFC PATCH v2 3/5] sched_ext: Reenqueue IMMED tasks left behind
 by core-sched cookie matching
From: Kuba Piecuch <jpiecuch@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, 09 Dec 2026 17:51, sashiko-bot@kernel.org wrote:
> dispatch_one() then sees local_dsq.nr == 1 and __scx_settle_pick() skips
> it with core scheduling off, leaving the IMMED task waiting for prev's
> slice (or until the watchdog aborts the BPF scheduler on SCX_SLICE_INF).
>
> Checking rq->scx.nr_immed && (verdict == SCX_DSP_PREV ||
> rq->scx.local_dsq.nr > 1) in dispatch_one() would cover this without
> adding a spurious irq_work self-IPI in __scx_settle_pick().

This is already fixed on sched_ext/for-7.4-fixes by commit 5173b2965834
("sched_ext: Fix a lone IMMED task waiting behind a kept prev"), which
adds verdict == SCX_DSP_PREV to that dispatch_one() check. As noted in the
cover letter, this series is based on sched_ext/for-7.5, which doesn't
have for-7.4-fixes merged yet. Once for-7.4-fixes is merged, this case is
covered without any change to patch 3.
