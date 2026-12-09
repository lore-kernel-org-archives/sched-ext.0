Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831204;
	b=npsJPY5MvWlqVdyTTbV/YwCT7TXRm+g1Bv0irE4dERhxKh/+d2j0gX/1uRT8fQ3X80Ne
	 YHnnm4UKOzE6jIa9z/TAyEiKxsK6THUZcMhBOCrZ89bA2huEkclCcorukhQS6pW36F3o3
	 SH0j+KhDoag5/akXAR0DrsnTg9yfHRW0Z2NoHI8HfiunKHoNrST05bXUcqPnSy0IrF5zE
	 G8q/YlxarjHdiekp2SEOQ5tU4esArbTrb1IQLjGVZSy9owpM5XIeZhd0+E7Yo5yu0yEYM
	 8NE/Ac8Ir59URXHu+9vpLv7K+bYKgzS5lsJ89tRkSx/NPQaUZdwGk/GenZLZ7iaHLyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831204;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WZkFtJGABMQmitg04ewkkuFRbz6FSrfR/0h/Ao5L8a0=;
	b=fipRYJmPq4v1MMD6PQcQIiYSa0zGci9JyM5+4Yh5UvXPXEZxBVHcTwwwWokYL4IIC7Nd
	 2jVIQx0UyOvKY53lS6UCwuCAIG+X6y7YiasgaE/XGODFJAd0B9whTvJWhIdF4/rzgeSBw
	 bjYw9fREvgnIB/BoU8SBM8lFlOQcK58yP4UbRfujW4PQSzZNcNHlfBzx76rW4Ssa9nLao
	 IsTxnp4jb/rbg1gpXXqRjz6ZT/db19lJhUf1KCCEO1nciitsNle05M+ftM1YTGXgZhah2
	 owa1zUeQYgIziyD2Wz0mztcpDWw2A2hyUn9RzAwJ+mUYyY9pI87/kf/+JbcQQlpLYjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=DmY9XIVn;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87F7606A31D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 15:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E87F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=DmY9XIVn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=WZkFtJGABMQmitg04ewkkuFRbz6FSrfR/0h/Ao5L8a0=; t=1796831203; x=2112191203; 
	b=DmY9XIVneR6+LAmkfRUba79ceOyT+Ns/0DKY5ewau8OijqucQ+bRPCvTCVhTNddyyw1v/S01U6m
	VlmBiqjEhFFX6zdvVLW97HCVgkTRlVykbQGLKdYn6K0MRHBwhtpprcZkDLQzde+Buhu+6Qxa2f/uK
	FUGdScxjeasysRvOZdYrYXi0r8JTOP1zb6lDitYQRTl2QUH/JOPGF0hNoxwmi7In0qTAmkPVB7KkM
	sizn3boYUXLuyNqWLdj6NWba+oUUVj1qpIwI5RtQJPHC2BWcYqVIaypM4Tl81sJgEg/3/WLMPbAjL
	E3pYD4W7jLpEnQIknCV/lSwIUXdbOvWuVLDw==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJsP-00000003zSQ-0Har;
	Wed, 09 Dec 2026 16:46:41 +0100
Message-ID: <879d2cb4-42f4-4324-9302-994dbaf1f9f1@igalia.com>
Date: Thu, 10 Dec 2026 00:46:33 +0900
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/6] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
To: Andrea Righi <arighi@nvidia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <axU_jN4f4Ob8NVOt@gpd4>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <axU_jN4f4Ob8NVOt@gpd4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Andrea,

On 12/6/26 7:57 PM, Andrea Righi wrote:
> I left a couple of comments, but none of them are blockers (same for the
> issues reported by sashiko I think), so for the whole series feel free
> to add my:
> 
> Reviewed-by: Andrea Righi<arighi@nvidia.com>
Thank you! v4 reworks scx_task_sched_id() and scx_bpf_task_set_priv()
following Tejun's review, so please take another look at patches 1 and
4 there. I kept your Reviewed-by on the patches you reviewed, but not on
the new patch 2. Let me know if you'd rather I drop it from the reworked
ones until you've had a look.

Thanks,
Changwoo
