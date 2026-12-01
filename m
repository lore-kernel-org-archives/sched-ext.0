Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150783;
	b=MEwib0bFIwYu/ykEf7bChbzJ0ZFpzIjcCt8ud9rFlBQlHm1ZHLXwAH4FrOKxXJNzaPlZ
	 PR7o5tauplPH7tid1ZXgPaodKxV/3h4ZAGCGUOzXb/6g/Ccj0GqCqRiOu+eBtO385UZML
	 9RY74WIW4MLiE2xo/HjBc7Bp76lSI7NlNTzx2Tl0P3Gwu5PLg5C9Tvw74WiQW9pkN8LJm
	 bXDEdR/acf6rn4DGNgCU1kzACMBIMcISPDErf/1AVQwiE+WwPFX+aVLvrIEWFwaZLGQXN
	 eUAixThXjN91rq4INZVsb0J5Uw1as5wj0wqn/riH7sSE6RN5EMHUwBisaWQbc++Q55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XJnoKCPPR72KOBe5PPOJnmvUMlRBhcshOUstQgZ07cQ=;
	b=iolZDvfFfHP4a1XPBEjLsDrjTD9k3K5wH1nfqEL+A67/crvZMUhhNOfoLSBoRFbJowRD
	 fsDY6Dx/wDaaCjeqUZAGWt26S4l+C3T8ELeDlz19wAGErTZXaPAe+t9IkV0FcVqzMK9o6
	 juR6MvZuPd4NmKnXxdw9vWWKGwq+sGagMpCcg+Fm+Egco4+dSJSYesAfHgU4XGfnNG2sj
	 gxODaZbN/JTQ16UPLugI3Gn0wkRHUXgp9DhT3V9a9KHq48oliRGPkxQ8UvhewV934cqI9
	 PuU1Abc8iHrwSANEg50EXVNaOIRRYAsNswdTDidN5rmYkeDHHIBB1gyWjXrRChRKryA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PyeRH2Wz;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F86606A322
	for <sched-ext@lists.linux.dev>; Tue,  1 Dec 2026 18:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F86606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PyeRH2Wz
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4ba01393800so38778755e9.1
        for <sched-ext@lists.linux.dev>; Tue, 01 Dec 2026 10:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796150782; x=1796755582; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJnoKCPPR72KOBe5PPOJnmvUMlRBhcshOUstQgZ07cQ=;
        b=PyeRH2WzVYKZwkXxJmeAklj7Xt8n3xCWX4JpyjQgvr6uODv6dZ40OP4iLDGwqXp1bx
         tGdJpP7rOQby8scPuK1bIFRTaH8cDFzEkBLduNRQ39VXRRgd0cPaGHd3S9biTI4leJc2
         xYpL/omOXvefszq1U3DXMrvdMgAmFxCkfs+JLgXDw+cHSfcCiDW0ou+9oeNl6WG7q2lo
         yK5e5jfCHfVywdrwx9y08JTUp5blxmmn0nAx4CwAhi91h86rxxdCRrh0mUNBxMsGdDUE
         WUP10pOc+SyY5/5Si09KxPO3AA+1sYjsjr+3zvIGdw7hPatsot2s/AfZTHHqBU2CFQli
         s/8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150782; x=1796755582;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJnoKCPPR72KOBe5PPOJnmvUMlRBhcshOUstQgZ07cQ=;
        b=BY6uz+E7KqdzU2tXSJL76oy8efJpcTqfssoH5k8Z/88JAQxDRBpIqEoacHLNjMZnYw
         h/UxWCuNhPSZzC+uePTnIJiGif9+uLzJ9lXNYHyoNG7T6EiS7i7ew1hDd5cBADko4zFX
         EAU2v75Nha9/s1+dOXbS5NtHPXasEpv/muqzMuyFKcQmHdFeenusqq1EDByTWNCuIKiM
         l5sELWjiSpKfLXIPxVwk+KcxMBe1OB+dZ/iSDdXqgipZy1UjX8Z3CzuL4Bekrlks8jQE
         9YrEWEzzAhD5tB3rOXE1XwsbJ9rL54qPCyp33EzsQ0KBOQ+cGPFaZ1G2Y51TYVAH3Tys
         Jrcg==
X-Forwarded-Encrypted: i=1; AL+hErE4639oQ7ZqkuP4STOJDmre5EG4/iTNu2y0GoaxBGkOZ+TDJobyOe0ujWfjtPp3M+/51dIX5CTwHpI=@lists.linux.dev
X-Gm-Message-State: APuU4Z9a1tGyamtuQBejlxMwFKX/A5j0hf4h5rp7Pxs9Ai7vpPh4D7zb
	QHsq5c5XlV2+jSURZDGZm92S3THq6kx1/eCuihyLEReasqbCr/ip9h7T/EILQ9T60VOum409BY+
	qTj9gV6fUAxSANQ==
X-Received: from wmbiv17.prod.google.com ([2002:a05:600c:5491:b0:4b6:5d12:e070])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:848d:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bb88810b2dmr736528145e9.16.1796150781783;
 Tue, 01 Dec 2026 10:46:21 -0800 (PST)
Date: Tue, 01 Dec 2026 18:46:21 +0000
In-Reply-To: <20261201173537.1103264-1-jpiecuch@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261201173537.1103264-1-jpiecuch@google.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
Message-ID: <DN9MAIZ8BM6F.CG91AXVHERNO@google.com>
Subject: Re: [PATCH 6.18.y] sched_ext: Fix this_rq() assumptions in dispatch kfuncs
From: Kuba Piecuch <jpiecuch@google.com>
To: Kuba Piecuch <jpiecuch@google.com>, <stable@vger.kernel.org>
Cc: Tejun Heo <tj@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, <sched-ext@lists.linux.dev>, 
	<linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Do not apply this patch, Sashiko found a legitimate issue that
requires backporting two other prerequisite commits before this one:

https://lore.kernel.org/all/sashiko-outbox-243916@kernel.org/

Thanks,
Kuba
