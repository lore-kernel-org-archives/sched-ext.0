Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044131;
	b=xmeP5coC46kSPygDNjrJM8qRkL/Flopb2fhia0oRcS4yK52CdlGXoGr7Bt72Ph8f9XJC
	 MVtZD3k89UNZN6iIPmpRhb7mjcbqz+lsZsU5iVgqOJeLmNmcy7EhffCauVsa55mfxnu9b
	 ix4z6eDkEezNZQDiqvA8EXysD7iL3nqsyaLclUPSvEIUiKtsTm90frSUQjfgFZKFX557J
	 5bZvHArFygfrXT3Xc1us5kF04PaK+UVurJTqjX6B7pclVfgYCWzN8DfHJeuamCWUlxwOk
	 xpAl9UoW9RRbND4/23aTODXBts5MxyH4MEXEBK5XIEY05gowD3QEyt6Wyxi5Je8Oqsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GTTrYi9DRdnmti4KI6xO9x96+iszz06bQ8oB1DNdlmM=;
	b=KQ3GLII4ec05gbd0OaJmfPhVRAktWaPOupFTBQ3UCV3arTL8SlemtqEm3WCiRTAf3x04
	 CiQWpNqMHPMFK3Lin6ouUcaPQgd3NxHTlmjI2BxCoWDRPmRzNgN7c8RE0IiLd39I9/f78
	 RREPbdG5KUtXeGO9szQa8WwHDxD8TFdeAPZbREeTVNlTKhNKjvysABx8nnvz6RTZC5/WI
	 jw++adB5PK606RqwJOh6XzIhhEU7AjzAIldxaH9cXykfPViqhgIwpnOKmGutqq42O4lcq
	 vhAeb3PbvVpS4of7heIGoCN4z9LMRVewU1JPqOQSxdwxjwoyfCLp+HMGMKs+3AePiLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Dan/OulQ";
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A58606A338
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 13:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A58606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dan/OulQ
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb68d624baso68560915e9.2
        for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 05:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796044129; x=1796648929; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GTTrYi9DRdnmti4KI6xO9x96+iszz06bQ8oB1DNdlmM=;
        b=Dan/OulQWi61+TV40fVa5ZmC5yZTfIFbj7Dqu4S9meFomNQ2rSgf4+N3xJOILikSRB
         YkKRTqIGjk+M+RHCW4SRDDa3llZ+fTa/wxHqnEjooHD5nq+4dTnsMpkVbOOx7hYNARBD
         iKR/2iU3ne068xDdAFrCxyN/V9xWSI4hQJh7691m4tPaNm7yD0W1cm7xaxB//WqkpbB2
         seLw1yva2wG7lCepN+V56D+2fAnWxB0yJEiN0PZ4GKrM5BsP8m1r7RDBwXx5AR8PPMYA
         jXSE5LZ1fMNGb4V0K8B0ZMCE48hi9AT3tmAzSXRziOhDrZr+/A9D8URUbQj6CZWRHFcF
         uu7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044129; x=1796648929;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GTTrYi9DRdnmti4KI6xO9x96+iszz06bQ8oB1DNdlmM=;
        b=pPlzAL3+BCm37t6kcAv0FwDSx84qqJlHJxw6krIaizSDxOIWXRJKRdqjphWfLw97EP
         VtTAhfpOdHRoVgiFzwuamCiu/sqAgB0JSJaVekjUD5vHedP2L96XYt8wNaadoEkMSNYF
         syzB+fBs2NM+cOc1nneICHqN0mQ8Io0D/SWe5cF1C80yE3K3dmLdm7GR3EqklSSTgNGN
         YcT8fUe5P/c4gKZEpBwmO2YCgCkzGB5ABRx1KiORVgGny1o44hx8CY5mj0jIwm5gd+zE
         NmeHVi+MTWK7LnCYO2uGzNuCvV4iM5RxVXuktbamvsOFzfVSBHJa8GMCcFa+yY04KS3x
         4BOA==
X-Forwarded-Encrypted: i=1; AL+hErGJDleBKC6KWcQSCIPIwCvvZG/SeU2K6EwT9kRZgjJg1iR6vL5XEuiFSA3+/ohmWwn+AHCpGhuuhIc=@lists.linux.dev
X-Gm-Message-State: APuU4Z+/U7hVS1uGZBP4pcitAvY/t/oWHl1aTeNYOgLwkb+PzU2icHsi
	1jhAdcQEMaviUhx8rSK++GDCVqxbG7zkftzETHYtOB65t6EEMhBtuO6brxzVTf032h2rd6jCAWf
	xL0HsVUMnP6Dqgw==
X-Received: from wrup12.prod.google.com ([2002:a5d:638c:0:b0:4b8:ac9c:7ce7])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3113:b0:4bb:5f45:c97f with SMTP id 5b1f17b1804b1-4bb88816b2bmr717419845e9.27.1796044129027;
 Mon, 30 Nov 2026 05:08:49 -0800 (PST)
Date: Mon, 30 Nov 2026 13:08:48 +0000
In-Reply-To: <63a74522c0ac114cc14846a3880424e3@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261123171637.3859594-1-jpiecuch@google.com> <20261123171637.3859594-2-jpiecuch@google.com>
 <63a74522c0ac114cc14846a3880424e3@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130130832.3442351-1-jpiecuch@google.com>
Subject: Re: [PATCH RESEND v2 1/2] sched/core: Preserve WF_RQ_SELECTED across
 queued wakeups
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 24 Nov 2026 14:46, Tejun Heo wrote:
> Hello, Peter.
>
> On Mon, Nov 23, 2026 at 05:18:01PM +0000, Kuba Piecuch wrote:
> ...
>> Fix case 2 by preserving WF_RQ_SELECTED across the wakelist in the same
>> way WF_MIGRATED is, so that ttwu_do_activate() passes
>> ENQUEUE_RQ_SELECTED to activate_task(). Case 1 is unaffected.
>
> Like Tao's ENQUEUE_RQ_SELECTED patch, this one only affects sched_ext. Can
> I take it through sched_ext too?
>
> Thanks.

Sent v3 which addresses Sashiko's findings on the selftest and is based
on sched_ext/for-7.4-fixes, let's continue the discussion there:
https://lore.kernel.org/all/20261130130447.2225810-1-jpiecuch@google.com/

Thanks,
Kuba
