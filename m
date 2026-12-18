Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598409;
	b=cp6/M6+JCTIy+Tsm0hOSPvPOCa68LrYcCixqdnDqUIvBhXYV5htdz6D87XRm3LOj5oIz
	 LtY7TBwgZWBgK/TPnf5GLzPQeUXA8dUnHf8aOqYPKbKCbDWt7grh4Hx+0v8jnUP28eAfW
	 uhYkBLSBWT/G90A/51Gz62lCKIkWbVUbuBus1GoYCK8Uv4rJtx4MMfAkt0kC6SDpez7N+
	 JRZ/NqkXmUG10//i20JiZOP0bJNW/N+iiXnCG/ETki2QTbO86yXwh5LUGLvo73hBA14mc
	 0PxlmhmRwCuwdBs+oI5hYJGrt6ysoO7dVaACVG1oasRqnJ1Fy9VzzkgwXFV5S8N1wnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598409;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mGAyirH0U3PVl9LMgiBj+6y8Jav67moHO7sO8CNC04s=;
	b=pI9T3+e+8dry3IH+oi8djceNnWxly0uzFNXGCCifyvQT2H2ZLf1/X/t2NXEmZlCCu83A
	 OsNOd8Riovo+myU1yrwW3AZQEYlwlUu0CtjF/0ZvHJ4MRFjbV2DHcP3/F8Ps9y/XLw7vc
	 xygRR942nFGY8SWl/ApYf1qw5mNMBqgP41w6zx/unwoCBTbx7pXS8FiFpxEDxLt+mfrXh
	 gSGNQMtwurkX0//JrhqaaBluTfQr8p9CtsPJEIDklCCoY8GjRriQez98jtOUOWlUCgLcP
	 RYAaqqzfl3BfaNtDMyCgXO3fHfSmpESimGDyct8PY0fT81T/Xu1vEfO1UFWzKEtN5nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyTPQ9N3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FF0606A6A7;
	Fri, 18 Dec 2026 12:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyTPQ9N3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A99401F000DA;
	Fri, 18 Dec 2026 12:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598408;
	bh=mGAyirH0U3PVl9LMgiBj+6y8Jav67moHO7sO8CNC04s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VyTPQ9N3AIv6+K9eLSF3LVF2Faa9FfAVzxbLJIEx4pZ60YYpQIN3KUhsbBg3RO43P
	 os3tS2hMPohTCDXj1zRQ8/qvUBtDpHmjZWHZHyiUl/DsjFWSIhplutnP6miOLY+Ptd
	 elKiuY89F4dHsqpXBUZUX44k9P2+esSiRY9d7fLlguBFvZcpH520Mzr34GzTuYupOA
	 h2+M+Mlx+WOeY96fzuHZjmWNTDJAcEh+af2RZAtICeEbi61BxI1KWHImc6wqfSaX9B
	 /DDQH8t5vlMxDZ5FJ1qNf87PTaNokXW34PrTIX8s7ihENiGc8F0AcjEGpnfpoKqSNC
	 E6f3crUH6NsZA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.18.y v2] sched_ext: Skip put_prev_task_scx() ENQ_LAST warning under core scheduling
Date: Fri, 18 Dec 2026 07:52:43 -0500
Message-ID: <2026-12-17-1-daily-reply-0025@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217164208.3710940-1-jpiecuch@google.com>
References: <20261217164208.3710940-1-jpiecuch@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [PATCH 6.18.y v2] sched_ext: Skip put_prev_task_scx() ENQ_LAST warning under core scheduling

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
