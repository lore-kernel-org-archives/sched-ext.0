Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574496;
	b=UlNUugDdvXd0f7TN4njaVgyrMpq9ozJ2/HTQb8rSUVP8Ow+DsHNpmWII1i9uyhsOoAqI
	 HeKnD+tkqgZDJpNpju1LnsedRSb/718m2cnADmphpwjYR8rRpBWYnx68fBPqQYue17gk9
	 HeGDj3n231n/dzUZVrkonir5rKoYwYUO+V7od2roA3iE9wJs9/Ne12LfIWvhhpa9NN97C
	 0O0EtP2B4XPgOS8p01uH4JbqDICp9Hz3m0je6V6Z73B0vRTLbB9Z3QFGB5dyaqRg3tMfF
	 MqadqIZPUn+Ay9TQ07pBmiuqBKaxJ1BXti5mXJmbj91rBzd9ZRYrO15osA0oi3S4NgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574496;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=E14CSgIHnZTfN7sY+29e89tBrkJralEXz+XwKpdW5JQ=;
	b=UwNV0YzE53OZ3v0WrNQJdZZQUI1lZA5sUMQCAdRfdNXpqONzsQZYgFNSpaVsF5TaqbWR
	 Dx6LkpdJkD5w80tVxS4+Be6qIS9ymaP2+xvY+nooverMSe/G6nv8smycDiIUvpcIwOkhS
	 0B5/LS723FyIxvIdkt3ZGZYs9umjDOdsf1rME2/qsNboGxL+Dmgn/huaJd3BCjfmd7ePf
	 UKMJ7zERujpIWQnECWchjIidsTwXWIzKlXYaiUm2PfazXXIub/e707/HpyYKdrMrZdIbM
	 8E7ZXdQc+m8irs3b7qkGlmqT6+8U9ylX+Xe3CpOZaqZDFKVC1mEeHN4emnJDErL0yCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hecg8G2G;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17F4606A31F
	for <sched-ext@lists.linux.dev>; Sun,  6 Dec 2026 16:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A17F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hecg8G2G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796574494;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E14CSgIHnZTfN7sY+29e89tBrkJralEXz+XwKpdW5JQ=;
	b=hecg8G2GeS4qDlldXuXEUXPgISo7aol/H7IcFe4fIPJkOHvGlR5h58o/Xi78A4IGJyxFfj
	25dXj3J0kk37PO1w+XJpQk1qOMu+FM5WGrSUdGzXq0I3PP/gVLXX2FoBOt8AusChenTS6b
	PzqM4T+M9SrOxtMtsbZmHK/v9Kp6klc=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-492-MGmN5zUrOSappdr-w9eCuA-1; Sun,
 6 Dec 2026 16:28:11 +0000
X-MC-Unique: MGmN5zUrOSappdr-w9eCuA-1
X-Mimecast-MFC-AGG-ID: MGmN5zUrOSappdr-w9eCuA_1796574487
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B54CF180057F;
	Sun,  6 Dec 2026 16:28:05 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 2FC281955F6D;
	Sun,  6 Dec 2026 16:27:57 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sun,  6 Dec 2026 17:28:05 +0100 (CET)
Date: Sun, 6 Dec 2026 17:27:56 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] introduce signal_struct->group_leader
Message-ID: <axWNDGSeGWIQCV9y@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axWGOnzsTXMjcyRj@redhat.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axWGOnzsTXMjcyRj@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: TnGjJSGvhK5ovDCZW3-qrBx8yw3iuS-HIVQkihasaRA_1796574487
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 12/06, Oleg Nesterov wrote:
>
> NOTE! the patch moves cgroup_task_free() from __put_task_struct() to
> free_task() to ensure that signal->group_leader still has ->cgroups
> even if it has alredy exited/reaped but there is another reference
> to its sub-thread which keeps ->signal.

Forgot to mention... Of course this (and possibly more similar changes)
needs a separate patch. Again, we should update the current users one by
one; so if/when we change (say) bpf to rely on task_group_leader(), we
should check what else should be deferred to free_task().

And just in case... Granted, I am not sure this can actually work ;)
I sent this "patch" just to explain the approach I have in mind.

Oleg.

