Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059219;
	b=B2ZztwHYfaF9Bsdy/m78/ynsXv6BEt/4hnDtAHHs6xKsWIMwyp2sGkbZbTyCp41Jn8NR
	 1YF4M0YrlyhcU5ZkRFHHa8eHWACg66oCOGV5vuMK78Lug6ngKMjGzuAariN9uh5MrvguQ
	 aO1kq98oY7oS2sf70YWulNrtqVvaaMtdLmvR3nGdahRUN7BQJdJkFLKIllEwY/l0AFc73
	 ibAn1ynxkR85cof1LVVVENNm5+zNWa+QGwlMbdc+d9rc13bZG2Xh42N7EHLTkYOdjac7i
	 BaQpxMNhmy9fRgIUaXxPTgfG2cK/awYHwafSSFK6LB3f5KZ4+l9vGCYnY3KqJNvBHuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059219;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+07WMgzIRjgqZ8OVFMmh9usQ0hcqLlGKE6FjxcjWefg=;
	b=dh3tMhVYlm/AOu1jkRQ64j/Tmc3xoJYl3YC9wA65xMeOwvJAsDC9WFUTC81FnMXnNwJV
	 vHLJfb38y6X4RvCNDGUnOqH0DCmhXS70rRbB2Xa4fmYvWInIrcIvbEKqXxEaigct3IsyW
	 EFOxh2CHkw4LsKMcjGjSYpdCtthYYau3UFFwv2PvojNirIQDxBd7JIn+HqKFuRGU7lpPt
	 cRbIVfxhILuWcDASMlw5onHlxWNBVH7Z2+iPXuyQrhi2Et+VXrxs2BtVT6dHR7SAEm5c2
	 n6suPrfSaHzKpPZ43wBAQJqiMIb8RFQWUWXqYJGH5FMBdqErYo+z4YgIyM12ihdjbzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QcT1y8rE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.48
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012048.outbound.protection.outlook.com [52.101.53.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D4F606A682
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 17:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D4F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QcT1y8rE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sWdpsepEC6qEP5quOX7bjacar3UQGWw2gVSFXiG9dfOHHvyAZaAj3rfoHx5fzkmt+zenJ0B2gxnrLVZN6yBjYamihHQYH/5xsLxWajmhDoUR8YZ8uJDTmT3ImkvQSaRbT1VvvTgo+uz4aQTScrX1NaUagtq/SzKDoGGCOVnE40QyUXxKZAFtaClwth1AhZL7QNFbVk1sTjv5rwlIV9rtO/UAqFQHKuT8F+zdLjhZ7pwdtyLnjVU2UxlfLaJKVU7KOWxg6+RGOQauF0+e6iZW93mD0/OnngaJag7iAgi4UqN1bWJ3xg1wn6Ujkzmp5omZahopWV3mHmhDAVbqcT57LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+07WMgzIRjgqZ8OVFMmh9usQ0hcqLlGKE6FjxcjWefg=;
 b=yLsBxazqoUaXkA67VerqSAnUNYBPR4L3281Q/rHlvfHHk9xyIeCTBqzuF7Ea59F9msWTtvUa11C40ccn3TcM5Anb9Tg00oYjHBq0fm4QiSeDDEfCTfB7QcNrQDLfafLKaFdTVWM/8O26NsYbrXDGw2rQw8AO6lg+lL7MtqO0MYXasF2HpoFqvBcuHhQPyC1wKYMl8F+ABNEjr3Zj0QezMdXl3k7KoxLBooMtDbYdY1sX4EIw2mA0WF5z/9wGWOeiDu5E3DfDADuiR5hhbzYbazK295Cnc8zfEmqjT5OD9ZPgXRQWSLDh6NLBfRuO8JB2jbHQJsPWDWdy8C4YWpO5qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+07WMgzIRjgqZ8OVFMmh9usQ0hcqLlGKE6FjxcjWefg=;
 b=QcT1y8rEkJHJalinU499jMGHT1VSTFzdXhkIVtxRwuhA/OjFJ6pvr0l40jNLB+agL5Oa812kWdGOjRjQjDrM7+7BB9aHq3a3Rxk4VUFdpgLXrWNabEA99OAbjLyZBzTEhLWwiYe7CQbDckzqYv7qOazuXvh2Fz3zYomYdFYuVb9iyBfCjphwzNe0rsdtKBUt0S5YwipzTBB61/wKZhyaF96F4MFgpJGyoHBMaOLsfTi76QYg1a9OfdRZqpUXrTThWEEDU475RPE5ukdxSg6nHEeG4veKhXvxhXGfI9G5WyS/Qz1+hSlE9H/46+IFjmM9GkxvW4wuaL8ecxddflpw+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DS0PR12MB8786.namprd12.prod.outlook.com (2603:10b6:8:149::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:19:54 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:19:54 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Masoud Aghasi <maghasi@disroot.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 sched_ext/for-7.4-fixes] sched_ext: Fix unbounded format string reads in the bstr kfuncs
Date: Mon, 30 Nov 2026 18:19:47 +0100
Message-ID: <20261130171947.1433169-1-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI2PEPF00000B8C.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::41a) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DS0PR12MB8786:EE_
X-MS-Office365-Filtering-Correlation-Id: b78e824c-3519-4a1e-8505-08df4f062636
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10067099003|56012099006|261022075727099003|261022115727099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	/RhbRvwulgCjuhrmoEmvDakEry84eCdpOxEfBj0/Vj1juf7dt9ChOjGaQOjiRDoLRUAqp0tNKLpaUA8As4p+Km7GZq8lzxDjcnMKBaWAVu4vN0aflK8IBLB/sIG3nj5Oo4TShdIGMmBIeONBUEXlwC4enDcLZfF83LLeWOuMjOnYvO9Mb5whknFGVTGI6y4aWkQ2+Gps02iw5o4ppZQ9esyk2Mcr1VqRrz58+F1SFehdyMu9fPJpZS4Mpb6ZTAs8OcuSiiey/t11CQxQJHsus9XWfaTlgTIAMPI6r8TgCpHZX9a8Ruqel/CWSxtN/wn2MRVjQW+jG7ZW6tu2ZLpg4nfJDw924viT6w5lIAQzw+Inoe0DWHfuCbmuCLqjvDU45olPWddL0aepS0Qd4oTw6D61/hnCfef/L2eJFYZG1rzKRG74XuL/HrkakfCAxZ5pbjAXgOswd0w9Wyeve/ofzeXj3v6JIIKfKqABUrsz670VrPsFRingjTzuj1X6dWHqOEUZn/t9dtrqkfhwzhXEvaXaNkxyDdip9crqv9z8PsxsxBaiU7Ki69J9uJyQMmH4Y/yhqtNWwtVyNSF74wTlqOcL2GKx7/UQ8ut7igmIkE4kKWdB5hDrUzHj9WzLv8lVjgoHI3b0R5MR91UV0OpO05tkbWF2205tSrMvzJuJhAQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(56012099006)(261022075727099003)(261022115727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EIlFQB21xhpv8xi0KxoJDSykObnOhqXsthSAU516RaAOnx8J/KFnE3dCc4w3?=
 =?us-ascii?Q?uzIs9J9Hxsm7tqvTpGIXCrsXRz2kypQRXb51k0/EOullTjJYZdm89mmIeMX0?=
 =?us-ascii?Q?6ZF84ZnG6i+PEWAZvYIZdoEq9/XA3yNacRekvoKrKLzbkcDzSLUDcHdmgzwY?=
 =?us-ascii?Q?uC5nltASU8H25xbbnOQZOGpuKqPBxN/jfXgbSvXZIuM7q8VihLSBPeyETgZr?=
 =?us-ascii?Q?j82bj5yDILRu6/A0YeEyzEjaER92CNLKDJzqa9GguKbS/5juehRan2g+q6+k?=
 =?us-ascii?Q?JOSKVUdDaIZSEK6z31PthyuUayQWQB4fxooraiTthvzEo1arAfFQUk+4JoSD?=
 =?us-ascii?Q?hOlHfwm3bMXpV4M+GODEmsgiZr5tdP33i78XvVx4N8NDXeFI4K9wTjoDrE/a?=
 =?us-ascii?Q?Sqno0qgdsnCmreq1pS/CMaKJPwKCvtidYPm4SSMJIIY/r6+7BFV2V6yLPAju?=
 =?us-ascii?Q?wTYZBitpmR92q4Cj0GQ47FwskoFIs7EseMmlZTdfsE2LHHpzWgDVo/9hVjdN?=
 =?us-ascii?Q?8MvBfrDJtc4e5RbaRSElOkZLNWbiEysJVCKlj5w3CSbykkFLdsMke5mNVdrL?=
 =?us-ascii?Q?NTQ2TywsIu2tR3PkTcy6+JYaRLOTDdeKHkNLyBic3stVb9hBTJySAo1KvT2r?=
 =?us-ascii?Q?Q7RdamZYgmFB3iGAwIqnoCxJ0ZJct/pNptozezrg1bP3G+dSqrroi1KEQV5Q?=
 =?us-ascii?Q?nut7nL5FKZa+9DGZm7qyiQ4ds4PguqCsq73KffQYhb/+bp2gmW01sZzUSknT?=
 =?us-ascii?Q?9yOz0cHAxvndQ8kcnt7bomf/PaLvoH9gO/Xgy/W+RK44Iscg9kFbxUfhqifM?=
 =?us-ascii?Q?4RMUXotimhrLYe3Tt7ZVR+/hnwdVRDCsLynNit1m1u3WSsds1X1nCIhJct1j?=
 =?us-ascii?Q?9LUhv62f1Vp72363tDG7nafnQDlfisC0E8fc0+LsITJLIJzJTH6u/+XkQDXO?=
 =?us-ascii?Q?sHyKj2zHDPm9ju3m3QqH7Da+9TbVKl8r8BogmojqwRSqsbaE9WSNFv1j9Jcy?=
 =?us-ascii?Q?7kksjF+78S46C5VU2IwCjQh9b/nVU2FeffhNGdTr8ruUe5MJRUKxrhRsiWrm?=
 =?us-ascii?Q?z6H11DsFyOZnmmltXDGdHbducJ/J+luAY4Cuf7xXnzWC07gkr4I8UTNrch7U?=
 =?us-ascii?Q?XSx/OajHgzGiTbqPSYm2k9o3BQ0e3wL52Iup0COT2EN69Gyl1EnXGRPUJ8Lk?=
 =?us-ascii?Q?mSfNnwFZozcrpG8sg2mfdGiZLsydfb6WP3CiAbHigtCmz7j83rKvjYJsUdfe?=
 =?us-ascii?Q?M9O3FAiYmDrMRoGSCVmAHchgcVzUTz1CGUBDy/+PZSB9w4uj28s3jLI3Lbk6?=
 =?us-ascii?Q?ml7PCMX9klUzRIHKtkvawBpBci04XqNoGa8LjS+jyH0WunQjghE5KPY/vYXZ?=
 =?us-ascii?Q?eRvScX4miVcRSRdszcInBHFQMdQgMf8vAyIslXMJClp6nAMZqTg8NNAg6CtO?=
 =?us-ascii?Q?1YG5g3qYZF4LDn8FSZtrLK/x5cozR0ZW3+QP+5DngNqsN/XWrtXl0vw3vGyT?=
 =?us-ascii?Q?CPYp7FMPcCGnFIyl1Pe8V4wzwRDSl7di/0jAO4bxjG981KZEZD4e9wqTRHWw?=
 =?us-ascii?Q?wQLE2vMhuYXUMgo6L6rvtiQtowajqF9B8XYtyM5AIhu+TXZmDHR6jwVO817V?=
 =?us-ascii?Q?jAH+bM1YaenO1z0mq5HTPmM5uQHrTfHt+kZjeGoQVgtnwD1K0c10FJbwHVPO?=
 =?us-ascii?Q?g5cOoNADrcpSFPxgBgmt1vdFGcuslk/BfWbIYFPlv/sVfCkjR9iE0nOosYD1?=
 =?us-ascii?Q?PqxgJud0ug=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b78e824c-3519-4a1e-8505-08df4f062636
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:19:54.3854
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mGdbI0LBKtCmy+4IniGW0E2YS+fY9AnXccmZPPXPmXWjJg3Wi2I+JrQywyqxHl0FFv+/+DsOUK86cu3vO7ukGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8786

The bstr kfuncs pass their format string to bpf_bprintf_prepare() with a
UINT_MAX length, but the verifier only checks that a single byte is
readable. An unterminated format makes strnchr() scan past the end of
the BPF object (overflowing the int parsing index past INT_MAX bytes),
and a format in writable .data can change between bpf_bprintf_prepare()
and bstr_printf(), which then interprets unvalidated arguments.

Fix this by snapshotting the format into a private kernel buffer with a
bounded, fault-safe read and using only the snapshot for both steps.
Formats of SCX_BSTR_FMT_LEN (1024) bytes or more, including the NUL, are
rejected with -E2BIG. The buffer lives next to the existing output
buffers in scx_exit_info and scx_bstr_buf, which already have a single
user at any time, and nested scx_bpf_dump_bstr() calls from tracing
programs on the dumping CPU are ignored so they can't replace the
snapshot of the outer call.

The bounded read may still go up to SCX_BSTR_FMT_LEN bytes past the BPF
object, which is fine since loading struct_ops requires CAP_PERFMON.
The kfunc prototypes are unchanged, so existing and newly built BPF
schedulers keep working on both old and fixed kernels.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Cc: stable@vger.kernel.org # v6.12+
Reported-by: Masoud Aghasi <maghasi@disroot.org>
Link: https://lore.kernel.org/r/20261130054957.570822-1-maghasi@disroot.org
Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
Changes in v3:
 - Drop the no_tracing patch and ignore nested scx_bpf_dump_bstr() calls on
   the dumping CPU instead, so the fix is self-contained (Tejun)
 - Link to v2: https://lore.kernel.org/r/20261130161913.1379563-1-arighi@nvidia.com

Changes in v2:
 - Add a patch to disallow scx_bpf_dump_bstr() from tracing programs,
   preventing a nested call on the dumping CPU from overwriting the
   format snapshot of the outer call (Sashiko)
 - Link to v1: https://lore.kernel.org/r/20261130075303.1261456-1-arighi@nvidia.com

 kernel/sched/ext/ext.c      | 68 ++++++++++++++++++++++++++++---------
 kernel/sched/ext/internal.h |  4 +++
 kernel/sched/ext/types.h    |  1 +
 3 files changed, 57 insertions(+), 16 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index a4a93ed97f7b6..1f99b47feb7c6 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -272,6 +272,7 @@ static DEFINE_RAW_SPINLOCK(scx_dump_lock);
 struct scx_dump_data {
 	s32			cpu;
 	bool			first;
+	bool			busy;
 	s32			cursor;
 	struct seq_buf		*s;
 	const char		*prefix;
@@ -7389,6 +7390,7 @@ void scx_bypass(struct scx_sched *sch, bool bypass)
 static void free_exit_info(struct scx_exit_info *ei)
 {
 	kvfree(ei->dump);
+	kfree(ei->fmt);
 	kfree(ei->msg);
 	kfree(ei->bt);
 	kfree(ei);
@@ -7405,9 +7407,10 @@ static struct scx_exit_info *alloc_exit_info(size_t exit_dump_len)
 	ei->exit_cpu = -1;
 	ei->bt = kzalloc_objs(ei->bt[0], SCX_EXIT_BT_LEN);
 	ei->msg = kzalloc(SCX_EXIT_MSG_LEN, GFP_KERNEL);
+	ei->fmt = kzalloc(SCX_BSTR_FMT_LEN, GFP_KERNEL);
 	ei->dump = kvzalloc(exit_dump_len, GFP_KERNEL);
 
-	if (!ei->bt || !ei->msg || !ei->dump) {
+	if (!ei->bt || !ei->msg || !ei->fmt || !ei->dump) {
 		free_exit_info(ei);
 		return NULL;
 	}
@@ -11355,14 +11358,35 @@ __bpf_kfunc void scx_bpf_reenqueue_local___v2(const struct bpf_prog_aux *aux)
 
 __bpf_kfunc_end_defs();
 
-__printf(5, 0)
-static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
-			 size_t line_size, char *fmt, unsigned long long *data,
-			 u32 data__sz)
+/*
+ * @fmt may be unterminated and writable by BPF, use only the bounded copy in
+ * @dst to prepare and format the string.
+ */
+static s32 scx_snapshot_fmt(char *dst, size_t size, const char *fmt)
+{
+	long ret = strncpy_from_kernel_nofault(dst, fmt, size);
+
+	if (ret < 0)
+		return ret;
+	/* @size means truncated or NUL in the last byte, reject both */
+	if (ret == size)
+		return -E2BIG;
+	return 0;
+}
+
+static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *fmt_buf,
+			 char *line_buf, size_t line_size, const char *fmt,
+			 unsigned long long *data, u32 data__sz)
 {
 	struct bpf_bprintf_data bprintf_data = { .get_bin_args = true };
 	s32 ret;
 
+	ret = scx_snapshot_fmt(fmt_buf, SCX_BSTR_FMT_LEN, fmt);
+	if (ret < 0) {
+		scx_error(sch, "failed to read format string (%d)", ret);
+		return ret;
+	}
+
 	if (data__sz % 8 || data__sz > MAX_BPRINTF_VARARGS * 8 ||
 	    (data__sz && !data)) {
 		scx_error(sch, "invalid data=%p and data__sz=%u", (void *)data, data__sz);
@@ -11375,18 +11399,17 @@ static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
 		return ret;
 	}
 
-	ret = bpf_bprintf_prepare(fmt, UINT_MAX, data_buf, data__sz / 8,
-				  &bprintf_data);
+	ret = bpf_bprintf_prepare(fmt_buf, SCX_BSTR_FMT_LEN, data_buf,
+				  data__sz / 8, &bprintf_data);
 	if (ret < 0) {
 		scx_error(sch, "format preparation failed (%d)", ret);
 		return ret;
 	}
 
-	ret = bstr_printf(line_buf, line_size, fmt,
-			  bprintf_data.bin_args);
+	ret = bstr_printf(line_buf, line_size, fmt_buf, bprintf_data.bin_args);
 	bpf_bprintf_cleanup(&bprintf_data);
 	if (ret < 0) {
-		scx_error(sch, "(\"%s\", %p, %u) failed to format", fmt, data, data__sz);
+		scx_error(sch, "(\"%s\", %p, %u) failed to format", fmt_buf, data, data__sz);
 		return ret;
 	}
 
@@ -11417,8 +11440,8 @@ bool scx_exit_bstr(struct scx_sched *sch, enum scx_exit_kind kind,
 	if (!scx_claim_exit(sch, kind))
 		return false;
 
-	ret = __bstr_format(fmt_blame, data_buf, ei->msg, SCX_EXIT_MSG_LEN,
-			    fmt, data, data__sz);
+	ret = __bstr_format(fmt_blame, data_buf, ei->fmt, ei->msg,
+			    SCX_EXIT_MSG_LEN, fmt, data, data__sz);
 	if (ret < 0)
 		scnprintf(ei->msg, SCX_EXIT_MSG_LEN,
 			  "exit message formatting failed (%d)", ret);
@@ -11512,20 +11535,30 @@ __bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
 		return;
 	}
 
+	/*
+	 * A tracing program can call this on the dumping CPU in the middle of
+	 * another invocation. Ignore nested calls, they would clobber the shared
+	 * buffers of the outer one.
+	 */
+	if (READ_ONCE(dd->busy))
+		return;
+	WRITE_ONCE(dd->busy, true);
+	barrier();
+
 	/* append the formatted string to the line buf */
-	ret = __bstr_format(sch, buf->data, buf->line + dd->cursor,
+	ret = __bstr_format(sch, buf->data, buf->fmt, buf->line + dd->cursor,
 			    sizeof(buf->line) - dd->cursor, fmt, data, data__sz);
 	if (ret < 0) {
 		scx_dump_line(dd->s, "%s[!] (\"%s\", %p, %u) failed to format (%d)",
-			      dd->prefix, fmt, data, data__sz, ret);
-		return;
+			      dd->prefix, buf->fmt, data, data__sz, ret);
+		goto out;
 	}
 
 	dd->cursor += ret;
 	dd->cursor = min_t(s32, dd->cursor, sizeof(buf->line));
 
 	if (!dd->cursor)
-		return;
+		goto out;
 
 	/*
 	 * If the line buf overflowed or ends in a newline, flush it into the
@@ -11537,6 +11570,9 @@ __bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
 	 */
 	if (dd->cursor >= sizeof(buf->line) || buf->line[dd->cursor - 1] == '\n')
 		ops_dump_flush();
+out:
+	barrier();
+	WRITE_ONCE(dd->busy, false);
 }
 
 /**
diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index c77f62cd7bc9a..9fa3bc0913beb 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -124,6 +124,9 @@ struct scx_exit_info {
 	/* informational message */
 	char			*msg;
 
+	/* snapshot of the BPF-supplied format string for @msg */
+	char			*fmt;
+
 	/* debug dump */
 	char			*dump;
 };
@@ -2251,6 +2254,7 @@ struct scx_enable_cmd {
 /* string formatting from BPF */
 struct scx_bstr_buf {
 	u64			data[MAX_BPRINTF_VARARGS];
+	char			fmt[SCX_BSTR_FMT_LEN];
 	char			line[SCX_EXIT_MSG_LEN];
 };
 
diff --git a/kernel/sched/ext/types.h b/kernel/sched/ext/types.h
index 38514d6bf1495..6450e94cc8405 100644
--- a/kernel/sched/ext/types.h
+++ b/kernel/sched/ext/types.h
@@ -36,6 +36,7 @@ enum scx_consts {
 
 	SCX_EXIT_BT_LEN			= 64,
 	SCX_EXIT_MSG_LEN		= 1024,
+	SCX_BSTR_FMT_LEN		= 1024,
 	SCX_EXIT_DUMP_DFL_LEN		= 32768,
 
 	SCX_CPUPERF_ONE			= SCHED_CAPACITY_SCALE,
-- 
2.56.1

