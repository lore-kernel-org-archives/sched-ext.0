Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667710;
	b=RbuCVJbBVTAw7qS+QG506qe/nj79obAe5ObgKTvdXo/WwGqWvU87QMMdpRADy7/1QJv5
	 aH5DgsVbKKZAhqB/1D8cdOERJ5XBPgPb9audDYpIysY/Z0aAnl5oOQncTOQtfWbWRBlRy
	 +uR8xxtdmOaYXRnHLvxSfGHatBc5MrM2sRzGS9w9VoTVBJLxyizETABiqkkwZ5WzL0ZOW
	 TQp1UeLAuIEhXD/IKRT/pF7oZP+mGOniubQIZ5JkoELThXjH/m0KjElcv+K4/1zQCes6K
	 HBg6YFDgL5D2ITQiiV75oeOLiOx717n5H3bFTLAU4Y0acrgqfdpRO3GAvFGHTMcfWvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667710;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=rGTMsgcEkCVEVsIqPkPNCPG+R65RJ3VLnCi2wLS5etA=;
	b=wldxocEzyy79dcjbdMIRLHCc75X1+OAZyxKelwfV4Mw5SjWEo7W8Ivo+YG31PFFOM9ot
	 0S3P4mbnW9nA9f7HCT44bxvI9OmcotqOxwDMJd1nPND1Cy900BdksKMuqCxLWdwBFJQ8k
	 mgkc6bq5kHHT5rhHvRBb5TimGiZaX+XArQIJ0ST0nlrWYe1zeCgRPLdjGgJgSfqB+Oj0g
	 C+vvg5/3Z+rG4LOZv1srogBTeb4YvH2r9sDtHrfGyXP6WUtGjbPvdKEL0gs7jNiDwaZZ1
	 903FfI5MHX1ZKRrrUqE0iiZxOYY37Q62vfPBr1ouXC4ygdAEu/RlqUsFLEm/0T0B1NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FAm9juRs;
	arc=none smtp.remote-ip=95.215.58.232
Received: from mta1.migadu.com (out-232.mta1.migadu.com [95.215.58.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC0A606A32F
	for <sched-ext@lists.linux.dev>; Sat, 19 Dec 2026 08:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC0A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FAm9juRs
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=xixFGkruMzsKDeOPBM0UwYSfqyKBXVtSuca2FySuy8A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797667706; v=1; x=1798272506;
 b=FAm9juRsvWVJTZBOEgzxnxLYisS1u8qOF+OQPii7mxzF5SjTYWuBG/uX/tADvHE2EPJg6fdt
 TGxU3HFZ+kkx5iTQFKgUIjh4HZvT+3fO+NUUHvEm0XZZCqG1dM+LQAHuB+EhZjRrG+wuDt7WObn
 tkmrSQao0GGvEl5JcojH0UIg=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 045f3498b2bdeb41;
	Sat, 19 Dec 2026 08:08:26 +0000
X-Mizu-Trace-ID: 045f3498b2bdeb41
X-Migadu-Flow: FLOW_OUT
Date: Sat, 19 Dec 2026 16:08:12 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev, jserv@ccns.ncku.edu.tw
Subject: Re: [RFC PATCH 1/2] selftests/sched_ext: Add skel and attach helpers
Message-ID: <20261219154726.43f6@ccyhp.duckdns.org>
References: <20261218185234.19850-1-cheng-yang.chou@linux.dev>
 <20261218185234.19850-2-cheng-yang.chou@linux.dev>
 <sashiko-outbox-278464@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-278464@kernel.org>

Hi sashiko-bot,

On Fri, Dec 18, 2026 at 06:59:16PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/sched_ext: SCX_SKEL_SETUP() leaks opened skeleton on
>   load failure
> --
> 
> commit 77ff04576ac248e37e306e7fb875d539b38f0863
> Author: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> 
> selftests/sched_ext: Add skel and attach helpers
> 
> This commit adds SCX_SKEL_SETUP(), SCX_SKEL_CLEANUP(), and SCX_ATTACH()
> helper macros to scx_test.h to deduplicate BPF skeleton setup, teardown,
> and struct_ops attachment across sched_ext selftests.
> 
> > diff --git a/tools/testing/selftests/sched_ext/scx_test.h b/tools/testing/selftests/sched_ext/scx_test.h
> > index 8490b01fff74f..74a16c9f91b4c 100644
> > --- a/tools/testing/selftests/sched_ext/scx_test.h
> > +++ b/tools/testing/selftests/sched_ext/scx_test.h
> > @@ -108,6 +108,46 @@ void scx_test_register(struct scx_test *test);
> >  #define SCX_ASSERT(_x) SCX_FAIL_IF(!(_x), "Expected %s to be true (%lu)",		\
> >  				   #_x, (u64)(_x))
> >  
> > +/*
> > + * SCX_SKEL_SETUP - Define the common setup() callback of a test whose
> > + * scheduler skeleton is "struct @__name", from <@__name>.bpf.skel.h.
> > + * It opens and loads the skeleton, runs SCX_ENUM_INIT() and passes
> > + * the skeleton to run() and cleanup() through @ctx.
> > + */
> > +#define SCX_SKEL_SETUP(__name)							\
> > +static enum scx_test_status setup(void **ctx)					\
> > +{										\
> > +	struct __name *skel;							\
> > +	skel = __name##__open();						\
> > +	SCX_FAIL_IF(!skel, "Failed to open");					\
> > +	SCX_ENUM_INIT(skel);							\
> > +	SCX_FAIL_IF(__name##__load(skel), "Failed to load skel");		\
> > +	*ctx = skel;								\
> > +	return SCX_TEST_PASS;							\
> > +}

Yes. The open-coded setup() functions have the same leak.

The link has a worse version of this problem. If a check in run() fails
after the attach, the scheduler stays loaded and the tests after it fail
to attach. Andrea suggested fixing that in the other selftests [1].

If the direction of this RFC looks good, I can fix both in v2: destroy
the skel when the load fails, and keep the link in the test context
so that cleanup() always detaches the scheduler.

[1] https://lore.kernel.org/all/af2aD8-tFi_yhPOV@gpd4/

Thanks.

> 
> [Severity: Low]
> Does this leak skel when __name##__load() fails?  SCX_FAIL_IF() returns
> SCX_TEST_FAIL immediately without calling __name##__destroy(skel).
> 
> In runner.c, run_test() skips test->cleanup() when setup() fails while
> main() keeps running the remaining tests in the same process, so the
> opened skeleton stays allocated until the runner exits.  Destroying skel
> before SCX_FAIL(), as enq_cpu_selected.c does in setup(), avoids this.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261218185234.19850-1-cheng-yang.chou@linux.dev?part=1

-- 
Cheers,
Cheng-Yang
