Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403898;
	b=FMOszSQ0w/d5NqQpAauf5wIGhJH0JkdH2BXhfAGrJKh7MY4FOjBTSIxbvw63sZuYYOd+
	 eSEoLTl/i7i/Ideai8DLfYfEKk9Hi6ekqDAlyw8cA8a6Z3RIuZVFqGblioQI6+Pfhpo5h
	 H3Bi/4F0ItS/GrBR//LXZZXw3/Wl+qwonB0/mJpToZwdNTk9kLfMMTSHtGuwSnT/NntNq
	 pOZiLNCJP4GhWyr1iqk/fzBhY9zA1xJ8uVdmU4DWhQmnSmE/4ZBV2YSupgri3CTzFmxpg
	 J9TxUFFMHALxL13ONTwPJLLUasl5UhqL5HII54I7n03MD1LaTQervMTdTkydp6ZcFQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403898;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yGlNaUkc8osg5bzGyuTLI5Q6EgwmaozP+sFRBhSdJuY=;
	b=tvPriLYmBdSVaikbSgeZsutjgq3FUy+btNA18RBHeQZAPMsMJ67WdMpVogIOdSJh5VS0
	 U9Qd9hpbQXzTQBjDC8V1n5+K1aHt+TU1V5dVy0fjNNPJbDLr39BBjWfqiGJ/Q4qKaYKIZ
	 irHS06GbVJU+ikFEr2RCGl2l0djYNuI6bIkDmsoPK8laMFSIK0JOe+oaFznObw4rxA8qp
	 nOzTembH7lqXvshBihBSbGLbupT5u1YYvV41J/A5jFs6TZ2lc7+FQ+QrnAZ/HdfjBergq
	 Md4o8XkdtCqQsPdNO/W7Vz5bIhjrkJwbrjGirAJsKeq/unDKXSvOACVQhtdmqlHbC4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEOIekAL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0935A606A322;
	Fri,  4 Dec 2026 17:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEOIekAL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31E51F00A10;
	Fri,  4 Dec 2026 17:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403897;
	bh=yGlNaUkc8osg5bzGyuTLI5Q6EgwmaozP+sFRBhSdJuY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DEOIekALU11L6XTHBsBmXC4srSGUrE1ZmIiHeT9BykZmbITIc+wgTlC7OgUVwjrd/
	 ekHhM8oraTXXSn0eMefYwEZwxYmOGR1wEpjo/mbRdgW2M6zbiZ4whwJOIXbugANN5s
	 IaBh0DUlNSWCt//VPd9/eG9AEGKNojEKzA8B+qbC/kZvIbL+c2hA/l+O9pvHeiwlsm
	 RbIaQCm1Pghwx9rn7GmyQ0ElOnH6Tu7LRSQzQst2/ThJYm7J4eBNGOOObFnqvPNjLC
	 +ydUT9lWBA/ELlhYevKcAhhEueol1OjzJHS6U8mbmng5ZToukvliypgJq7daTmy5AA
	 RS9GFeVfaK7eg==
Date: Fri, 04 Dec 2026 07:04:56 -1000
Message-ID: <34231a88a948bd4a17f8bac7738f4cef@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Changwoo Min <changwoo@igalia.com>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev, Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/8] sched_ext: Reset task fields after ops.exit_task()
In-Reply-To: <20261203045618.982539-2-changwoo@igalia.com>
References: <20261203045618.982539-1-changwoo@igalia.com> <20261203045618.982539-2-changwoo@igalia.com>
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

Applied 1 to sched_ext/for-7.4-fixes with the following tag added:

  Reviewed-by: Andrea Righi <arighi@nvidia.com>

Thanks.

--
tejun
