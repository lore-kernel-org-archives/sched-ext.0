Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484955;
	b=pTYCyvDdBe4PacSqIyM1DS3M42XvOgIVyMJXvJ2H2vphPkJkHVLQSrMeSV7qVeXaICcB
	 WR/+mC9K/FV1G/MG3FsD502WVm4u/fuEmW653f+vmIqVoNusDTBVGOE9D3ZSlBOBz+JlH
	 lK4RFI3YdG5QuZ1ov4J9FgN2fgKg5uLFbJ1K7ehXTB+alqQJ+tyVhpfUX66FmaqJtj/wQ
	 bar2nlbl2iQoa9giwFY/SpP5xAH2DXRUranrUbESS+y77EX1jhj/iQF15f2toBLDo4SGU
	 6vWeYiWu0HdxoD/y07NrqKwwCUc1vpfl4j+5pnzTeBuGWlRfTYlsgF0PrbGoeASLJuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484955;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=Mq7a9PfFm4a9SIJNhgtUfEWws9u5jDGj3q9DpS0IcRM=;
	b=K65532SUuCnI5Fzw8ydjZMOvJTKDRfBeYnJqmrPAoxQ9C5Jih5+48GQYI9OXdQuEPN88
	 vORswLe4o9uVvy08F4pWTVs+vZNBoSQdZgqHAbY/WBgzrngwYiiG52zLHAIEXkETdKJpA
	 MoWy2xIi4+jJNtGOBb0EbzrmLlUKXPGKs3llrZDZzDJCJvg98MGYLBoPTN2E8tz6pnh5J
	 wxqnuRtr2Qv2KVtLpVxqFy6FqUEQznzyjF7e4+FzlJ1YKbq1iA0SezqduUJFvkH97/2bW
	 4uQ0PJqQ8byVg4de9RKAbB7IGbmrUa+4s2ou1Wmf39Su3C5YPkCZRj2aj5wsweZ7r0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="JDZ/E62Q";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164EF606A322
	for <sched-ext@lists.linux.dev>; Sat,  5 Dec 2026 15:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 164EF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JDZ/E62Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796484954;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mq7a9PfFm4a9SIJNhgtUfEWws9u5jDGj3q9DpS0IcRM=;
	b=JDZ/E62Q9n/3xlBv/wZGZ/CgIJ/NwrGwTy6CPtgisTBOMDAZIxdbsb4qGt+0ok2CEy9rXO
	R1kniPW5go2AOSSakfY9tHn+eAuG6UTtXokgQQxkNOcYGCOprxet17eKwAT4u6/zINrJ29
	yrgQEngGJMsmhcHRpjn6G8I9yebugjY=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-551-uHHmGOFmNYK_kfmuumqXZg-1; Sat,
 5 Dec 2026 15:35:49 +0000
X-MC-Unique: uHHmGOFmNYK_kfmuumqXZg-1
X-Mimecast-MFC-AGG-ID: uHHmGOFmNYK_kfmuumqXZg_1796484946
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AD03F19560B3;
	Sat,  5 Dec 2026 15:35:45 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id B1CC9180054C;
	Sat,  5 Dec 2026 15:35:37 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 16:35:45 +0100 (CET)
Date: Sat, 5 Dec 2026 16:35:36 +0100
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
Subject: Re: [PATCH v2 2/8] exec, cgroup, prlimit: prepare for group_leader
 resets
Message-ID: <axQvSHPDwnJ2rH3z@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-3-mason@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261204233428.14861-3-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: 2rJLmzL8WKWbUjlQ4UAFSG0Klfx9Q2Dx_3AjcMZhXsA_1796484946
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 12/05, Chris Mason wrote:
>
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -3075,12 +3075,12 @@ int cgroup_migrate(struct task_struct *leader, bool threadgroup,
>  	 * spin_lock_irq() implies RCU critical section here.
>  	 */
>  	spin_lock_irq(&css_set_lock);
> -	task = leader;
> -	do {
> -		cgroup_migrate_add_task(task, mgctx);
> -		if (!threadgroup)
> -			break;
> -	} while_each_thread(leader, task);
> +	if (threadgroup) {
> +		for_each_thread(leader, task)
> +			cgroup_migrate_add_task(task, mgctx);
> +	} else {
> +		cgroup_migrate_add_task(leader, mgctx);
> +	}
>  	spin_unlock_irq(&css_set_lock);
>  
>  	return cgroup_migrate_execute(mgctx);
> @@ -3103,12 +3103,12 @@ int cgroup_attach_task(struct cgroup *dst_cgrp, struct task_struct *leader,
>  
>  	/* look up all src csets */
>  	spin_lock_irq(&css_set_lock);
> -	task = leader;
> -	do {
> -		cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
> -		if (!threadgroup)
> -			break;
> -	} while_each_thread(leader, task);
> +	if (threadgroup) {
> +		for_each_thread(leader, task)
> +			cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
> +	} else {
> +		cgroup_migrate_add_src(task_css_set(leader), dst_cgrp, &mgctx);
> +	}
>  	spin_unlock_irq(&css_set_lock);

This change in my TODO list, but for another reason: avoid ->group_leader
in next_thread(). I'll try to send for review. If it can work, then at
least some changes from this patch could be dropped.

Oleg.

