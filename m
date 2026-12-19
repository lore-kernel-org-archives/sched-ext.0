Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797643711;
	b=DBQ7lvh3o5Y8hSyUkRdVQChOEU1Gm3z6A7mP7ZTmLMGooXXln5edJLpuh7o9fekH7rQJ
	 Vf66AdIczDuqqxe2Ry+xYCdACSpT8MPn/srxVvGjWkikT1f8bGb6cN8SxmssMMZxZbfwr
	 XT3RRHd1XA3uqnAgyu6u+W5Qb/psVrwaXTcOFn7dnlEWpHhNqfPF4W2CaCZo6lu4zFzYB
	 iB5bIKvbnJQ+HFNUox5sSGn3vUDaipW6MEJNffLlz3y2JuK4XVURX8g39JODEskrGC0jY
	 tD9GU5xPP0uOkBxG0DAVfwWYRXB4zZYIJW6lYtEmlwGCueSRVzHsVKA4+EnLW+aW4Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=WbFALKWvfa0WU+aYtdOviyLapI5hB5rudKw7FuUA7Qo=;
	b=s2t8kH4boGrDlgEERNt5q1daLaRKWpY8PsnbMyo80+lggzsInmIFLlMfpHtWJU0oXtpR
	 CdgLXJlTSEjn92WJmqZ2T0ky95fGWn4izYcXmvvCF/uX/II3WkzywiGbcXEB52SvtCwpM
	 LjZM247MClW3JwoYN/ld6XOK8BN6Jyuqh/W68kWCAopY98eCT+ERdhiQOn5oc/qa5/sRZ
	 ImCqZsfSP/GDuLSe6GfKei6cVMWq2u15G9Af7/H8JlsYuHUV5gV+C5aVFhVSM1D/+bc4J
	 bgezQc70Q5Co10s6JVovvcGSOxoRdVOFy0soZfCWeaERJYru3GZrLv71Zy0b8iyrmyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z20xcgG5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04195606A32F
	for <sched-ext@lists.linux.dev>; Sat, 19 Dec 2026 01:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04195606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z20xcgG5
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5907ee137so254615ad.0
        for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 17:28:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797643710; cv=none;
        d=google.com; s=arc-20260327;
        b=EtX3geSM5iDEisipev9OliMPAe0pkmmt1fdjYtD6kDo7ww5VgneRK9mjRrP7ndRtAJ
         xJu5hZplkAYRvdw2EYuj+v9peJNZulcTRpF22b0FrSUDeRgLFwCZ5OqzEFZZGNTTAQct
         sU0kDRzbMWX1Q1pMyS+U400r6jSYCTtGrI7MCcZw06zBD+qrlRmwXb4V0SPtqFT0lUcc
         9e+GvLsdoCk7POplGaiL1S5RaVoTkBzLqvKQJ7bstkExL5+o8PW4MTRsQ6FFdp5uiN5s
         YI6aktg0iHmhu2fal+FKf2lK95fNtM92k4ddyUQBzTHoyvVTBpE6ZG0B3Ui0vCfAfqNZ
         Ns/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WbFALKWvfa0WU+aYtdOviyLapI5hB5rudKw7FuUA7Qo=;
        fh=YX1ESTD+aP3PfAu91kV+5Af51cSpMg2pUI871LzB0Es=;
        b=UNFmayq72mhWQxAvms6GXsS6x6zJX4zByzmsArHGMqwjAbS7ktXifGT7nOiZNyktUS
         upQ1CD1s9dP2myhQw+8Gy5jBq4F0Xv0iysXwbIFqKANDh8YBazKuephE/dnmo3XGfjEf
         56cKi/2yU31E/0MmT77tQyou1iEPbsTg6duHeEsC8SXLgG8U+6jXLkIYSJaswHHrflku
         fczBcFlYIbUDYquMPCTLbei3r+BhFOOS9Y9NIJUaIZq8xN0ebt1mrSzLuLD8EpruK/PI
         pRTNLtHq1sHJrl4J4w3S+XZEhYI9iK+oz9gKicxK6y27KZss53LAAHAtIOTlVIYpDSWn
         V+EQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797643710; x=1798248510; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WbFALKWvfa0WU+aYtdOviyLapI5hB5rudKw7FuUA7Qo=;
        b=z20xcgG57HnY7124y4g51AWs94Xxb/qNJUN8XlCgPkuO6KLJ1cY36JA44mwrlZWdfn
         X02eYSku5wlxVdtdfw1w9qSdm0wXJVcK5MEnYoITYX3VnXDA8BRFAloT3ke/L3pCKYh7
         QbtwFrFtOPEXqcYNYmMS84L/uY55cpWmxsTaGJW8A1ZjAT/gO0qwesb09t3jYIuO0zfh
         kC1RF55Pvdi6q/EPdrhAvHKCLKeRHAafXGRdneRqrPAefcZnd3datbnGIr/jRiNYtJIW
         LqoqyWNegRYfupecny1+O23R64qJFIxV4YAzg3kqsbgrKB456deOCLH1PnXFtT2o5dTk
         6e9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797643710; x=1798248510;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WbFALKWvfa0WU+aYtdOviyLapI5hB5rudKw7FuUA7Qo=;
        b=Yx0Mp6nDZk2SJ3Ntw1yPpw1vdlgxaNU/Gt7WdbP4k49xhP3aUey+1HpOsY6m/Mbegg
         sZcQiDYmKwTNyaOA/JCf4KP2CbEcvEY3HBtZfYBy3Cn4EUEbM8b6elZCumFRZ+USRqmd
         /FEn4esz5J8wfB0LMUY9Tu+AHwoVBmNzS6u1NYXpVprOZVm/5BJ+wImMNz9jrKjWFW1w
         z8nA96d1pHZqvEZkZs1jyUJqyB8pmrXPIu8DMODB3fe4PItUwYXYj/WThRjS6CeXFtda
         amf/Mpt7mTI2x0coHrST1xwBfsVsijY/g2KhYI7WJDifW381+Hhx9ClHPYddxWY9W8me
         nVdg==
X-Forwarded-Encrypted: i=1; AL+hErHGO2iNLG+jl1j6LdsjpijzmUwf/FWiYNvrO1ixDjJT6qLAYtSlbAj8HuoZiCbOfia/eG5e1BIxqGY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHT3k6JQQdjEU2sA2DNS7OoNMGKSZF4YxCxCH6b8lUQ5HJewl8z
	ADW0fv71ul49DyMcd4zDDPGZ4jPuR8dardh2K4NbVElMu523ip9Bz6SdIP5GUKqZMM6j0DRh2Ca
	kSDWu9ZtojX8QmoOk1YeoA2W+B45XT3Y=
X-Gm-Gg: AZFdTZcD044aM4GPIY8jjrJehZ8MKnF9Puf3DgikHR+2LvUdhE74ikIZeSEwsMpKGBg
	Rq7Zhrcs6cku8duIkqQAH8wNd/dpXgUnshIze7nQIyAoDm7TMRGVD4r1P6lH+QlbVM9y1tMqK+x
	ndRyKyAxar6Jhws7xrHCdRAHJpAvQFyEeEz5PIVUG6HgZAIJqJGdSlPn8oLjTcawsO3Ur0Wc7rq
	QtPtj/9rl/r3ciKOyV20EkTmFL93WRJENeoZnyl0rOII65WoNogbBR0xAwrnpBnYuPA6LtsRpyI
	Gtmuvn3Gkbio5XvNnBUEfoLne/ohAdBQ/8+nNxapmjiscwfzsPmcMinavZbPgVaV3ByQclQM85y
	GGfJplCCZ4uHXC67r/o3yBmdalV6pAhf3TCl6G+meuRyqOTMgLNlwLEz4KJlA0UVrftXT5IcSHO
	8yRgglkts98sRe4g==
X-Received: by 2002:a17:903:1b44:b0:2e9:6333:fbb8 with SMTP id
 d9443c01a7336-2f58cfc84ccmr1967085ad.12.1797643710223; Fri, 18 Dec 2026
 17:28:30 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216200145.99303-1-alizademhdi@gmail.com> <20261216200145.99303-3-alizademhdi@gmail.com>
 <6385bf21-cc24-413a-86d5-217580ec8144@linux.dev>
In-Reply-To: <6385bf21-cc24-413a-86d5-217580ec8144@linux.dev>
From: Mahdi Alizadeh <alizademhdi@gmail.com>
Date: Fri, 18 Dec 2026 17:27:54 -0800
X-Gm-Features: Aa3M54qN4QtZ4c2GAuVXk9gXunV-eRaqxN-0cKEqk9az2xnGsuaRkEi8sWVOOwc
Message-ID: <CANes_h+4pHW2pZxe03CLntVjqhFHaC4x2QoycBz0Jhi9UbSNsw@mail.gmail.com>
Subject: Re: [PATCH 2/2] tools/sched_ext: scx_flatcg: Free the stashed
 cgv_node on cgroup exit
To: Tao Cui <cui.tao@linux.dev>
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Justin Suess <utilityemal77@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Alexei Starovoitov <ast@kernel.org>, Josh Don <joshdon@google.com>, 
	Barret Rhoden <brho@google.com>, Hao Luo <haoluo@google.com>, sched-ext@lists.linux.dev, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tao,

> What prevents try_pick_next_cgroup() from putting the old node back
> after fcg_cgroup_init() has installed the new one?
>
> If the stash element has already been reused by another cgroup, the
> xchg would replace the new node with the old one and still hit the
> "unexpected !NULL cgv_node stash" error.
>
> I checked that disabling the CPU controller succeeds while flatcg is
> running, so the cgroup itself can still be around when
> fcg_cgroup_exit() runs.
>
> I haven't reproduced this race, though, and it appears to predate
> the patch. Am I missing some synchronization that rules it out?

You're right, nothing rules it out. cgv_node_stash is preallocated, so
a deleted element goes straight back onto the free list, and the next
bpf_map_update_elem() can hand it to another cgroup while
try_pick_next_cgroup() still holds the pointer it looked up. The
fcg_cgroup_init() change only covers the order where the dispatcher's
xchg comes first. If fcg_cgroup_init() installs its node first, the
dispatcher gets that node back and flatcg stops with "unexpected !NULL
cgv_node stash" in try_pick_next_cgroup(), as you describe.

The window is narrow. The dispatcher has to find the cgroup's DSQ still
there and empty (once fcg_cgroup_exit() has destroyed it,
scx_bpf_dsq_nr_queued() returns -ENOENT and the node goes back on the
tree instead), and then stall until another CPU has run
fcg_cgroup_init() up to its xchg on the recycled element. It also
predates this patch: before a3a81d247651 the element was recycled the
same way, only with the node freed first.

In v2 I'll fix the commit message so that it doesn't claim more than
the patch does, and add a comment at the xchg in try_pick_next_cgroup()
about the remaining race. Closing it would mean keeping the node
somewhere that can't be handed to another cgroup, for example in the
cgroup's local storage instead of a hash map. I can look into that as a
follow-up if it's wanted, but since flatcg is an example scheduler, a
comment may be enough.

> I also tested the mkdir/rmdir reproducer with empty cgroups. Stock
> flatcg exited within seconds. With the series applied, it was still
> running after 1200 cycles.

Thanks for testing it, and for the review.
Mahdi
