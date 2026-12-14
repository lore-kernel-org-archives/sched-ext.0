Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258760;
	b=ZoKAQbPUBL0KhOwPbPhyW2kOQ1NYj9ahNIyiTj5WLekkKGKAnALcc/kIWerD/3g7opl2
	 Qwjrt5LLqMxu6XjNe/NJ5ehHqYfNcCeMuPJ+So2x50nWkLaWD/DTj1ypGPWn7Jx7rX48z
	 HND86Wq4IuEAKgSpvKwwYorJ/eSXWqbATjDVuJbAmL8ARi/jY8CcmhfQa2cF8bd9F7+KY
	 J4n3d+NhaKs3jza+cWgLgTBTeiYi0xXfW2y88GfOr4EyQHNyeiCxBPdfsdLrYAoUeoQwC
	 sIqJcAidV0fTx0QMqRkgHyGDSY3Wh/+cruX3vB6ZgQTPDX1c06qDr0upSqSTOYxsmgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OC1VyFCDgtGXEOwLHtDGJiVlEcWq9gtLRY8D+yxERuQ=;
	b=2A9PPHKNHoJrWnphP204PWlxFuMwwFNF6rjrCcg8j9u0XcOpu4bDk8fa2oUyjww379E6
	 F20lpnB6FymtHHAPmRdlUWHrET3iViDWjIUkmj9NpCc1lilQi0JMku48RokllonU9owF0
	 UxUu9iquaVzenmgIpmuTlpbcqSJZ8Xk3Pqrj8Xgznk+SbsxIagG0d9YzLXGsWLgDvxc+z
	 u3aqRNruIbHeHjtj4cQfV5vy+EL1hGQGoRSlN2Jt7q+xdtuKLOrQV3mrcs57UouBqmkG5
	 RvHRkzWX6QLWb2/mW0iH1+FUVDqGYRuCcrA/pEHU7IG6Ru9JsqLBA6U7Z4RMYcVlLEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="DfpvQ/7s";
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F77E606A31D
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 14:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F77E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DfpvQ/7s
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc1e8d04b0so17112025e9.3
        for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 06:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797258759; x=1797863559; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OC1VyFCDgtGXEOwLHtDGJiVlEcWq9gtLRY8D+yxERuQ=;
        b=DfpvQ/7sGMGXvcUnjppg6LnlOygfwNMF5AVZ4Dq3z3VkSGgl+x1tr2k7b1D34Tmwg9
         NU+6hEbR08RsTfs1hgaShi+orIzUYeQ5Lks+UpE4XRaQGtLwmNG3rwZl4kY0XJlXl8en
         MMAnawSy7l5CT96K+TC7q0b3CLPo+Y/Of3ZE39bX0BIJEDfCmR/42UaMiwCliO9rME8u
         XYFXPejaEuUnJvrQ6is37ZSr2maw9BaATMzsIzpR3ao4iTMgsim4AI/O8CvY/S9cLR2M
         VOQS4/As7m/I+6o6YXsofdIYyq1aRX2EVrQmcz8NL5aqsx1kWiX/ZhYvOhtGivac5DO/
         EmGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258759; x=1797863559;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OC1VyFCDgtGXEOwLHtDGJiVlEcWq9gtLRY8D+yxERuQ=;
        b=AKDVxV8nS5k6We0bTCsdB5/agkNvaC05QxPv4VLMv/erUojBtL8vl1sfFdsNXvYZdL
         uY83QHMtNJcAsQTa0nVByYMzZywIwrdH+wmCf53/OUuE1vm1pW1+z0ly2Urpt+fubaRU
         UIJAcQQEm7KrKkTbroN8pSox5GSsypNO9y/wWXc2gN618SaHcV4m7ZbFPLYGfayZldDt
         Lq9/EBjHe6OLu/5kiPRTS0rWeG+W/bMXPC2hh+S+lDvzon001rD8t4M5LoySvH/jI7kK
         hmwKfYv+fj3LZUWNJJxXkmls2aQ3rUe3YhGbHyvIGPtkPn/wVlMW8SR+985KHPjlVbc5
         +9cw==
X-Gm-Message-State: APuU4Z/aVyfwh+Ajc5U8mBQZPGDFysk5WBnHtWAGNqJ+pAO1FkOzkhxP
	A0RequuyKLpWB7ClgkCAfTtu/wSJ3By/Vyngp6u6E7esLgSH9HmjqbxpuVOs4jGRAECfE0pmAEY
	W3fecJS5CojWXyQ==
X-Received: from wmbgx22.prod.google.com ([2002:a05:600c:8596:b0:4bc:38fc:8147])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4f83:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bc368962famr104292265e9.16.1797258758561;
 Mon, 14 Dec 2026 06:32:38 -0800 (PST)
Date: Mon, 14 Dec 2026 14:32:37 +0000
In-Reply-To: <sashiko-outbox-268682@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214141447.2096622-1-jpiecuch@google.com> <sashiko-outbox-268682@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214143219.1422831-1-jpiecuch@google.com>
Subject: Re: [PATCH 6.18.y] sched_ext: Skip put_prev_task_scx() ENQ_LAST
 warning under core scheduling
From: Kuba Piecuch <jpiecuch@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 14:22, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] sched_ext: put_prev_task_scx() comment cites non-existent
>   do_pick_task_scx()

This was intentional to keep potential future backports touching this
area conflict-free. I can update the comment if needed.
