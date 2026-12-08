Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691423;
	b=Gwc63Ut5UmUeY6u1PiqYBHn47jpk1kneKXnG3kycYVkPLgnVJROieQil/iI5lli5VSD3
	 mxunpOPIh/5kJ9mAhqZyY2Vnih6pTu8QIx7O/a0RZlu8DdtuK660sC9uHS1TEw043s/RA
	 78o2blhSRXmC6WHTWGY4aXfT2wFMR2A46lf7CueFBzedfS0Ezm51qkEPmjhMOPs/Z+9OX
	 vW/Ashs3QgE27+oNzFvI+iqU5nAihOeSwVMaVavveRI5GDfD1t5OF27CPEWMiO+lvwthJ
	 otoMrl6x8HWKvRqprqROqppoySkNvOuoWJ+G01Zp7nw3E7tsO4j7JKcxKKCqHIFbU2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691423;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BbrURcTtAJjVpqjPbSWJJBSJzccHSGpFiqbPIwVUc3Q=;
	b=MhHzY+AyA2A44fODUevDlfA+8GjId1O93Nc0FoCsSfS3UD4iMnb+NnoQ3O+xhe/dP4XG
	 pg7V+Tc+Gqu7iYgWzOXuZ/imsd7nNkMqXadm3Fva48mi8zuCg7ZUPMRwAkPicEpM97puw
	 HtyQVIRnrvjYhPhQCIcqj8I1u83v/BxvspUtt5/PByqrRkjRTTsB+RkeNuRnxm1Jp6zpT
	 TvxKH1Ic9QKqUvciCyFijE55SA2TSHjbYZ5Dc6sDQL2odkPy3Hyw7K+VK2TXFHwxD7b+Z
	 HbiUjSUDljo3h8yDWWPsfrbewueT9la2hzQzcjcZVBzCQMpkQkf5fKY9KY6ndp1vNCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aU2K4M1I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA354606A33C;
	Tue,  8 Dec 2026 00:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aU2K4M1I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 588281F00A07;
	Tue,  8 Dec 2026 00:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691423;
	bh=BbrURcTtAJjVpqjPbSWJJBSJzccHSGpFiqbPIwVUc3Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aU2K4M1ImTyTkinHOn8tTAvJ1tvs3lAe/5oZuvHdUfi/tR68Pg8GZsOiy6L6daS6Q
	 BtJp7x8uQPAgoI+nvs5oXH3iZX81j2W4VnZ02vR89V25Agu5jKAfHqimd+jUPVkX3W
	 R3Ld5JKPNPn15WqrPfppO4C9ZrGIoxfdYL6juEq8hfI+BNkY13HVFWR/CFJuKzEjzN
	 g+1n0q0X6gv9s5kmIQrgGtWGRHFSJ8w6BBhicfy+zf/e/dXuH/gQHS1z4Ai7gFZRdb
	 E8HUhKEuZbPw3PbsbISTntXegQrwC96pcFfUmnfWvgKWCYpnh00A4ICHzRkjMtjJPn
	 CLGl84+8qAwnA==
Date: Mon, 07 Dec 2026 14:57:02 -1000
Message-ID: <bf90ea5e40dde3f000ac399b0959d228@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Changwoo Min <changwoo@igalia.com>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev, Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/6] selftests/sched_ext: Test p->scx.bpf_priv across class changes
In-Reply-To: <20261206053728.2026272-6-changwoo@igalia.com>
References: <20261206053728.2026272-1-changwoo@igalia.com> <20261206053728.2026272-6-changwoo@igalia.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hello, Changwoo.

On Sun, Dec 06, 2026 at 02:37:27PM +0900, Changwoo Min wrote:
> +/* Whether @p is the test task or its child */
> +static bool is_target(struct task_struct *p)
> +{
> +	return p->tgid == target_tgid || p->real_parent->tgid == target_tgid;
> +}

This matches every child of the runner and ops.exit_task() runs for all
tasks, so the test fails if the runner has another child alive:

  $ sh -c 'sleep 30 & exec ./runner -t task_bpf_priv'
  ERR: task_bpf_priv.c:141
  Expected skel->bss->nr_exit == 2 (3 == 2)
  not ok 1 task_bpf_priv #

Thanks.

--
tejun
