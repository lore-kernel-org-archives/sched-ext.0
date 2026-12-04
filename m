Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388847;
	b=p+X+rNn/n88Xgffar3HU6LlCFfbIv3Ak314Ptx4vIGxWf0/OUEiOhT/PuEJz7tC9zFMA
	 h30AlftH1kw8+0CVnGIOmIOHTdytbqof4hHsf9sO8G5oAl3qbb4Rk05jX8DJziRWiiN5b
	 BJFNvznBsoVKV6/ZoEYVo8XYkfVxeQwuNzuygN6oShBfE/Mj7UIEjoVMh/mczUALuZZi9
	 +xN859+mQ5wlZnyIslmFoKNn5z0gayp773mdDfPI1MXIFDkzNoHwqTPwPGZEOWxji29dl
	 ssQFu/1yepJhUcMN1dMyiN0R5bLJe54Aaxg/3IdljECiqz3UR6BHVXYEi/Bx1jne9Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388847;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=KOay+42NKfRacWuuS1mQFtz2U8S4Z8LQFmOKPW7QFMw=;
	b=PCwUyU8au149WAFZ/flET6h3r/Wm2J30w2WgbjO52mU9Xb2wgnKx/kaHW6/s11jH4cTX
	 cDFw9S7v5V6iiRcLChrkNYNcxSJ8CvMn8hK1sdEcBCYhjtO4HptJwIujRUSDiPzmn2L34
	 nAXsV2DYEXFQ8447tPqX9t+Y4ggbc9eWaYt1v7HFrDgT8b5O4BFWUEIO7LDjxCyW9QO/q
	 twTJHNEHO8htvDI56trxdcnspyBV6t+gBZ7JjUHQqOwJ61x0Qy9O8btKRu4YJjuGT/XdT
	 NQEmaPj24wTgbaAZZSFC3jXP/4gwtVxn5VG7rN7E3h+w+7ObSJHM7Db0GvLnW56DjmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WLC0aXKR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3685606A32D
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 12:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3685606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WLC0aXKR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796388845;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KOay+42NKfRacWuuS1mQFtz2U8S4Z8LQFmOKPW7QFMw=;
	b=WLC0aXKRiBGL1x3SBMU3428JNSs5plnU7ZaM+6/NUMIG4IWlRn73/v5crlCmkdg3oBD7OV
	xad6W/BMmZPZkPdfK/2BVjyq8gn+ZKB79Tsilf7HXlwe/HtxhE58cBYNHOH3OapFrjdpgV
	7QT/0bCMMyIBjK64Ye2PTHQsSdqK4aM=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-460-5vPyHXcHPriJuRpVytbh1w-1; Fri,
 4 Dec 2026 12:54:00 +0000
X-MC-Unique: 5vPyHXcHPriJuRpVytbh1w-1
X-Mimecast-MFC-AGG-ID: 5vPyHXcHPriJuRpVytbh1w_1796388837
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id F2E4F19146D5;
	Fri,  4 Dec 2026 12:53:56 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 4DF353003E8D;
	Fri,  4 Dec 2026 12:53:51 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Fri,  4 Dec 2026 13:53:56 +0100 (CET)
Date: Fri, 4 Dec 2026 13:53:50 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Chris Mason <mason@kernel.org>, brauner@kernel.org,
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	tj@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
	yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org,
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev
Subject: Re: [PATCH 0/3] fork, exit: fix BPF use-after-frees on task pointers
Message-ID: <axK33uJhPRE44uua@redhat.com>
References: <20261203200612.26376-1-mason@kernel.org>
 <DNBLK9RDUGDB.9IRD3EGPT1GZ@gmail.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <DNBLK9RDUGDB.9IRD3EGPT1GZ@gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: HgeJ9m8tdDy8CGzow6RE3xuZb-DwjJdDx45Q9YA3vPQ_1796388837
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 12/04, Alexei Starovoitov wrote:
>
> BUT the title is misleading.
> The kernel has the same bug without bpf. fill_stats_for_pid() holds
> a reference on tsk and nothing else. Then bacct_add_tsk() reads
> tsk->group_leader->start_time.

Oh yes, and IIRC there are more buggy users of ->group_leader

> > Patch 2 makes a released thread hold a reference on its group leader,
> > which I don't love.  If there are better ideas, I'm happy to get
> > the bots cranking on them.

I think we should move ->group_leader from task_struct to ->signal_struct.

I was going to do this a long ago, but was distructed. See the preparations
I sent https://lore.kernel.org/all/aXY_h8i78n6yD9JY@redhat.com/

I'll try to take a look this weekend, I need to recall the implications.

But ->real_parent has to stay per task, and I don't really understand 1/3,
even the changelog.

Oleg.

