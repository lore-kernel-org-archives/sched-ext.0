Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778489;
	b=S2BoOzet+9r+St1yd32PLx4iq2p0LSuRsaQaZ8OKMN8HpU5iVJ6ufmvQ2NkrBhPMr4nY
	 wZFuphxy43auhyjQqYvn3pS9pLLF5Hub/kIMHKlR5u+MaTUbNMT7daInp4X6D9DJiD3qs
	 3hCPf1RKLlh6e3kdibZzwzGBBOZQg/5mOcsxIW3gCK3TGe0216uO3UcEmI/6ngjtbyMf+
	 VugkNMdjQ9pR+AvdefGl5dZ5iOkOgS0xUApn0JV/xAtVE4qs65/Cp/Megb6ZvC3bB8BfQ
	 s+/zE8KdKQFTx1sMTpd340xVn/syZM16JmP9BUUXWN3ivTaXbY3kP38HA+MqeiwoVaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778489;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UDelpCimUWh/CNOx4YlCu6UjDPHSjzh426JJqtxH0+M=;
	b=SU1Cb7LlU/I6CVx3H5sVKMhrZa74aeTZzXLaLpPtkyhzKDlcYAJKA1orGvny5BadimtE
	 9aPRdJgPjkdvn9GawUOhI4Cq5/Ux1Q86XPLF/Pz0GzJc9XCv/plQDOX7SIDzsMTfFQUor
	 RttSFg5lVvChHkB+I3UIEZKQr0K06oK3ImZZE99HwMdrQYVCgVhNR2jAYvP3ORCUt2sDx
	 A4wcn5erLS+p+vxcN5tWs0MAtuHDEH90zQmZ1gBgqB7OvD5t3+Fxur+mAUCJHXZICgygc
	 a29l3v7yzoZlxvzfyapQlH96s0ZYqcyK/ooTBHorIRAUC5mtNXb/3tt4eQrNaNXy63g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hr1hhoan;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7A1606A31D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 01:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hr1hhoan
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9981F0092B;
	Wed,  9 Dec 2026 01:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778489;
	bh=UDelpCimUWh/CNOx4YlCu6UjDPHSjzh426JJqtxH0+M=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hr1hhoanBJQ14rus53g/I4A/XOpLgaubN0JcrkSokx5wjPd6kj68hZ3R2JHF2eKaB
	 XlfOhTMgFr37HrsthTO4IlYH+06IAFyfOUNoWS8ivgrdhgMiL7iHh6upQFvYA9sVIP
	 zDRDjd6lHUMgPUX73Hld6wsq+jEasS2OYPG0fONDqh2zEfTdp/Cm7rTKMzmccdXqNx
	 1xf3IkiCUx+KhQg0dc2MUC6C0CAYvBCCBdFi+FxLdFzPQmeJivr5U/RTw6TStOiPzG
	 pkyY95ijDN81iO7VCQtbQ2sFfHzW1EkNgsR6jk534gT8V/a9V3sp89U4nHnGNAgRyd
	 XBWBPEwXMNzTQ==
Date: Tue, 08 Dec 2026 15:08:08 -1000
Message-ID: <0fe5690f290c71775de01014e77eef32@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: sched-ext@lists.linux.dev, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, chengyang.chou@mediatek.com
Subject: Re: [PATCH sched_ext/for-7.5] tools/sched_ext: scx_pair: Pair SMT siblings
In-Reply-To: <20261208161845.17154-1-yphbchou0911@gmail.com>
References: <20261208161845.17154-1-yphbchou0911@gmail.com>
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
Content-Transfer-Encoding: 7bit

Hello, Cheng-Yang.

On Wed, Dec 09, 2026 at 12:18:27AM +0800, Cheng-Yang Chou wrote:
> Pair each CPU with one of its SMT siblings as listed in sysfs. Pair
> CPUs left without one, e.g. offline ones, in CPU order. Without SMT,
> keep the old stride, so nothing changes there. -S still selects the
> stride.

The stride can already be overridden with -S, and scx_pair is just an
example scheduler. I'd rather not complicate it with topology parsing.

Thanks.

--
tejun
