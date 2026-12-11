Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989671;
	b=q/o0mUtRCFuC9fYAag5PPNeVBvRNxCD0RC1AZ6OCHExj5hT/n3HTOWcPe/bEl2b2cjYn
	 LOTYPLrdo35X7tjRfyIwc28sfVuOsChPn0HnnTpwchTiwh5wFTUcV79nVFVJPFUcoQP4n
	 uGqHpT4a5SzBbkvNNwgTQlrRFTCwNmjbcU+JA5aTHFJHzUzk241d8oIq/GbfRE/U1z9bX
	 w9r0o3vX3g7b7CLr/m+8kFjmEPWN+VvrREQf//sJLwG97Yy/BtjQ+v4nQQW7aqppAPaKR
	 nAgCZjojQ2FtY8Bp94HwtJXaPoSi54BPk1H4+EZdtTxfGB6WqoRaT8pzMES2EvrddYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989671;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=s4TFH11knC9hwEyz9oycyRsDMBodxkzAz+ovSMHh/Qg=;
	b=YCgZkFnxeejmC2BgtAQnCdZdZu75sYvGNSo+9gcFJqCM2zMiBPoTU+guxt6Ex3sH89wI
	 /Mpu9PX6vZnL+w7y9b/fhxiDk033VlhcCZLHjHTaC+cNP6mk9kgHNvhrncC5lN6j2Zw6O
	 hOTsp6/803JHLDt57LMGhMRIherWWJhU5YR9d6qoKNW6GZM03diELSl3kmOIWY8UCuuy1
	 +PFq6oFaPe7OzkGcFqSxFuWFmDtpxeCMSAngQGeHgvjVppKyBQpWwn8T2Gx4DM/FHYd8a
	 ajlCQE2QdKHT7UpRH+abod6/NoN5olyG+/8XiwUtL6H+l+VGTMMq6MK/Oj/iC43r+WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQLEwAOB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9B5606A31A;
	Fri, 11 Dec 2026 11:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQLEwAOB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4C8D1F0092B;
	Fri, 11 Dec 2026 11:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989670;
	bh=s4TFH11knC9hwEyz9oycyRsDMBodxkzAz+ovSMHh/Qg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mQLEwAOBDkS9GdEbl0HBHGigmJtQLvTnTYj0QQoWeaktMspwjiNvGqG1UZCvtCA8v
	 WLTtidYrudtKOwdEJHiFSn+hniTEnHF4+JXGSd7n+qKjGaitXX9YokcP3G+NJnV8eL
	 wQr2fGo4z4BfVOIGH7U7Eq5VbyZOAW2RWeoXHJ+0Upa+Y2Y/3QwL+22nkxcOkIfVyw
	 vJ+PwczAIT6YFHIRy27Hhvm6mOgw9K7qu8SZEtoQxfus4PjClGXUIDDwVAs2S0BEoO
	 AsITpYIRoGXzaS5wd+0t2CWqENWcsr4QscJWie4oXnoLie2fqlgr+sdYJrke6xF8fa
	 zVbWZ6ev/8DgQ==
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
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: Re: (subset) [PATCH bpf-next v4 0/7] bpf, fork: fix
 use-after-frees on task pointers
Message-Id: <20261211-umkleiden-datei-unbrauchbar-254586f81788@brauner>
Date: Fri, 11 Dec 2026 12:47:42 +0100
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

On Tue, 08 Dec 2026 16:27:49 -0500, Chris Mason wrote:
> This is v4 of the AI generated fixes for stale pointers in task_struct.
> 
> Once a task has been released, its pointers to other tasks can be stale, and so
> can some of them while it's still being forked.  Patches 1-5 fix the kernel code
> that trips over that, and patch 6 gives BPF programs a safe way to get a task's
> parent.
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

