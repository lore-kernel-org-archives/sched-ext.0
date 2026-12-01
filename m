Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088288;
	b=VuuThws9JjVGuydcUzplXJOCd82w2N2iGeBJpZN4jlBMY6MhRWCkXnkmtgqk09A9gA6o
	 JPjBqiXxaBXPnPf728Wlj7pKeV3PxUBGW1xqKkAh1EdapyoN9bWyAVqFvK2IW83j/Ozx8
	 jfmkM7ZCm+4nqQbIOJ1TNTJIE5/LdAQjNvK0Nc6P9brc8tm4BX5OuA0mNoFs4W93so0H/
	 RuvanoR5H5YcByrogosHg3sIciUPy0SsaNv6eXuqt0s5irNfaSF3asY99kj6gvu5KRILg
	 GVWMWUPPvgH0zBuFHFo04Wfos7CRakGCll65mUJeJq0Q7MILHIXLJ8ZF+kfB4HPITFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088288;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=60a0/HLjQTWhu7YxyY2UEEVoE9Eqcv8bbTKkNoYxrVU=;
	b=FgTAk3EvCipB8c2mnac0SbP3/ZFRafgT4KEiqGZN4V4uWV6ICRm4DF/UGzeXomCWrzBs
	 j4HLWr2uopLmZnVMJzhTGECIff78+5TAKCXVNYDLhnvxSxtLZcHYI6Vr8Y4YvKHNm/lRY
	 AnuGScHfCbzJy3uh+6qL37OsDvgM5IV5c3ZU97z0eBzAaqmjR/RpNBAR+8xhBXrRRwu53
	 hRRTA9nYG5PG0dHfElu4sdENkytXq+86CiuzSiCNb+dE4CK9l2DBh9K134s2jiy/sRpvw
	 zlLEgcoBzM+j8FpxlYbTey2x3DncuZu4Mj6nJ5Q6hK37hx86d8dnzptmfi3/LCwF65g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bA8/qZsz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B47B606A31A;
	Tue,  1 Dec 2026 01:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bA8/qZsz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A94C01F00897;
	Tue,  1 Dec 2026 01:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088287;
	bh=60a0/HLjQTWhu7YxyY2UEEVoE9Eqcv8bbTKkNoYxrVU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bA8/qZszKipJystZ5/4s3AyCh8vr5g0LbJNjKnDkwSP4yLz743OMvNmRG9vz4JuyF
	 W1zb5jWiOuDN29XAdTpx/qQEi8CfPCaAocGLrbRgZlPEQs8jfhldKK40p6qfcq+ArY
	 sUVHO+rFyav49OWUxc5XvlzpORKdZTLogtkFleEyrcoQej4x1z2feC0gxioDu4FH8a
	 pXsHZ4Dl4gRsHs4/GcWElH4Krsz4NqBsKMe5Fi5ve0X91wm4i8r+InwFLKZLoLY2EO
	 tWKNNMyoGa85JPEto4ahOs+AVriYaAtS0hkPl8P5bJF4U1dWiA1Jlg5SV2gB3ZnfWq
	 zhgheY7SCdLiw==
Date: Mon, 30 Nov 2026 15:24:46 -1000
Message-ID: <3989d0ff243e75c315cdadbce82b3a19@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Kuba Piecuch <jpiecuch@google.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 sched_ext/for-7.4-fixes] sched_ext: Clarify ops.sub_caps_updated() context and intended use
In-Reply-To: <20261130173531.340393-1-jpiecuch@google.com>
References: <20261130173531.340393-1-jpiecuch@google.com>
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

Applied to sched_ext/for-7.5.

Thanks.

--
tejun
