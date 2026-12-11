Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989700;
	b=ruxeNHzbQDzOKcEr4qq6D25UGNVWsQDsogCuCGc17dTDffnRu8pi2XB8SUDT3b+pIY0z
	 qx9yrHNTNy0qK38rFF7L79CM+SJTqGUlD1srWY1/VqQ4+8sJ1XooZ7jhj9Pxd4Jp/bEMu
	 P5j6ipD4AbB3+VKNKW+Vw6A1DrTo4ix0f+ZgNadP/jtLXRQSI/1UNhAe/TjW/Ntjp2cHm
	 QS7BIkCaK9kaMJh9L76rDRBk8gjjURoizgqnl3cZnv1fkNDcfBVxGqwgcrPXqJZo5uZWI
	 32gEdpEEpArwBWtx5fWZ2VXkaavhaulU2f/zgTx6ORod6uR21vtPGIUrlJ7S2YGwWcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989700;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=8KI3yGX4vjviAJZ1SLzk0xbeDMRvBo8Jp5BvK0nLO0w=;
	b=DMwiOSEdYSz/qvZuiy1RLYvntPIJktjb1jFcYfr+YDe787GSkicH2Do/Z0VUlj2zXva3
	 AZKS5zFek8ZRrDbcq/JZn/T6gmCTPx9AjWWX2M8Q7pgvMijEosiHT9reTxBgmKG+sqEWL
	 p7sPL1tM7AoqerPtwgXBGygdOxh7ijsHHyBAmRDL1KxfP+BVMRtVWW4rbIKYpQbwWMS0W
	 JnNOPBQ2vnVJcjCgfVwDkzqxCKaUCs1XkEvcSoKaq8i0P6gmQQ708Whk2AiargaeyUCI8
	 PPlJsYnRcFqZtJHmUiOUVoXAG2VmwdYlYKdvagpb4FjGOEwcIeVacAZ9OGNmijC8XAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRpE8QzX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9737A606A330;
	Fri, 11 Dec 2026 11:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRpE8QzX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 442321F00A06;
	Fri, 11 Dec 2026 11:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989700;
	bh=8KI3yGX4vjviAJZ1SLzk0xbeDMRvBo8Jp5BvK0nLO0w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=VRpE8QzXAy4BvLpZsLOidSNntrxnz3Cs9t9qUVjn5kjJJw3MHtjN2gVjHpa8PLKzY
	 O7SlpJ7NGUhS1NhvKSD8n1PuVmevFMqacm0KLSHOUDTemn0tzJaHWjAhDZcqmvq1IU
	 SO2b5vEU7+CKEEuyUsGiuvxiC9cdCMLcn5e/9qJ1CwrUZ5EOPAO7gipNWvl4Vd5k6R
	 n2+ZNS3HCQb2nyqqayhU9ooGWx4KYWlnXyYie4m6Mg2cPKbk6LqqYmsXHbjjTmK7vy
	 iYtkYiZ90ByuKfG4egECPxQGpauc6vGit+9bWsG/HAN08Ap11Al30QmXbNm7796dn7
	 tyvpFYCMNsmbA==
From: Christian Brauner <brauner@kernel.org>
To: oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
Cc: Felix Kuehling <Felix.Kuehling@amd.com>, 
 Rik van Riel <riel@surriel.com>, amd-gfx@lists.freedesktop.org, 
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, 
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com, 
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, 
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, 
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org, 
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net, 
 sched-ext@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261208195337.14861-4-mason@kernel.org>
References: <20261208195337.14861-4-mason@kernel.org>
Subject: Re: (subset) [PATCH bpf-next v4 3/7] tsacct: don't read the leader
 of a reaped thread
Message-Id: <20261211-bandbreite-ingwer-rohrleitung-c6ee8ece554b@brauner>
Date: Fri, 11 Dec 2026 12:48:12 +0100
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Tue, 08 Dec 2026 16:28:07 -0500, Chris Mason wrote:
> taskstats causes a use-after-free if a process exits while the stats of
> one of its threads are being read.
> 
> bacct_add_tsk() reads the start time of the thread's group leader. But
> taskstats only holds a reference on the thread itself, so the leader can
> be reaped and freed in the meantime.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[3/7] tsacct: don't read the leader of a reaped thread
      https://git.kernel.org/vfs/vfs/c/d11eae30ac55

