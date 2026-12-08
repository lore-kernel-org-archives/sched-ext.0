Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735792;
	b=rEEGlqv63SX3oc4dUJqkLmV0+VuV7cfbG3AdybmCrJGHEqZXAYs4+AQtcvNd6Bq1AgHf
	 xc/9UNkhkq4aKFqG+/JpAIAemB6cVG7dLc5q3oOsC2sqNYxfqhHkxVPCkzQaPAnS8VWfG
	 ZRlc5t40jLkjZJx+rvyCbGyhCmzQ6CakUgOh7Tzpgn+KcwU3C5TZr/+E9k4wOf+Se6iMU
	 eCGzc2Alirzmps9M2F0LjluPtXx700oaL2aa4eoRqHEFe7AIYUkEhbjM8Bisw1XBfu5g5
	 pMWIgJjCuQ+6/oBBSjOBMobahtlI6DbEdNUlA7NNKvyWwgO4HkkudCV6Co5iEoiaooA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735792;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=9KB1Dn37nSyYn5jQmArviY+aGspw9X06DjRwqpSwhDc=;
	b=4ILmj5qOmGCaAMpatmX0t53QKo971dIa4dYTs1WPwFUh3YwRbbQmP8fuA7W4uOW6QsA4
	 szTjbhppSFD8jnfIhv9WJdcnKCgV1E0yAp4eERZdkwN2a+RpSdtY6AYmdUjtxrW35ss+O
	 xg8hgsD+WdmZr1yjmh+A+1w5cnyC0vQmxuUiKKDYHfqn+KTKfAkFv9z/q+uO3KUgdWUOZ
	 jUXJdig6Ufktj2yZcJ4kGfqLMztvmT7vFCxqB8MHBrudRO9gMW3rM//UDEteCrlVySb+B
	 KoMnWHHD4lM5rReiOJvRKNw286H4ukDbm5c1icPm+27i8sndnc6LVgtjVUudeiqILEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlU9VLVB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87730606A31D;
	Tue,  8 Dec 2026 13:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlU9VLVB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11E6B1F0092B;
	Tue,  8 Dec 2026 13:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735792;
	bh=9KB1Dn37nSyYn5jQmArviY+aGspw9X06DjRwqpSwhDc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JlU9VLVB7HsUeNcq+WCFT7QQTYrK2ipYR/1Z6bS4PCpxLs90EtgJFn2cpR0THISAj
	 KYs27WYGO7z4LabVrhJ8NrGdX0Zd/Zz8FB3HvRCTjMfYkUa0AUVJ5+W1Gt5d6dHFjs
	 /45dAeu8WuyCsU++oaGLfbGGHxJr6RDCb7TNL04bIhRNVH5myMh5WWt4xue1xZt+rc
	 7bTv/qQmxYu07DcWDPHVJIu06kcDf+2XlRXy4TqgVuT52vgDDLFwDRhnG2BzJo2ayi
	 Ab+sxkznkdWBMM6zc37s9TEJZshs47LK7vqmyMmW3R7aNPePcY0+x+6YGO1RqKVjf6
	 6khVEcBAFYKhA==
Date: Tue, 8 Dec 2026 13:16:26 +0000
From: Mark Brown <broonie@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
Message-ID: <270e499f-422a-41e1-befa-7b6bbebfed42@sirena.org.uk>
References: <20261204093507.424049cf@gandalf.local.home>
 <20261206072525.GA1047183@killaraus.ideasonboard.com>
 <20261206184055.541468d0@robin>
 <CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
 <axZ75jXxF8qStvdo@gremlin>
 <20261207123009.4973d368@gandalf.local.home>
 <axbtv-Pb6v4qvH07@gremlin>
 <20261207125319.61965ab9@gandalf.local.home>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="gRuK7Crjn19NH4pL"
Content-Disposition: inline
In-Reply-To: <20261207125319.61965ab9@gandalf.local.home>
X-Cookie: Baby On Board.


--gRuK7Crjn19NH4pL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 12:53:19PM -0500, Steven Rostedt wrote:
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
>=20
> > > Having people who understand the code and use AI is so much better th=
an
> > > those that do not understand the code. Unfortunately, I think the onl=
y way
> > > you really can understand the code is to work with it manually withou=
t AI
> > > assistance. It's fine to have AI review your code, but if you are not
> > > making the modifications yourself, you are likely shutting off your b=
rain. =20
> > Asking smart people to not use tools as they like is silly IMO. And it'=
s an
> > unwinnable arms race to try to identify it, long-term.

> I'm mostly talking about new contributors. I rather have someone
> contributing that has a vested interest in our project. There's way too
> many AI vibe coders that just want to check off a box to have their name =
in
> the Linux kernel.

With more driver focused subsystems a huge proportion of the generated
patches I'm seeing are people doing quirks or fixes for their hardware.

--gRuK7Crjn19NH4pL
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYAykACgkQJNaLcl1U
h9CFwwf/T0hXLe+to/W2t1+Koy5kXx43Md7ij59wG2Kis/Jjb9HQbfikhy8yW4nl
kU8LsKYP1LyFZNgGjexWEXmY0OLKBAZAn9JDUILeNMleNaEGwS9nnbXjfeeuQ5oR
MUNpU4Xl5Eg1mFqz2oOhxgVTHhIMLlvUz5fEg7u67/EZ7L/sjhLNs3Gm1iCKwJkl
q4bFi2T5IsY9c1VmzK/wFam59YOUl0baeJnpDcSmXls0hUkTkXr9u7HM/bFxsz1r
hi7tb7gty/rTMyGxUoVhlNM+yb/9qMdNUs6suH9p9IWbqsfBrG8/ie8FNuXBa0ri
Le1BaZBW01n58RmLoM6PLr4jLPD1Nw==
=RjGD
-----END PGP SIGNATURE-----

--gRuK7Crjn19NH4pL--
