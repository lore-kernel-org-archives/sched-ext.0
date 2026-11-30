Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037558;
	b=We/p3FJTmE8wKG5uyadqwDeS87NwZlksLvMAvgrIzW7CUuK14Uovku7PZ8fqGjNq7Wn9
	 AHLTCGfn87QrDpjyTpyy1Dko0cfTQUmiiioPm2JzhFduQTFo4++wcNGUKLuGzccPEsb7e
	 /vi9rfiULLE6cvg3DSUHjcd1wrMNkWJDtLwokbZXwqbIqgD8Piyn6MBocPMclU/odR2GQ
	 rAyUbEJEP7g915ys9yGii/YVv6G9R6inj2DBmzcbdv9YmmFC/WyFjL2OTB5QqBcxejm4z
	 cI+MqcGjub/2jfnFJEZAFD4GGRneOU8yubP8fGcql4DsxsJoPiXaU61kLnobXz4xyJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RJJQ+KBujF7ZIhul7YmJPeEaiIZ+aoX1d3U+oF2I+zQ=;
	b=eMjAEnshtnxhfu6qIax2c5xNT7FV4i3tLZRpwDCxO/RFUD97CUBBVoEnvXF0nwfl9O2t
	 Q6+uznULGGszFuUoN/485rI30QRwSW8a11cOBw07wxao+W7avpqfrcB3urRuHpDr1p/AL
	 tsdN4xZ6vqXP2qU+0EZRZMSTfydgMJgL++ZwVehpgcqmPpm1x+GKxip3Jh9ZbyjEdjE3t
	 HMqZZnfDYIX6tHgOdMxbDVLubDzz3vwkIiceV1qHwlClCXyc4pwgZWC4lC24IlykjZDl7
	 BJJYL7tIuWIYVXyzxTwTy5gKoiv9ndISWBfDq46wj8OTLpahdrtT5yqez6Df5HOXD+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P+okctGR;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2F7606A6A3
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 11:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2F7606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P+okctGR
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so6219538f8f.1
        for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 03:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796037557; x=1796642357; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJJQ+KBujF7ZIhul7YmJPeEaiIZ+aoX1d3U+oF2I+zQ=;
        b=P+okctGRNqe9LPaElOfCMY/d0H8+A1w5TbJ28oqHKa8BPxpDtE6OCEMNLvSLqX4+cu
         GeAB/+UjCp3aBXFlpsKDwpdUAR/G35b68n8YtqRsWwE0zBt5vYah7WWFh553AUruHIu+
         ixBD5l0RPdFbT/YlZv1jgvztHYWzyuHh3zuGIZ9p2rSGzPoWS82OhMWduk24oIh7h8x6
         8OhdAWAV494Ag5yvTk5Gp2un07MG0FwELK14cOH6ZI6ce8dpoebmwy0BEDnckIwkNBzD
         mAKxdcnvexOVBnt37zbQeDIuV4KXEvIMeEpHFRXauYXnisW9krc4Ie8R+CBe5Pi1wH5o
         lFBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037557; x=1796642357;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJJQ+KBujF7ZIhul7YmJPeEaiIZ+aoX1d3U+oF2I+zQ=;
        b=qtSg3/XZD2CGzwFzAGo9E/Q6+FhXbdewjJebTMuCLW9+vPwNdMsjrLytr9nvpJNLbT
         1BKiPLPK8obp9w5H6wS/ra1ruhNu3IN8KMXUqaKUQcEacBnZpvKpq6N+pLkN3wL9G6Ww
         EHGGOM03naQ60TRJ6PLzY+jNZ0nUmwMLiGew+5WMIJ0GZ15s97+Nh/PzgjxpFY1TpvQw
         y1zxjipX60pUXGyOVcr0sMuAAds3ixXtabDBhgZK8y6VVMkJub7Z0Ssl+sOt33MtPUlg
         JlI13kRLcp5neXYAeF7ikwToFl9zZ0xt9e/+wC/mpYwEsP00/NlP8YCaFrBQrDg6yk0f
         6hqQ==
X-Forwarded-Encrypted: i=1; AL+hErH09ysfvaZVQoLZbt2lbmtjcNxcm+YISXhx7/70KBWjjhuoNrbDvUOAKfffKttSVUYFxsqfBpbnjg8=@lists.linux.dev
X-Gm-Message-State: APuU4Z9XjhsdsGzn3xtrC1y/CKo/U+IUWXDQbRW8zYGf1PPwVnYPjO3E
	rqSs/jQnCZKhEOdOq4n/BiTy/O9lKGUR/N2FXU5rKSXT9uFa0Rem2aeANdHGcrEd9FsgYgvI4EZ
	RowDuAldm24BIww==
X-Received: from wrpe4.prod.google.com ([2002:adf:f344:0:b0:4a4:1f14:554f])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2505:b0:4af:7577:65b2 with SMTP id ffacd0b85a97d-4be44a3a2ddmr27429052f8f.52.1796037556259;
 Mon, 30 Nov 2026 03:19:16 -0800 (PST)
Date: Mon, 30 Nov 2026 11:19:14 +0000
In-Reply-To: <df1075443b0ae279117917df4bf50425@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261125114932.3198836-1-jpiecuch@google.com> <20261125114932.3198836-2-jpiecuch@google.com>
 <df1075443b0ae279117917df4bf50425@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130111711.2673199-1-jpiecuch@google.com>
Subject: Re: [RFC PATCH 1/2] sched_ext: Reenqueue IMMED tasks when a higher
 class wins the pick
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tejun,

On Fri, 27 Nov 2026 15:10, Tejun Heo wrote:
> Yeah, wakeup_preempt() misses the transitions which aren't wakeups. This
> looks correct to me, although it also looks like it can replace most of
> what wakeup_preempt() covers.

Right, the reenqueue in wakeup_preempt_scx() is no longer needed for
correctness. wakeup_preempt() always follows it with resched_curr() and
raises next_class, so rq_is_open() refuses new IMMED insertions until the
next pick, and that pick lands above ext and runs scx_settle_pick().

I kept it for latency. The wakeup-time reenqueue returns the IMMED tasks
to the BPF scheduler right away through the deferred irq_work or balance
callback, so they can be moved to another CPU while curr is still on its
way to a preemption point. With only scx_settle_pick(), they wait on the
local DSQ until curr actually schedules, which can take a while if curr
is in a preempt-off or IRQ-off section.

That said, if you'd rather have a single place for this, I can drop the
reenqueue from wakeup_preempt_scx() in v2.

Thanks,
Kuba
