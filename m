Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054083;
	b=DII0V4khEXjptJN0YjYI5CNdhIfL6ZiFMFyIe159M7iTw+YYVYwlQeDCvJmAOLw5QFGc
	 Eiy/Y1pjVIzdVa6EEeIACtdA1s3d8+fpfRFlsQGI+sYF8rpcN2a9tCWX4JHr6T1DbR9It
	 GB2geCZEjwJkmhHmKF6DTNlgauyuAqfqHvyb+nPaOm5TqqYvgRKuz8HE1bAbYxTFPxsKD
	 +IU6OQ1KPi/cDAtGE/81mkY7bFxDM/jPuYT/9asqyLa4hyK3ce1907nJpjfA3EjbhHVVg
	 1C1t29QNjeUq9mlc+t3wz+4exwToPQB97sGJ1WFie3ulnZZL20ZV2gMy84Zd+VoZXJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UW0KDBAba7N/MChgbk/89j8wYxfOlS58gz82yYm6ZEw=;
	b=A3VxLkrK+Y0bXtm3d2Y6E7/buk73bQbfyME0E7gG6F5QIKZd7KX+jPv82mdko+FqvDH/
	 6H/wYdwPXFlqVE1dbe67z8t2SOcl/8bbU+LqfZX322P8LKr8pn6Qo3hxefUp5LbdXNcrc
	 hRqRnBtL7dMFHT56djJgc3reOF2SzR5d96dE5HWqg/di+Fi/Oiss8KCV2/PfJ/+AG7zrK
	 yD3qQuqALiVyAWcjLQcso4MSEWCw6F0hFXy2IQtbTzPTAwXEyN5Ggeg6U68y6zKQyiYoK
	 Hut7lZQDYeMFRf17TX99VEfGeYxI4BjQDXI7VEX1BowSmvLlydlIA2QXCDh36aNg2cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7gj2EvR;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D800B606A31C
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 15:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D800B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7gj2EvR
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a35e1d2dddso86349285e9.0
        for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 07:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054081; x=1796658881; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UW0KDBAba7N/MChgbk/89j8wYxfOlS58gz82yYm6ZEw=;
        b=g7gj2EvR/QAhKv+uBkBom6RWmpazYzzmo2X348hZ0KZviG8si644hgvjzvyyYpFfcc
         ZgE9O9wKXuD5gMalbCRmwxIky0+sCbKAeXoWp1gbW0JA2d2prurwaGwH7E2J0PmGo+w+
         9k6Q8JRvYlDrNHikLW4SLuol21ue/DNzTIP/R1Dnb8ppZxCkik2HgXvKigqc2cmo0sMx
         Z7qP4IF6n1vsc8G22M54mACuREV9T40LAp/Pk+r8sKMFfVJrLurjnZ0hDbDBA80F8wTQ
         V9feGwQeHhSImTRdJIKWhTyoqkU7Xvmju+4WvuWkYLrDVYd1sTyyOinS7xflHPGfiVMk
         5rVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054081; x=1796658881;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UW0KDBAba7N/MChgbk/89j8wYxfOlS58gz82yYm6ZEw=;
        b=s1ZDzcoJ/IlvCx87wWYregCGcvPrS4EzvqDZcKGoXhHfAHkj419uJb9zIcPG9sACQ9
         fekmgJ7atrpyDYZrRWCthUN8m9iO/YW5i9FQsaWzgh85huFykI0//oxFMFPmPH8HEjX2
         XbzdRbsW/Qufh+kZGMZCgmbTbTOFIFg+eMEDOvuxFVJ5Gg1jh7JTE9aiHmnGftPPymua
         A5TpZvW9JhCoVIaANFHdT0sn3xsODG+7FgbV7NjURP9m57pO1BHeRT8Js/Nbr+hjLKIY
         jPCcbHTpZFBK3MzF8EsR39blVFHqEY6iYMeLdjFtCTKHzY6LHJosgyhU4dazb4r8z9gu
         IERA==
X-Forwarded-Encrypted: i=1; AL+hErGpSJXSlNaiRkqfQSpuUcfMZ0wB+YPcCDE4FzK15puQmZqplSCzk3afzNKTEW2uFO7XKLYkU9PoADg=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Jj+wo1nDfGSPTI+NloxQsf3UGeo899i7lmFoPjPXFhZdfsb5Z
	V3hLNd24k79XEALe4d64cVTCXsZhvmhSrCd//Rsgvj6caA6iXd26vDxpyeLJjRzaKPVaJVRhMal
	c3dUAT6ulBp9yyw==
X-Received: from wmg12.prod.google.com ([2002:a05:600c:22cc:b0:4a1:8e4a:36d3])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b1a:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bb88820bfamr737285315e9.30.1796054080755;
 Mon, 30 Nov 2026 07:54:40 -0800 (PST)
Date: Mon, 30 Nov 2026 15:54:40 +0000
In-Reply-To: <aw2KiAUML23tN-L3@slm.duckdns.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261125153353.1364467-1-jpiecuch@google.com> <8e4043f995e96c0d4642287bc5009000@kernel.org>
 <20261130125254.1864040-1-jpiecuch@google.com> <aw2KiAUML23tN-L3@slm.duckdns.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155432.3270436-1-jpiecuch@google.com>
Subject: Re: [RFC PATCHSET sched_ext/for-7.4-fixes] sched_ext: sub: Don't run
 ops.sub_caps_updated() in an SCX op context
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 14:39, Tejun Heo wrote:
> Oh yeah, if we can reject them, that'd be better.

Patches out for review:
https://lore.kernel.org/all/20261130155148.2948874-1-jpiecuch@google.com/

Thanks,
Kuba
