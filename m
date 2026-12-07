Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655363;
	b=K32QR/GgZTS8+jdq/W+eDObLBPuh4dRPlZHz93zcJoKNZ4+d8SVhr0noKfY4H8LCwnaR
	 I1MzNZewChqTHuyt20DK6BARO48aBc0UzT/6XBgVV8QGs6U/X2lS8nuI+dD6lhtjvLI/B
	 gxP/+RsPqpLy1gH7KOFQMy6sqciiQKj8b9GmL46B79e1MsZ3IneTApsZ3oAkcBF0wzztA
	 AUQPzlx7HepqVSUZ/CCbrhCVWexPiZwcHO6aNUM5KU0tU0rb3AS3ravdbzJisoxX1IMVZ
	 csh/G5IF2Qe6zjTU+yq8oD+kdVZcL7gZ9KzHCQMOyYoEkxoBh3MNUNv1nUd7Bt6suIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
	b=dGu+uJXVhzHv69oY6ze3EdlRSmb+sdiR79ScwmFQpTLpaKbjLrfmG9Y7l7x9VDvrchro
	 VSHvLpijGi+XMp7lCivzuB5WpV2oJJiOr+O9m9hj1U/TY8kiScM8eKHY+dFHyorNbYudx
	 9pFBU6frvZXULciurbKofxnoluqTigoT59j3toFdte40EzlxlYv7BEQq0Fe2QKwxGWbEU
	 IRA70p6j6/mel8rLDk6IsDj16pOURVj+dY6KbVpKQN1xhiWOSRrDcGKlscqS3gyBWN85H
	 MupcKHf5kb+evzGazUMg4SSAMIti58tVn1usvLnEroekZaV0nPv+QKcEdZzIhtS0sbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eApnrAHl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C276606A69A
	for <sched-ext@lists.linux.dev>; Mon,  7 Dec 2026 14:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C276606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eApnrAHl
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55c7445cf85so420801cf.1
        for <sched-ext@lists.linux.dev>; Mon, 07 Dec 2026 06:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796655361; cv=none;
        d=google.com; s=arc-20260327;
        b=JNV+6Mjtk34wWRTzjni4x77J7FCDo6YgiYMO5oyVxxEJOS+wsHwzCrnPxFmdfpqZdT
         yq6/UJrTJqLEgbbgjKTRaTufdJI08qBQLDVCZi06/Dxk5k73qd9u/+sJCwQp+vF3fgJR
         eeTnfpgmSQzRBC35DWT6rGPGMHsXwdJvld/oK5rlh2lgOjL6hl/csivxtZX/cFbLZULU
         ErD5hroS6g6ecOyVA0PZey2UXp35m4vC5LW2tFZmU+bFo6KqTlp0eC7JLn/MuhZWQ/Jr
         WqjsYUJGsisUhDI98wuS4wF0OfD8Vs/fr1IIGKOtCUk6KLYBF0yiHiNdBKu68SSb1aEu
         tssA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        fh=gcQ+wRSyHzD05uVYyMyCi2ozY+z2wi4hnurdRPkp320=;
        b=sXDRBkFADNhaY/DQPHf4Z+epp0FuJDNrUPtw6ByJ4C5gJXoPkv8oDM+av576C/llIY
         MA/CEFE7RftrcCx59cY+wdJQ4WG+LPJYJgx+EcRg0nDYTUx8rzQB6Yw4skE1VBYeA6OP
         LRmVZASLuFsyArY/NE9aoqQl5RJkGh2uV7UwNT2DahztZIe3Z+ZVKdKF3D6d/cEYhNge
         +aB2RhrSBWyy+JgBtASEg0k45sOmdKe/7wUf7y6EH0n+B6VsnMcJNwMtpsIp8RB3QeHB
         cWlQZnWgKvOYE3vHsUwF5NvZ2q8DRYwcXteiSSSKLlydiq1b2njmMqrY2nYdkStEzJ7h
         dNCQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796655361; x=1797260161; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        b=eApnrAHlkpXtgSGZ4xIxYoZKEykabKFnSG0HzgJagHXbZcka2mc6jUGQJ7GvobN8x5
         RglxHMgUXE22Hy/d4cNiS/X7I1hzg+hicrQ6XBtOPOZ3KrtxWdhr7zjtzIg/le3ka8UY
         ESqwA+tnBO5jTBRHE/d6HfQu5c93Te+dzpdaWPKQJAokG571SrpPACSqRyXfMtLtNX/P
         niMXSn0g9nVk2IbANsilndbpFvqQkzkv3lyKFMROYt90290hJzNydipaSavK6IQMlsFg
         ZL2PTS6K6NF1RYMs+ih0Egg0bJoypVVbyQt6ElwUkBj2qdi1cuvPw1t+z095krKO+tdY
         Nw5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655361; x=1797260161;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        b=24jGZB+5v5Ibcmkaxq79Hnkh2/N/1gN6gjwHc7P2sv07pvVla9VdfEltOdSko+nqfb
         QAiP8uiOh3rxQvXgYxVfShu+0g2A0ToEuwnAr0t+Gg61LKwwTOG7IAjy2WLSMM8/BxLZ
         zue2iR4GNAHON3xecmNAhedHocwLUb3qRuDaFt6zoaGnLxmjmvZGguxL8ljSs7iDywqR
         /YWdkCZ2OefuOmFJxXINhoVDizAlXz71ZHWi4/xMycDDTC3QaVo19P4k9S9cmYJxHh/F
         udiKEC4q1KHMQzx0Q9sJZbtp5kTdl4yeZ/oIXjTbZG7gsdJbFAnEzuxWH18uUduTLDLf
         seRg==
X-Forwarded-Encrypted: i=1; AL+hErFMvDurzKTmv06UohUaPMpA6G/3CjboYLTg2g0AOWxkbHvHctFw6kMKXVf7+7P02OCAgmvw5s3ACrY=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Vxna72nL1oeKjdf4e29JNTxnkGmINs7P0tFjbp1SbnT78A/43
	7evjq2CL0Qve+7MZDa3u0a/qe7XcVnHqwTmWfe1G18DfhZbHdRQi8PyBw3jcY3K4aD1oaSnN3Cz
	iDYC0EKVALz2in+duun0KhonRvNaiwfjtf5OtRVyo
X-Gm-Gg: AZFdTZcleJ16Ui94auzMQkbRm2YCn5qERB8Ur7s2x18jMFjLq8pJwnzJa79vwQLqAZX
	MqOaivNt6tcModk7g0mHtviSJLnaXjHzDrga/zs/4pjx1dHWscY9ZqWZHucRXwJZqG4WS84q++n
	wuM+LwU7dTH3g6+xKDDUkwb6tmiM054FPUTzPbaYGZsBsKZfeGy7pMT7lYNW4B/f00h2hB5yni3
	23dsE9w2dRCYeKIzndTs43jfX5tLqpyPQ4QSZ8U5rF2imt5cLL1VK+cM1jcJhp564QnALqXI/LX
	4vwPWCRF8f6oNJluejnD5/cYO3GUR0/09ky9Wr/vE0XJysZy5xElW1HvTPlvJPQ4qFXnE0bfLj0
	oGxK9IRGiTjgVTWF/Fg9fEgbSnvEVHoxlPr58aFxfmQQb+uc1st2qyy0IIN/T1uCGI6tv1QDk
X-Received: by 2002:a05:622a:2512:b0:55e:36f7:edc3 with SMTP id
 d75a77b69052e-55e4879699emr18714411cf.30.1796655360715; Mon, 07 Dec 2026
 06:56:00 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205100518.687948-1-arighi@nvidia.com>
In-Reply-To: <20261205100518.687948-1-arighi@nvidia.com>
From: Vineeth Pillai <vineethrp@google.com>
Date: Mon, 7 Dec 2026 09:55:49 -0500
X-Gm-Features: Aa3M54p_UXV-Vaz7pJjuNAoo_c2ZOuK3gjcQ7NElnwenGr1ep5kDYPXMPDpX1d0
Message-ID: <CA+HDTgT=oVU41n17bZtP0ksB-0e4-tJ6CPm3PqN=qTRLyym=pg@mail.gmail.com>
Subject: Re: [PATCH v4 bpf-next 0/5] bpf: Import external pages into an arena
To: Andrea Righi <arighi@nvidia.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, Josh Don <joshdon@google.com>, 
	Peilin Ye <yepeilin@google.com>, Zhi Wang <zhiw@nvidia.com>, Lee Trager <ltrager@nvidia.com>, 
	Balbir Singh <balbirs@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Himadri Chhaya-Shailesh <himadrics@protonmail.com>, NchangRoy <royfru44@gmail.com>, bpf@vger.kernel.org, 
	sched-ext@lists.linux.dev, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrea,

Apologies for the delayed reply to your v2 response [6]. Replying here
on v4 so we don't reopen the v2 thread, and pulling in your v2
questions alongside feedback on v4.

Thanks for adding Patch 3 (bpf_arena_map_ext_pages() /
bpf_arena_unmap_ext_pages()).

From your v2 reply [6]:
> I'd still like to keep the device-dax import as an optional supplier,
> since it works with existing VMMs and lets people experiment with shared
> arenas right now. It may be deprecated in the future in favor of a
> paravirt transport like pvsched/pvshm once that is available. Does that
> sound reasonable?

Yes, that sounds completely reasonable. Keeping bpf_arena_import_dax()
as an optional supplier lets people use shared arenas on stock VMMs
today while pvshm/pvsched matures.

On Sat, Dec 05, 2026 at 11:03:56AM +0100, Andrea Righi wrote:
> The third one is a kernel API, for suppliers that own the pages, such as a
> paravirt transport:
>
>   int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr,
>                               struct page **pages, u32 page_cnt,
>                               void (*release)(struct page **pages,
>                                               u32 page_cnt, void *priv),
>                               void *priv);
>   int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr, void *priv);
>
> The arena calls release() once it no longer maps the pages, whatever the
> reason. bpf_arena_unmap_ext_pages() revokes them synchronously: when it
> returns, BPF programs can no longer access the pages and release() has run.
> release() is called under a mutex of the arena, so it must not take a lock
> that is held across bpf_arena_unmap_ext_pages(). The only user in this series
> is bpf_testmod: the API is meant for transports like pvsched, see the
> discussion on v2 [4][5]. Once one is available, bpf_arena_import_dax() may be
> deprecated in favor of it.

To answer your v2 question: yes, this API and release() model fit our
/dev/pvsched (and future pvshm) detach path well. We can invoke
bpf_arena_unmap_ext_pages() from our sleepable teardown path right
before unpinning the guest pages, without taking any transport lock
inside release().

Two small observations while looking at Patch 3 and Patch 5 (no API
changes needed based on my observation below):

1. Map refcount cycle if a supplier holds bpf_map_inc(map):
   Patch 3's kernel-doc notes "@map: the arena, which the caller holds a
   reference to", and bpf_testmod.c takes bpf_map_inc(map) on map and
   drops it only on explicit unmap (or module exit). For a real
   transport, holding bpf_map_inc(map) across the lifetime of an import
   would prevent map->refcnt from reaching 0 if the BPF scheduler exits
   or reloads while VMs are still attached. So arena_map_destroy()
   and release() would never run and the old arena would stay pinned
   until every VM detaches.

   I am thinking of an option like:
   Without changing the API, a supplier can avoid this by storing a weak
   pointer priv->map protected by a leaf spinlock (never held across
   unmap) plus a completion: release() (which arena_map_destroy() runs
   before freeing the arena) clears priv->map under the spinlock and
   signals the completion, while detach grabs rcu_read_lock() + the
   spinlock, tries bpf_map_inc_not_zero(priv->map), drops both locks,
   and either calls bpf_arena_unmap_ext_pages() + bpf_map_put() or waits
   on the completion if refcnt already hit 0. If you spin a v5, it might
   be worth clarifying this in the kernel-doc and adding an "arena
   destroyed before unmap" case to test_kernel() in Patch 5.

2. @pages array lifetime in Patch 3 kernel-doc:
   arena_map_ext_pages() stores the caller's struct page **pages pointer
   directly (without copying it) and hands it back to release(), so it
   may help to note that the pages array itself (not only the
   underlying struct pages) must remain valid until release().

>  - On x86 and arm64, a BPF program that accesses pages after their release is
>    cancelled, as with any free page of the arena, and sched_ext disables the
>    scheduler. Whoever releases them has to stop the programs from using them
>    and wait for the ones that are running first, e.g. for an RCU grace period.

Good catch documenting this after the bpf-next rebase (in v2 I had
assumed zero-on-fault). This works cleanly for pvshm: on VM detach, the
transport can stop exposing the VM's arena pointer / notify consumers
and wait an RCU grace period (synchronize_rcu()) before calling
bpf_arena_unmap_ext_pages(). Cancelling a consumer that ignores that
contract and dereferences a detached slot seems like the right
behavior.

I haven't had a chance to finish the pvsched/arena PoC yet, but I plan
to build it on top of v4's Patch 3 API and share it early next year.

[6] https://lore.kernel.org/bpf/awIR5y9x9sK8j7dB@gpd4/

Thanks,
Vineeth
