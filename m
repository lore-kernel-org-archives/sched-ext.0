Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875556;
	b=dGNZQKVt+pX6KNy6wfvY34avGYrdl53c7SN0RQVxCZFSXrXG7m3ozc7lavrWYIB/O//t
	 sfegXANzCtZhwhnCNmWv6LAqZt7kmcZjnP8L6i47e3zxu/OPyMngtZdiT9SDsQ3nF6Ro7
	 MbzNb5U5NCCkcgDJ16lupA3KxsHuwXKig2C897TqaywwYaZMYrUPoH1kZ+jdQ6YcQnd2z
	 gyUw+L7nLOliAcRoV30VbUdQM2Eou2gwCYI7pdEMMJsub42b+go8fNSAe2dCoccmOUNP/
	 J8qfraXflXLjJlgT8wmHxHA6NX86Unfl3pzYBibXGgQQnly434nr9860qUm04pS7qDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875556;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Gzo6XbkXScu+PECscP52cJ95kveBNZh0FgXa7XU4/a8=;
	b=LF3RDo6q8UmISzCrjvbLcc0/CcS+/v+rHieANDOroMD7W2nWLlYzgWOKo83SfpqD8iyN
	 q4RgtAiviRj2ylJ3yOxlSEhG9IICV+Kl5rTWp1boQQMdG766YLS87iujtG4wD2gQApvWp
	 JpU0MqbEMGOYlvwV1cw9ZqkfvJQLUoVkP5aKfLrdPElxNN4sxqeUwRkWUB1sS2huBQKpJ
	 JdGpk33dEq8MsWjqOs+TwueK7deMDQqCh51RRQqiAWh1Ci5bQUMK3gFNAC4WINiOXFsLZ
	 rmNtMZhBo0oFLfntftofFTyzgfSltyQKIIV0s9XiDhlZphRKtw9YAxkp1X4sV8ts4rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2RyHT+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A69606C89C;
	Mon, 21 Dec 2026 17:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2RyHT+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E37C51F000D9;
	Mon, 21 Dec 2026 17:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875556;
	bh=Gzo6XbkXScu+PECscP52cJ95kveBNZh0FgXa7XU4/a8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=D2RyHT+SXb1N7iy15gGMAoS8OSteAxQa8u5uJnYHu/u8irsJ8/eJNKmC461Xg4y+P
	 1CWsSC9/4/hKC9EXvXYurxYkxvNbu+jfZevPEnneIKSFi6NWbChVVkyd8UCPqvqRyS
	 0wsnnLuAxsIk6R3e6aiJFyFLk4Fdyw3hNlsPWsHw4XXH6hx/yn5zU054UEooIx9iTf
	 epF/ldAAwfvI5n4FCTTec033RSfD6jU0ZYJ4m+VwCykrg7cLLyP6NGxM5JAvmf6ieI
	 mhw69diSDUd8QK0+SnOic1CPugL7XbjefN4s3tQR3VLHHpjicHk93075O4IwiSDmQ7
	 jlDTr0FUy1u5g==
Date: Mon, 21 Dec 2026 07:52:35 -1000
Message-ID: <17c89ee471151f3e739e882b5a1b994c@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 sched_ext/for-7.4-fixes] sched_ext: Keep the PM bypass balanced across root replacement
In-Reply-To: <20261221062229.4022841-1-arighi@nvidia.com>
References: <20261221062229.4022841-1-arighi@nvidia.com>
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

Applied to sched_ext/for-7.5-fixes.

Thanks.

--
tejun
