Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797912942;
	b=TZBbCAFihKkQ220z0RuOmAFQWPvcDA4ZULa86qJ9PbgmZO9pN2+GGIorlIcwJ6bD7sVc
	 KLzWABsEpbwweZq4b5AGnlx8NOuE6gfv7u7mBSaNIPLn6wd76LLxombf1iKv6V0jp7/Qz
	 4Wa8JO5C3AkoSeSvmQ8OfU9bqbb07Rm9gHK3XK9cnx1tSyE9qgP5gB+X+qX/TfhZkD99a
	 T90braQOPTslpWlFsFxm4AiPq7bHAqGVK70bXQEDMGuqdTS9qVYrHrUko4FwEkGxma7ZA
	 kYcqRVCXAsxxbCeNZJDc7y6BKK9QP9s8Qsk1L2pDVWZkURqx+YyZ576nxobdKkwfrvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cLeO7FnoDyCW+k8UiSFg/rOEMQdaeKjOXQTLcUovXRU=;
	b=ZKmLneHtZisjQjZ+28mdtCL0VNwUkMmNLvFGcNvC0KO93cthjn3sNpH6lBXw6iUequI7
	 OibwGKfOgdHW+yX0gfrBxXLdps7eCkOHOD7DBKd2c/EyFHvZeb3N6AENJ67zxUKhlmf/H
	 kRTemOeD3mySl76cT9fP5Ret+xDzf85bBtKljXxMuIPbdCT4lfpdQdCg1FGO8aHoGMBFm
	 bDvaHyX5xwoTGAPdtGmWTWtPGL7K4iiVBqumIBJQ5JJppBWKFEfQEMIAd+BAaRO34CG2X
	 USuyRrBn/IE7LtsByBm4FL4UThQFOhAHZQqygYq4sHuOPAg8KZzDVhNNOBfBrqBpzkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Njg9nbok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E93606A6A1
	for <sched-ext@lists.linux.dev>; Tue, 22 Dec 2026 04:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E93606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Njg9nbok
Received: by mail-pj2-f9.google.com with SMTP id 98e67ed59e1d1-3bb71feda03so89375a91.0
        for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 20:15:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797912941; cv=none;
        d=google.com; s=arc-20260327;
        b=j5lPJyi1V6BCfQBy/4QW5HIbABreou9+0pw6/pClbqecD37E18cDX3W4HeQxCrJwNb
         QjZX+WLVG3QpuuEY61CJfVQQQHMubh1E6KLoJ4Jmd2umrEOLQ2/euqMUxi3h7575sV85
         x6+4lzwoq4/yIHJmDXN01jXrhlYE57GXima1SKZo3nJZO31vVtKEJe3WapnQYbOUuEiv
         hk1ZyNDCWnrieL7l7XUhLtRDegzomcMq29ynt8GtQrJbB+p4xypVTPc9LcugMrNPThQp
         7/XsGsfcw9qc3HeItI0QqdJLht/D2cnxTUiavteTR7gMAPUsno8d6jcSANDBKD4/MbtK
         x63Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cLeO7FnoDyCW+k8UiSFg/rOEMQdaeKjOXQTLcUovXRU=;
        fh=8n9YEbF1REsJDSCvfR8tiqjhdk78l7CwNRg8LrPsjxc=;
        b=kPGtdauoeBAnRdGGvuZeRnu392CXPSdtP2j0aQlK2S5gbvnCFve+WRcrtf9hE9lb5x
         EoCe3b/CwUeLRI5eHkAts12DmmdDfUWfkgrP0VpP79s3WSFDTw49RwmH6DJEBefM5yqp
         KjILjBf5D9GPSPQgOsbdcrT2z0S6WnqPOx1wk2hT3+CyQkzk2OBGlTcHcbCxQDgLr7bl
         M6h45tM07+VVWMrVHJaYKOu4tk8aa6cOmHAwgOdAR3xI1Tbg+xblxgVD8xkKmXzGKJMi
         FEBJn01mKF+BYZX8gfiy5zbUN4qo6KCy+fbBu2xGqENgLP5D5pLVaCZZT9zdWHISSgoS
         hY2A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797912941; x=1798517741; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cLeO7FnoDyCW+k8UiSFg/rOEMQdaeKjOXQTLcUovXRU=;
        b=Njg9nbokSyGwZ47+HUDDZuptq/MKaYdL/zxQr8lhNFxUbX9zYysbQHmx7o30GQwhcj
         UGsSWr9bYY6jCyvM0FUXwGU2QUi/DlyJsqIGYoDqYICTeVwc5Xg7D0Fvcppd4lJHBeRf
         uKa6lxp+jjiPxD54cfv+f6rKVO+9STTga9L7izKogcqqnSZ1V8Cc2UczOhxaHnLc8Bjg
         YwufRXFytzbR12xaD2qMMRfTpkEvDsF5TVc2UE5OgtwkZbkfGeahZ7anTojqQEs8L/9H
         t+L1MmVZTM5Hp3Er3BWvu/1lYox66A1yqRg5NlYDySbqgPeOQdDWrVRFaZqpEbyd6II/
         3rTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912941; x=1798517741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLeO7FnoDyCW+k8UiSFg/rOEMQdaeKjOXQTLcUovXRU=;
        b=WszVO/WVPACgOrB1aNQ1VOWazxt+0FbnsThV8SifbVnl1wpQYeFep+VE7Bt1/F2qEz
         1NVeN3dXPZj/XIyPSxqnvzEDxgMGqtnOTDCdV5coJXO40NnMCEzVfCbEdNrhPXu5gsBu
         mymZBd5vJNUTLpaFUT2B2Pbgvw6lcmWn1L36IP74ADVb+kvzm8yziTIJ70vTHZqNufcp
         Qa8zMWrmM4WRwwEtdVZT+Mv4DORWSKfqk79kBN5nRPsd6x3CxWLf8ZzCs+6c+yvGc08R
         FMzuhDeohoDoA6IuiZCF4Mtba9Mre5dN2rgr/nty+ee7XxWKlI7AlAOXbfePsDx04YSe
         Q1Cg==
X-Forwarded-Encrypted: i=1; AL+hErGRXty165wUYNs+aC9r+D6+2hUZYVKhYawP6sBoDiRkkdgPVvufZAn8COo/EN+pQG7CkchA0iXDoPk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHJ4fposfNh0ayft+nW/gWcL1E4c6XAhW0ek2bahQBUuJxrNnVm
	UTwVtwWGOMOOT8dWvQJdk5CIpybm10b4wFxZ4jxVD6SZc3rYRJRX6DZFCdejeCQ44rrmUpXiSlr
	NvT0pwoosjNhUKlK6uZUoOM7tEgck4kM=
X-Gm-Gg: AZFdTZdbjNy3g3JXtxWfnqd5Pp1evHOWiylsNb77bcTEmmXKovuTpBrJ0gS2m9GJXth
	bKz1F4NLMU09598Ir0iy7GiAVsyLLcjuwOelWHjV+upkIzVQpZJ+cXDL0OaSQ0exQBnEiyucyFu
	EF37/i0ZNKPglxO9X0TqpZiMAkaFBmIQON9E3SVGXazbC073mLTdrTqnywAezpmA/KXXlSWbEBR
	GSrZ5sLVRTUEddko8k4ogAR6QuBewUeYIVuH4zH/uNEV+ypaY96zKRMXV9ZlU/20unRG/Fb7ex+
	4mYFr/vOVH5xpdP2p7JaIH0TrujHTmksdzrOtgXgEc69N5wOTg5jScxcnMyFnPXGyflPK67ubSf
	Vhf5jH2+c5ZEPv7VNhBwoidevmKGam388hIpQ4g8lY8nbFNZldSMAEzuIa/ZSXq+W+7xK
X-Received: by 2002:a17:90b:1f84:b0:3b0:9deb:d994 with SMTP id
 98e67ed59e1d1-3bbbb7ddd34mr711701a91.64.1797912940681; Mon, 21 Dec 2026
 20:15:40 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
 <dbe26a7de00fa862c09386a507959ddf@kernel.org>
In-Reply-To: <dbe26a7de00fa862c09386a507959ddf@kernel.org>
From: Pavee <pavee.zheng@gmail.com>
Date: Tue, 22 Dec 2026 12:15:29 +0800
X-Gm-Features: Aa3M54rDKzMTEtsk_FZU3PUnjDbYz44eigt5V9vQxvC4OxzxBfpjx879tPPKeIQ
Message-ID: <CA+razEPW-VLb=_YFXBMi1dxLQOaT-ygF4t_eJVssTEddR3KBww@mail.gmail.com>
Subject: Re: [PATCH 0/2] sched_ext: Fix two lockdep-invisible fork/hotplug deadlocks
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Cheng-Yang Chou <yphbchou0911@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mm@kvack.org, 
	Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello, Tejun.

On Mon, Dec 21, 2026 at 08:48:37AM -1000, Tejun Heo wrote:
> I don't think this one is right. Can we instead set the locking order to
>
>   cgroup_mutex -> cpus_read_lock() -> scx_fork_rwsem
>
> and follow that everywhere? Then, the key can keep being flipped under
> scx_fork_rwsem.

Makes sense, that's much cleaner than what I did. Thanks.

One thing I ran into: scx_cgroup_lock() also write-locks
scx_cgroup_ops_rwsem, and tg_set_bandwidth() takes cpus_read_lock()
before read-locking it. So I think cpus_read_lock() needs to go between
cgroup_lock() and scx_cgroup_ops_rwsem:

  cgroup_mutex -> cpus_read_lock() -> scx_cgroup_ops_rwsem -> scx_fork_rwse=
m

Please let me know if I'm missing something.

> The direction looks right but picking the class twice is rather nasty
> and sched_cgroup_fork() becomes a misnomer. How about something like the
> following?

Sounds good, I'll rework v2 along those lines, including the single
cancel site in copy_process().

Thanks,
Pavee

On Tue, Dec 22, 2026 at 2:48=E2=80=AFAM Tejun Heo <tj@kernel.org> wrote:
>
> Hello, Pavee.
>
> On Mon, Dec 21, 2026 at 06:29:32PM +0800, Pavee Zheng wrote:
> > This 2-patch series fixes two lockdep-invisible deadlocks in sched_ext
> > between scx_fork_rwsem, CPU hotplug (kthreadd creation via completion),
> > and cgroup_mutex:
>
> Thanks for tracking this down. It's a subtle problem. Given that CPU
> onlining depends on fork making progress, moving scx_fork_rwsem inwards i=
n
> the locking order makes sense to me.
>
> > 1. Patch 1 moves static_branch_enable(&__scx_tid_to_task_enabled) out o=
f
> >    the scx_fork_rwsem write section in scx_root_enable_workfn() so
> >    static_branch_enable() -> cpus_read_lock() cannot deadlock against
> >    _cpu_up() -> kthread_create_on_cpu() -> kthreadd -> scx_pre_fork().
>
> I don't think this one is right. Can we instead set the locking order to
>
>   cgroup_mutex -> cpus_read_lock() -> scx_fork_rwsem
>
> and follow that everywhere? Then, the key can keep being flipped under
> scx_fork_rwsem.
>
> > 2. Patch 2 defers scx_pre_fork() from sched_fork() to
> >    sched_cgroup_fork() (re-evaluating p->sched_class under
> >    CONFIG_SCHED_CLASS_EXT, scx_fork_rwsem, and p->pi_lock) and reorders
> >    all four sched_ext writer paths (root/sub enable and disable) to tak=
e
> >    scx_cgroup_lock() before percpu_down_write(&scx_fork_rwsem).
>
> The direction looks right but picking the class twice is rather nasty and
> sched_cgroup_fork() becomes a misnomer. How about something like the
> following?
>
> 1. Rename sched_fork() to sched_pre_fork() and sched_cgroup_fork() to
>    sched_fork() so that they line up with sched_post_fork() and the
>    scx_*_fork() hooks. No functional change.
>
> 2. Move the class selection from sched_pre_fork() to sched_fork() so that
>    it's picked once there with __setscheduler_class(), along with whateve=
r
>    else can be moved. AFAICS, nothing in between looks at p->sched_class.
>    What has to stay in sched_pre_fork() is the resetting of the sched
>    fields copied from the parent, TASK_NEW, the prio and reset-on-fork
>    handling and the -EAGAIN for deadline.
>
> 3. Establish the locking order.
>
>    - Fork: Move scx_pre_fork() to sched_fork() so that scx_fork_rwsem is
>      read-locked after cgroup_can_fork() and thus nests inside cgroup_mut=
ex
>      for CLONE_INTO_CGROUP. As the class selection is already there after
>      the previous patch, it stays under the rwsem.
>
>    - copy_process(): Add bad_fork_cancel_sched right above
>      bad_fork_cancel_cgroup and drop bad_fork_sched_cancel_fork. When
>      sched_fork() fails, can copy_process() jump to the new label instead
>      of the function calling scx_cancel_fork() itself? The current code
>      already cancels through the error label in that case and it'd keep a
>      single cancel site.
>
>    - Root and sub enable and disable: Take scx_cgroup_lock() before
>      scx_fork_rwsem as in this patch.
>
> 4. In scx_root_enable_workfn(), take cpus_read_lock() between
>    scx_cgroup_lock() and scx_fork_rwsem, leave the
>    __scx_tid_to_task_enabled flip where it is and switch it to
>    static_branch_enable_cpuslocked().
>
> Thanks.
>
> --
> tejun
