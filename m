Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524232;
	b=NNtiXbSeKfVxcZ9Zk+Qk5T8PDc6Em/+vVem/LIEtlsWKLKTqSH5AAjzqGSVv1qLHIDng
	 Obai6cxHZrIcFZduf6QNr05QhdTqUomEJsFCKvA+fpRdEoePDwDRq2yYh6ksB1AiviP9H
	 MP35/BB+tLi83nnxrhCANeXo/sWuawnxrlyLFvmxrj4GIYIURFqs+C7OPtN1KUJetTemO
	 ZQs9WdOjughQYmFWaC5tkM72fqPv4G7kTCYSr0MFRR36raq31N9V649OK5sYounnnPIhT
	 OoU7ruDmUvMJIHYeLymqxESTj/8Y2rwT0b7IPUyskpZ6cGZ/K8l78b1S8+jRSyuY5Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YNmpEJEVufOJGQhbTwIOKCPS6UPL0y8OWd4Yfua9E48=;
	b=pXFEZGvpLfBTRpnxLo0oYwSZAHjFsVyQyij4h4eNGc9yQB7civSKTt/j3uD2HdqZymEr
	 Z0c/CLkAxB6SQD9iqyjPp89d+O+QtmH2Hla+wFm5WtNsSWRq04fnI3E8Vci6w2smpLVhm
	 5KhjExkX4ctTwd9/bJgAWaSCNOpi+JW5u0Re39WlVsni79HRzY4eeLKmc7zfmDGbEUZn8
	 kpkpfo+3zQtMS42lF1TDrn2Hx62r1lFnLUkVRK3zvNi/p38RZmESQ2QfM0IbC7Dx9tOL5
	 G6Y0oID9ci4HPf4XrX6GkXUaPDKFmMUyPyOwD9iVtLi/Iz3ysqKVoz4cLpAthv5g6dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LkesXhY8;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E35606A333
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 16:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E35606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LkesXhY8
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so8159355e9.2
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 08:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797524230; x=1798129030; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YNmpEJEVufOJGQhbTwIOKCPS6UPL0y8OWd4Yfua9E48=;
        b=LkesXhY83cNR23KPY8PsUcjvjalJuVRVfxWOhsACGJeDWq74d/Rt2JO0GmZ7OsWUD3
         fPIYgpC3uPzjhAOLt/Vpn+oGtZ4VvnLukGrYzGGG/KPwQDS5dk44X2xKAIzfviNeQ0mj
         AuI5JN54p/b5PglP4JWATzGHUOSGiCIA4LlMt5pcW0oAz1l6AhSFNjseP4zSVXFAdNaN
         IoDjMww3ZYl7kCgaNz9AuUagTL6QB261NdaZ3Lska7jEu+jr7Cxbxv2VciqU/PSEHxSe
         iqIg/814JG3SHiN3FxfSpTEhsFmtxownnCzCgTvaYyOvyQ8mvHYeHFKG5AWOBcxAjoWY
         XwtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524230; x=1798129030;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNmpEJEVufOJGQhbTwIOKCPS6UPL0y8OWd4Yfua9E48=;
        b=fqyqVAvEM1pXdbelFWxpDltFngT5LfKHX92PEvweGJMeDP37x1+/eJ71fJCwI9h/Od
         94SMBg7MkCj7pizMr7Om1CSAeVZF0f6bWm2gvh8xOtcb5jlxLRdExU+LEWYRdlFLSaBM
         IVnzGGSdtD5Rv/9gKJPIfP51z9r7WnMa7IAiIk/qofx6R0jQ7gT2mbkQNgnisRT5nRre
         l5CKgua9X4s30kaZP+YxXAZ1G3wZUmh279gZLhbXCajnJDzDoGK2gtfNwHmP1kc+hR5R
         RgOFZWT04sHRvLLBedhPTk/sxdhut+AWGeGwjv1eAgDFrtkYrTJzw3TzahTSToN0Uh6e
         MiPg==
X-Forwarded-Encrypted: i=1; AL+hErEcUpHKrRM52Vg7VjhzI8Ed3ojE5kginp3vFXTW9DK0ddEeClACITrd3botHUC6hMjVGu2gFGOAa4s=@lists.linux.dev
X-Gm-Message-State: AB4q+uH8nq6JW1zmRtdq4/X/OI+dOBFSxYa+sMb9DvKXBpW/RD6ycvCn
	RiSpIJhXLvAU5uSrYjWnSfSqqZUZjtGezHdiiGEyuaImDTojTFD3zsYeTVIw+0nPUBh6jNaB19p
	ujkMWkzad2BHJwA==
X-Received: from wmbh11.prod.google.com ([2002:a05:600c:a10b:b0:4a1:70b0:32e3])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:314a:b0:4bc:8888:bef8 with SMTP id 5b1f17b1804b1-4bd9e0eef8dmr44483145e9.35.1797524230273;
 Thu, 17 Dec 2026 08:17:10 -0800 (PST)
Date: Thu, 17 Dec 2026 16:17:09 +0000
In-Reply-To: <20261217144841.GK2160990@noisy.programming.kicks-ass.net>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130130447.2225810-1-jpiecuch@google.com> <20261130130447.2225810-2-jpiecuch@google.com>
 <20261216090127.GG2160990@noisy.programming.kicks-ass.net>
 <20261217143400.1425832-1-jpiecuch@google.com> <20261217144841.GK2160990@noisy.programming.kicks-ass.net>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217161652.452133-1-jpiecuch@google.com>
Subject: Re: [PATCH v3 1/2] sched/core: Preserve WF_RQ_SELECTED across queued wakeups
From: Kuba Piecuch <jpiecuch@google.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 14:48, Peter Zijlstra wrote:
> I'm thinking the FIELD_*() stuff might be overkill, also the code
> doesn't really look nice when using that. GCC will just have to get
> smarter ;-)
>
> But yeah, please send a follow up patch that renumbers the flags.

Sounds good, I'll send a follow-up patch targeting sched_ext/for-7.5.

Thanks,
Kuba
