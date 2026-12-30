Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599634;
	b=tW0MRUqgnl1yeLsLZqw+nXf/n7a2JcapMo4e9yTGJgVH0ovz+kn3i370FnRu4iqUxFLG
	 3vfqUcRKlaV0m6Dud22gcAJxqQBoE87q0HerniM0gz4rBPjkI+z32JdFux7rCaaduP66G
	 +mWAN0YbN24xnqpiuhl9zBOJVgng05nxBM358te3iJceLEOO/36emU2QHWPu5SeRMYiZ0
	 2V0q5F8NLU4bz17HUrLRRrana0WkeNzKv9LnUM6NnofjHSWpyrM6SWi76hE4TWOYqW1/7
	 TZa2UO6kYzWOvtZVDwS0qcS1JAgwU6G9ifpJ160q7FcOrUwH4AFFDViYIUaRaFqIdXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Status:X-Comparison:X-Evidence-File:
	 Content-Transfer-Encoding;
	bh=/Dh+PJbNJkvbCGQcc9SyXRsuYjgNanzQ0ET15bEr1dI=;
	b=PNXOdgspR3M02cEGYgvWmay1Q8kikbgeynyuRdXNpjKQlMnP1NmLLGXMQJ0iIfXNMY2o
	 OsEVdihvriv2rsVajf5tCQdRCfpntXN4Qu2lpeXYIIk+9yKE93cymrU4F8xXF+1bcWi61
	 TpzUdAyM8pYRayZr5KpGR4FRwK5OSSn0qdhFjcQGUZPD+aARvSZy9mHscZrD5GN4p6/7p
	 /R71pYfwgtpPw64yK7Ft7hIuyf0Xrlxr823QJ0SnKRkvM631KVlFohsTReaxojmbtH5Uj
	 qBE9dMruMrxXgJZauKqd8BWJJqmpS6kJm+YC84HeCjXsL+koEV01OMIT9zg9WP7kUEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8JnqzbB;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D05A1606A31F
	for <sched-ext@lists.linux.dev>; Wed, 30 Dec 2026 03:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8JnqzbB
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f22973cad1so3361883b3a.2
        for <sched-ext@lists.linux.dev>; Tue, 29 Dec 2026 19:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599633; x=1799204433; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Dh+PJbNJkvbCGQcc9SyXRsuYjgNanzQ0ET15bEr1dI=;
        b=I8JnqzbBiHmXIIAdsXiLicSh+OC9Cq99iZD/CmyALJVJmdFV/vlQwJ0j+iYVdkQ4Zn
         N3EXZIhCMmNb3zjglJ8BIlqF6IcS703NoS8ceJx41lBdQ9j1q35eYSoYDb+7UHrSmNgu
         6fVE36jFwzFZqSPJI3nS0wYc4kufU/50/kVpYMofZPxCh16VOTGhBbp5PK0LfmJpxRDg
         EOQdVHyxv2CFV6fY3udI37Je4hb8bMed9ndQ0NoB2FUPq4zCMV3ddxELPl/aJhCk6fFW
         ZDsBx1YxNs9vwInSszMr3q31Dt+73mripK85IvT1p4furmrEcyi4pqG79QIAqSjOYzi1
         +VHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599633; x=1799204433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Dh+PJbNJkvbCGQcc9SyXRsuYjgNanzQ0ET15bEr1dI=;
        b=2RAYgbPjQnW8+oqogklhXTMN5Amx/U1e0XoNF411ZBEaBlSiHXvnfbIZwAyjhefmMD
         zggiUUAoLVPtf8v8qMRqQ3stGJcufmljnrF2fopHFYqqD2OEealUFUAuKtL9jzhl6pxE
         8SCCFEu/fX5mlCJ9eraEzTg+8K7onidVLOQgdkQ4lgtlsfn+o2zRyj975e9Uqh0dVMec
         ySEI0LNxchfD9Fn7ZXkrD+5qgEWnkS6TsVututjfG+6OFdQQGsk5QSopMUpRpC0mIHHo
         YLWuSNlPc2+t2xpPFGDLdExcwmBEzqJc4zJHW8VMZu1UBqab2+Cc5O7INuk9wI+fSdon
         DAmQ==
X-Forwarded-Encrypted: i=1; AL+hErHdWx4D5BRDNyL4hJSYclYO8e1Ip2YamgKDQuotUC5hQQFmxPcml0vs3q4l/GwVah+eVhUmrMF9s0Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uG91oy9SBmytMW9MdIv1+EOwvcCTZlV81wKaGXhBbmtK2S6nq3i
	YFV6+kPOGbRaggUYyTurMm4c2W41SPNtYyIDocDPCURw1/SuSHspyxvK
X-Gm-Gg: AZFdTZc21dkr23YqBCjRXNT2qcIMgOXxgPJvcqd9dckHxyWubKz/53hKVlymFJH/MMg
	jZ3Ckcr9BTBD9ucskbdg9tvdIkKVfSnuWfShHA1MTtfaxbR8hurtVvtaoAItUCTXOTD09QqFZhQ
	gDlXqJzeuZd714f0oMfRZ+YHzjcN53DjWLPAriZ9Mexcaw8YhiVR3EYNAHNVsJ6l5elm2AMpwrz
	KXNfXvqbTIm0ZyIkZAWI2RCG293dENosDYEQE1BovTbH9EMnT1ksEX2US7QwguL5N55ZLD/iVAJ
	54oVs/cJua+yoGlWtZIgNEt8FoeLt42O2ar1imRxm64D7j2UF/uS87KWl2aQuf9RJHFgLoJNU7k
	8c2WvMHbqFaCeevq74te5cjZrOPt4jJ3wAP8Y6m71Hbqal4tX6epXThrrxkqIOuUQC2BQYiQ+b1
	toubOfpa3W8WojEFlXR8d3YcW7B52Igo33Lo822RSXlqC2goUr9s7NXaQ/GqYK4I6gCKdnIwtRL
	nimSf7DFt7WJn2yNWTxojnUuuAmjfXCS5jJrgIwHU55epZVCuf6aNTITufctRvRsNlZcBugEwSV
	slUE54L2t5OpEfAbKNzVrMpp9hF1a7YMit5RVbosfZRm9ZD1mpO4G8WcEmn+ROHES326HpcYNEz
	M6IpqVSrN6UMgpzg+vdaTm8S5/jkM7pO8GWNg0Dut3TDVEDYrNw==
X-Received: by 2002:a17:90a:d890:b0:3b9:7f98:ba1f with SMTP id 98e67ed59e1d1-3bbbb8dd4f5mr19873828a91.52.1798599632970;
        Tue, 29 Dec 2026 19:00:32 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm23454708b3a.0.2026.12.29.19.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:00:32 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: zhidao su <soolaugust@gmail.com>,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev,
	jserv@ccns.ncku.edu.tw,
	chia7712@gmail.com,
	yphbchou0911@gmail.com
Subject: Re: [PATCH sched_ext/for-7.6] sched_ext: Avoid self-IPI for kicks in wakeups
Date: Wed, 30 Dec 2026 11:00:26 +0800
Message-ID: <20261230030025.2946774-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228164716.15516-1-cheng-yang.chou@linux.dev>
References: <20261228164716.15516-1-cheng-yang.chou@linux.dev>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Comparison: nested SCX_KICK_WAIT from sched_set_need_resched tracepoint during direct kick vs outer direct-path mask clear — same pcpu masks, so whether cpus_to_wait survives after the direct kick adjudicates the state leak
X-Evidence-File: analysis/selfipi-nested-kick-20261229.md
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026, Cheng-Yang Chou wrote:

> +			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick);
> +			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick_if_idle);

I reproduced the nested-kick issue on 7.4-rc6 + this patch.

kick_one_cpu() -> resched_curr() -> sched_set_need_resched_tp runs
synchronously, and a BPF tracing prog can call scx_bpf_kick_cpu(cpu,
SCX_KICK_WAIT). That nested call sets cpus_to_kick and cpus_to_wait on the
same pcpu and queues irq_work. When the outer direct kick returns, the two
clears above also clear the nested cpus_to_kick bit, while cpus_to_wait
stays set; a later plain kick to that CPU then sees wait=true.

With scx_simple kicking on wakeup and a fentry/resched_curr prog issuing
SCX_KICK_WAIT, 2 boots gave 3 nested calls; all 3 left cpus_to_wait set
after the outer direct kick returned.

I haven't measured the later stale-wait delay, but the state leak itself is
reproducible. Please keep the pcpu masks off the direct path: pass flags
directly to kick_one_cpu() and clear the masks only on the deferred path.
