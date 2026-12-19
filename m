Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797643477;
	b=tYT6igEhaYXbf1q8XuTRtG5XVpS08IM50xrh/qzh1FHo52tHyEEOcXWxmPVab2z/9y3z
	 xHXgFiVjbe2INc0w6eMN6TqYts2Sjr4sOkLr1vcnfvlwDzPC0exG6gNBAoZNshJzBWXXK
	 TKwZ5gzRo0po/dGP4jtk3CfXCT0ECZ7rkEzsrofbHxjgUZJiYftkR4OL1thM6gKtA5PI9
	 w3+I768nzOa8hE88xEWYZ+VMI4CGyNCmYixEEfK3LyhNatkdoviTortmx0m+/WCmIun04
	 SHeDYdalaFK21tv+L4UyaxfUBxsbIBaAa0YeBU61Q1SJpvez16QFQzpndPKiPJJhYHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=n865b+71YVVT1YTqVzCohCjvWMu2uhM0O9yEJwdzfPI=;
	b=VVSsos8thyIi/aqP03mUzGLAYoufCsp03i+41lF3Jby4+Lo3tz2GVOuxsugU3i5z5Fq/
	 cSEFVLG9xnK7K1R6heXjGbXDk0VqlMpYNKO1MyinMnBpffAqcaHe8F5USPNcHHFgh2TSR
	 Ah+tXQndKAQUUMiApLrZuGVW+Kh8P/xCJcS1cIVDV18JFtLPWmLE88TioOev5KIt3kehI
	 Qu0NENwEJ22rWOahcMnhwZjIACWBuf4lB+PElcoQpc01aiZgEbZdUvJureWYgVFUuuxGI
	 mSvwznd7JsV/8TDmsKzWujtfoR5zqsxgZ5DM63m1mQIPxqwOeElfKXm/C4Sj6PY+l3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdcHZ5t2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F14606A32D
	for <sched-ext@lists.linux.dev>; Sat, 19 Dec 2026 01:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F14606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdcHZ5t2
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f55eda5cfbso8774305ad.3
        for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 17:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797643476; cv=none;
        d=google.com; s=arc-20260327;
        b=rlpxexdY4dx6iQ8UDcMPEq4C0LWsTcFeyWmPlfE13+NQmfoygq+txYcMotSjF9jTFA
         j7FuGyAJnAZeODF0wqQH8RAWfe/vOOy/ZG9fXb3RoJzN7J5Q2ephxV0LQzfJ6p9JRaEu
         z2zAyx2ZHCGHtBonamT+mNiYkaAFMbNVrC5/BMRXeRQNU3c6ruIz0/jEzHvToUZnqxTs
         8ephQuIg3jA9kffGtWi0T6p9R0FWf8g3VkPlx9FGz5qZRCXodF0oAYFUXa+ItRMdqq6u
         GDh74iF8yqm2BxmB6ASMBzEL3Z7sOqut6T23v00vGVDJbX3+yRfW2vnALd76cXTH55qU
         ZSlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=n865b+71YVVT1YTqVzCohCjvWMu2uhM0O9yEJwdzfPI=;
        fh=2E0G4EWWXxxfhAD32PhL4SHbb4krq/JDDiX3aJdOALk=;
        b=ZuupQjYttDj3rQ5WiEOJezmgKwJO5jGqHu8JE4yObqftW3lcFZtJww0YZuCaTUPZVX
         xTKQbhpmPqxu5ZBjS1C2EYNkpcPhI7ENEFLzN1TrZSxf+4F5sUUHHQKj7aYkgn3Rm0Gc
         YERVJoBd1qX2gruEdCv3XBKrS2eRFc6hmQfHVga91NeSHHQLQE8YQkMimWGUVM3PG5CR
         3+ih81I4iEkNWSiUCl83eZxTm0y93O2C+jXPY9A3sgFtGcPuSwtc0eixDVmh2UZxg0Ee
         LhHm7ioo03RouCz5Rlx67DzWEIAdjOfzsuk+nMwBynAeG3vIY/obuMC0Cy79LqShFj1O
         JVfg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797643476; x=1798248276; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n865b+71YVVT1YTqVzCohCjvWMu2uhM0O9yEJwdzfPI=;
        b=vdcHZ5t2s9YWR83/2GqANxQb7F4NxntK2n3O9+AvCopNwQHGUzbiL0ctxGtI2KfoO2
         g++Qck7JteBa7wzou+LsprxcHJdHdDTjUwJN071e3Hkk3aZDETZdbcy+lo8GEDSuHlSE
         AL7fpGLAwVePwex+sgJzCCRP33zwWwgaZ1hfl6jIRHvWsVf5yWC0870BK++lM7X3a/6s
         F6699IV9nQqrYOc3OpsBETLmzrKp+fYaXjkruVV3p4+CDNDGZeFJ0+rCjUQOSNGUYj59
         D3uj+75wwEjIk17fJIqTBKVy8FtiX/tT7q498hhiiVXxRoyIwrYTs1PfLn2UT2BFpK5g
         lXRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797643476; x=1798248276;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n865b+71YVVT1YTqVzCohCjvWMu2uhM0O9yEJwdzfPI=;
        b=rxCRNNPGmPsJYvXsqncqKsvM3aRJN2YVzN61AttTk7UGu+vmoaNOlrI8kV8COQaSky
         gNN+oEuPbZyMGvZAA6DM0FxS4je8yW+4bGX4s1Pi0VPFPcC+LEN2vIdXqHiMtXMc+eO1
         VkJghj/30/LMaZqQ77whDqZDwdCOPiUeqiJZ243G+b4nOl7a+8LcC+xCQ4GxuBeaiXHZ
         I41FCo30iLEMIkBXrtHLj3kLDdftCFygFBWwHo4smNRp6zPhwNd5fF/+UvYX6ZGO8gvR
         yo/6EuTFjtDkf42D+q5VJeJR5U17BY8WokTaNU6p9c7Ql4MfkF5Yp1rDFcYvg8z/OyjS
         CayQ==
X-Forwarded-Encrypted: i=1; AL+hErEGhMc0ryX0KLA4l4jcLeuMBHBi33fYmz1r0X37EcxuajJY9Ug6YAt7VCHPNvgn+YdoKGd4JEgajuw=@lists.linux.dev
X-Gm-Message-State: AB4q+uFOBZYIA895XcGZa09YGp7368R7Ro3R9xjHxFkxue/Ky5g2iie0
	8kxepe8WBEWFlJ5KqWVkvMnaGXPeBBeevyot1FHJSG3RW3OPuPly+1hbR/aGRygc0L3nKnITlP9
	CL2HEoM9ckwbec4FskeTiTKPQlr/QzPg=
X-Gm-Gg: AZFdTZdNd+FE3rDwJknkWWg/IV4atqDUWR3rKSMwkpNUiku7fvLpmEa472rVn1m/a83
	jI92XaItuMPxMXpdZtGeigPEXgMLb/TpnxmYfeOKAHECk9vlpew/JhPZEDvrJ8t59ou1rWxV/KR
	Doo6H8ZjqwzvXqHGjkPhJtpGlEWbbAtKqrq+vhFYmoXdCXw4aLfpPEw1Dh5khqURg+ECnc0gqN0
	J7UmDXaDFVBgjjB6fEsEuw0Hv/OxDcu5Y4IsUzUNi6kHqbQG6PAuzjkaZwN6gs/A6jJ0VQhP4Hl
	o9uXzDiLfeT7KJM2NLx//jzarQhYPgpDfa2QsxYu7+1xYVW0wobIlOaRJ68Nckpx4j1TUlcRaCH
	wpjEXpVo2FiRzAJ8u3sHXjLFCxXGV4R2dT5er0Bt484ZM9Os4XuhhHIf72ico3omcolt9e5zWHU
	TAJ4uAScOZeyLZlA==
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id
 d9443c01a7336-2f58cfeca5emr1624625ad.73.1797643476366; Fri, 18 Dec 2026
 17:24:36 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216200009.99151-1-alizademhdi@gmail.com> <623c31de3a0cb08bbb168a2a44009b9a@kernel.org>
In-Reply-To: <623c31de3a0cb08bbb168a2a44009b9a@kernel.org>
From: Mahdi Alizadeh <alizademhdi@gmail.com>
Date: Fri, 18 Dec 2026 17:24:00 -0800
X-Gm-Features: Aa3M54pay6-47-EghxIzxOZy-VQ-qchV9DY12yB11ffLC88MNC2Wa8ne30mMzxs
Message-ID: <CANes_h+7enq2AeyrXCcs8+LkgABwS8dE85csvBKHJntTDR-9SQ@mail.gmail.com>
Subject: Re: [PATCH] tools/sched_ext: scx_simple, scx_sdt: Clear SCX_WAKE_SYNC
 in select_cpu
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Josh Don <joshdon@google.com>, Barret Rhoden <brho@google.com>, Hao Luo <haoluo@google.com>, 
	sched-ext@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tejun,

> Wouldn't adding a comment be enough here? These are example schedulers and
> don't have to be fully correct, and it's more useful for them to
> demonstrate sync wakeups. A real scheduler that does sync wakeups would
> need to keep track of the tasks that can only run on that CPU but aren't on
> its local DSQ.

That makes sense. The pinned pipe numbers in v1 point the same way:
both samples did more round trips with the sync pick than without it.
I'll send a v2 that keeps SCX_WAKE_SYNC and adds a comment at the
scx_bpf_select_cpu_dfl() call instead. I'll do the same for patch 1 of
the flatcg series.

Thanks,
Mahdi
