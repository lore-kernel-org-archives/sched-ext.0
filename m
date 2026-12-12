Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069872;
	b=tKpXUfFYs9B12WX07PkpkYS3+vhUSZaOQG5ut/auiTxCTjbv/FHJnCeWPwDJcYNkAinN
	 FLveR59qubvvNmg90oC21ybrhfThVE4iCCfAY4GIOhGKY41ckxhh3cMQQq/954B7HHyYG
	 QDax794A3V7eBHPTY2ZfDmLW0sVG1GjZcMGBJbAJozCSnk2eZ3NaCePYedCOk0t4SI94c
	 ezCdROW03YgYc+o3FvnIV72P9g4t+KxfvzFoiynXTnvPwz1SLmm2tlznkBZDmbYWc7B9e
	 Ahk7GKbMIo80B4mC1bDK3I4Rin1mjLRB7k263cVx2hZgD/lbd8VAaAZm5B+uLFZfC6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=FvBWc7FmaEgXRFU1uOPzwOE0eM1vJmTDl12BRuTFg2c=;
	b=Y7EfqBcPosGkoj1Ku6Kw2hsoDcPrG0zpYdsaLoTsTHS/WINZ0ro/1eo37ASSlanjLfKS
	 SKn++GgOUh28p6HCm1rOw83J8m4euDiJnaYnBwaapSsz/f0kKVsCKlbnERPGcmkyWwJil
	 SvyeAJ8GJXgeYsISQ8q0mpuKDPtvusialA8TnCMXICIk/Ab7JdzjXzdDrjlUh7e6S2Do6
	 3agdNrQvGkfpUFI3J6XUQyhH+76/u7RCKxmXNYnuHWlMm5wH7YBDW0CIc6+MJfNE2e0Tk
	 QnfFCBmsoAPKBRk0OElDqM0EyiZTDAzHQMMXwupWz947XmZPsrNarwQIMrJgtioCBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRbK+8Mf;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9C4606A32F
	for <sched-ext@lists.linux.dev>; Sat, 12 Dec 2026 10:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD9C4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRbK+8Mf
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f07a960666so16546055ad.1
        for <sched-ext@lists.linux.dev>; Sat, 12 Dec 2026 02:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069871; x=1797674671; darn=lists.linux.dev;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FvBWc7FmaEgXRFU1uOPzwOE0eM1vJmTDl12BRuTFg2c=;
        b=DRbK+8MfDwf9qE6cO3ExiVCKhLzTconFJK3jiQIzIwZGR+3AtPvLlecr23C7Vr27/o
         MqTQhKOauO4u2h3OvVprT+a2THlLFLJchRDkiPQVjM2HDsQwMT/tdSCsdPMqNshq7gHr
         bU8U8aq3CgmEcWzAgo8jHUrhUdZpsFDLi2GnLz4uW6ilTsk8yBMNTbtnmstQUQVjkTLE
         Z2QucEkuwGWOur3ptFgzsT9eJgq1nThJJYTpwF99NoQpriypK0BeQpSJNBnhANScOKiD
         Px/me6b6ccvVaPO3WvccWhIgz5WzFxobhDVMT58rTbzMnIjH75JN9MreJktGtthGg5F6
         8gig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069871; x=1797674671;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FvBWc7FmaEgXRFU1uOPzwOE0eM1vJmTDl12BRuTFg2c=;
        b=ZkftE3oZrvIS0A91JvM7ZcdUhKXHsvE3sx/40nxzWP6paY5AIuJ7mYBKgBxrXS7j1s
         oz16Z8qKWjy28Vu492N8hwJw3+Td7QrCV1u1f/gNgjjU5MxYbmdgA/+r4vajjLZJBHuO
         0JRkudpPTQ2Vt0NzHRIUIlkx6AgTPwglGGNoxOG5FLlawkVYjk+6RIwIOvYmOJwAVTd+
         Rxyz2AI5KirqfaoTEJPlYfc798TNmArryThVP8NWra4glMowl/8EvSANYGxeIVtSvmIM
         4ybXNZfQRn+OE7LFCkUmCAz1xeodT7XJAtNZJob1bLM6eF1bMihCpL4szHqC9kfYOBxO
         8ftw==
X-Forwarded-Encrypted: i=1; AL+hErEXBtJzNAsO51E98h08PQux+eyrfmvITvo6tOG8x3qcppibD9/fUxUQaMhS3DnK+ZJpYA/PXs4gxAc=@lists.linux.dev
X-Gm-Message-State: AB4q+uH8CgLcpCqQLXdRaetj02MHfuvncXnCpdUdph5HDHo1KLCjk7Kg
	LBwyjxNJvC4ZiJLjjvCNwqO+CRu9fnC2kE9fMmX07bujN0suRiENnjKN
X-Gm-Gg: AZFdTZeyJDCMJINklBN3+IqmRJ/r/eh0zuHUVrMQnMGC7lOkXqh8KcqJFDghSpTLbPi
	DfQgoHOoZYx2iGVThne99U50IeKMapS4T0kmNi3t9YaLJWP3/o+CO5GWwD9Q53LwE/va1jWsdNE
	Og/YH5GaUT3Kh+v1R7wFOJwaOq2Hv/QvVT8Vdne46MAsLr+WG0aaOwMVrTWvxHN2iLC/Gxfwzw2
	oz+u6cz1H+yz8t4c2MyQH1cwBPbI8S0cswFIYX3zvm9QKcWQDVGFd3eNbd1XMnTkiaF0sJWrBKm
	QLGNhs3GMfd8QDi9hkxUgUCMB2AypXCPc8ztUP6/J0dZF4SEU2w/4hN1JhK0tN1VUuiejXEkaDG
	sAOdjF8kpm4OX3mEufAiJoSYXRPCpJ47IV/34KPA4kSny43GmCEeALNJeQXNCP9GgGp46oww8NF
	nA90QBVr7ROMSliPb4qW1AEPPE6AOf7J0bzTPNjgZIH+6eps/vBzOrPkTXj0gRgp6DMPNONypBp
	rRcblOivhjtzIpbNCccQXHfmpSs6wqoCkQzuxoKYYHY0MP5ismZJUG0DuqzW5vsFnxd1DDPG5Gn
	yubYQ4mf2vSMZFDVMiKfVQQZeBDFeYrafp6BUBgugmFxzxu5CrNE
X-Received: by 2002:a17:902:ec84:b0:2ef:f46a:e223 with SMTP id d9443c01a7336-2f4a92b6301mr4148055ad.34.1797069871084;
        Sat, 12 Dec 2026 02:04:31 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61598sm117185ad.6.2026.12.12.02.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:30 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: vincent.guittot@linaro.org
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 12/20 v4] sched/fair: Optimize push task mechanism for fair
Date: Sat, 12 Dec 2026 18:04:21 +0800
Message-Id: <179706986197.2893341.108827878066098104@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <20261211141119.1442608-13-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-13-vincent.guittot@linaro.org>

PiAgCW5ld19jcHUgPSBzZWxlY3RfdGFza19ycV9mYWlyKG5leHRfdGFzaywgcHJldl9jcHUsIDAp
Owo+Cj4gIAkvKiBUYXNrIGRvZXNuJ3QgbmVlZCB0byBtaWdyYXRlICovCj4gIAlpZiAobmV3X2Nw
dSA9PSBwcmV2X2NwdSkKPiAgCQlnb3RvIG5vX3B1c2g7Cj4KPiAgCW5ld19ycSA9IGNwdV9ycShu
ZXdfY3B1KTsKPgo+ICAJZGVhY3RpdmF0ZV90YXNrKHJxLCBuZXh0X3Rhc2ssIDApOwo+ICAJc2V0
X3Rhc2tfY3B1KG5leHRfdGFzaywgbmV3X2NwdSk7Cj4gIAlyYXdfc3Bpbl9ycV91bmxvY2socnEp
Owo+IC4uLgo+ICAJcnFfbG9jayhuZXdfcnEsICZyZik7Cj4gIAlXQVJOX09OX09OQ0UodGFza19j
cHUobmV4dF90YXNrKSAhPSBuZXdfY3B1KTsKCnAtPnBpX2xvY2sga2VlcHMgdGhlIGFmZmluaXR5
IG1hc2sgc3RhYmxlIGFjcm9zcyB0aGlzIHdpbmRvdywgYnV0IGl0CmRvZXMgbm90IGNvdmVyIGNw
dV9hY3RpdmUuIEhvdHBsdWcgY2FuIGNsZWFyIGNwdV9hY3RpdmUgYWZ0ZXIKc2VsZWN0X3Rhc2tf
cnFfZmFpcigpIHBpY2tlZCB0aGUgQ1BVLCBhbmQgc2V0X3Rhc2tfY3B1KCkgb25seSB3YXJucyBv
bgohY3B1X29ubGluZSwgc28gX19zZXRfdGFza19jcHUoKSBjb21taXRzIGl0IGFuZCB0aGUgdGFz
ayBpcyBhY3RpdmF0ZWQKb24gYW4gcnEgdGhhdCBzY2hlZF9jcHVfZGVhY3RpdmF0ZSgpIGhhcyBh
bHJlYWR5IGRyYWluZWQgYW5kCmJhbGFuY2VfcHVzaCdlZC4KCkNoZWNrIGNwdV9hY3RpdmUgYmVm
b3JlIGNvbW1pdHRpbmc6CgoJaWYgKHVubGlrZWx5KCFjcHVfYWN0aXZlKG5ld19jcHUpKSkKCQln
b3RvIG5vX3B1c2g7Cgppc19jcHVfYWxsb3dlZCgpIHdvdWxkIGFsc28gZG8sIGJ1dCBpdCBpcyBh
IHN0YXRpYyBpbmxpbmUgaW4gY29yZS5jOwplaXRoZXIgbW92ZSBpdCB0byBzY2hlZC5oIG9yIHVz
ZSB0aGUgY2hlY2sgYWJvdmUuCgpUaGUgY2hlY2sgYWJvdmUgYnVpbGRzIG9uIHRpcC9tYXN0ZXIg
d2l0aCB0aGUgc2VyaWVzIGFwcGxpZWQsIDAKd2FybmluZ3MuIDEwMCBob3RwbHVnIHJvdW5kcyB3
aXRoIDEwMHVzIHNsaWNlcyBvbiA0IHZDUFVzIGRpZCByZWFjaApmYWlyX3B1c2hfdGFzaygpOyBu
byB3YXJuaW5nIHdhcyBoaXQuIENvZGUgYXJndW1lbnQsIG5vdCBhIGNyYXNoCnJlcG9ydC4=
