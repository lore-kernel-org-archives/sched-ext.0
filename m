Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530623;
	b=iuEAlMsAxp35tVQ6tSFkMm8pp7NFlcdZU2CadPG1CUQBx/ZlutX/097YB5l7JbVbcLeU
	 l4YhyLPudkMEO0t2Kp7KCdKI0Af5FD4kaVF9XFYzv6qr/MvwD79yJVdufT+wj8YhbfmQM
	 pDzRh+bU0IqTEN6ScPfDLlFg9S5rt917LDwy9hsXCP3fhLUQIFNhtPu6C+sIaHx+iKVZh
	 NzJpLGC4CG5wCaJRToTy3e1QvM9pFBdrujNYAvvPBqnQhKLOQV6PN6sgfsNM0JSJXtgxp
	 3h21y5EF5g9yshxYOBja23S1xpuAM+UHh7FMFJMK34WUweCetsiCXHhMwFc82dPOc5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=crQOvBDihBTpZoJz86z7xEVDnEKKylJA0Z5Uq8WZ9mc=;
	b=bPfUfkXFyJZwQr2o+vJziX6vbDm4w8CLEhSPjeENfmyswXBiiJbl5uhC77KiwMyQZX6p
	 WgIa0QrxxnfWHKqQ0eckIG/NgDie4Y7XUh2n2UtygFbRPt38T6o+E2l1yiMJK/wwxAaWx
	 0pBk7f7GnsXRqQb+Jfx39uo8wel61+KJH+InZlUwdZul0lH/KPiwvW87opVaNspN4Y+tk
	 2nSy3TTyUi0SlTTnGHZwIZyhLQH7zkPNS/YH9Cq3RI3EhxXll4Kp1Va83sL8eqCplM5wB
	 6Tdk+5R95jxtJ5Bn75gHaIyft7/MFtR1ZxZTTdpRWUN0tlnPoirO8Nnky/oEUAYCLrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p1lrM9Lo;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54678606A6B0
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 18:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54678606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p1lrM9Lo
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-865e35ffa86so907183a34.1
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 10:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530622; x=1798135422; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=crQOvBDihBTpZoJz86z7xEVDnEKKylJA0Z5Uq8WZ9mc=;
        b=p1lrM9LoJIS7MBH31MK9BHzwvCHL0Z6llO+m3/1A+URl59HZnmPYTxDOfQOP/VLpFq
         cGRoZtE9VeLgyG46OPvSEnkp24SozuGznWhKcflt5tUfoZzeDNOHj+8haukEvuhyzy/v
         jv8iM0gUcZvr7wkDUhshE33sDdP5gCu7QHLDs6s134aILKsp3cuGARlebPaSfmxY17iP
         3RTOm50yrdCNAmRs03XcSYy7B1ZlYXadQA7f8cdPmNlAGEHnM4ukLEuVHoHpLN7yKqx3
         h0d7MDMcV1hyY/DL8P1BEPRJjHVy3n1XiYWHYT+ey2T13Y/BHcVONmNpItp9KJ694OFt
         vhaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530622; x=1798135422;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=crQOvBDihBTpZoJz86z7xEVDnEKKylJA0Z5Uq8WZ9mc=;
        b=McbvS9TTRAEozdnQTis28j2m36fXUCibCWuaHofuzZPz6CQcixG/4ETf9vJR71aUba
         y133S34JIQsV3EXQdN7RISfpmQyTeUXQrlyLwz2WwV6wjve1dIOZvzRbzjNM7uDjw85X
         hX9hOkw0JzVXAncmlzztV601LpxB1iCpX1y3R3YMj1wsPIv4SLxLhpWlMYikGvC6UFUG
         r2IGECgibotykFtWLvy1vbuiEbY4o906iXgNS2i7gRU/5QffrMj992+EMMWFrMoMNBaq
         pJkyOzMAZ+Erqz1njHBE2irUrPECEQbggxqW8bJXhO6GDGj1eGTzLDcKRnD4Z0pvfUVO
         XGMw==
X-Forwarded-Encrypted: i=1; AL+hErHT3vdOE6dxsWTcDs7WrwSYa/CDw83XNaZsHTa7Nkrok/JZKI/a5gizSbWZuVifEZ2Gh2gzALAlenk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFqg7E61G4NwL604KEhpVVZbitXKArDMpnr3wos+sF5QCkKmY0x
	5RN9wMRC2v/DhEXDt6N1otptwLxUQrVvy8hq0UJewPOvKMflDXs8tJDQoN1KZMd+IrXngXyn79J
	YzwadlU/MzgKE7GrXiw==
X-Received: from oackd11.prod.google.com ([2002:a05:6871:bb0b:b0:4a7:25a5:4c2e])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1526:b0:71a:e1a9:4b6d with SMTP id 006d021491bc7-725d9183c3cmr1813971eaf.54.1797530621954;
 Thu, 17 Dec 2026 10:03:41 -0800 (PST)
Date: Thu, 17 Dec 2026 10:03:41 -0800
In-Reply-To: <20261217174341.3069717-1-penghuang@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <cover.1797477291.git.penghuang@google.com> <ayOTyR-jZ0G1RyCP@gpd4>
 <20261217174341.3069717-1-penghuang@google.com>
Message-ID: <20261217180341.3106026-1-penghuang@google.com>
Subject: Re: [PATCH v2 0/3] sched_ext: Fix proxy donor blocking on class switches
From: Peng Huang <penghuang@google.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Tejun Heo <tj@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, sched-ext@lists.linux.dev, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Tao Cui <cui.tao@linux.dev>, linux-kernel@vger.kernel.org, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Andrea,

Turns out this is already fixed in tip/sched/core by commit
9e86bd0f478d ("sched/core: Refuse SCHED_FLAG_KEEP_PARAMS that would
change the policy or the class"), so no separate patch is needed.

Thanks,
Peng
