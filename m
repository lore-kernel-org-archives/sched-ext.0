Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400925;
	b=MIFWb4d6FotSM1YmQeEUvxFFPlvKV1HBJbc5xWHl9U8dw6KWX8QEeAnoQqKoFf/fAp4c
	 KocPFLmlx23DzViXkdmE4vMrkhOj/VakgtOwBa4AwMXqd6OBhRb1lBIh6YiUrW33Ny5Z1
	 a22DsJoX0mZGoCA5NWNsIb9MVUH77WPShWn67U5oQHbnAMY0gkU4TvuvYHooqG3gVu5sZ
	 DeTSDyYqpW2ZQtPJ8EnEMgSzup5p46E+RmJw+tSxGumJbzLDZsvhmE/LD6m+AtYMl5Hst
	 ukfeFrVWzUihe3hmdB/aC4u7qzHNhO/kCekvY+gJJrLrYrdEbmGT7u0IZ1aXsCwnmEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z3RyWOZKScE2kBNw1ToiRBWTeQjP5GuwVdbJYV+c2mo=;
	b=u8vhLPNbAwfWJCwfMFM2ZuDvgEFMGQ1T7BgQBBMk2mpekW59srEfRkGGA6rwjVL9Rtj/
	 8iBstb2AH7TzCfgd14hzwvw2LHXAtnTmf0ijrEKCB5O0s6oZ+T/Lx0SPaXZRQxdMyrqT9
	 jYr60vKjI5WUJ3+LevGq6FNs2+ZLuPL629kxKbjbBg6xk0OKBTsngrnqWxTC+ngi84/6O
	 Nepj3F3egohZY1HONYSRtmVgvJF1N+JptAN93eV5ipUf+RZz7Dm41odYeAezO7yFqld2A
	 146W1qtdnMDGT829T5svB0q6t6OyzX5UG3/kGH4GwSzawxSn+Nvo3laaXUvVEPwi1rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szcB2Zxg;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F55606A32C
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 16:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F55606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szcB2Zxg
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386d1859e1cso1102863eec.0
        for <sched-ext@lists.linux.dev>; Fri, 04 Dec 2026 08:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400924; x=1797005724; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3RyWOZKScE2kBNw1ToiRBWTeQjP5GuwVdbJYV+c2mo=;
        b=szcB2ZxgcUid0p9ZtZoksmBq/LsmlZunY8Yi2xnBxcDn8PQxSPpmE6Ne6Cm1IjZc+T
         AkvSaXCE7Klrd7T+E2gY6R0s6MTqKKAcnbfJqJET02ib5dPoG9fv3yqwFpCMdA/EAMlP
         BAoPzdVyCBcdDusEoUdKTVQ7SKKHJ/VDY2sC+B+nM4+IEG1zDLZC7ribJFimOFaj44qe
         9Kg4EJtVxHBxbgAIKYn2G1Of4meEJ8irk1D2XXjBD6axFAWdQilOrjzbkKyoRLfQWxLs
         hNV8vj5+8ltMZS/7aUAqC1WRgdUQ+u3xWqCapqxlkrnkRl5r/9DA3z869Uacw+ir6Y5d
         nOnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400924; x=1797005724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z3RyWOZKScE2kBNw1ToiRBWTeQjP5GuwVdbJYV+c2mo=;
        b=fDFKjknz5ADmEIqdQyNdnFJhMHYEhBo9LExFy9A9CsWk3agOTs3Q1pg11cc3NsRc0v
         sfVgQdK+COW4TRzXCphDi5OJpQU0+mQcqcDTTO/aQATf2GEh7iEgQEajZk3a6BMqiFDm
         h5mQFzScBPEB+f4/AbrA4iGz8sIjTSVlwAM1Ys+BfCWaVMkEI/uCxT+eTzpFpyBLIBqT
         VxrAck6JC/xYxzrqeskI3mmFKKOg/UW8LnKW1V/3J/zBrxZB26AfVyaXC/DRqzWS8LGz
         qKyk78t/zj0DMi1nXfFoJw2lGImTjlUkvsjX5+dJ9dWunqGTcsRBBEh9z1++ZHNr4Niv
         WJnw==
X-Forwarded-Encrypted: i=1; AL+hErEiZoEIeXWFqWKqkT1Dop9blea1tmDxO7bMvNnvPAAalhG825BObm/wW/DApLBZTw0MV2HISipfv9Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uFAFCB6bRnyqcY1WA6R0TnY+lzsaKtw5E1cd6RsADK5iR3pKk5f
	ZnympI2UEdFMHHAs6bfVGf27Mj2Kf648f7KqFi6ZTBkg8WbWmJcNZdGg
X-Gm-Gg: AZFdTZdN2zA75G2bF1/FIqpnbn2OuDztdrIc6RexshzM8MkePHVg5Oy0tJug4IlyV9j
	TAvmND6fZkEVdGK/86ruxBnHmWLXmItmvF94gLFGlsXXbiGoxQ4nkFLi3Mnk1uZ2gflTIyl89T1
	A5wr8IBluZuXGmwxbfGgjEp4I+4ZvwldnqLPeEtbNvA8VXtGsVjV7HV8Xozbsi2BgDmG8+7uPc4
	sGJi6NLVh2/Uv+etpljWMILzDHev93fff2YOIR84gcCf5eptOQLEqPq66t4QN9VWJrDrG05WRt1
	Sphn808mw/JMOHm+CyFyMH8mr1ztHKPAmk30aOgg+/q7BV1KF/SAOn9+owvx23DhJ20ozRWHXVM
	LG6MJxfyr0IKbxDY4iu4/W0ubxGEd6BOW00YdfcbXeXBiGDU5ulhSDgspJa+xT3A7mERVUDpZh5
	wv4FmmLrluq2oMQwghOk6D2OHFTTjkQVFjX/mbFlYzSN9o/c5tfLYWdQO27D4jwjQFDk8630RjA
	Z6+5aVcNoS650OjP6CLeOx5sNPpIb8QDA6e2PcjMfm3Rr9u/ZwE9ch0R58MyhNHERlyWY7sGQ9p
	saeN8U7j1HIESE4sFcZEQJKu/I7K2ShvJPE7d75OmD5rRu1oCT8bAFHeMHCBLQ+aqhwz
X-Received: by 2002:a05:7300:c00d:20b0:385:7045:1736 with SMTP id 5a478bee46e88-38742da913cmr5610275eec.19.1796400923668;
        Fri, 04 Dec 2026 08:15:23 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm14258769eec.18.2026.12.04.08.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:15:23 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Shuah Khan <shuah@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	Hui Su <sh_def@163.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5 1/2] sched_ext: idle: Don't stack a sync wakee behind a higher-class task
Date: Fri,  4 Dec 2026 16:15:15 +0000
Message-ID: <20261204161515.598479-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axLiLhjAB9KwpVjp@gpd4>
References: <20261120-scx-fix75-v1-1-254f782ff9b0@gmail.com> <axJk5TQEcU73dz8O@gpd4> <20261204122324.579433-1-hang.zhengyang1010@gmail.com> <axLiLhjAB9KwpVjp@gpd4>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andrea,

Thanks for the explanation! I'll drop the patch then.

Best,
Hang
