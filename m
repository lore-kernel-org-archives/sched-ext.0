Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859878;
	b=oCQg34uMJnGZcHAf++Bno8rh37MI4ureLdnK+XkVI+soQfq7rzM44KW/OFKmif1/XZef
	 /EVj1c06PGrXVy0e4VueDDkAGMfvKTYH6S41XQ+urGK2cV80cECqUyOp0ZU0OF5ONlnX0
	 8Z/COXhXZZ7rFm6FK+hJE51EQQWTTpLZLqu1K4Nv+BRpl+JehAYfIEPi+MB6qlfaZIg6s
	 oSXguehzV4CaYeg+oKRgF30FI99rnhmVD5cI3C8V/8kSFWkCd96JSg61CF7+WSFU/NNOU
	 Ezoc5pmCZe1ay6iGeNdl7MS8yDYVi+WrFHQvzPATZlNzn8Y0gK/qiMeOa2dMuGDJTRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859878;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject;
	bh=rsl2lDaLK+VGrXJRdTnXcQQTO+5PUwMD1416npEjXFM=;
	b=iUr8BA+lp4e1yd98+Wzk9GZT2BwXhahZLkT4KofXLrE1RibpSHPuHCJ44n6AQ0jGWCz8
	 +yL9G2D+pJEToUzFVNwEWCGh5cQ/tYUa9JzTb8QBYEhZ5z83lNKn1mhgPVenrWANPdXWA
	 Um0Kn06AiVQWVolH7eRYGmplAoa7eLlZzswxhtvY/bIUDWAN6ieUKj8LJEZDUEU5W0D0f
	 IYfGMXG34IudHDosuG0jBGR2TnZEI1lgjj3LLxqBfpwOt1n5nETC48QG02VB4VUFiK6TA
	 e4jP/gUq0qTjjHxj0qrf8qpM3lqqIlF8OFgAYTqrOBSpD8Lczz8PXZWZFrJZqcYRhAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwXfFhJK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895C7606A31A;
	Wed,  9 Dec 2026 23:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwXfFhJK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E548F1F0092B;
	Wed,  9 Dec 2026 23:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859878;
	bh=rsl2lDaLK+VGrXJRdTnXcQQTO+5PUwMD1416npEjXFM=;
	h=Date:From:To:Cc:Subject;
	b=XwXfFhJK8LHdGdFF4z3jPrdQkRpdtMIJ4MzjlPCF53lTeeDYMXy/qdA1vsCgclBQv
	 cZQCrMMDwmatWpxlMmoUOD2tpd9H+Iqcy/gO2W24i4+RQIXu1eviaMy80SGoMJLdzv
	 Ocs49cPZl9YdRB/JiI5S2Y/6cNldibXSpWPNkCjQRqr/t6Vv7WlcxzkTsh7tXtNGRx
	 R/Pk7uM/uYKgHgwl8Q5KXfyHVaAPHa4nPGZEFEMKnbca5japCYVNWOx7cxok9wpYY6
	 EndyQk+0fpyzJ59U00gPG8URxtv40GP5Hrwr1WA/unuCMF6zCEUqLN6E8LiP0HCMj0
	 gLPB2rWO26R1Q==
Date: Wed, 09 Dec 2026 13:44:37 -1000
Message-ID: <6276fb7baf7a4ab50e0e717d781fa512@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
 Changwoo Min <changwoo@igalia.com>, Emil Tsalapatis <emil@etsalapatis.com>,
 David Dai <david.dai@linux.dev>, sched-ext@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: [GIT PULL] sched_ext: Fixes for v7.4-rc6
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list

Hello,

The following changes since commit 82cd5232be43ff25236c47d7c9126b3f0777359d:

  sched_ext: Reset task fields after ops.exit_task() (2026-12-04 07:00:38 -1000)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tj/sched_ext.git tags/sched_ext-for-7.4-rc6-fixes

for you to fetch changes up to c65f28c86c4b80643df67e5835c2f6fc3e9dbefa:

  sched_ext: Don't enable a task twice when it migrates during fork (2026-12-04 20:58:54 -1000)

----------------------------------------------------------------
sched_ext: Fixes for v7.4-rc6

- A task that was switched to or from sched_ext, or moved to a cgroup under
  another scheduler, while it was still being forked could be enabled twice
  or disabled without having been enabled.

----------------------------------------------------------------
Hang Zhengyang (2):
      sched_ext: Don't enable or disable a task being forked on class changes
      sched_ext: Don't enable a task twice when it migrates during fork

 kernel/sched/ext/ext.c | 48 +++++++++++++++++++++++++++++++++---------------
 kernel/sched/ext/sub.c | 27 ++++++++++++++++++++-------
 2 files changed, 53 insertions(+), 22 deletions(-)

-- 
tejun
