Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043210;
	b=zWqb6GbNTVaRmFRcSjVbyDJBWqArMyccXChuNbt9C0aOYNXOYdIfe1eRrtl/hENjKnXL
	 NgzjrF+mxiOu6JW9CRqo66Tcv5YEoZKa/A1gh7NWjVDxM4obKypjRqyifDKI1VgXJry11
	 i6L1Hhig1QukR692dR41faf0y4aHeBJJdtTy6aNv9NOvz8kYD1EoS1qMeCBGvj80NQS46
	 DQJlAAxypluJ086+2MpG3TwtR88QhUYGd7aCtaoRhqrxPKqSqfvp4Dlez3Rse5CkPzYMu
	 of5YeFtYqKLS7l5s3b1Dkuv9voYHmP/N5ldchqvawaoa9ouLufackCb6BSZIaVWeHjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RVfaxphyrGW8yfayOuQuDVe8ZjKYFsfZGMt9fv2Ov8U=;
	b=SNeW6FkyRaKaMerQFVij4FU3Jl7g3vRJRHaWxIX/kAyF2j54CYZbBFPOB7L5LCTIx5np
	 v/JOYSAOVM7s16rxMwd9WBR8TxumkE6R8aFgjTWfM65q3H36hEvcGOd+026nxDDuixHf9
	 srow2slVT4diCx8SHHDnFKlurM5M9GsPi2ZxOjMZCOFjgx1lKEai2tH3/mQu11uX+/jAi
	 RIF10weCIjpc3TRgzw+FyFsvtkAwXo1Buj/bBdzc3ZkJ8DXWqg4W8f0ZRTy1hwt/S8Mrp
	 +j6TWsaQHr3BT3s80/m0A3JiQs6LlrdvmRtgkWxAVgRkh2rDJegJoH50IinG6pgAqZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a3gC4IPM;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E834606A31C
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 12:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E834606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a3gC4IPM
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so6657255f8f.3
        for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 04:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796043208; x=1796648008; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVfaxphyrGW8yfayOuQuDVe8ZjKYFsfZGMt9fv2Ov8U=;
        b=a3gC4IPMBo0h6L/YctrsVPo9lxDeI1DYSc/ioYw9+CNGxT86GWh1c0B7vquVGrN1q6
         M7pqJUUvV4sSdysnbebbR+MYyfclJYnuKBYwaji0uME+dhOIFfeKUkbZ1HQi2NplQyML
         zJkCaSsrT18g7555fVpbEQMzEmyj1IRL3vbAZzqC9/BT91mM6FGYvSeENHW2bkczkiV3
         T26HMUok6ttclaYrDQnsrpev5R8Ui7aP1HwJNELRoVN31qty4ywJzka0LLbjWeip+2WD
         5de3iwzqsb/eek1Q/+79kguUPGWNGOAm4SkWAtPLZXlU8F7yXnJbJDfKOXprjvSO2m4m
         6+hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043208; x=1796648008;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RVfaxphyrGW8yfayOuQuDVe8ZjKYFsfZGMt9fv2Ov8U=;
        b=Ke5wpBeTZp/Tcv78EQ84SNllnlt85qCgPfv4cdGUyMvUfli1VU0JkP6EeirCIUyJvy
         hRMewYg34blpRgTu0LWsN9BUTr3lOGFjX2f9/cm+g/LbbDoFQ3nCuxcTjVrRTcg8i0Jw
         4qSRgZmGriIqYMgCymlbDtZMIlDTPSAwbEqaGMBkfKdknbNjhp79zVVqcjydRfftSNHm
         L1guvm75VpZj6wJy+wjIIUTSTsOov6Rj3DCcpsYRTCTjErh5XQHdS+NDtliUlkld4XP/
         xp4MFS8YgoDygQwCmLMzvKrC9ftz52wFC39d2FynM3psl+tu6oF1vG/J0fVXkpdxEuBx
         1I9Q==
X-Forwarded-Encrypted: i=1; AL+hErGvZdlQ+E1niU+vs/+wwV7hdw0vTEVympH+DS/hSU8gfm4fkd2EKrQbSziaCrN8FSmUKyQfUOAtNqs=@lists.linux.dev
X-Gm-Message-State: APuU4Z+oDtehB6hnfkzXzrlNYJxtHp6hLg0ra90XFavkuKe3ukMBd+wE
	xcGnkd/azNhM7yLcvXTbRTqW7kiJqeXfCGOWNRpJxawCYvjYzaTitddNE50r8RNd9M07lEF/4oU
	JKB1MpUu4V5fLmg==
X-Received: from wrvd9.prod.google.com ([2002:a5d:5389:0:b0:4a7:85c3:7bf9])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2f84:b0:4a6:4f35:31fa with SMTP id ffacd0b85a97d-4abad5ac888mr68882681f8f.3.1796043207519;
 Mon, 30 Nov 2026 04:53:27 -0800 (PST)
Date: Mon, 30 Nov 2026 12:53:26 +0000
In-Reply-To: <8e4043f995e96c0d4642287bc5009000@kernel.org>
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
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130125254.1864040-1-jpiecuch@google.com>
Subject: Re: [RFC PATCHSET sched_ext/for-7.4-fixes] sched_ext: sub: Don't run
 ops.sub_caps_updated() in an SCX op context
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tejun,

On Fri, 27 Nov 2026 15:43, Tejun Heo wrote:
> The synchronous delivery is intentional. Once it's deferred, it becomes
> unclear what happens when there are competing updates.
>
> ops.sub_caps_updated() is there only so that a sub-sched can propagate
> grants and revokes to its own children. It isn't the place for any other
> operation. ops.sub_ecaps_updated() is the one that reports a change once
> it's in effect on the cpu and it runs with the rq locked, so anything
> that acts on the caps, e.g. setting cpuperf, belongs there.
>
> All the listed failure modes are self-inflicted, e.g. a sub-sched calling
> scx_bpf_cidperf_set() from ops.sub_caps_updated() or a parent granting
> from ops.dump*(), and none of them is critical. Isn't this more of a
> documentation problem than anything else?

That makes sense, thanks for clarifying the intent.

The doc comment on @sub_caps_updated in kernel/sched/ext/internal.h
currently says "Delivered asynchronously after the change is recorded",
which is easy to read as running in a separate unlocked context, and
doesn't mention that it may run synchronously in the parent's
grant/revoke context (inheriting whatever lock the parent holds) in
addition to running unlocked.

I'll drop this RFC and send a doc patch clarifying @sub_caps_updated
(may run synchronously in the caller's locking context as well as
unlocked, intended only for tracking caps and propagating
grants/revokes, with cap-acting operations like scx_bpf_cidperf_set()
belonging in ops.sub_ecaps_updated()). Let me know if you'd also want
scx_kfunc_context_filter() to reject rq-lock-sensitive kfuncs from
ops.sub_caps_updated() at load time, or if updating the doc comment is
enough.

Thanks,
Kuba
