Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598410;
	b=XtcLEwwLBQv8keeX6Bxj7vMth+GZKsG06NV2QnN54N3TMEYPbij8SuR5VneMMqsNWg7I
	 u/HG2K3G/fhxgQ3CTaq06qiKJUyNMnsdU4MtWgeiAde4CZsnzozERl6s5VNkREu5tP0we
	 Pzxj8/6ntWDeFki332bpcYQNFzZH/njsyogSI5Vsa/uf0PcNiO9mphKfXnUKvilSMzmVu
	 efXH9ooH/zQezriHaYKw/6Bh+DCgg5xv0QFcjMqmLlIgRYaKVXrbywMD0OaNlPjPr24+/
	 rs/Q7rQLaiTNa1VTShVsfMohBlG6vVN3rOCa8paHYHaeVXxXEdNHrJ3Gj2UfyZPWpMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598410;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eH1i1L89e08Uz2bY/izWRRLsir5ZrsNPgskgmcca2ZI=;
	b=eFTSJalhVlXGmLOv2+fcv85/spL07wvxX3da4YSve2pATgYUizmYzYFHT7ezjmelVnYF
	 gGsGQBj2WHG7AOJ6vZY3zmfwi0CwHvCaGnDGIbuqr2JdbA8A4WxvZECFXzkcqcUfAeOqy
	 1SDMSj1+bY+HFugTbi+fISNlldVy0kXxxEFgKZLdZHkADujYeH2LSD7DuwoprpoxUMtVQ
	 DAnvrUcliVOC17mf9KU5VjfjvxbDf+OkWzHBYWqW0IDmgrjYVHfUm623t1kWkE3buiSOb
	 T0vnrBewIq8tLrgHI7AsoD4A7Vw4XNLQjjeWTlxIPWXrvqYI5Wr7xl/VtLbmdVMxAlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBWawTcW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB4D60A261A;
	Fri, 18 Dec 2026 12:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBWawTcW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07F21F000DB;
	Fri, 18 Dec 2026 12:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598410;
	bh=eH1i1L89e08Uz2bY/izWRRLsir5ZrsNPgskgmcca2ZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EBWawTcWSmnn+fOBKXW4Q4uzJMzJFDtI8rHKFkEy4ynzmRRydpn1N8VnT3lt0kbSr
	 V1g3InCdZ8C7S69Wr4JSbCBQ4Kof2h6LPbbvB5LBGfhzIscDcrtTxxROBCHuPOuFel
	 /02ESAl2J54yOHmTGecoCEhV1IU/r4gMlt69pWf/Q8UtsjUu992BcsiucNUBxhI9Xe
	 D+EPTGgkW8lgDrnQ17euN2gutNo5OEwzGMMJyqXClp4QG59qAV9fcOf79dJDXoA/H/
	 0iYwR2mbBKJm7WE2pX3wVqrhv28yWJCFAJ/XwtmCmiZJk1jQJ5cvSoNqzWLf9t1OUG
	 TdayvtUMono8A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.12.y] sched_ext: Skip put_prev_task_scx() ENQ_LAST warning under core scheduling
Date: Fri, 18 Dec 2026 07:52:44 -0500
Message-ID: <2026-12-17-1-daily-reply-0026@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217164304.911435-1-jpiecuch@google.com>
References: <20261217164304.911435-1-jpiecuch@google.com>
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

> [PATCH 6.12.y] sched_ext: Skip put_prev_task_scx() ENQ_LAST warning under core scheduling

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
