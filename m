Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484315;
	b=yd7/r6SNAnSDmCHv/YP6rDafPEUyjRvx4fVzrwVJalHf1coy7cg+5cw+O+EtMPsJ0vvv
	 ULdWFIQ4dDdb+Z11+DiuXi52tNio9jAtoTdCixLzeAZYCeWiTp4HwlzfVmZPxITaUmE8P
	 ezw9EyhyHHt3qH+BqdCze0mzQzElKrBVMqxmwy6ePEK9pvy4GjO4zafAf9JqwOAmVY+0o
	 Bw+zyfqnnkSmY/7QKbTryyFY9+Un+Hm/ou19UtxffLrwp7Ae4Wb/49Lbpx7jnBxfZiHto
	 l/YD2k+QjroF92FQ2FkjQThuyGRnL/qkDjIci2ilcnHP2yUDNQCIyYKbeagwHI5+4Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484315;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=fngNPZIZZPScAr065cJFvjDrKDS7IgBYPc5aDxvpCzI=;
	b=y5d3bprQpnVW02py9TyDq0zuzWgA+onTlUi7PdV3/Kmae0tlxDJE0yTcSsvaeY83O0I2
	 I7hJhVhET80IQzMp2RSQOcI+vzfKMqXQAlUPYvP2ERVsH0LQx4CC9dI3mgCuABiN2amnG
	 NYJbYteNXHlVSXujI3kl6aEli+6Gty2h6jplqxiHpUolPG2cP6rmS+zW4dkCsslKOEOdI
	 DC2n4qWeIaacrxSAbJT83a6R4hXwOlAoAdz/QwO9B2FuYsnj2ZlQZfpwlyxg/CBIifi+h
	 GJktAHH59JM0Pyuu2tFn/iLgnzT8jCipw8ZBq/2ELkQhXNqtXGh9/qeTDQsOftTKeWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M2vEyrsF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A21606A322
	for <sched-ext@lists.linux.dev>; Sat,  5 Dec 2026 15:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M2vEyrsF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796484314;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fngNPZIZZPScAr065cJFvjDrKDS7IgBYPc5aDxvpCzI=;
	b=M2vEyrsFX1IeaBqK3yKuunmARG0PldSjZ9yr5zPFrs2QJK2UFZfBDVD9wnZ1/VUEWWlKeI
	6cqYVS/TiB9mkOWbfM9YciU4O5QaU7iyLw87B3Fpm0TFOBh0Fnva0rZWhqznw39kW2Lg6k
	SU+n1VJ2XcOgZsR5sjDoH5WlUnqRwNU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-85-2-UBD3v0NNWi2aSOeBGJWA-1; Sat,
 5 Dec 2026 15:25:10 +0000
X-MC-Unique: 2-UBD3v0NNWi2aSOeBGJWA-1
X-Mimecast-MFC-AGG-ID: 2-UBD3v0NNWi2aSOeBGJWA_1796484306
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2C2701955D86;
	Sat,  5 Dec 2026 15:25:05 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 8A6B4C03;
	Sat,  5 Dec 2026 15:24:56 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 16:25:04 +0100 (CET)
Date: Sat, 5 Dec 2026 16:24:55 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v2 8/8] signal: move group_leader into signal_struct
Message-ID: <axQsx5oQQZVvd39o@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-9-mason@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261204233428.14861-9-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: mKif1AaB5KSyLZmKx7YPRHDmLxxHogiS7Z0RzD5W-Jg_1796484306
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Oh, I'll _try_ to read this series tomorrow... Just one question
for now.

On 12/05, Chris Mason wrote:
>
> release_task() makes a thread look like its own group leader to BPF
> programs.
>
> All threads of a process have the same leader, but each task_struct has its
> own pointer to it. The leader can be freed while somebody still holds the
> thread, so release_task() has to reset the thread's pointer.
>
> The fix used here is to share one pointer in signal_struct, as Oleg
> Nesterov suggested, and to point it at init_task when the leader's last
> reference is dropped. A task now keeps its signal_struct until it's freed.
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
This looks confusing, a task alredy keeps its signal_struct until it's freed?

> +void __put_task_struct(struct task_struct *tsk)
>  {
> -	struct task_struct *task = container_of(rhp, struct task_struct, rcu);
> +	struct signal_struct *sig = tsk->signal;
> +
> +	/*
> +	 * Somebody can still hold another thread of the group, and follow the
> +	 * pointer under RCU. So reset it a grace period before the leader is
> +	 * freed. It can't be NULL, as BPF programs don't check for that.
> +	 */
> +	if (READ_ONCE(sig->group_leader) == tsk)
> +		WRITE_ONCE(sig->group_leader, &init_task);

Yes, but perhaps we can avoid this? I am not sure, but I was thinking
about _something_ like below.

If this can work then bacct_add_tsk() can just do

	scoped_guard (rcu)
		delta = now_ns - task_group_leader(tsk)->start_time;

without pid_alive() check.

Oleg.

--- x/kernel/fork.c
+++ x/kernel/fork.c
@@ -773,10 +773,15 @@ static inline void free_signal_struct(st
 	kmem_cache_free(signal_cachep, sig);
 }
 
-static inline void put_signal_struct(struct signal_struct *sig)
+static struct task_struct *put_signal_struct(struct signal_struct *sig)
 {
-	if (refcount_dec_and_test(&sig->sigcnt))
+	struct task_struct *leader = NULL;
+	if (refcount_dec_and_test(&sig->sigcnt)) {
+		leader = sig->group_leader;
 		free_signal_struct(sig);
+		free_task(leader);
+	}
+	return leader;
 }
 
 void __put_task_struct(struct task_struct *tsk)
@@ -792,9 +797,10 @@ void __put_task_struct(struct task_struc
 	security_task_free(tsk);
 	exit_creds(tsk);
 	delayacct_tsk_free(tsk);
-	put_signal_struct(tsk->signal);
 	sched_core_free(tsk);
-	free_task(tsk);
+	leader = put_signal_struct(tsk->signal);
+	if (tsk != leader);
+		free_task(tsk);
 }
 EXPORT_SYMBOL_GPL(__put_task_struct);
 

