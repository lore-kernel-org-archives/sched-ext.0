Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696117;
	b=rWXs1ryLmfjMDqpxhnbVX5CE2JO7zYBYMnI/v2MdQ1cyS7tKdOyrNgIGGWzNukLHvtWF
	 1hZPms+sgrtrmvPl+cvSe/5G+88dUGEVkBWP77pJ8kKcj2OWmSA5/iw6TuzDe4x66O9/t
	 3DanlQOK7Ctq64G81CMOaHYbvsOBQD0eAqX0qo3Fr/0jUFAkVwGYStYuBtShjg14ghdhK
	 WtZlR/c9z3ko79g4tIqnJi7MIIccFR3J4NenIqq/Q74hmW9yf5WsNcQI74S6RPEtEWLfY
	 Cv7w01p6z7kzHpRl5YGnPa6QSSlH8G9/226bsw+noDOmOaZhEz2uZYvU7fU14Pkg6Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696117;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ryPLQ5jxX0RxUos93GhtPoNwsDuKTzT2/2o9tjbmQ/c=;
	b=btaJ6Cvv9YTlEv2sTsHJnGu2rhDxvShDInvSV2P3YrMqAx6M65r25we8FyZjfZBT7jVq
	 lCcRtIdc4Tvbo592zNnWeZBHVMlMcMpJDpqqgRBUbKWembhXUjxkTZUtWa2VoCY82wtmx
	 aEEAWv8OptbYx8WnO2xVQM/s9crEtE570w2sJcB7NpeuNPfu5aIyDIJcLqaZogXeGisb6
	 Xao48pocjJN2CuwJxeVTAu5TCv6QNsIeXNWXOL3uF/VwBZojCnlkUhUn9xUpFeqKkdhfr
	 rBRT9JOcP49qawGUx6zmfjJt1U65rJU+dvshiVS7RdGo365EydbYZCOdVCZ5gqwR+HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=jqH04QTZ;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE09606A31D;
	Tue,  8 Dec 2026 02:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=jqH04QTZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=ryPLQ5jxX0RxUos93GhtPoNwsDuKTzT2/2o9tjbmQ/c=; b=jqH04Q
	TZdlQRl4x02MO4llUfHozhoqlTr8hTmOwWEI7jag8wOdK3k9M/d3S+k2nYoeXtqx/X49ZAVMWiwsk
	nFcCW4ohjkrMHnrJrunJaNqIfIIVX/eE52wlNfjeA/33VqU5KFB8k3/5v14aiXkVaHx0v2TX+WBfp
	99PsgfD1P6i6kxTF4KRC7xuu3s/oKJ8Wd1U9cEZlTstbiqKlM6/1FycA5PGRsVHYgwXMYIHQ8cZBg
	peOPYc6mGhWayDJjhBjV1OZzk1rLz+38iOQ+sC6CZnZeXUy7cW6sK3Cqi0Szi39PB0UOSzIRZhq+B
	eNEQ84nukOki0TuksIASAwTbAewg==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xakj8-00000003FL2-2AHE;
	Tue, 08 Dec 2026 02:14:46 +0000
Message-ID: <f0cc18ff64a00c5fd305cefcde463811d9f82555.camel@surriel.com>
Subject: Re: [PATCH v3 1/7] bpf: don't let the task iterator reach freed
 tasks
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
Date: Mon, 07 Dec 2026 21:14:43 -0500
In-Reply-To: <20261207195925.14861-2-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
	 <20261207195925.14861-2-mason@kernel.org>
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
> BPF's open-coded task iterator causes a use-after-free if it starts
> at a
> task that has been reaped.
>=20
> bpf_iter_task_next() follows that task's thread_node. But nobody
> updates
> it once the task is off the thread list, so the next thread may have
> been freed. The same goes for a new task that isn't on the list yet:
> its
> thread_node is a copy of the forking thread's.
>=20
> The fix used here is to return only the threads that the process
> still
> has, or only the task itself if it is still being forked.
>=20
> Fixes: c68a78ffe2cb ("bpf: Introduce task open coded iterator
> kfuncs")
> Signed-off-by: Chris Mason <mason@kernel.org>

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.
