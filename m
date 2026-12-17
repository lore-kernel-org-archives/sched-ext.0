Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518387;
	b=pxVvfCbMG8uXRtIf0im3EGINiO4fpyGti3jCOuZMf2mOJCXi6X0lN9M2vXLdCmgRzrt2
	 YX48fNH+9RuMq5wdmVraIHdpAYopTDUT5FEiKuC9+8s5EMviPDmHw5aEsVfX5eN6cs89D
	 y9RN6ho7zYDZ2qbUPdBzLwU95Te4WG5d05qD/+HHjS08dE2uVdPiaa5sIQoKYsuMjaE6/
	 t0KrTf7y927PzOa1ywqnppPLGvSLUgrwAmyq/bPnx8poyUp+kD36MxTb0NBhcTux3MuGK
	 t33hD8LTaYJphfpCDkanHhlaNFWAViKjyD6pzYD5680MwoKdaEHs+QalI9GWMBuM9BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NyMuX/RC9jkVbnE5pNQAcG1oTwBcrBgjybUI1F8Z24U=;
	b=e0ra2+B8fdHC8j9gYZ+S2EyqaJT6nWPOdQbJxjueYW70ai2T9ghUUSuGY5jnmqP8Qjug
	 tDUHLPU8ZAHvIPfCnqvmeRp3cdoQQDk2gIPKKomtOAOifWF/EEU7fp0Iswo2miYAXwzz5
	 nvU6CAwLhvmOmKARJXEvTlsGn6FJ8oAA5hHpjh8jdi3trsyb4nebiNE2MwWXPEpzBtZjI
	 DKppDGrEtsJpZX4peSki90/BXfXv97d962tPa1U9JdrHdMTHQkEUmYr4tli4rY8Q03FKc
	 IEZzbJOcLs3bxwd/CTn4lw900fUhfERxReIV4zMu078L7r29/maIonCjYEIBZ6gxpwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aFV9Tixv;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC4C606A32D
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 14:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC4C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aFV9Tixv
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbe929886dso10311365e9.2
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 06:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797518386; x=1798123186; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NyMuX/RC9jkVbnE5pNQAcG1oTwBcrBgjybUI1F8Z24U=;
        b=aFV9TixvtT1RKRTKKEIxXiyYs1ZzweAPVepdaFv4//hNYwbN/ktXIhpGJJvKeXmJ4X
         HSCllnNSTSJncIaMKh/U6bBF0MlBVdg0r8FDOjvHadwfbfuvt76GwixQLoAS+RcrK7Ur
         5NKIYjtESKpLySHm1i+WfB2sKLGiTq0zzOFFbrj7RSlAsmx5jE95s9Y9dtLnaxWQQkAD
         hXlh3OZQg+SKkO5yu76zVm2pKyWlbuvypSGphe0UKKz6IDM43zPdzfkPxbiLI3RwqWtq
         uNDjEuvXwRr73XTIxYa7c5HXnfg23fRz1tvsHRnbmFnRllcDQCLZfvOWFLRe1XY0luG0
         Zx6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518386; x=1798123186;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NyMuX/RC9jkVbnE5pNQAcG1oTwBcrBgjybUI1F8Z24U=;
        b=2yxfNeLkIqjw0kBVuvdFH8A3ixD8PfLtbrCrmGoGlwOf/TgAUdZt3oREm+zG4bQZhQ
         6PgkdC7a08Fpi68V5CIguMEoUBiPTGifkTOCg/X2s5vvM3W2S0Kyt4gDf9b7bk/gaN9Q
         lBP9zlAL9t0f7wjOdkVp2bfpRvf/45/MZS/RnhWi0c6l3T2/TsdckYWbsaN6035fmw/h
         6+daPI5R2KRqtcIImGfu5w3Em8JrVfokoFqRjwSdOyFC1cX4RSgTlZFdfGgMtTEvDfik
         Nn89Xch3AJ/yBMkzRCKm6w//tiqtMQ4Nx6e8+1zcGCIfh5vuhl7SnI16/D3VA3dF0VEW
         30Hg==
X-Forwarded-Encrypted: i=1; AL+hErFREmT3i3ZlD/vFlnNkeKSXio1CrqHstIrZvayOZ+GjHKtqAKCIlwL9w4KvtEGbJTZwMUp7eGWyAnU=@lists.linux.dev
X-Gm-Message-State: AB4q+uH+avr6LhLMneDTOSHC3NOVHGRfOPLc79thKPcCJTaDM00MyMNH
	FqWadpoALa5PRkKZWgRgwhRw3E4NbwzlO+CwDV0vZ/iOGAb9FFR61IvVXQtMtNQZ9o5VXjxGoKh
	vbZDDzaH/Fhy1OQ==
X-Received: from wmbz2.prod.google.com ([2002:a05:600c:c082:b0:4bd:8165:d056])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:e552:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bd9e0cc917mr30999925e9.18.1797518385678;
 Thu, 17 Dec 2026 06:39:45 -0800 (PST)
Date: Thu, 17 Dec 2026 14:39:44 +0000
In-Reply-To: <20261216090127.GG2160990@noisy.programming.kicks-ass.net>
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
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217143400.1425832-1-jpiecuch@google.com>
Subject: Re: [PATCH v3 1/2] sched/core: Preserve WF_RQ_SELECTED across queued wakeups
From: Kuba Piecuch <jpiecuch@google.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 09:01, Peter Zijlstra wrote:
> Can someone test if we get better code-gen when WF_MIGRATED and
> WF_RQ_SELECTED are consecutive bits? I think it should be able to do all
> this with a few less bitops, but who knows.

I tested on sched_ext/for-7.5 (defconfig) with GCC 12.5-15.2 and Clang
19.1/21.1 on x86_64, plus Clang 21.1 on arm64 and riscv64.
__ttwu_queue_wakelist() was inlined into ttwu_queue_wakelist() in all
builds.

Making WF_MIGRATED and WF_RQ_SELECTED consecutive by swapping
WF_RQ_SELECTED (0x80 -> 0x40) and WF_CURRENT_CPU (0x40 -> 0x80) gives
the full win on Clang, dropping both sched_ttwu_pending() and
ttwu_queue_wakelist() back to pre-patch instruction counts. GCC does not
fold either site on its own and slightly regresses ttwu_queue_wakelist().
Replacing the two :1 bitfields with a single 2-bit sched_wake_flags
field plus FIELD_GET()/FIELD_PREP() gets the full win on GCC too.

Below are the deltas for both functions (instructions / bytes, excluding
alignment NOPs). "swap" swaps WF_RQ_SELECTED and WF_CURRENT_CPU with the
C code unchanged; "2-bit" uses sched_wake_flags:2 with
FIELD_GET()/FIELD_PREP():

                          sched_ttwu_pending    ttwu_queue_wakelist
                          swap       2-bit      swap       2-bit
  x86_64 GCC 12.5/13.4    +0 /  +0B  -5 / -15B  +1 /  +3B  -5 / -14B
  x86_64 GCC 14.3         +0 /  -1B  -5 / -17B  +2 /  +6B  -4 /  -9B
  x86_64 GCC 15.2         +0 /  -1B  -5 / -18B  +2 /  +5B  -4 / -14B
  x86_64 Clang 19.1/21.1  -4 / -11B  -4 / -11B  -4 / -16B  -4 / -17B
  arm64 Clang 21.1        -2 /  -8B  -2 /  -8B  -4 / -16B  -4 / -16B
  riscv64 Clang 21.1      -3 /  -8B  -3 /  -8B  -3 /  -8B  -3 /  -8B

With "2-bit", both functions match pre-patch size and instruction count in
every build tested (the 1B difference on x86_64 Clang vs "swap" is just
a REX prefix on the store).

- Clang: "swap" collapses the flag extraction/packing at both sites to a
  single shift+mask on x86_64, and to single ubfiz/bfxil instructions on
  arm64 (down from 3 and 5 bitops). This relies on WF_MIGRATED being the
  lower bit (matching LE bitfield order); reversing them prevents
  folding.

- GCC: "swap" does not fold the two :1 bitfields (the -1B on GCC 14/15
  is just 'or $0x80,%sil' -> 'or $0x40,%esi'). Moving WF_RQ_SELECTED off
  bit 7 also drops an 8-bit 'shr $7' (which needed no 'and $1'), causing
  the +1..2 insn growth in ttwu_queue_wakelist(). Putting the pair at
  0x40/0x80 instead (WF_CURRENT_CPU=0x20) leaves GCC at +0 / +0B while
  still folding on Clang.

- Other functions in kernel/sched/{core,fair,build_utility}.o: moving
  WF_RQ_SELECTED to 0x40 and WF_CURRENT_CPU to 0x80 also shrinks x86_64
  ttwu_do_activate() by 2B (GCC and Clang), try_to_wake_up() by 3B
  (Clang), and select_task_rq_fair() by 1B (Clang); other changes are
  same-size immediate updates.

I can send a follow-up patch if you'd like -- either reordering the
flags (WF_CURRENT_CPU=0x20, WF_MIGRATED=0x40, WF_RQ_SELECTED=0x80), or
switching to a 2-bit field with FIELD_GET()/FIELD_PREP()
(WF_MIGRATED=0x20, WF_RQ_SELECTED=0x40, WF_CURRENT_CPU=0x80).

Thanks,
Kuba

--

AI transparency note: An AI agent drafted this email and ran the
experiments, with independent verification of the results by another
agent. I revised it manually.
