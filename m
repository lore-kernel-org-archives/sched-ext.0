Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064302;
	b=jFqpVnCr8o+WHi0SAXEGHTBmLldnZtu1N/i51Ied/BDMsx8TS31vd46GPMz/47aafLwL
	 Nq7I/mZb4B/6d51grvbQhGwCF9oqQJmWracswucXAG8ScA9h6utFSVUdBdwBRsXpdI5WC
	 RZr4sZjwaoy1HbV4EjpzYc0rlGRqGxwE16eqr+5U6XEOxKsaKi3pmia3WYxKUg6/v7+tR
	 MW4f3BWiALetnduRsl+IICEAC3WUeZ25bGhooMqYoE72GUGLqQbUhS+0ghfVNUFelOD6P
	 iii8zVeI965vysfzH89wNSYxvMpuaq6PhOXKfxG8HFjRBoisRVWn5dMKYWizTgzrNIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064302;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mwROPhGRaP9hvNwCJXmsL0YOaBHP3D0fv8FXn9fKZoM=;
	b=ZYPg82KIOdyd1l5xJUjaatCkqWpgbExzpLaje7c/gclVMne1mAvh84u3vOyjkx8ileSK
	 lTqqha40mJvTno4f4OntqEodd6BqmYe+LDEDb44JI4YjbmrnBAvs8PKyoNWCAEPC44+z+
	 XU9QQnIArVBR0QG8XFpuccfYSkkcJBBvTK9Xdd6SHx2q29i2IrcddKHSYX3nMf/6yQtRJ
	 7oBXxGz9JEOJasdirS/2Ny8G0lZ0MC5rPbyvkrOrdY2HcdW3rWnJo5arqRFU6kzinLfSX
	 MY5WyNQ/whX9b9kjoyQ/YQjStl/4GsoLz7ncEP620k8RfI9PQPb2AEliTAp4RZHz0+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hObFQy5K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAC6606A31F;
	Wed, 23 Dec 2026 22:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hObFQy5K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7CE11F000D9;
	Wed, 23 Dec 2026 22:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064302;
	bh=mwROPhGRaP9hvNwCJXmsL0YOaBHP3D0fv8FXn9fKZoM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hObFQy5KmoCAe0vCI2RXlmu+Td7t1uh2mPDdNInKJV/H4HDf80FqLBtMb6ejRVU5v
	 wjXgso5c3r+OlI0t08x/mXaPQFwcVirUyjpzSsR9VpfCp3/3YbowJDHn8AwLaraaQH
	 EuI0qEq7wugGQmcjiI+0EfdwuPz0KHncppBmnpxp/K0QGLivy/tbWQzFqXHqi1wGbC
	 +AR7dKDE6zuBnd5aDMrjhnw/T0/Lnikl747L3TvJK+pKdKR4IapL76jCZSV7t5teC5
	 tf8XwjwCb5ByZEtBvQAgj0NlMOH/D7WcfGi3flCKZ9K4ed3R5lKBAEqet5X6Adjut6
	 nkpHLhLpt80vQ==
Date: Wed, 23 Dec 2026 12:18:20 -1000
Message-ID: <420990684b8ae4c270b3c4895ea7e362@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shaojie Sun <sunshaojie@kylinos.cn>
Cc: arighi@nvidia.com, changwoo@igalia.com, void@manifault.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] sched_ext: Document SCX_SUB_MAX_DEPTH
In-Reply-To: <20261223100851.539542-1-sunshaojie@kylinos.cn>
References: <20261222125544.345111-1-sunshaojie@kylinos.cn> <74b1314081f5ef0cfe39cbad962b5042@kernel.org> <20261223100851.539542-1-sunshaojie@kylinos.cn>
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

Applied to sched_ext/for-7.6.

Thanks.

--
tejun
