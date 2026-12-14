Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231209;
	b=OaC9oKnvXa7b9VBdzJWT7FmN4kUomEhgOiZcFX1NToUb6WazyWH+xMDGRPvUqYExyFhx
	 X+oaUzTctEKtmIdKUO5KRJB6MtXyQFsxek62uYs9wVuWgQFkJnuj0nPa/BMbmOZYmB6h5
	 ZJDV9kDHaW0jq+g86eGNLOoySXM3/fk2BXx5JmrynhilKcy1FxKMICSM/n7/u5QTBPp28
	 uhU6RiHAPBTC5PPxEo1JOHWv0/PxtTLz102USA/lC8RYiszS43WpJEOCIzHW2xtAVI6Nl
	 4bk/1lcoanXwsOThGQeKyBAIa2mEwYxc5xI3m7kMlRyRtV/x2f7HoOng+5vhFDda/mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=Q8M3eOTfIdW4NgIhNoIh7SVqLt7CR2XXqc8u8q55WAY=;
	b=3aiVv55gbfGKaeuRiTeqQbS+AFOOSMKxIHWFN8mmaiRBdi3l+ZX5kp5SXN1yAJ0rvMcL
	 a8t6kfaVYS+yP1vYo/j5JhWaHXq1B5MghVSbcbtCNxObZJKNtjrMskCiyajC59jj5dmy4
	 2a0umq6EIRQsiSwbUiyua0S4ShgGsOGpv/6T9avUoC+GhClXUrFvy+fgtiv1vKGJ4J1Mh
	 2duuI4W5qvU7k36xngxxli5j22CLCtmQXOj7/792GhCyTiliSKeecmBTGJJ+J3h/tKMfz
	 M17eLHvZkOb8y3RtowOu14eR1ZEwv9EwB764dUeAb8s3OTJCXrDKsA6vBWPt4zX7RtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtubEhzZ;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDCB606A327
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 06:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDCB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtubEhzZ
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0414c1062so16883845ad.2
        for <sched-ext@lists.linux.dev>; Sun, 13 Dec 2026 22:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231208; x=1797836008; darn=lists.linux.dev;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q8M3eOTfIdW4NgIhNoIh7SVqLt7CR2XXqc8u8q55WAY=;
        b=WtubEhzZrXepHDU+apXUjkIHKM8tfd2/6v5S8RuNv0XNVziSvGU6tpE/IzbycC2s8X
         oWrjkyG7ijzzOS+9DbnMhBN7uuZ8T795oqQiKinSyPxv94eTQUui0CpF44soyEJAD5h0
         qf7kRZAg+BXVnKHM/g9a0pB8pLXlceg0QA47+q8K1LDD4bRjxQDmRf3unxGSfUHsoVC4
         dGkX2vbD4rIt2UvWgiKnGBQo9bbkdYFKbAd9M+uUOd34/4j7unXGkv57fuDJARohfgNR
         CuYqw+IuCrAEgsX+dNhL+B9qceenPeo6FgxY0BvHLiY9IFcrMtrX1TuiMWqp0DUHvjk8
         RG9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231208; x=1797836008;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8M3eOTfIdW4NgIhNoIh7SVqLt7CR2XXqc8u8q55WAY=;
        b=2QgltiA1fCyueRdzFQZJlyw8npXC5hN1ewSUQNxat1uq2fp1Hy+fDIR4HtbBLMoyvx
         Uw4VYa1xVGBA+itRNothcOofxASq6jfWn2gO9tgvx8w8kKRLeUYttNqhK5p5aGhhlzYs
         jpHiazjt9Hq1wqZCugUbeS0bltHh6vEqhwRB6Eu+jN86ss1gxDkVHVHLJJ/Jini2MtI8
         TYlOyzz/WGW9MbNdYpMDAVncNs9tBy8D3Url0C3mgCKJcRJY5qR84gHp12R/FKvIMWOz
         iHL8W/tQ4ibpr40FUqB3lKm42p4EQEXVzggg6VLKHF+G6Pu+ZH/LsWUhPWxact+YjvUh
         AtOA==
X-Forwarded-Encrypted: i=1; AL+hErFvoMG8wfRVF9uxw1VXejpPfdxRCugZHO6EupTSVwZwiO2FGuoNMJGXOAqMvFwdpygMY/jeF6AsTz8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHBpgKrfLBXzvkukWoPmFWbXKnVHjc5KNNBoJmUh1GHAu6f8VqM
	O0NjecSJG402ZMrclMtW9d04WzHlH4HN3sHWWuPd/qWKP71PW9Mt8z1T
X-Gm-Gg: AZFdTZdVQGvUfH3FcHwIfpmhgHy8MB86bQ65IeMAPFxW+B4mQmYdgDa9K4G07Wj+YSJ
	aAraVqiC98gQFIRNND2dupt6xkO7tqrjsNfmcnkoXVbUf//5zsnEUuukniRvlsljj7dLMVTdp2D
	LG5/4DADEF6p9NOdJmJlKcaBEhQr18PQ+p8iHhY6hKA8iTksS5Giq+/12QT2b9rz3xMdFKlhcqD
	K5MJFR7q4mVcgWPEZDj3mT5QKdB09VlDn9MkurTR4vtgfMmJLTtzkH9Y4cFe6jXJAZI/bm3L0Z7
	6GCbU4dTiBJGFsku0Dr5Sr0yDLz+45Jokq0XCH1ug+8C2MQsRR50iWZ9q6RTATneU9GtZZyLR48
	rPMtnxp+wtSbAp+/mB+CkB4WcMm//85iIO0GelcF5ZBlvW90oujTtbATCd3Azgx7NHzK1pfStzg
	vF/Uj3zbMcq39k2N+j5RdK1wj0SulRuQY+kUA6vuYfFZmNjqdFgXFIm3/XQHwXxMSgazNX9+6pc
	3ru8bIDpgeB31Bb9McX0idMSt88gRkD3lGkzeQcH277vlTfuozUmDH838QD7NzmVjL9iupBYSvS
	dAd467oI668N3IkPAw3qeXrqD3Wbbv/875qL7S8kjCrSl9KZjAef
X-Received: by 2002:a17:902:f606:b0:2f1:8fcd:80eb with SMTP id d9443c01a7336-2f49f3890afmr44645015ad.8.1797231208268;
        Sun, 13 Dec 2026 22:53:28 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b65fsm33462475ad.20.2026.12.13.22.53.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:53:27 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: jpiecuch@google.com
Cc: tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] sched_ext: Don't lose kicks arriving during dispatch_one()
Date: Mon, 14 Dec 2026 14:53:24 +0800
Message-Id: <179723120443.522020.10915761772873148377@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <20261211190756.2674089-4-jpiecuch@google.com>
References: <20261211190756.2674089-1-jpiecuch@google.com> <20261211190756.2674089-4-jpiecuch@google.com>

> +	if (unlikely(rq->scx.flags & SCX_RQ_DISPATCH_KICKED))
> +		return SCX_DSP_RETRY;

and:

> +	if (verdict != SCX_DSP_LOCAL && verdict != SCX_DSP_RETRY &&
> +	    unlikely(rq->scx.flags & SCX_RQ_DISPATCH_KICKED)) {
> +		if (verdict == SCX_DSP_PREV &&
> +		    (rq->scx.flags & SCX_RQ_DISPATCH_PREEMPTED) &&
> +		    prev->scx.slice)
> +			scx_set_task_slice(prev, 0);
> +		verdict = SCX_DSP_RETRY;
> +	}

What bounds this? RETRY_TASK restarts __pick_next_task() with IRQs disabled.
SCX_DSP_MAX_LOOPS is reset on every call and only covers the dispatch loop;
its break is what lets the cycle end.

prev_stale retries on a lock drop too, so maybe this is fine by construction.
What I'm unsure about is a remote kick re-arming it each time. What am I
missing?
