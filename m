Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076044;
	b=wCJCusXoDEl2oYuBF99bZGIrSSAOD5e9WA0VJoxBBO2FXZgo9qQJ86v2WEjv2eGEeX2U
	 IIbEyNclnGIEjUXGEt9YRYfbSoXr3I+E+pzWap5/LKWqRpX7Q+fs1k4qqwRUB3rwdhGWV
	 K8nrglQZeAW00chSj63vWzZF/Hyyq3d/mRf92gIT5u0ElA8g++KoUMqtdNifdOd+VyF/H
	 AljooiPHmq2YJfUU498OB01W5v4MqjQoofH+5D/0cDz1FCl5o3Ldih3nX9WwlFlb7Ye70
	 J81DYWI8/0zHlTxmZJpyXu2t+zvNKg5ObIaqTqaNolTMi5ogYQe0VwXAqAeBkR5BvXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5QduxqPqiVbp1Rj31xpY8MAaglLSvC2N6ak3dZ4odmM=;
	b=S1qOs/d+AZn7JCo9R6BjvOt7DfGKnHkVtL6wOZLEGyj/lERcRms4D6BEM9GEQy1vFvOL
	 2NcmrnwbBf+yeJs/TXDQXYDgGlqqIv45N4YnTx1N6DoMs/AHUZ20GfJJFFbb2S996dTFS
	 MzudLOmoILFADAlVWBHtQsFXGEz5S5wN5ysjMzlf5dj4K2fWM3eoNr8TCOQGXAGN1EhBC
	 kv7rFb6ELSv90kDP62sW2oNcnKC7lgriz1gWoIPhjwjJeAlqTp7yZSd2rd//I3ei7ez/W
	 VGQEi5KoCGWx2Os2QSDgsEqLJOM8co+TIC19a/1/IGNSI92Bn1xzC/RZgXhcU83hVHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PPP/mpOO";
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FC7606A31A
	for <sched-ext@lists.linux.dev>; Thu, 24 Dec 2026 01:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40FC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PPP/mpOO
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso655994241.3
        for <sched-ext@lists.linux.dev>; Wed, 23 Dec 2026 17:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076042; x=1798680842; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5QduxqPqiVbp1Rj31xpY8MAaglLSvC2N6ak3dZ4odmM=;
        b=PPP/mpOOpLg7rRzDBKwQ7PSH+Ccx7+Wi8Wgv20Zw6v14wu/AP9M6qX1/eXjMjb74M3
         qiug8smCA0hnVF6v1kFP0oNJ1wAfymLGfCdk/5t/YAiu/+b9fgmQI928Xjz0F5YobGPc
         S5dIKv9gNOKfkz+1rMEEd5HOZ4GMiWhD87bqTbWHH26Zd24JxaixdedW4F3yqiooZZwh
         PDLXpQTpDvosZf9C0EdR9BQh5YyCsZrMawS1yPgh1H3thHsmCjMkE1e74ZHkqAxerHzx
         dTiCmZWmX3qWgqjnUQDU2RrK0Ns+gvDyPB8gJl23K3uQ8xFzfpOgrpE2rkjDNXxDkmpy
         ZCsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076042; x=1798680842;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5QduxqPqiVbp1Rj31xpY8MAaglLSvC2N6ak3dZ4odmM=;
        b=gBlGwj59GcCSJInWVmFPgG996xCxlTx0egm9jlJ0lVG7SxM37jHfcufu8uJUuZb9k0
         G2uzrHMVx233dMl0rk1xZi74Kxk6WDDBAx5p9GNSSGgQKhS2rSBs14eKEAkIxpkbAaoY
         BE+wK8krpOpPaBZOwlB0Y3nJJW1/VgI1W+3Ag/cEvEt0PyPlWOw66uyKXcL22Kr+v9WC
         NK4jrdpqVXLfh048CcKDy408EdHyokxoxqNiQsWY7N4ApgqB0GimTtoLpQR/9+FaUUT3
         UW+rFfXY4yXGhDLdedjnf905dEn+j1s0p0OXVKczMnEvT5zaBTxcU+rs1vLAvcTdcxjH
         DTIQ==
X-Gm-Message-State: AB4q+uFDVyXODX2X980JmebBuBQ5hDbodgTS9kRKu+zuqkWc4yKenRsX
	S6jd7DCgGFIjhAtF7dpWuxY9MvoTBuSLEV9+NCLOsmQpwYBcJ6d3hnvcqnVZOg==
X-Gm-Gg: AZFdTZci9RN90Y5/OfCtntuhuQMKZbIQ1/ONmf1/TsqJ9G3XONlmK57Hc0jI6awceJ5
	zdBj9ZYLvp6aUdKr4FFpYEg36S6ytlKFp7fCbM792qWC+dsZ4/dh166bEXVmDqBfT+jwvz1VhwE
	AiVO/1a47O84iNB+/ilG/ZUv4VpNoBDHuVAfaS952VodSbbLwd/7lpxsiU3VgWjzuBHGD5cWf0b
	n6sEDJDQYQ/3cAM84Z0OESMsC/gSuIu96vNjm1rdmaa1ls3LwhHcjRdHrYFo311BYkIPAwbxLJb
	z9I/3mWWEoR8eEfYDm9xVNDdoTnkdKt6EDn6nKLa1LkWZlKSI5FeKQatJBA7IRq9r5r/9Aq9aHU
	mHuji4A/ESoPfzEXZLC5BH/qTyr+YjPW00i1uUOw9dkDy/pHH9U+S0zvQOp9Ym8AywrtnQ8q3ZT
	nkOXTQPZhz2iNl3UnkIxY2wevOOGR2kdppR7ymjYRp7yQicsOc6ejlhqSdFDkdAJhoEKcZ/b+74
	qmbdpYOjzELjcnDaeE2IRzbuS3PLar2oLpBk2bEg75IG7BP6jDxjwdEt4bWr7K2rREX1B4eIr1/
	RfwXlDEwE473b0ork8g8BMJiCflttY9xcFyscQT1J8kjqZOzTMDuT0s9J+6VsScDkaH5uQj01Rq
	3RFfSaYNVzSrH1q8tChBwtK7OImB7zbJ1lJcrT68lAk4XHaXddy250wOz6S7na5asRntJ+gMBLQ
	==
X-Received: by 2002:a05:6102:80a3:b0:7db:2005:4c24 with SMTP id ada2fe7eead31-7ddc00ab07emr2405431137.34.1798076042069;
        Wed, 23 Dec 2026 17:34:02 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fd4sm3590406241.10.2026.12.23.17.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:34:00 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 17:33:58 -0800
Message-Id: <DNSKRCMK148G.2Q56HUHU574ZU@gmail.com>
Cc: <sched-ext@lists.linux.dev>, "David Vernet" <void@manifault.com>,
 "Andrea Righi" <arighi@nvidia.com>, "Changwoo Min" <changwoo@igalia.com>,
 "Ching-Chun Huang" <jserv@ccns.ncku.edu.tw>, "Chia-Ping Tsai"
 <chia7712@gmail.com>, <yphbchou0911@gmail.com>, <bpf@vger.kernel.org>,
 <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <ihor.solodrai@linux.dev>, <jpiecuch@google.com>
Subject: Re: [PATCH sched_ext/for-7.5-fixes] selftests/sched_ext: Fix
 sub_caps_kfunc failure
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Tejun Heo" <tj@kernel.org>, "Cheng-Yang Chou"
 <cheng-yang.chou@linux.dev>
In-Reply-To: <50d3166d0deb27373a2bc60394e0eba6@kernel.org>
References: <20261223122046.11075-1-cheng-yang.chou@linux.dev> <50d3166d0deb27373a2bc60394e0eba6@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 23, 2026 at 03:43 PM Tejun Heo <tj@kernel.org> wrote:
> Acked-by: Tejun Heo <tj@kernel.org>
>
> The sched_ext tree doesn't have 222a47a64742 yet and, without it, libbpf
> resolves scx_bpf_reenqueue_local___v2() to the old
> scx_bpf_reenqueue_local(), so I agree that this should go through the bpf
> tree.

Cheng-Yang,
your patch didn't reach bpf@vger, so it's not in patchwork.
Pls resend it there as [PATCH bpf] with Tejun's ack.
