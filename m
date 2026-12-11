Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989995;
	b=ElmJ2FMsHE9WAusHYE++coEihoU/wFJXGrznFeC+0eljIJZuAFn4eolZ3E1maibjWJgF
	 tNpnQvg8XYQrXpq8qpfdZ2EGaebDoByJPqKFGQFVbCa8O/DcnVY7HU1F/Jbg6h7D8gbtp
	 P7MxxcpaIa9L8+uG+VYQketoS49QePamY14vu/rUjdstAFaI2Typh1dtO+W9gva3dSwhG
	 XHr1uQS4NAhEGlYDQy+cAmmJLHszsoqTEqwUDmQm7EoD3kORha3VjDx9NK3KzrhWCkzlO
	 N3116dTk/FKND5jYq0dJJKEFdC4jScpw1JSE/0Rl3rl7pJGP+wmLi7y7Um007Oxl3YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989995;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Pdy+2b4yREQqoRLiaMQfX9J9kZVNPoBPJZpGhUJE2mg=;
	b=vqY4bZ+5/WBjvgNEHPcY22Q41n0eRqdE2cEfrthEyHbwtA9DNeF3K3aZP0pU1Kqmz61g
	 LOXGAyeSp4CINarGFDhGOFDgYv9MtnNQ25IPOLUsAcJxKCeqWfnjgxkh3xajnodh78jB4
	 mwadBi73qq2WF9GrLNoOvdIoFha9ZkL/HAQKl5C5BxE+bmfjGGa6PZIjelZ7gkMVpBnev
	 EDOAC5r68KFTRCdT8istfKZ9K/4HBgzJRqN+RNkpyoFoDa0q/VErKbEnIHCgVQ16Hdiag
	 kxCFfwXGWc1aA2kAvalxTYDX5k6otzmIi9LUMCvi2QNOXrtSmozlZ8xfpGefXrD+KCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SOEM1/8T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F19D606A684;
	Fri, 11 Dec 2026 11:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOEM1/8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CB6D1F0092B;
	Fri, 11 Dec 2026 11:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989995;
	bh=Pdy+2b4yREQqoRLiaMQfX9J9kZVNPoBPJZpGhUJE2mg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SOEM1/8TgO/r8dkxhPCVdOxGdUcgrLttyFDaw/BnnfQZ/DD0pqSgJZDxGT5h25wGp
	 eyXnaj/J7uHEkrVmzx4v0uJajO6LGjzjjqFMd25MT5V7yls7mhQ98br9PZM89CbQm4
	 JzMoLf6feEc58Gm6rMDFcjTtB+t5iIg2ffEfP5lv/ESZwlzRyW9J7wIdeHmLNxO2mg
	 c2rrPGCjHF1cCF5EUXNeKke4PKSLkNpAPWHXVIb0EzPZZSZucSQyxvrxEfJ71+UMMC
	 ix0+irHbqD263iBf4rSBAfb9z/+fFz+kC/AEQG/H2wg13Bf1mMuns8Hw+VRuAMRmEe
	 kriNEoFUWOsmg==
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
In-Reply-To: <20261208195337.14861-3-mason@kernel.org>
References: <20261208195337.14861-3-mason@kernel.org>
Subject: Re: (subset) [PATCH bpf-next v4 2/7] fork: make init_task the
 parent of idle tasks
Message-Id: <20261211-minuten-pollen-dreidimensional-23488f2bbe9c@brauner>
Date: Fri, 11 Dec 2026 12:53:07 +0100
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

On Tue, 08 Dec 2026 16:28:03 -0500, Chris Mason wrote:
> The parent of an idle task can be a stale pointer.
> 
> PID 1's first thread forks the idle tasks and becomes their real_parent.
> If another thread of PID 1 calls exec, the first one exits and is freed.
> The idle tasks don't get a new parent then, because they aren't on its
> list of children. So an RCU stall warning or a BPF program can read a
> freed task_struct.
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

[2/7] fork: make init_task the parent of idle tasks
      https://git.kernel.org/vfs/vfs/c/ab9e830e9669

