Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898069;
	b=Sfsl/jsJ9SVldUJYXV3Z0DwhMrtQ7gcG01NVCx1IxRQ9d+yHMbgbxs/c7POups4l3u3h
	 MWK0BJTUw1Ia8Yq/TlPwtgwO1T/f1gwI1hXelYL4jb7QBMI51haNmW5AxXGARQ2Z5t1H6
	 IMozNw6qKeQA5f3O2YIDBFMElD+m05eI0YUbB1YYZJ5WBLuGvMhlbeDrQvvWTN9hI6C4K
	 DpXwPOPVPod5yoCGnec93W2xvYkMP3/V4b8wp1rpEdwvLt1eD5b1eu24ocuEZZKvFvlhi
	 Lb1MNvADZi4Iu00sPe9+klVdxaZU9aer2bM0aN7yBpmBWvvPwvTN04/D/wOMW/6f1MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZXsFyrRdPJPRPqXpK7sGZpdmeZwH86CpiEZOr9Qji4E=;
	b=FzflP/5v2nOMabHHfLf6pCSqhkoFi8hvQvrrpOEyYQu+YW0Uf5cU6dOqjDJ21Q9cVzBd
	 rAGcFvHnTjb+djimCTkdL9F/HT4UaO3KvMmEAD+0EtUrQZhuRFyMx9a4OG7Ar3uq6Ip+0
	 5BN2SNWPQ7HosLie/q6CLuLuqBSnnVTQ8fzDaWbvhklA4SxGDg6pYMg+erEYx3AeIHnMs
	 F2kXWHLUJ2NuOEWaJaJNuowcTiRIzcATU21674aafgv0R0mfZmqd3iV9Q0rdqlp+auYmW
	 GNbMgP6bb9+JgehOs2mbwv7gcfTuwyGOPXs26bGf/813LB/0blj4so7ENBxGO8wFH3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DhGRaEnS;
	arc=none smtp.remote-ip=209.85.208.69
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50879606A32E
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 10:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50879606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DhGRaEnS
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6ba810fb7caso794370a12.0
        for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 02:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796898068; x=1797502868; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZXsFyrRdPJPRPqXpK7sGZpdmeZwH86CpiEZOr9Qji4E=;
        b=DhGRaEnSLNv6Zy5hFFxAUFqqlBsBluWNlfnD9NPq9MdWCmVFo6wQFmoLrKKg703Fxx
         RgUYIJ4e+xKYBY7mYypEzuvkMfljcK2IVD/A/n8+kAOmj1f2fOOR6G0fYLQbMlSlPvD5
         4TTpDK1PiYZeDC3GWHGi4T2hcNw+glkmzfs0+ZBVGPHvnlLiHkT6ZKw9UKn83HdZBROH
         XH94irzu/cRZ4vo1pO7fY5t1KEA/Q4x8O6rZTgKMBv1yoWLhss5GSYPSLVzp4mUnpLy6
         QZLDOuZS/bzpDfMKQlKc8/dyYb/YQ46tDZV8iqfTt3lQBG8lYL7Jzp7K7CQtnptBxIYv
         Yz4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898068; x=1797502868;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZXsFyrRdPJPRPqXpK7sGZpdmeZwH86CpiEZOr9Qji4E=;
        b=IyTXlnOYftqjUYCutG+BF+Efc0z+agBuP7yZ1T2q700bUa8IOd8BU/T5E3Lgim5N20
         3QpFcrkUBP9ocjNsjfbQ9xHkkZo12vfrXogC3MXZtkBa4pE+MOzYSXkIwyk6yM1iUQGa
         0pOTqF5dNFdfG6iX4eJWTmHYEeKq8KJXczK2j9S8jrHQDHrH36tUrfHjbpU9Z2CdVkUx
         gBUYUJyK5Uzc/4zu9WA0DLlHuSQY1ZbjeUaO6MaVQGm4Ol8kIUYsyHkhhlsNSnyOMJNm
         HHROxjZuCmVbnAa3lXNuik+BZyAfcHs7cAQjjWKKrTTuYkytn07qxoRK92N7A64sqYze
         VwPA==
X-Gm-Message-State: AB4q+uHfV1A8uYQGnkdoEso3T9PpK2vCMKf4mhwAh0ElHv0sbQfFq4D5
	Ytk46AQtGD8mYKn/jWNULSF8UX0Ht9+Nm2bxeMS3M5TQAh8NYSJMjI/1JMmT+vmBqDs32i1/qC3
	ttU99ez2mVU8Byg==
X-Received: from educ21.prod.google.com ([2002:a05:6402:1015:b0:6b9:36d1:45de])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:aa7:cd89:0:b0:6a9:8863:ada4 with SMTP id 4fb4d7f45d1cf-6bfd8af3153mr973741a12.3.1796898067522;
 Thu, 10 Dec 2026 02:21:07 -0800 (PST)
Date: Thu, 10 Dec 2026 10:21:05 +0000
In-Reply-To: <sashiko-outbox-259334@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209164840.1867875-1-jpiecuch@google.com> <20261209164840.1867875-6-jpiecuch@google.com>
 <sashiko-outbox-259334@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210102059.1814923-2-jpiecuch@google.com>
Subject: Re: [RFC PATCH v2 5/5] selftests/sched_ext: Add immed_strand test
From: Kuba Piecuch <jpiecuch@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, 09 Dec 2026 18:12, sashiko-bot@kernel.org wrote:
> In run(), both the tracepoint and struct_ops bpf_links are attached before
> fork_task() spawns the SCHED_FIFO spinner (rt_hog_spec), which loops forever
> when period_us is 0.  If the parent is killed abnormally, the orphaned child
> keeps spinning on sib_cpu while holding the inherited bpf_link references.
>
> Because immed_strand_ops uses SCX_OPS_SWITCH_PARTIAL, once no SCHED_EXT
> tasks remain the watchdog will not eject the scheduler, leaving it attached
> and blocking subsequent sched_ext tests until the orphan is killed manually.
>
> Calling prctl(PR_SET_PDEATHSIG, SIGKILL) followed by a getppid() check right
> after fork() would ensure the child exits and releases the inherited
> descriptors if the parent terminates unexpectedly.

Valid finding, will address this in v3.
