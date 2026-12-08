Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691584;
	b=AzeABHyXwXN5NcEIUBIJuzysH8NlKNm5ec6kAXw+5CZ+DAHiuctuUoDjNULODIitZGho
	 gRx/9ZmN0amGgSib+eSsZMzJ1Nzh12062wBb9q4qsXeeOEGgXwiBCSK0NX87rYiVs53Os
	 jOkWjSXKc6GgtjHDWsUWYCAIQBnhXSL2TrKpeZPwK3o6DMa/3UiJlE3DEATwViwknSmd1
	 d9/e/9MEsl+fB+c/OOrm0tyhbVLSQeZ9Rq5225NVVxhW0D8GPvJWonFqxOoUmDVwrWgO2
	 s0ol48A+9hiKNepRsRh4FAvVKKK5Ifwsoggc/wFxsgl6oc0M9vXIH7RLCqtKpq3Gq7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691584;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RPn1Iq7GvlM8i0ea5ocngoCbd8xYC8zc0W4gFBZrL7Y=;
	b=xXDsiJ/UuymhVATlYNyxj9GtbCjQSViYdBImiKgcKDYf6Yz4qB6adqqWzecRd6DQ5Qdo
	 C/8x0aan/QBQe0/1iecf0YIZ75ruQLQ+w76FsR8kPXx7C8sjCAt26RoPyKNRNU+Ce0g/i
	 lzL0nNuw+z8ZHrXvC35+3na7aj2oomNQWiJG+pQnnMwJLGYHWC97cQlr13TGa6nFEybgI
	 M3JDAiG8qBjmzpchMN7+mcbR/HAANoZXFeevHdVu39+M0hOYyDASw5tDaQBo+9qQh7/4B
	 L+e3iw9An9R1jYrmPa0g50d85hxVqMMB5jv5mT5YsTCtBMQCYR46oH2zDMBh84ID1gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eque/kLK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B45C606A31D;
	Tue,  8 Dec 2026 00:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eque/kLK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70CE21F0092B;
	Tue,  8 Dec 2026 00:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691583;
	bh=RPn1Iq7GvlM8i0ea5ocngoCbd8xYC8zc0W4gFBZrL7Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eque/kLKHvQtagMOpoUSuaKK1MaRlsGZV9Pir7VHD/wVUzkkMNqaG1g77MzrtHPrD
	 izHsXuFkbxP0HFD7sp4QA7GrMR//hFqTtW0x8MWXBgBg2K23KDuqdsSBwRHpAeiPtY
	 PXoTyTv7ZvlQNwlRr0OApduTj8SglL0FWbu1XG/App2t7iy0xUlQodCst2e8tGRmae
	 gc/9NGXvDeQeECnOD0x3xXTWzpMFZ7zIWQV5FrHWsdJPFldXkUhmvXtCyZUVprJZSB
	 d+Ap65NWrRu9G5ZxKMDc7vZOWzZ3WbuIUxICl62dWhZatk8T6gqhmBvJs/ui0ZKUAR
	 yTDHAgmiDzSdg==
Date: Mon, 07 Dec 2026 14:59:42 -1000
Message-ID: <71f9b91812cf1ad0ac1aa4068e921c48@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Changwoo Min <changwoo@igalia.com>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev, Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/6] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
In-Reply-To: <20261206053728.2026272-4-changwoo@igalia.com>
References: <20261206053728.2026272-1-changwoo@igalia.com> <20261206053728.2026272-4-changwoo@igalia.com>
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

On Sun, Dec 06, 2026 at 02:37:25PM +0900, Changwoo Min wrote:
> +BTF_ID_FLAGS(func, scx_bpf_task_set_priv, KF_IMPLICIT_ARGS | KF_RCU)

One more thing. As sashiko pointed out, can you also add this to
scx_kfunc_ids_no_sub_caps?

Thanks.

--
tejun
