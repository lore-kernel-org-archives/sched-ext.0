Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703179;
	b=4zdcukhux2ZpSAXHc6YuW/bgrW05rnParBk5bCk0n4c5EpeAjuO56UecU/ZCBItCLrB8
	 f/CqBrdGe54CWrUIL8JowQnh/bsP+qEcRjnpduvqVhyaMVbYlgnPqpKK+9CNwIiBhV/XW
	 hB9ASbw/qoYazBIVM7VJoQt9QVBNgkeI9knq4176GDSf7dotVJnG/nD0mqQI1X4GQAUxn
	 +Loa8Eobt25mQY2mpaCLx5w9IxlgDeX94Mq47Zphazm7nafl/5V+gUD6+cGY/tKa/oMqw
	 2z9+wDm3Y7MtwowSzYag6wFTbamLSlw9GSDiiZ/isKRRps2jUvXrwlVpRGKBsJwJ0MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
	b=jbjRAmbcV3Vkiu/r6+Jaqd+jp/Nzf9rYswAmg8JOZ5YOrBuaDNDtXKqqb/BqgN1do/oe
	 hdbVs2bLWRmgMe+rhsZLvg3JBkpgJcAdP9BS95ybLB5AdrXN+oLenT8k2a6C9tGpS4TGb
	 su4WihEhkMBwgpxhBEnq56FUDAh7K2tNN1zRv3UNxKMAWLJN6y0FBWbdMmQ0ny0aHc6uC
	 izsb1TVc+nyN73fn3SRRI8528bV4MrIUhM/sy8txbJ0q0tBwVLX9FSvZ+5/ZnSU2NdQYQ
	 hBpLwW6j/7JLxOCxmMK6lFd7S7TVldu03vfv5l4FksIahTdAddfztnSVFhMTu9kUIMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NjAeIUw0;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5A3606A32D
	for <sched-ext@lists.linux.dev>; Tue,  8 Dec 2026 04:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D5A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NjAeIUw0
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so271169a12.1
        for <sched-ext@lists.linux.dev>; Mon, 07 Dec 2026 20:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703178; x=1797307978; darn=lists.linux.dev;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
        b=NjAeIUw0GHo/oS18ZYOGIdT+QkRzuaGlLo/Q7fN3Ri21FhZcAtIAz5wHA54DEJab+b
         NWg5B9QqX9EgE+waaofxlEU1jlWulssl25v0F4pEehR/q6K1bhIpvyP517z3sVKKgAdw
         Hxm2bS4XXtja8pg5/YiZilOAHOyAT3Nxxrr8QUNnwc5cbGFtanVIuKb8h4uTHn3LnmyD
         eGzYY6HkO9SjBdKWcTNzVEzGx0U1WaUuxMrLYbv5C78Q+W9oQzWLqcUANgpo4xN9NGsn
         OqpBwZFHmvodouhK7dlnFqxI9Wv+iu4kyvfUo0dOL1idI8WsL2lgUM4UBqB7xwny1irW
         Up6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703178; x=1797307978;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
        b=TfnRKiQtKdW62MOulxkGbo35L0qv62cSWGRpes3sHToMT+DD2bGIb0Mz+vu6KLTIRX
         d6UkHK8z8PbURV/UaGaNZLi1pYfiFQ1TkXIzRUH/HEibUAAipwYL+gnIgFviuiqmih0d
         pg7In72PT9Ykb8IdQ1fLHgxdSsV4Kw6iW1z2ZyV2UcUpy8tFrs6oh5xLqpWhi3tXBgDz
         3jgi2xtc5JqB18nKCljJZMb07nVlJZf5gfYllkox7ij9nhbuGyPVGWLcwp9yuBA7jUg0
         HEBSSAbh2NInYSh4I3bZr23IGIPxVy89U/C6xd+JaBXhcCPh8oRb7ruYxgvn3oIHcLc0
         PU8g==
X-Forwarded-Encrypted: i=1; AL+hErG9HQP3L5BWdKDaKHgfMts9/MJ45djpbUCZyOQcLWMPKrmeVf0QCF1l+/7EHvjixaLESxHBBtS/TMo=@lists.linux.dev
X-Gm-Message-State: AB4q+uEddIcpVs2XM1ZzRhSC5shzdR2jUxe3D36yM0XSu6ovrpEm074a
	aUkNuJSujASzr3iG42Mpde+zI+NMDZGMfOqkxGoSDTE/na3lYs6Vejjb
X-Gm-Gg: AZFdTZfuRwflGAcRBE4nfuy8FP7SuELgc7wv/qXw04lb9e5h+Galr/O8uNalIZP95su
	3DB16QjlIihL+D4Lp2wZ//jEPuGfmRwDKoUXKwEcsEM/dLcVp/oPXFoWbHhDQt7EGfS0+VYaHnN
	33+NBWSCnhhRA7XHFlP9uOoHxz0cR43zsviWRagmS5FumO0aGYxsNjKg92x8GFJGM84FDYmQjzN
	ZnVPd7awTGHzCMVzefhDrUmk3SFfpJxVTEWPoVxVQDw7utLXSD8cFXQKEzl1CkcxRdPAjPmzgGj
	Bfy9/maFEgTfCVNgyvh5lOUY3TV88abbu1qCbe4y6JjugwiFQXyr2P3FEUJxO5lBy1/Raw+RIHA
	V+NYlp8+UcYgTCrnN9oHvfpfTlHdrgvFaAK4biNGL782V1no4UPazR4kgwWDf9QY7l1NYFvjK27
	ZvRz522T18JI1Ajs5eVzBMUXtTPifk0fhvA0MzOPLiMw+5lWzcOaFrfsxBI8Bg+clf2vnHlCw4v
	yRYPDbKd60cTM1ShDNeJAP6EqVDUcBTJkYwRX1nw/xVpB7eL/WsyV9KKpvZ8xlX1hylVOiZDOqO
	jG0r/2Q9C+gIFc65+SRYQ/MUCuVKQRtvsESkVkxkgGPRGMg+2uC/QsV720qHuY6NmWIGViUhGr5
	vwvhHI1QK6mM4r8gujn5uCbn2kDE6B0Zl7Os=
X-Received: by 2002:a17:90b:1cc8:b0:3b3:f97d:608c with SMTP id 98e67ed59e1d1-3b84bd6303amr987001a91.7.1796703177816;
        Mon, 07 Dec 2026 20:12:57 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8df62c4e1ddsm4970869b3a.25.2026.12.07.20.12.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:12:57 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:12:56 +0000
Message-Id: <DNF24CNPGA30.LTQN77LZBKR6@gmail.com>
Subject: Re: [PATCH v3 6/7] bpf: don't trust a task's parent and group
 leader
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <ast@kernel.org>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 <amd-gfx@lists.freedesktop.org>, <akpm@linux-foundation.org>,
 <peterz@infradead.org>, <mingo@redhat.com>, <kees@kernel.org>,
 <tj@kernel.org>, <bsingharora@gmail.com>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <yonghong.song@linux.dev>, <martin.lau@linux.dev>,
 <song@kernel.org>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <jason.wessel@windriver.com>,
 <danielt@kernel.org>, <dianders@chromium.org>,
 <kgdb-bugreport@lists.sourceforge.net>, <sched-ext@lists.linux.dev>,
 <linux-mm@kvack.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261207195925.14861-1-mason@kernel.org>
 <20261207210718.14861-7-mason@kernel.org>
In-Reply-To: <20261207210718.14861-7-mason@kernel.org>

On Mon Dec 7, 2026 at 9:46 PM UTC, Chris Mason wrote:
> +/**
> + * bpf_task_from_pid_rcu - Find a struct task_struct from its pid by loo=
king it
> + * up in the root pid namespace idr. This takes no reference, so the tas=
k is
> + * only valid until the end of the program's RCU read-side critical sect=
ion.
> + * @pid: The pid of the task being looked up.
> + *
> + * Programs can only read through a task's real_parent, parent and group=
_leader.
> + * With this function, they can also pass these tasks to kfuncs and help=
ers. For
> + * example, this checks a task's process and all parents of it::
> + *
> + *	t =3D bpf_task_from_pid_rcu(task->tgid) ?: task;
> + *	bpf_repeat(100) {

this such an old bpf code style :(

> + *		if (!t->pid)
> + *			break;
> + *		p =3D bpf_task_from_pid_rcu(t->tgid);
> + *		if (p)
> + *			check(p);
> + *		t =3D t->real_parent;
> + *	}
> + */
> +__bpf_kfunc struct task_struct *bpf_task_from_pid_rcu(s32 pid)
> +{
> +	/* For lockdep. The program is in an RCU section already. */
> +	guard(rcu)();
> +	return find_task_by_pid_ns(pid, &init_pid_ns);

and with ...

> -	real_parent =3D task->real_parent;
> +	real_parent =3D bpf_task_from_pid_rcu(task->real_parent->tgid);

This is not equivalent.
This would be better:
__bpf_kfunc struct task_struct *bpf_task_real_parent(struct task_struct *p)
{
        guard(rcu)();
        return pid_alive(p) ? rcu_dereference(p->real_parent) : NULL;
}

> +/* These can point to freed tasks, so programs can only read through the=
m. */
> +static const char * const untrusted_task_ptrs[] =3D {
> +	"real_parent",
> +	"parent",
> +	"group_leader",
> +};
> +
>  static bool type_is_rcu(struct bpf_verifier_env *env,
>  			struct bpf_reg_state *reg,
>  			const char *field_name, u32 btf_id)
> @@ -6665,6 +6670,17 @@ static bool type_is_trusted_or_null(struct bpf_ver=
ifier_env *env,
>  					  "__safe_trusted_or_null");
>  }
> =20
> +static bool is_untrusted_task_ptr(const struct btf *btf, const char *tna=
me,
> +				  const char *field_name, u32 btf_id)
> +{
> +	const struct btf_type *t =3D btf_type_by_id(btf, btf_id);
> +
> +	/* Compare names, as a module's BTF can have its own task_struct. */
> +	return !strcmp(tname, "task_struct") &&
> +	       !strcmp(btf_name_by_offset(btf, t->name_off), "task_struct") &&
> +	       match_string(untrusted_task_ptrs, ARRAY_SIZE(untrusted_task_ptrs=
), field_name) >=3D 0;
> +}

drop this part. it's only partially correct.
task->real_name deref will return legacy ptr_to_btf_id.
This is known separate issue. Above hunk doesn't close it.
There is separate effort to fix it.

pw-bot: cr
