Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757332;
	b=S7mbhb02c37vuzBxFzoRUW/+eDKH9ih6CwaJV04l+nt4TQQ4zRsQC+b3tWRxs15HFlwR
	 vnS9kKmnXF8OdM/fxH8m4OX7Kir3TWkwbe7rki4kS2CcXZ44TT2PhyENiO36qQ8JdiDdi
	 Weoc6UhUcz5XasflICedZc7rpaOU+hvfzFPt0ptM8+b+3y81Tk72V4vnANXae0kmxgVRc
	 rGXoLvKMxD51wplbOngLXRTp6XVznnMAI2wcctfHHOjOwzxuEWDGcGXwyfk4ZJKOrXqlL
	 SNxUYVEXrIuRnT35b4vEhHdopMdEOEfC6Gcsj40EWYUspy1INykazo9My6U5Y9E+1ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
	b=Oe5SeTf7oPeQEMYc6heTDSDhNprsFKQ0Pj7fYZ0BLihfeEgmMlASxuV+iUcf6R2ayaB3
	 hHYKVMcOFbTveecd71ZwvznoyiuTovHqESv7IYpMqWvmJ39rxqxYU+xEunwKUAOk9M7TG
	 jqjqlrfgSGMe8kd7gYrJy6pLPC+5EkP+d/jLKsj272N+IWBXsyylYJWAvYYsp3WNTX9+t
	 50ODdaqCdFDbxHUE/Rg1+FMHVj3w19TIwDnWBgWg7H2kSKP5s4ObEXD6oYcA627ne02mv
	 lxKKdK4oQbAO7h4BoSzjgphy+UpE2MooRAVde2LwBiVAMt93NdXa98jyRp+OYI1NT8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=HXHZzR3u;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF43606A334
	for <sched-ext@lists.linux.dev>; Tue,  8 Dec 2026 19:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF43606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=HXHZzR3u
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so155478a12.2
        for <sched-ext@lists.linux.dev>; Tue, 08 Dec 2026 11:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796757331; x=1797362131; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
        b=HXHZzR3ucFZMHjoZCgkeGr5UGoBFDkfKS/KZKPCn0gAQtWg+4puOQYcFxkj9iOeAr+
         rD00akl+m6eCXJ1ZVw3P9BrjjjOshGDRJOJWbDhfhmdL+qYR3QYokEgMntjGJRJ4379o
         3mm7YjVqC8A8CZlbUVEHLOoexOSv8ctQU01ko=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757331; x=1797362131;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
        b=HXHySpnvtwa+qd0y1TvjM9OLdlqrBIHRQ5PxaqNh8edW+Ry5gaZ9w6UFvQfe/AdsZV
         aI3H7YEIUskb4Mr71C4DAXweH/BLcd3MEb6IyOf0oyO74A5023lYPJnizhhrPCKiHAOw
         K0N5VrqaR7mcJIvLVeNQu6Y3rSr/5yahDNQjPRyx3cmZ1FmCyqfDGwjuLNfMDzMcxXSA
         5XXhuYVIFIcVHF353krdnfFnTyCGTmRnyluaNdDOA1z/G1POHDET1mMOCfiJQkfkSdmM
         PGOyQHVHVXIqserOmElVhC27c5ybju2qYUlEcrKG8GW7EGIvMy35NLVcIen+Ofmk6Vvh
         A1gg==
X-Forwarded-Encrypted: i=1; AL+hErHawfBpnITZ2hfqf6pVQ/oBnrtIiih00kglJ2zkd2/obp9PP10YtqLHxVGZZTpJ6NLlnV+hYl/zn44=@lists.linux.dev
X-Gm-Message-State: AB4q+uGjQCtre2PD7/JvwJaBothqdKbjbOt3reqPROUcin6cW57fikta
	dmDtwVWgcje+oTpzPpOtXaMdpgbFBfY6aawfuZBysNp+jXxzRXmx+q5e79c9NN38HlVw2cLr0oe
	JE+0/VzfW
X-Gm-Gg: AZFdTZfTlaI+6Djnr8We6BmjEpSgibAgYhlPSyeZUuLhBwJQ5SfzotyEJ0awOxLXL/l
	22C1WWQikhbJjOMBEDzpsIjdDqbNd9B1ymZvJPETpkMMm38pLH6lBS42Qukr17KBpvGGtzmtoV7
	FpaWz/egzndmcNRRNj3xjgsWHIxxInhcaFYD6OOOWf1pZAXLF9VUJN2EWJ+zXxuiIoRhhCtI5d+
	/RpRO1QnKrbn/l75BBKJCH7oDUAl0Pt/Gm4riB1QaIopZdVYDAWMT82STNf7oMsGM/VJ5h5KWFU
	BMYJhYbzLCu4nRepV762LRQnEBjEbI+t/kJXAmlm53ZPw5PQxw5wmplYZyaNvha+7bdYIXCLVDp
	xhRbPvrPJWUpoeL2CbdmuHd2LTsJq4Tmcy2MV8lHa8oHfhlXVhL1kV/dFe2XyYwRqKDjSAjMImo
	ZbtvjdAzA1VtA7109e9YBLdC3h6tGKoAIJq74S2UwukfvMnxd+g9DjTI/B0R50T3r4JqVyHfuuR
	5bQbP+k6b6P1Xl0SDKzCf5UPFe268Iz0BfnT7cMQcEB5ux0PVr4lbDA29MTHaEF/qh18gCHMcnz
	lVSRYxCVWlEnckGIo+I/H2Qx2fd9CuGIFz6tC0PjRQ+36mX7ALQzxVh0jmRcFxRXvOg=
X-Received: by 2002:a05:6402:52cc:b0:6b7:749:4bff with SMTP id 4fb4d7f45d1cf-6be65f736c4mr61903a12.26.1796757330988;
        Tue, 08 Dec 2026 11:15:30 -0800 (PST)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com. [209.85.128.45])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm14765a12.7.2026.12.08.11.15.28
        for <sched-ext@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:15:29 -0800 (PST)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso687765e9.3
        for <sched-ext@lists.linux.dev>; Tue, 08 Dec 2026 11:15:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGQ++/rGB7lsBHZwZKT48cVA33doWpFkWuCUDYzksAJESu9fWxzy6wv2aw1ZMMIlLqWEL4vXRlKJYw=@lists.linux.dev
X-Received: by 2002:a05:600c:8b86:b0:4bb:6f45:2a6d with SMTP id
 5b1f17b1804b1-4bc0ed21f62mr6881605e9.12.1796757327878; Tue, 08 Dec 2026
 11:15:27 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207195925.14861-1-mason@kernel.org> <20261207195925.14861-6-mason@kernel.org>
In-Reply-To: <20261207195925.14861-6-mason@kernel.org>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:15:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WBc-moJsiVAm+gZc1x=7h6mOFXzubUQWyN0bPPdy0ikg@mail.gmail.com>
X-Gm-Features: Aa3M54pe8reOvyrWVCpy3lxst42xmKwka_8ls6trvcPe36vqO0RwKhoKwj1cTow
Message-ID: <CAD=FV=WBc-moJsiVAm+gZc1x=7h6mOFXzubUQWyN0bPPdy0ikg@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] kdb: don't read the parent of a reaped task
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Felix Kuehling <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, 
	akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, 
	kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com, 
	memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, 
	song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org, 
	kgdb-bugreport@lists.sourceforge.net, sched-ext@lists.linux.dev, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Dec 7, 2026 at 1:47=E2=80=AFPM Chris Mason <mason@kernel.org> wrote=
:
>
> kdb's ps and bt commands cause a use-after-free if a CPU is still
> running a task that has been reaped.
>
> A task that nobody waits for reaps itself in exit_notify(), and runs on
> for a while. If its parent exits during that time, the task doesn't get
> a new one. kdb_ps1() then reads the PID of a freed parent.
>
> The fix used here is to skip the parent of a task that has been reaped.
>
> Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>  kernel/debug/kdb/kdb_main.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

My local AI run pointed out two nits, both of which look valid but non-bloc=
king:

1. **`__rcu` dereference on `p->parent` (`kernel/debug/kdb/kdb_main.c:2200`=
):**
   `task_struct->parent` is `__rcu`-annotated
(`include/linux/sched.h:1100`). Directly reading `p->parent->pid` is a
pre-existing sparse noderef warning, and if another CPU is still
running (either via `nokgdbroundup` / `kgdb_do_roundup =3D=3D 0` or after
a roundup timeout at `kernel/debug/debug_core.c:718-719`), an unmarked
load can race with `forget_original_parent()` or
`__ptrace_link()`/`__ptrace_unlink()`. Since `kgdb_cpu_enter()`
already holds `rcu_read_lock()` across the session
(`kernel/debug/debug_core.c:592`), using
`rcu_dereference(p->parent)->pid` (matching `sched_show_task()` in
`kernel/sched/core.c:8221-8222`) would fix the sparse warning and
ensure `READ_ONCE()` + address dependency ordering. Not strictly
blocking since the plain dereference is pre-existing and CPUs are
normally halted in kdb.

2. **Header include (very minor):** `kdb_main.c` gets `pid_alive()`
transitively via `<linux/ptrace.h>` -> `<linux/sched/signal.h>` ->
`<linux/pid.h>` (same as its existing `find_task_by_pid_ns()` call),
so it compiles unconditionally across configs; explicitly including
`<linux/pid.h>` is optional hygiene.
