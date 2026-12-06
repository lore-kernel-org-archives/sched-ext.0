Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796536670;
	b=DFDCXKKey4tQ80ZsnHn3/5QC3k1QqLKzqaCVR4zsmN5/hK1UcNk30w6XccQ1X2Fz2Q5g
	 5nVZhMVHuPOFq6AMKP+Eh6BljJCqvFOFcGNdmSpoLqlN4NXdNhW+LtWmSetxGf5e1b8fz
	 ufyv9n53EywQ6X37pbaFyDBZmOSpFiUEDM6keQ/mWYYGC7sGY/2RuXTj9K4fP+XtGtgwq
	 jL/hT4ZnuhNW8qq+tWaJyZHgEJEdybDnba2A6LoylKZ/ERw0EPIJKx6hWrjQG9naX4D2e
	 bRNgZkifT/4NV7+uEN5vaErUGlJfeuZai1MO7DfSfOmm80D2qOdUozZUPfn9W//JnKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sIvFBYcFGyLdMwkUelGujtWtOxzMYv+AWsC5T+NHGng=;
	b=0/hxixYtPv2bHVmPc4pe2HOXjh6eQxPbrDNZoURKHKIe0HPTcs6xHUWJcC88IG9MXMfw
	 +dUs/AuNHU4rn7KqWKrCscNT3ZzIZ9II48fx90+e3WXrmsgtrcR2VF/+SlqF4US0IFVXZ
	 6dLcxyso5CIfA/P0BGQ5zWz4dI/s1XGINnwGVHYjQy8r16nHrzkK9DlERnrrzt5s8z4xD
	 Y2At2QlNw+W6l6YvtsxbnU2hpVVowYsHMFn7d65kahlsXzQfIbrM/D04eKyAcLgBQt/Bo
	 eXCVM8CHv8Wnw76S80j11xvjb/OqiexvbbaIf5ajbmMbC56glsiL5EPhvk6yoW6EExw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q67/QvfW";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFFF606B3DB
	for <sched-ext@lists.linux.dev>; Sun,  6 Dec 2026 05:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABFFF606B3DB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q67/QvfW
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1443317a91.3
        for <sched-ext@lists.linux.dev>; Sat, 05 Dec 2026 21:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796536669; x=1797141469; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sIvFBYcFGyLdMwkUelGujtWtOxzMYv+AWsC5T+NHGng=;
        b=q67/QvfWyi5vRBd6qOr/nxK/ubWO2cS/6ZWbI+dMISjq2qDyJdpwZ9lKkWsVU4nPBV
         Zp6Aos0Jw1RcAOSNlfyF3wPplGMjScLPoZIwgZFQh3nUAI5E7ZktgFo8WqHhs5yUixjc
         BhdWcAo01C78LuGigYpdfPY6NCW1yqaCLOguxERRU/opYQ3hEc0Xqng1lj1Q8gc7dlqB
         8NZf/8ftl8MKsSenwZQea/SQzQp+6yXcX1hCH+qaIPeEoplzKGPfbCbrhkyTOauuOFwO
         /7+YqQGr4yo9ENcGDQOdyCMw2ROpf7Lj45LRUzHs+Nmy+np6D4doYbeebyRofYhk308c
         oaKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536669; x=1797141469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sIvFBYcFGyLdMwkUelGujtWtOxzMYv+AWsC5T+NHGng=;
        b=CKm9dgv4yH7yIqgzzraTrMXkbeYGpI01AOja6ciFxBoqZdrqRgUmgcHpN7rykutbkM
         NcmYurXd2apmBQ2UZvK7JsFc/3JtloHPSJyEP1FXBdmzyG9jqWBxC+Ygdli886LC4uCH
         ajz4qnvoSBXgpAIr+pYFJwo5i8ZgHAsoKeRFDtYvwihNnwNT4aTbl5iZTpQBXa27cRYE
         UXGsImnYaa1gpwEM1miOhDFkH4IogJRx1MbtI33qYnDVDWj2p/KCv4hJwOMT0XykMeaA
         QhDSYDWGDy//OoQPUyGOqZisMCwsJp9gfuYXGo4b9XDGYfe1sMGc0eEO/b+Ye5WRzuzg
         eMHQ==
X-Forwarded-Encrypted: i=1; AL+hErFcm2wkx9Iw337wc2Lu/ClGI6A/EpObMNNhU4K4Kpx/lyhFTk+cxL2P7DL36b+Si7q1FwPEiMCMsKc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGEK86kjT6Ghe2/6pyL28CXgIUiKLI1qtkm1c7IU99oM3duZ+sG
	g3LhNjQ9k/6a3OBuLBNHye8+gC3wLZxiNpAiN0kHTtnoCRrT2AYbbW7T
X-Gm-Gg: AZFdTZej50S+jsiTgbTsJGj/IhPgo9gMM2JidhA2t62og5QcroBUAsVIqfV/hh3o7Sq
	55sFQb8hj80Ku6PwHz4UwY+Iq8tWslp+K9rHQCQXaDwrtivRVdBobd0rieQgj00jMxWUz5ZK46B
	JwBJc6E7hoGLqYXdyHSzzGruM5LCFbFYbL6j4sq14keyvpbXQbQbEiThGJNLUhD2zpQ+1RG53ww
	GMFufCi9+eW9sttZU6jU9fR39pM0WbEh5JqOzCwPQJo8/j5YYeuXwAnNkcMM1ClzRdJcfNjsidq
	Uazk9+vlg5nmizo89UmKqzgpF+XT9HPivwm8IBrxSRhpjbbFpAQd65Uj1xolMx/zMRfWI5rKgg6
	8qwNVLg8yzSsYIf4tJS68wHv0JeBwefyvm8FE6fYK965lROIlKFxVTFXG+8TCoDbbqeFfL6rsgN
	hqJ/UdlIIV9u8NOI7c8v4SkKtx7fA3SK6w9p00iA9pxFzPBFnIFDU/EwopLilk+49CSbvpdMmoe
	D3mZCV7xIk/8dXHigKZvC+8P7s1q2hUpJx2mg1HR0GyfitbMPzyvaFPAI150FJN+8G/nLw3kJfx
	Yz1ez2YoIWzMImzN8z2drfMt+rv/hxmvgVu1xA==
X-Received: by 2002:a17:90b:1843:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b5e0553bf7mr6942700a91.9.1796536668985;
        Sat, 05 Dec 2026 21:57:48 -0800 (PST)
Received: from VM-0-14-ubuntu.. ([124.156.198.44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660944fsm3604115a91.1.2026.12.05.21.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:57:48 -0800 (PST)
From: quzicheng315@gmail.com
To: peterz@infradead.org
Cc: arighi@nvidia.com,
	brho@google.com,
	bsegall@google.com,
	changwoo@igalia.com,
	dietmar.eggemann@arm.com,
	haoluo@google.com,
	joshdon@google.com,
	juri.lelli@redhat.co,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	mgorman@suse.de,
	mingo@redhat.com,
	quzicheng315@gmail.com,
	quzicheng@huawei.com,
	rostedt@goodmis.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	sched-ext@lists.linux.dev,
	tanghui20@huawei.com,
	tj@kernel.org,
	vincent.guittot@linaro.org,
	void@manifault.com,
	vschneid@redhat.com,
	zhangqiao22@huawei.com
Subject: Re: [PATCH v4 2/2] sched/fair: Keep load_avg in sync after reweighting
Date: Sun,  6 Dec 2026 13:57:39 +0800
Message-ID: <20261206055739.472932-1-quzicheng315@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204165115.GV2668804@noisy.programming.kicks-ass.net>
References: <20261204165115.GV2668804@noisy.programming.kicks-ass.net>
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

> Does it make sense to do something like so?

Yes, the helper makes sense to me. One small fix, though: reweight_eevdf()
should keep update_load_set(&se->h_load, weight), since the new helper updates
se->load.
