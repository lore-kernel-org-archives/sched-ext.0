Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871928;
	b=F4+UUiACppL4AzVPpCHskrkGu7EWU6Esc7qycNr6a2EJYw0TaAeJkM0eJv7dtMGpo6tK
	 jw/W4i/dZymZz10bewotdNPYB5jEjJlKdaMDybYX6hRdYhoKAYfm/2OIanePaRNF8TfJv
	 PkLfdyRinW7zxlQ8s8BOQdZ2obrdo0nSWTSr/3MagT0EibidPNu72YrAqz5E3nTb7oPfm
	 kzd21xnKBdLsNqD1pBcEJOeu50fiig9Uq3ly0xxWPweEWG3QMr8gLv2/QuPjEpYt1gjPi
	 b8XqjK3zzt55chd7zQV1gRZl2n8AjhY2U/4cf7HfkcLFl/Ew/D9546X9ib9xMvGH5Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
	b=3Jc+9PKVr06f/yZLgmRgTKqg2tR65PRWVV92X6QfOLsbePEDleF3l9M0tTsTY/VKfRIc
	 PHCxRb9NIXRJiQ55gTNYJFSxV6NFCfWQRKyHTeGlDIUdBC8fLM0K88JEro4cS73Yi/ggv
	 7NqvEYrR20sABTSEljxqj6LG6xmiMVQ+VLvpgiehK7eSz03dyEM357hA45uv77AIMeMhc
	 95Ug2iMUcbYEnRfCpI0jup4RYSalyaR3e5VxzBUzvBkEsuJ7JrYqfG5hJqrjpcuyqUE1o
	 aUi7cdcKhzmpqxJ5ey5DQOZ6tbG0rJw/kr/RuGURz6QtbA0e9u81xTLwXJGTsm90lfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0BsF0ZJ;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D465606A31A
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 03:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D465606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0BsF0ZJ
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04e3bf46dso1800725ad.2
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 19:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871927; x=1797476727; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
        b=p0BsF0ZJT6R1prtENXvT3W1RUa0unnLlpQ0hjID4P31pLHSDTG6IyVOLwdJ4N4PrJU
         RbVclHmO+TKeunktw3mxWFy4hTpJpnAN+SaqJWbPOEjgFWLBRLVTS1JZGtttdiOe6yUB
         YZ8r1reRHABM1mAARlXWFIQ8aV+Xxm93pKF6Q81K3biIfCPkec5Mn3bAXWLlZYiq07LU
         KlKEvk7VqPbB7o50mJJ/cfz6i3yrjSHXmacK8hTsnMAFb/mRYQgrJzhsrGMN1NdTpUIv
         JPyBhONz1kbbQ9rDaWs1tXjrIQNO9+MXvPewRo/4Yha12D8MkDHJswDPZq/cv/DxQm4o
         4knA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871927; x=1797476727;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
        b=uDDBcY8ao4zuFbOM/dfY4Scw+ps9B6AD7SuHgKetO5jea8GMcZhxYZFZotCF/4yw9j
         PSSN6VUfCoYVNbYzzeppoAhdwWTXnqlkeE4YR1kJZSIC8QHis3CSCVlE9rAGbvbGBaif
         OYvkcM3at9ynyQm0sOIK0S6t7QqkfSCZgDaVrfT/QXetK+dXcvYSuwVUtV/cnk0Km9lL
         eXTxlC00iprIUMS58aU5S6FeZQdqifBJ8CV+991+FXK5BJyEvqtQdWUWFKz/NVMEmB1Y
         J7VWEKqCDxNrAHTdCuqAST/A3YKGjKKm9Y2nPMKpEoxnUV4F3yELNIK7ZcBsfYxQxP34
         bljA==
X-Forwarded-Encrypted: i=1; AL+hErETXEuXBAL4xIWUH/Fg5iYAij935TDm+EEgY874agIT9BZ44c5DBa3r2GZDI1owfUhax53fxxTVDsE=@lists.linux.dev
X-Gm-Message-State: AB4q+uG6fqlUDgF9+86bY4tb9FMA2TkuFOMJY4a4ZNvPOhjAIz67FoFi
	7jsEt1MvdjomG5N97v+aRbzhwiMYcrSvRaHn5q6hB6Mo4dHQFKFWjuyw
X-Gm-Gg: AZFdTZckeVdCIncBEy7nToJ0TfQC++Fz5VLqK6WG9nE/wxSEnJ8vlwuEv/fS3yloddD
	59cZ8yeiOSUHM10FpmvQFaB1sraIXEbbGX9Uo+ghOaDZZw0ct9g4+/B8WVkh5yycc2K/PjxYigY
	/oHbnh0gpLRc5+w3+KYe5H+M3gOK7KHQ35/PBMbOYwmqkXMl9IE81/TcERgUugL6VsiY3aYKNrc
	XzsQl/lr7hOc62UK+DUavVwxQ/VbvapslXv//Krt7ypSx/3+7LWoIgXjhmMEwG+sbe+AeCKwrm9
	4MMMz5OjWbel/vOAPGUwtf3/6mFaRQogeF7O5t2hTpgogGbcJOPvFYhxoBAedzgmqP3UwQJ6C5L
	bSl4Jvfh6B0BakZ4Zclg6sxUk9osM80eTrhmUGmEx8VXiQu647ypyHTcmsnS3EXeo67/zC5/yQs
	WWS6BI2Kdpg8+LbaJvV93RnsP/QRgHiLYvq3VEq5G/gPL3/uguMxfuuabthdDOv6yS5bV/O/pk8
	omxvQbGeaLu4Xm0KhvMAAikqG7EEALT9tgVX99pQzvv2NhIJ+wc6mxZ0uaSgO6tDfwQ0y+5AyFv
	JrXTxePs+3V6+3ghfuqYZlGmgp6OGU8Amf35zyh0wDjLmPtfDz79XJPDO8XDed5ulVmiyBoIKbl
	9IMyirYYHbEHJ+HMb5XD7vKmfKKUmwB3p8w==
X-Received: by 2002:a17:903:190d:b0:2ed:ebc:460f with SMTP id d9443c01a7336-2f42c42ad0emr54399495ad.33.1796871927337;
        Wed, 09 Dec 2026 19:05:27 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c555bsm28371365ad.28.2026.12.09.19.05.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 19:05:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 03:05:26 +0000
Message-Id: <DNGPXR3AYFTK.2L9X9P3QCSQC7@gmail.com>
Subject: Re: [PATCH bpf-next v4 0/7] bpf, fork: fix use-after-frees on task
 pointers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, "Rik van Riel"
 <riel@surriel.com>, <amd-gfx@lists.freedesktop.org>,
 <akpm@linux-foundation.org>, <peterz@infradead.org>, <mingo@redhat.com>,
 <kees@kernel.org>, <tj@kernel.org>, <bsingharora@gmail.com>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <yonghong.song@linux.dev>,
 <martin.lau@linux.dev>, <song@kernel.org>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <jason.wessel@windriver.com>, <danielt@kernel.org>,
 <dianders@chromium.org>, <kgdb-bugreport@lists.sourceforge.net>,
 <sched-ext@lists.linux.dev>, <linux-mm@kvack.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 01:27 PM Chris Mason <mason@kernel.org> wrote:
> - Patch 1: BPF thread walks.
> - Patch 2: idle tasks, which never get a new parent.
> - Patches 3-5: taskstats, amdkfd and kdb.  Patch 4 isn't tested on hardware.
> - Patch 6: bpf_task_real_parent().  For idle tasks, it needs patch 2.
> - Patch 7: a selftest for patch 6.

Applied patches 1, 6 and 7 to bpf-next.
No idea who can land the rest.

