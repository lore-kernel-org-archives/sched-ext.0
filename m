Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695483;
	b=fQQ0XXnjhhVO/0X7PfIxrx/IxRUZECAdS53jdpmka0ZPnJPJb+ncp5jfpgZGz+idspKb
	 8E6Y4nDk1yNWMwoBfhHOeZFTs0qhOzzenEAkU9lD4A970U6iNNNDgRVIyO1D7GFCt81Ei
	 ytNazTfSDTh4HH13QBAv3Q+/dVvNCbaTrEoseahcrNUCjwIyzcSazEVK1FdmlnpllHD0M
	 B9kiY2e+OZKyETOcvHOgsT8gZZFnFVAcFCjsDPWsNpEnBo5Kx3Nu3YAaC8fE99ti0DrLB
	 +tQqaLY69hA2HiN8mt7nG4rJi5pIRBotKHQN+Go0QlqcLAl/Wc377TCl25Hiv1/dO7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Comparison:X-Evidence-File:Content-Transfer-Encoding;
	bh=vhs1QR0fkyBRmsQfPHlDlyg4fqA3KWlOH6I2/pL5Sf8=;
	b=lVPGITn2IunMBv2lUy01DNE570pONIM3mkbV5TeXLhLL7q+6vm241y6LtV69EYcRxOEf
	 RWfPeK9hfhGZ4AIFgZLPQkhGFquhZxgQjDBTPWCbZY2s4psIy9XeiaomMq9vVAh529yil
	 1bPdC2srv5AhAVhKPyXYtEQdBE/xfC8ojYGlcSYRyXwB36ecez+rVkiqPzhwJnY337Yew
	 gmxxhnUpAixPI5iRA53TAZkMwjOGSnynA86/Ydz5lljV7cih4e6HyX2+FVqXdtqrKQjp1
	 i7SYMUTjbK7SGOGe5B44EDQ6o0OulzzzqxfoWIF3idhQValB7tm7xBo3nO9/vbZ/LEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnD2csyc;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8772B606A332
	for <sched-ext@lists.linux.dev>; Sat, 19 Dec 2026 15:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8772B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnD2csyc
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1574790a91.0
        for <sched-ext@lists.linux.dev>; Sat, 19 Dec 2026 07:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695483; x=1798300283; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhs1QR0fkyBRmsQfPHlDlyg4fqA3KWlOH6I2/pL5Sf8=;
        b=dnD2csycXWgOoAsVi9H3nRFDsA2nhKyztbO5kF52btGlmT0CQz1C1dOU1UWkjlfJ+Z
         +dyxPgyweySpIPtZQc0VJFe85vuBIDsBPKAbQcWk80wyOUQJ3MtdGahBNZpK8sJQM8l9
         iUiiy2B+n3SmdET6HaiQ2P5mgJer3dFcAX0pSIwh0raiz8W58yYBql63X+Nt6a5QqXpg
         pwiLeZoK9Aq2bE2id5p+FNH7eSYCJ6RsCRaG2a8GLssVPsOf5sml0d6Z9Jap+d7j28QE
         Rfj0JaTLihcbasGglQbmOTXfKRUOWXUKkd1Q4lgJM/MWvNbZLu7YpMH3O34+Fp+5pF1I
         xEaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695483; x=1798300283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhs1QR0fkyBRmsQfPHlDlyg4fqA3KWlOH6I2/pL5Sf8=;
        b=BXTIAsBrIDV10EFqFQAZCMNxtB1+aNquvOZEMEZat9sMrHNlPUtLYTs6lm3OsAKeTE
         Edkebg6ZCxd9HBpSCG1WGtld40JWOv0RwjUbcEWS/qAVm8X4GgYv5sdYi7AS7GFvBcbX
         BuiQQxVnfaWfZjzqE72/2gBHlclU8ddxI2MhmoGAV/SUNjqRvT1hmsYDTf6dUkjTQz7B
         IMUzg/f3FbsQ/qJ37QYvL63YdoAOnaYYuVPybFg0XhJLuD0qay8RgOFK2oMRKkNJfKgV
         Nw9XbcgNz4uINIpSvXqQrKUFFuc+V5IKMNwz3beEk0YpfwD1oRjIIAEfkgezs2uPVxgN
         wvmw==
X-Forwarded-Encrypted: i=1; AL+hErEGDQNr6o1jK/0zMSJprHuwpA5jXcWpU5cQ0+h9pGtT2e6zrqdXlZV7bF1YNsUkZkjBkiMTY4uJrBA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFZfUfAddseLXYOsJyeCiP1HLGT2kiCa1tj6VhDgFhxXSyQ9zpY
	0+6BrjI+cpVBtLOBtu/eepghCphe6K7yQMyGzCPnre5cKX7GgFFtUA+O
X-Gm-Gg: AZFdTZefgcuwJFZdq84PukYZgy/UE4R2EnJM5l2kiWobZbcI90nuVMVD1BK0Z4joUHz
	A4vNHQvrcEYYlkHAbU6Rqnc2TULO1uWTmslDOVTlhfI0P3+ema7jCe2FA7LNRpo+FDT4vYR1dEi
	dMCOJdLekMN+ZKICe/d/QXSjY4aM4/pqTHkZKvGnHTviA9v0CRxSotUopBIg96C39DhSPtvlCYn
	fp/dD4wR+l570xrSUuV4u205yMHvcWMQyTfEzTjozsPnlZxGZte2BJrG7vlyvN6Vsf1eu05fK22
	+MSwxkb9U45JOvuAtRceZY0Rmlx8aJ5kLuYEomYdHgxydEuICXLo06o2WMRoPBO7y4Kg3czQmPa
	VLDT9V4u2k+/7IqnVbiKGyL6408cEJyoAkg35gdRqJHa1QZG81uYmWeLBywkAz1y6tvqtGTjVDC
	/ec1Hg+v4xgWqafSvB8SC4B21ePwhL4D//VuRe73KeiFlLbe1fajWqI3dkkzTDohEhvQEH4R2jM
	blASYfWqh/lQqmcTmLWjOzo8//c3ouO+KDZhxlnqeaQBD3vDi+Kx66SuyfmeChzYXFJF7RJXkN5
	nSEtdKy2mq9rL/3pP7t6U9rr6lTH8eaZm3Wh5nqTdBKGtau9y/GlyReKCJBPgO5ywYPVghmnkx/
	4WzpE0leOFn6fWqyzxrmckaBPnDrc
X-Received: by 2002:a17:90b:48c6:b0:3b9:a628:ac20 with SMTP id 98e67ed59e1d1-3b9b693663bmr1727526a91.35.1797695482794;
        Sat, 19 Dec 2026 07:51:22 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afba3asm4499260a91.6.2026.12.19.07.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:51:22 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: zhidao su <soolaugust@gmail.com>,
	peterz@infradead.org,
	tim.c.chen@linux.intel.com,
	vincent.guittot@linaro.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev,
	qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Sat, 19 Dec 2026 23:51:13 +0800
Message-ID: <20261219155112.2897928-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayVhnDvtQ9_dt1LH@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <ayKY7iNsNdyvJZuC@vingu-cube> <ayKdfqM1CY_RKCeT@scheduler.schedules> <ayPjyQ4cCiAp3t5e@scheduler.schedules> <20261218034436.1221943-2-soolaugust@gmail.com> <ayVhnDvtQ9_dt1LH@scheduler.schedules>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Comparison: actual se->h_load.weight at unthrottle vs the equal-weight assumption (stale weight)
X-Evidence-File: analysis/v4_weight_stale_verified_20261219.md
Content-Transfer-Encoding: 8bit

On Sat, Dec 19, 2026 at 01:44:00AM +0300, Kayra Cizmeci wrote:
> So in any case, most of this is from the stale weight. And weights just
> can't be equal just after tg_unthrottle_up()'s limbo loop. So your tests
> were not on equal weight.

Get well soon.

You were right. I re-ran with trace_printk of se->h_load.weight at
unthrottle: nice 0/0/0 gives 1048576, 524288, 349525 (1, 1/2, 1/3); two
tasks give 1048576, 524288. place_entity inflates by that stale weight
(-489380 -> -734070 with weight=524288). My "equal weight" label was
wrong, and the final set can't match the snapshot even at equal nice.

Thanks for the correction.
