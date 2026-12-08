Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700479;
	b=cUD1q1Ah2CHbuYFvXJJxIMnG7vHSX5iWV/EwWZdoJb7obezXw2MmF0hMRzIZI/raFeaa
	 0Cqi/cNyTAlihyNQNY/W/Julfy1xnNcTi93A3KFEke765aJX4BU0Sltw3Ym81LUJuE7vV
	 Uxp9MJ2mSvPVszDgskwd2/VOGEf73g4xq+UIt8iOexK4SwCmJsKefDsC3mjJQccBydl8O
	 sLnml7SKJufKV88iIXMweRxcZpKRDdtzlxSSQshiF7o1pXr85FPCl56TbX/1KC4viDFyC
	 sHpt2eyBQsuRttGqqMUn91tAihj2nxRfEqmDBo6LyrM1VRWYJ/jKFzeFz6NJyULeJXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700479;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=q3ZeGT58VUeuu1otV3V7i2z/US0oQmMnng2Zj9VANBw=;
	b=n9fH1YpCJwMiC2yV5iMtCE8UISABkIgi+tm1lvgU+UXx5XprNw1VE+93aFywtiBw3ymn
	 6OzvJd6V2fCDM40fcqn/8yC9GjpdYuF5kcQoQ83j7EaT5zv5bV2l131pbPn6T7zGImqSf
	 cKwi4gRkZcjnEOI7gZbixgFzD+hlRaH4JVq6VD/J9p4KdheYoNeJTkoer6Or+7H/4GwBo
	 XXwntR9XDv1k9XtxOFZf0iXNMfPdgXNfXF0IEepd6btSgp8dkRwZ1Zto+RkQryz5GYMyW
	 p5gtZpca8MwdJDa6S8rL2PJOIqjEYAYC4fQ+Oz9qANH9M8dgcM45oJOfPR8J7DFNhCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=UTu9m3mo;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8BB606A31D;
	Tue,  8 Dec 2026 03:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A8BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=UTu9m3mo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=q3ZeGT58VUeuu1otV3V7i2z/US0oQmMnng2Zj9VANBw=; b=UTu9m3
	movn/avbtTWj16mB6i78L4byB2Fz220ZTu3pVOqXc2jvIciEdWQjfhUKbdmgHZq/v2awbtCJCnpTe
	cwKWbCkagi1v+CdhZ5B9WMK57QB0RzOHu91kOmUmkFbIgHS/KbvfgNO6NeKEFn+XGf4ldCcRCv7cq
	DR3OKjmWC9R6HwENVbJIj2d/YmnjrV2urRJliJYUvLYSOKYUe1/+8iS4o+Pnaya7oa4t1snG1v3jk
	cdg4HKEkj+5UdQWN27pnVZ+z5hkE3hiS9GfnOgAqNENgl4nJj1KF1gG64VLHjGBGHXovDmi6H8d6d
	0EnHpy58VwiV0nWI+GOZdUrXKI5A==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xalra-00000003FoD-40hT;
	Tue, 08 Dec 2026 03:27:34 +0000
Message-ID: <2b1c728205ccde84078c38a41f3421b67b103065.camel@surriel.com>
Subject: Re: [PATCH v3 5/7] kdb: don't read the parent of a reaped task
From: Rik van Riel <riel@surriel.com>
To: Chris Mason <mason@kernel.org>, brauner@kernel.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, 	linux-kernel@vger.kernel.org
Cc: Felix Kuehling <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, 
	akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, 	tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, 	yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, 	emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, 	danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net, 
	sched-ext@lists.linux.dev, linux-mm@kvack.org
Date: Mon, 07 Dec 2026 22:27:34 -0500
In-Reply-To: <20261207195925.14861-6-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
	 <20261207195925.14861-6-mason@kernel.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 16:46 -0500, Chris Mason wrote:
> kdb's ps and bt commands cause a use-after-free if a CPU is still
> running a task that has been reaped.
>=20
> A task that nobody waits for reaps itself in exit_notify(), and runs
> on
> for a while. If its parent exits during that time, the task doesn't
> get
> a new one. kdb_ps1() then reads the PID of a freed parent.
>=20
> The fix used here is to skip the parent of a task that has been
> reaped.
>=20
> Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
> Signed-off-by: Chris Mason <mason@kernel.org>

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.
