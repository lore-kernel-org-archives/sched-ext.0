Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934823;
	b=oPFYKxMNFnjmvyz0Ox7tyI676zt3rC4sBhHnzScHKn/P6XR+Odx9sXChuf4bjUGemW5T
	 a70eBU8sdgVaJd8GGhcTLiovsVTxHVudIGRzQW781IgBC/UozXEvusTv4XcPcoVvg6YK3
	 SX4ducG9o8If88K+7bkM3OQ4LLyG2iUINHSNN9L7QU7S9u21rFbGqZX8Fa5ZoG2drzWRD
	 vzIBzBq9DeSebGF4ELZr/crPECPnsAwhF9kbCsDo8994wHxEfaso/lA9JYsMsjatng7ag
	 vQAnIGUeCO+HigxqULjQQ1KLM3xbEp3ZVdsyuCUnZ9k2FzGaZ+/ScoJpfT4szhRb4nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934823;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B0dBlSbVmslcf7Ycw4WBZR5WmZcObhqd3E8owL2ViRM=;
	b=g4V3+5LqMtasbplq3myEJk6bGzh7CLYsJcXBFECkEU2DRCEpGRsBr1Hm2yBiddpftKpQ
	 FGCnh+NSdUXNwX/p7CjYqlKEhsIyoU3vZux5mR5qkVG3/ae0mtLqvSbZlgKjD517OCxBU
	 lWPEbBHze1TIoitL1kNyO1SW2RGOExzI2NgH81CIbiuLEy8YEWGdOzMsFUeaCuNoN6XHs
	 MIpAWst4HEQV3xPnt2D9wsAZuDzV6Dh6hDLtYaxCnoA8KXHmqqnuNEKkMP8Qwcq8+ZFKJ
	 /yh+Ccxssc8fhxZrtPdIcD8JjM+QY+sJBv2GoX0WTZl34oqYbskVcwJVYwH+h8wmf6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="iS/hvqUA";
	arc=none smtp.remote-ip=91.218.175.67
Received: from mta0.migadu.com (out-67.mta0.migadu.com [91.218.175.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25998606A684
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 20:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25998606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iS/hvqUA
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Pg/lGADdaa/kA3+BttxEm3L5rWAOAZKK35A1EBo3aiw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796934821; v=1; x=1797539621;
 b=iS/hvqUA1QRsTmFWsg0PxJcGCEFmmcXBnqQkX+Np9BJfeuT5A3h035sYNePvqCq+jIzTwGfy
 8qcmNOU+pILHr3p4RYD5KhHVfVLpxRP3v4jLyb3N1DSpuvjFL7ziuO8cqWDXFYqiTVDwY1v8ZWq
 eWp0SzvrykmxeFukBA+VxP5I=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 2faae25c7202e50d;
	Thu, 10 Dec 2026 20:33:41 +0000
X-Mizu-Trace-ID: 2faae25c7202e50d
X-Migadu-Flow: FLOW_OUT
From: Ihor Solodrai <ihor.solodrai@linux.dev>
To: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Alan Maguire <alan.maguire@oracle.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Song Liu <song@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sched-ext@lists.linux.dev
Subject: [PATCH bpf-next v4 6/6] docs/bpf: Describe how to change a kfunc's prototype
Date: Thu, 10 Dec 2026 13:32:57 -0700
Message-ID: <20261210203257.11814-7-ihor.solodrai@linux.dev>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210203257.11814-1-ihor.solodrai@linux.dev>
References: <20261210203257.11814-1-ihor.solodrai@linux.dev>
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

Add a section on changing a kfunc's prototype to the kfunc lifecycle
expectations. libbpf now binds a ___-suffixed kfunc by prototype.
resolve_btfids rejects kfuncs that libbpf can't tell apart. So kernel
developers can keep BPF programs built against an old prototype
loading, if they follow the rules in this section.

Signed-off-by: Ihor Solodrai <ihor.solodrai@linux.dev>
---
 Documentation/bpf/kfuncs.rst | 100 +++++++++++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)

diff --git a/Documentation/bpf/kfuncs.rst b/Documentation/bpf/kfuncs.rst
index ab29552cddd7..414553bfbab2 100644
--- a/Documentation/bpf/kfuncs.rst
+++ b/Documentation/bpf/kfuncs.rst
@@ -801,6 +801,106 @@ procedure is followed for removal:
 3. After the deprecation period the kfunc will be removed. At this point, BPF
    programs calling the kfunc will be rejected by the verifier.
 
+3.2 Changing a kfunc's prototype
+--------------------------------
+
+libbpf drops the last ``___suffix`` from the name of a kfunc declared in a BPF
+program and from the names of functions in kernel and module BTF, as it does
+for CO-RE type names. Among the functions with the same remaining name, it
+binds the one with a prototype that matches the declaration. It searches module
+BTF only if vmlinux has no function with that name, so a module can't add a
+variant of a vmlinux kfunc. Types are compared kind by kind, and structs and
+unions by name only:
+
+.. code-block:: c
+
+	typedef struct task_struct task_t;
+
+	/* these match */
+	int bpf_foo(struct task_struct *p, u32 flags);
+	int bpf_foo(const task_t *p, u64 flags);
+	int bpf_foo(struct task_struct___local *p, int flags);
+
+	/* none of these match the ones above */
+	int bpf_foo(struct file *p, u32 flags);
+	int bpf_foo(struct task_struct *p);
+	void bpf_foo(struct task_struct *p, u32 flags);
+
+If the old and new prototypes match, change the kfunc in place. Otherwise the
+new prototype keeps the name. The old one stays available as ``<name>___v1``
+for a deprecation period (``___v2`` for the next change, and so on). It is
+usually a thin wrapper registered with the same flags:
+
+.. code-block:: c
+
+	__bpf_kfunc int bpf_foo(struct task_struct *p, u64 flags)
+	{
+		...
+	}
+
+	/* bpf_foo() before flags was added */
+	__bpf_kfunc int bpf_foo___v1(struct task_struct *p)
+	{
+		return bpf_foo(p, 0);
+	}
+
+	BTF_ID_FLAGS(func, bpf_foo, KF_RCU)
+	BTF_ID_FLAGS(func, bpf_foo___v1, KF_RCU)
+
+BPF programs built against either prototype then load:
+
+.. code-block:: c
+
+	/* built against the old prototype: binds bpf_foo___v1 */
+	extern int bpf_foo(struct task_struct *p) __ksym;
+
+	/* built against the new prototype: binds bpf_foo */
+	extern int bpf_foo(struct task_struct *p, u64 flags) __ksym;
+
+	/* the suffix doesn't select a kfunc: both bind bpf_foo___v1 */
+	extern int bpf_foo___v1(struct task_struct *p) __ksym;
+	extern int bpf_foo___local(struct task_struct *p) __ksym;
+
+	/* a stacked suffix binds nothing */
+	extern int bpf_foo___v1___local(struct task_struct *p) __ksym;
+
+Only libbpf 1.9 and later look for ``bpf_foo___v1`` when resolving ``bpf_foo``.
+Older libbpf and light skeletons see only ``bpf_foo``, as after an in-place
+change.
+
+If two kfunc names differ only in the ``___`` suffix, their prototypes must not
+match, not even for aliases. libbpf can't tell them apart. It fails to load a
+program that declares either one, even as ``__weak``. For example, this widens
+an offset to 64 bits and keeps the old prototype as ``bpf_bar___v1``:
+
+.. code-block:: c
+
+	__bpf_kfunc int bpf_bar(const struct bpf_dynptr *p, u64 offset);
+
+	/* bpf_bar() before offset was widened */
+	__bpf_kfunc int bpf_bar___v1(const struct bpf_dynptr *p, u32 offset);
+
+``resolve_btfids`` rejects it::
+
+	ERROR: resolve_btfids: kfuncs bpf_bar and bpf_bar___v1 have matching prototypes
+
+Widening keeps the prototype matching, so do it in place instead. Drop
+``bpf_bar___v1``. Programs built against the old prototype then bind
+``bpf_bar``. ``resolve_btfids`` checks registered kfuncs within vmlinux or one
+module. libbpf catches matches between modules when loading the program.
+
+Give the new prototype a name outside the family, not ``<name>___*``, if:
+
+- programs loaded by older libbpf or light skeletons must keep working, or
+- the prototypes match but the change breaks callers, e.g. two integer
+  parameters swap places.
+
+Older libbpf resolves ``bpf_foo___v1`` only from a declaration with a stacked
+suffix, such as ``bpf_foo___v1___compat``, and light skeletons only from
+``bpf_foo___v1`` itself. Don't rename a ``<name>___vN`` kfunc while programs
+declaring it that way are in use. libbpf 1.9 and later bind by prototype, so a
+rename doesn't affect them.
+
 4. Core kfuncs
 ==============
 
-- 
2.56.0

