Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219371;
	b=s5QLPGGhfuL/gc8w2t19SmOWM7KSDGGDve7EQX2qfHqZoUYrXwUGDSgTuk0Px3ClAmCE
	 0Qh3AHhg6VeAftw1ZSURUtfALtkTzPKYUi0N9N8RhIOvNqVlHorOD5QWhl6M/C/i4HJNi
	 mor9fJ0aVCf11xHY745VMyhgxN9bBYVRfoHTXggnAxgAXij6oktSQ4wP+uJGVgxtSh8kd
	 EhWWXBb2XFca3pUuAudH90bZ0bFwGiBJ3FLt0kEpA7hTDdeKsPyEBlaNLrnDIm+JkLwNp
	 DnDhSf5YYFCXUZnxHEvLCzOc3tBlIv9lZaoBith1rvxjOuuHaW3YzS0GwpRY+xwJ2SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=foJ4HFXHTMuJt9DGEceF/o4jTz060lqDlsqjJSsimoE=;
	b=LcD8HyXC6YJ2lGK7pBVIOGx7QWFZOiGqiUP5O1wtsH7ZF6h4wwBMn3OXj1e+UM2K6QlW
	 08SZ51Q/Z9/hScKlOlxm9SvJWRM/7Vg17E+iwFpWQNX36RyEOeNhKzi/FIm7GSseibf0W
	 tzAqBlt7zfxRV7XuMmSlxE4+b5Ok0TFO3PmKT65lQQhNJvNcvrTYt/oquhFaLS4CLYlpY
	 v28vkHZtypkTTfMzjFApkbB5lwdLP2u/D7vNIw6jYtsK6KdfywMSf8iuKfL7Bb7qvVHs5
	 WrUThccr1RspKgRt39friBQonQ4Ag0dilPJG7rWQxYVGVD2mnxDRL8SUezv5YZqSnPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xlr+8/p3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5EF606A68E;
	Wed,  2 Dec 2026 13:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xlr+8/p3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680DA1F00A1F;
	Wed,  2 Dec 2026 13:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219371;
	bh=foJ4HFXHTMuJt9DGEceF/o4jTz060lqDlsqjJSsimoE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xlr+8/p3PVKs1YTxTTJiroGtTuMn3B1V17y2gKoDWWiMoGgJ26eX+0Yt3i1LOuEbA
	 JYsC9ZKJI5kzcMzj/8VKxMo4GFhDxekyTsZYbpYTp7jQwbL8fOXOq3wpVXJj4bjsvS
	 G+Fo37i72fDcynu8913Af5+I5VuXMoFUAe4wsMIiAM/XeohrEnDKETMhWXvsBJxkmo
	 g/sZ+Gmli05Iy4GO3st3Vd04QD01qoGVaMLlEQPNbbevDpD0XvHIwACwa1il3K/fxQ
	 PEn+9AB+5mIAy7+UhI4Pri/4sdM7z8dvsyewpzrOkladB8Lk6GCx5L59Q7XzKOYeYI
	 ttzxUgU4EseSw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Andrea Righi <arighi@nvidia.com>,
	Tejun Heo <tj@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Kuba Piecuch <jpiecuch@google.com>
Subject: Re: [PATCH 6.12.y] sched_ext: Enable tick for finite slices on nohz_full
Date: Wed,  2 Dec 2026 08:48:39 -0500
Message-ID: <2026-12-01-1-daily-reply-0026@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201100829.1669582-1-jpiecuch@google.com>
References: <20261201100829.1669582-1-jpiecuch@google.com>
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

> [ jpiecuch: Adapted path to kernel/sched/ext.c and moved scx_rq_bypassing()
>   below the !rq->scx.nr_running check in scx_can_stop_tick(). ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
