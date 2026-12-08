Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749314;
	b=GXJ8+vPqBT7R/4Z4XsoX6mbyxPU0+qNA+fR3EzTNmERjC+MhhCrIY+fSA8vuDKoD/AY8
	 bv5MqgB67avL8gbQCSN+mixfpDEaslq3F2C6K6Q99+wB7H/rsbEfVbv5p+AmqS4LrUwvq
	 ax7C73qxoQ18tmTPm/JZUBfRHoJFkcu7PAOKDHSuYIK34ejhS9utuuii1vpYNE8wfzDtC
	 VU8v/EP822+/jCKrStzTuLevB0EYCXB9M3HxmgyOSp3oPK5lZF//XlLe306jKBLknf2a7
	 feFMPMVApN/UafHuW2FL7pEYRILLGGsgqCc59BK/28aRuuAR3rfOJTgbNvb2mpIbvAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749314;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=R+sJG1jtSAHS5Bz+KisVLs2RN25Da9xuI/5t/j1Liyk=;
	b=l13kohCL1ZwXWgdyDRbcxH7jvl8hdBBn5bOaoT6Y0x9ngL6fPB8VPlQIdBsXrcEFzYYY
	 /KeVb2kRojYySqd4Cip2H2MuWddKBosHsqNtJYVI2gZAuLuUtoSeJOdvUegAm+swcmW5L
	 KaS573o48cDNo3ZGwATxj4SUP4DEyvvlZ4dCm0FK/CYb3MTv8aSqwrICEpHjwjjczJP8e
	 W/kMhDF02y/a8VCKg/rlW9CgzCFcxsytxuEyspjHJBWyZBRPEN9IByfDp/8uU8nSfyFCx
	 QE7G+t3zoQ3ZdziK6BRQ1BcFyix2UlZJr5EmeqEayhFbj/6GuFO4UDTasoTxsS0gwfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbGceCwQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D076D606A336;
	Tue,  8 Dec 2026 17:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbGceCwQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65191F00A06;
	Tue,  8 Dec 2026 17:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749314;
	bh=R+sJG1jtSAHS5Bz+KisVLs2RN25Da9xuI/5t/j1Liyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fbGceCwQVhIl0AeF6oQDW3sVw3BxCZ9RUrB7DHNtRv6q8me9EHcFdAFnS8KFWx2O8
	 N7kHfWPuh5HF7PhQstMNAEiosLya12wwXavCkuj63PBISAneusC/RzsAbX/c8nvTMa
	 MqZTxlQ7+PIzCRgnMjK/I+0gchvK0XWotH99XqyLk51y7M8WM+WW3rhAlMmfbs4W3k
	 EH+L1pLQNDJUfQl/JmZbz/MkmHFhDRvvFGkTL4SbLcj5cB/hIqCfktZ9BdtuTPQJDL
	 JZeFPiT7sTBrhihr4ePlKK+kz2EqqHTKDrXiEskWpPdPpzIjPh/eZIJehrynUrYWig
	 lXdSyvyh+zcwg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Kuba Piecuch <jpiecuch@google.com>
Subject: Re: [PATCH 6.12.y] sched_ext: Fix this_rq() assumptions in dispatch kfuncs
Date: Tue,  8 Dec 2026 12:01:24 -0500
Message-ID: <2026-12-08-1-daily-reply-0021@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201173846.2308513-1-jpiecuch@google.com>
References: <20261201173846.2308513-1-jpiecuch@google.com>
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

> [ Upstream commit 3dd52416e44a70bc993adb96d2e0d71b9ea21359 ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
