Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489459;
	b=mnrrR1xePP4dOzIY9R2zh8oGQqfXA+kHHsAmA/S486HGyQeffYe4MKRM26g4qO6fSzu9
	 GDkxTUDtqS72kSQBRsl2CTf+ixENl+iJ/ydoYQprMqNyoPnNbrrBeTDu/vokcKOGpNc/x
	 XguexTbZvvqHdmFqs/bsbLdgfC3MyPJWj9g5XE1j616FVyLsdQvV11xFov26UMO7UZJ6k
	 QkEYHC2qMEwHLqaCjRhDK9/NC+hlWISshyTjmylW+p4Hwl90Nk6PaS/n5TmgWB9TeS7Ym
	 x7LzZdCMhhsugtblw8gmZ1UWgosOiwS1AoGhojGuk+2vBI1EsaIok8T/lh/GKdRggMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vy4Afo+/ITZj1G8A/lqy5315/K2tW8CNt/rtcTLCbD0=;
	b=I7uxjjRJJgcBJXB+GDPyWr1HW40+ML74K8bUgZArJqenYlylg6PtkLgXZCocqTMfbqpG
	 oHeSVt+H8ZHlihohXumvsRWzfyxoKOxiHpKDY6zXWAQo1E/jxv75z7dvZ+mfjsBl8hhah
	 7WVCCc8mc0/AC60TrH3YTjH8RG4aoYsp6Gz2/M4dsiv6ENmnrObtMK1hugwhG9bk3RAKE
	 u6UIfTzYjPcJ+NWTXsChwpfYlHHg2YzybpbEbTup6Ppac+nK48CSI3LYg/Vjl4z2rgl1p
	 QrNkCHn9veKAjtAKTrc7EhZ0xb2aOuimCdBv8Qv0ZAygtLkF4jXPvRqKIDxKLkm1+0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mm1zhFP8;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7338E606A321
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 06:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7338E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mm1zhFP8
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so215796a12.1
        for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 22:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489459; x=1798094259; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vy4Afo+/ITZj1G8A/lqy5315/K2tW8CNt/rtcTLCbD0=;
        b=mm1zhFP8IpWYvdPlR2pUz7twYyyGKDxqaBwDOLO+70BA/IsAk0blF5xyO2P5aGiP50
         ZoWy8BuiR2hCS9t+6SNP/HEztux1c2I8DTqVBGDyHhOUkQgh1QLQ7HLz5TlFPj9C+Wnk
         Pz7uXr3kimYTLrzksOwoZ+SKlj1TjFiG5C7P0tEsTPqRkLG4k5/EUWD6J8CzsZ+DGhHX
         xO/kS8Sd5EA/+IHviYI+SDSQ3HRNg7UYfkJh9NOvlJI7TIxG5eelgHMqxj69Sg+h6B8N
         eOU/QKMZASqhUHu1763naj3tAU1anqjIypd+2eAljeOh9PGikCZj0fXhA36aPD9aivcd
         TPoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489459; x=1798094259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vy4Afo+/ITZj1G8A/lqy5315/K2tW8CNt/rtcTLCbD0=;
        b=SqWV6weJ8XuNaS2Jai4T5w3HmZeNDi1aGHgWcaUGuqIxFPjbDXD1TSRBPWdIeJs9Du
         IBszur+2P8yuEN6+dwIK6JkaUuUhzJ3YzIRp+5KZRCDjt7QK+sWMMYN6ys59f2FkPot9
         SbgCiP0Kk4YIkCZJ+hergA1PxF+Q20KiyKcy5SQgeIiVotyP6fBOm9avc30PGVA6AmEy
         MRlwK492gfYQwvdj8q7R69NSqayU4RqP0foeDXDYUMXfVL85Ze89v6gxb7S+6kb8vmvB
         Oh1bEck910+fabYwRIaqpCTPGV2/sIqwVEh84brDdosQ5mjYLSkj7lDOPPMI0qY2U/aK
         395w==
X-Forwarded-Encrypted: i=1; AL+hErEFgVzi6q3cD9Gk3yI2/UE023heW1NToH+u8wtV97FqYQzTm7PSke2to0YllF7Kyb0gdovg5y6c6qA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFNBU0DAEs+kjILCRmPCqJWWgppbfJdyhxku6bSC4HiVlLYSVgf
	LJv2JR8B31lvcFfAmDzoViehCtg6/75+f74jbVaTMc/Xg5PXGGXY5Ir7
X-Gm-Gg: AZFdTZchxr+jdVFeF6595mso6J4btco4aN0KO4A4zViHTJ07nOb8iCZyrQD5YEjK0XC
	KUDYe4mVfTh2xD6pJtEQrzzsTHZF0WrvVoQxmcO1Vi07Ab1VGm+w7MehqSp5JruhaSBbJ7j8j9Q
	HWAtTYMVRMV69gvHfqBL4YgCupuni2axnis5yz1E1JWoi1PrFYXByJzssRvaq3SCmUoadRZMUwe
	po9GybvZH1sFARlIbAS+eVTDCCE/N2v5IeSp8l13GyFSTul3IfBjFJ4gfdSyejYppV4j5rxghfQ
	nhITYG8N4/3ji5hgwux/QLlM1VI7hhOf94kUunAgUfFM8QFFd9rtYSROXlTjwNT3xyJsUCPcE0d
	DxTwYcC2N9H/SmDr7xflgOzBEpKUx2i+exJ6ZmxuX/7XQV8imQbPRIksmD5VcsxPJrsHABYdJ0q
	t/KLy1G7rMds1t3sGxoqnPSqtreCeSflR9D4UJrC+Bmo4MX9XufG+9OP/aD4SQRKkapp7DXJ/Ql
	80Fy1mRiQAwN2D4lAwDGw7tgzLWV89Vei99m7TZ7s196lG9Fyl58ehJIppZhH+XR2I/c0UR42Mm
	3ldBmmG/YU6iQ6jy5c5mn/+59Lo980gILLs+jgBvputSuj7GnTQYLEpAWcJhR1mW/WqwpzqGM/q
	csn7dToiCfNdbTX1bVpqsI49k3RWm
X-Received: by 2002:a05:6a20:748b:b0:41d:4793:bdf2 with SMTP id adf61e73a8af0-429e9a9b72dmr1003736637.89.1797489458574;
        Wed, 16 Dec 2026 22:37:38 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf90c99sm4774582a12.28.2026.12.16.22.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:38 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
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
	qiliang.yuan@linux.dev,
	zhidao su <soolaugust@gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Thu, 17 Dec 2026 14:37:28 +0800
Message-ID: <20261217063727.4023795-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayKdfqM1CY_RKCeT@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <ayKY7iNsNdyvJZuC@vingu-cube> <ayKdfqM1CY_RKCeT@scheduler.schedules>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 01:57:41AM +0300, Kayra Cizmeci wrote:
> Let's say we have TA, TB and TC. That is by order their vruntimes are:
> 5, 8, 2. And their weights are the same. Now the V equals to 5.
> So the lags are again, in order 0, -3, and 3.
> So now the real lags are:
> TA = 0, TB = -3 and TC = 3. It is the same as above.
> So, am I missing something? Which is a good possibility, I'm writing
> this in 1 AM.

I think so, in the general case. I tried the same at runtime (single-vCPU
QEMU, cpu.max=1ms/100ms, three tasks on one CPU, v4 at be663060d1 + the
debug hooks):

- The saved lag is taken at each task's own dequeue, so the later-dequeued
  ones see a V that excludes the earlier ones and often get 0:
  saved=[-86285, 0, -3451] vs all-queued [-86285, -136183, -205603].

- At unthrottle each task keeps its saved vlag at placement, but
  place_entity's inflation moves V and the lags of tasks already placed.
  The final set differs from saved and the order flips in about 40% of
  the cycles: saved=[-9434, 0, 553706] -> final=[-123046, -123046, 553705].

One catch: the throttle task_work is deferred, so a task can run between
the throttle event and its own dequeue, and its saved vlag includes that
service. So "all queued at the throttle event" and "lag at dequeue" are
different instants.

So your "back to the original set" holds for the equal-weight empty-tree
case, not in general. I might be missing a path where the throttle is
immediate, but that's not what I got.

For this series the unthrottle path matters: the task comes back carrying
its saved vlag, and the idle shortcut in clear_entity_local_lag() would
clear it on an idle CPU. Skipping it looks needed; my runs are consistent.

FWIW, the same weight compression shows up with the series reverted
(parent 2d488b2acc): ~43/32/24 at 1% quota vs ~41/32/27 with the series.
So it doesn't look specific to this series - just an observation from my
runs, not a review verdict.

Is the equal-weight empty-tree case what you had in mind, or did you
expect it to hold more generally?
