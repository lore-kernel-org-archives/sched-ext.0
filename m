Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565484;
	b=PtyCxEK4jcOFMmrKAtXjWteDTnhgrOE7Hd/29QgkUCtpEZCA4LaoPWaPEr6pcNkvP7Yi
	 Nzan/ZotS6h1RqkFDBdbMlEuFOd4vbIuKkn6hxcCkdvV3GIHm4qJKkmXytdwZSLRlkmhG
	 Fv38GRHa5il3kIMSkpCxBMz7Te73xrn+gL3wZ8N4CHpe8knRzZ8sK9SNgGvcBJnx/wrTD
	 awwW1fgTDK3h7aiBpKgJs65gGnMk/b7nqqbKyu6hkWIS+26nTUioDxXnY8ausbGjs8BTe
	 Nnf20AqQCnwFdhvPmrYaD4nSbOtj0f4gRCDA7bWwE4mKoteQYgNBMnphvp7mKDrv8eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Comparison:X-Evidence-File:Content-Transfer-Encoding;
	bh=YqrD/SdYS8QeNnem/OvtkXugBBevUFDEl35p5FkUYTM=;
	b=4seHfkJq/gRqXVpJLDSwZfL3kmILdCz2nOBKofbBEMxEs1vlFwh5FOhi1Q1XGYIetHdm
	 TJHVmn7M2pSeo9RC3HRCnrd857c8mjzCN5Woj//G2PxvBC4eUxSlxep0B6WPV5dRBg5QP
	 0Jv5RdT9dp1O+TdLe8WUueYr9LQvaHLqF+/uvsrQMANacDkpx3brogT9FLcTjABpXXSAR
	 wogWGjsCXUo5Z6NUFlA12q/mNkMucOJEWTmRFAzkX2JDcjcbtqV2sNd1h//UK15UhpQZ2
	 +na9EPetYgNnjpnJx4hkVWcvygtlQX62v2Vk1xb+JZEvFx0hwE/lB0kuY9SfbqiHVBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y40bDW8o;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A87606A32E
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 03:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A87606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y40bDW8o
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1066375a12.2
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 19:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797565483; x=1798170283; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YqrD/SdYS8QeNnem/OvtkXugBBevUFDEl35p5FkUYTM=;
        b=Y40bDW8o0a/MMbgxc7TrjW/ZMhhd74zWhq6llSODBHzcfBCBsP6htB880HdxciLEki
         Q0q9xXCdhg6TIj/ObaB8+Xgg7Bp/OsXZszPr2XRn828UELChvAcrJIA0dZNR7sO6iuYw
         WVdYkjiXu9yYMUaIeijL/LRLHIJkq8xzwd9/WQhG946rbsCpnDp/LpDYJZnnmi69Fbiv
         3ZbgLXR66TM+csJ4CbXRvQtn1dVRLPB7wYRg8UZ82imlnxEV5j4EiyBs496umkMlbNCh
         3IJ0IXNQntbsjP/6rARHE8QZztm4rqLJsiujseKjeJGT7Rvl8nriRgZyiugpdYeHWYm1
         Ei6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565483; x=1798170283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YqrD/SdYS8QeNnem/OvtkXugBBevUFDEl35p5FkUYTM=;
        b=zfCeLmY/YkG6TTp9FFoBL81CzVpbGd3IhVmE5otgKC8AC59MS65Xhbdefb88BidFSx
         M6EXXm1ldqev8Pc9RNXp4g2oGxjesriaI34Qh+eWAkPBMsBnHBVX57s9uDaYeuw+ajSd
         kVOs8P1CcWwhbLSP52j59VGt07IO3HViLbK6KWcqZtw0iRveqMxinD5M/VDszqtdMsZo
         4R/QsXBuLd5jjFi177EJY9J/cnRUr7J46JZJ9Pcu75tP6KNpfhAJvUrI7j98xQuf2TKn
         oMRExi/ztobGJSTyBGIFm4G7UapWOB3mc+/EB3OhEXRR8Db6ugLv5Vv89uSd1AzJTPgv
         glsg==
X-Forwarded-Encrypted: i=1; AL+hErE6K3IOp5DG3gmUQiBch7aHsMwvvnI3HoQYmtEZtQptbQGuTOVOaBrZ/iVWs87F2ximi8kaNN/QkHA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFS1Dm8NGIyssxoLgGSbJAIx+kQ9OiwSjhxiRaEHuWDwc9bXt6C
	jLuyDCCSpdth0SUZt3MoikjudrDP6/S/0ZADvt5KQhp+2Es58DAHbHFF
X-Gm-Gg: AZFdTZcVdoLJTqcJGKUxqDA4tidE3qO/IqybnHJFs0h576pWpQXGiMDO38Hx5Vq1zMH
	N2YH5d2gtxjZIubVHX/N1gHquT94XP1v39qWFMTUXZCd1eQVhGlIGewIvZiENgj83pmJj73HdUy
	/3UXU/ZILmqZV58M+9i1+LCHJ/M6ttwac9UUFa7XCnxpHWhf4OWpWJx82defKzNrWYzo5613bvH
	6EN2bqgXw0ViwfGpgrNsPfBzPAlGDMwv7Cz1bodvNkh5VWz1pqpNpxkHDvUs0z+izheNyaxkbUT
	csMzLVytJONeji5w5K/HOsaYQxpf5L/H2d5FbxNbCS6/oMRXogHNMVF3m+okJOonhn2Gb6kzWf1
	ys1UufqnEQsouw0Mj59J3xL+d47hpj/aJMT2ApkaXwPciqD3gpngANXzhuSZ45cjXswZN7dqLkA
	fpbPP+jfA8qSms64EEs7lK/ohE1Vcb8zy8GsygjKiQlRaqCp7Qd1P1WURi1DmaXiEyYeCkxoOiv
	Plr/9HRMmpkJcqxNXwQIuMDRs3BuhsgbtDkeivMFjoAaa+P7e3bR4viQY8rdCKkQsAPDl6X47eJ
	QKMpeFaeJ79L5pwg5ZLevynOVc3o9altz4PFN3wsrDzUOP28f5du/SO4tPIyqWK9wQfadwGDAOE
	jmH0mSer7lOTBHYDgTicRf9jLRdLR
X-Received: by 2002:a17:90b:4d87:b0:3b9:2fe2:2bb with SMTP id 98e67ed59e1d1-3b96fe7d194mr3401078a91.31.1797565482954;
        Thu, 17 Dec 2026 19:44:42 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d5786dsm6349997a12.6.2026.12.17.19.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:44:42 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: zhidao su <soolaugust@gmail.com>,
	peterz@infradead.org,
	tim.c.chen@linux.intel.com,
	vincent.guittot@linaro.org,
	sched-ext@lists.linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Fri, 18 Dec 2026 11:44:37 +0800
Message-ID: <20261218034436.1221943-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayPjyQ4cCiAp3t5e@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <ayKY7iNsNdyvJZuC@vingu-cube> <ayKdfqM1CY_RKCeT@scheduler.schedules> <ayPjyQ4cCiAp3t5e@scheduler.schedules>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Comparison: throttle-time snapshot (root cfs_rq) vs post-placement final set (root cfs_rq)
X-Evidence-File: analysis/v4_lag_snap_final_20261218.md
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 03:21:44PM +0300, Kayra Cizmeci wrote:
> I don't think so. If the original set is kept. And again, if I'm not
> missing something.

I measured that this time: the throttle-time snapshot against the set
after tg_unthrottle_up has re-enqueued the limbo list, same tasks, same
run. In 25 cycles the final set is never the snapshot set up to a
constant shift, and the relative order never survives - equal-weight
0/13, unequal 0/12, e.g. [-148899, -163351, 702750] ends up as
[8411, -1870, -1870].

That corrects my earlier mail: I wrote "back to the original set" holds
for the equal-weight empty-tree case, but that was reading your
walk-through, not measuring it.

I measured the empty-tree case too - kernel threads on FIFO, root tree
only three test tasks, nrq=3 throughout: 15 cycles, never a constant
shift, order survives 2/15 and 3/15. I haven't swept the parameter space.
