Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219370;
	b=4nkSy9gA1/grb40rCR371nZ8+m32aoecCl5bT5GyPN7q/e54r0tvdTQzy7LCNMOzWjw3
	 S1Wm6UdDyCMvONWcsC2Cru1RSDnw2W08yN233bppMS1AhoW58Ds/11xqAN6rjh2kgAdmG
	 If5Pk2+tmr9liu3Sv+AXZOJ7VVJTooIhWxLc262F89NHALOHzJpxLKvULai3p97mCTVaY
	 GdZUBoGMN3atmSjtrHx11XX6YYK+b/yJZgb7p1/DZyD4I8TP7zd/1eg4IIZ6tJkI0qXkh
	 7an9QE8ExgXfRH4RGe+hfFmIp9YKt+8Q9XidgnjRHEVmd/VTZLq6EBGPOpYDZ2UZS1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZaHVOLAHuXqvytrWhBjWiI0ht3HK1acvPyM4/NDi1ak=;
	b=KZI75dF+vb4okOZAb27HlMlP+nAjznf+us47RgN1fV8VoOJcvkB4cHTx91XmHTFXWKXi
	 p1/gcMRz4Crrho9vbfJ7cBywFyOQtjMW8QgUKe0csJMgj959mgZ5GN14wPbk4ebDdsERF
	 ItzZp4s9m3x3olY9EYZIUp34kEjeSABHtgJIpxynRVBn8Qub2Um8XHI5M3OUC4oWdIU6G
	 R3Hfd0qL60fyvXrwsaH6PRNzhuAGSu6xAtWnB9+Uq5YzR2MpJWg0sJywAUWmeqzx+2ptj
	 MLa1WE5JrdwCnF49Euy0seZAmEaMRr9hqvz0QkndHgvnphyxea1NA6Aqvr6M9+Aw9HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khZePxJD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294F7606A325;
	Wed,  2 Dec 2026 13:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khZePxJD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78751F00896;
	Wed,  2 Dec 2026 13:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219369;
	bh=ZaHVOLAHuXqvytrWhBjWiI0ht3HK1acvPyM4/NDi1ak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=khZePxJDOBPbecHSGFveQzD3csbLIQbKbSUU2W9nPJnzFxu7FospxdNaqc5uyT+8I
	 HrJtXalhYCIB7LE63S7EuoHs3pk8Wmhqt4JeMDTNf9N4Bxu6p90LuSOWCC8bKJ2+RJ
	 MV94pt3i0lM05x3m1q4XJfRZoBmd1y7Icah9P0irU1pCDjcgp9alTGs9O/OEBNB2f4
	 X9k+d034+cmtXvGlS5xfMXstvLTCt+qojU+KuEB0H4UUdQvuafB9ybJpi+jCMROEq9
	 ke7eFcdNAdqESXHoD9Y4DHNUwdMabmWEHjrHHNiLrdcb+FVOh8KB22ZFlVnXFD8oF4
	 ROYlHsF4vhm+g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Andrea Righi <arighi@nvidia.com>,
	Tejun Heo <tj@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Kuba Piecuch <jpiecuch@google.com>
Subject: Re: [PATCH 6.18.y] sched_ext: Enable tick for finite slices on nohz_full
Date: Wed,  2 Dec 2026 08:48:38 -0500
Message-ID: <2026-12-01-1-daily-reply-0025@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201100626.3602852-1-jpiecuch@google.com>
References: <20261201100626.3602852-1-jpiecuch@google.com>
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

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
