Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055582;
	b=3xHj2JZ/mtQI0OuG8JmXrmPdYf2sQnay6DnXIx/aEGVbBQyccfzIK4wM/GRc6AHY70w+
	 KT9pswfHBg/ouXx0TE2hDv5jbEYi6kBpJcXeuxC5sRf5ex+VI95PmtRKCNVwyZmY/3LGu
	 kFd4/SeDR1FH/vrFfgC+X/+pm+ykMLZwzTjkMHvaXZo2pKxmfDuKJh9BIKIB4GdTgALtC
	 SqL5sWVLLFpeVVhDVUYm49PzoWCSZSVxJudW1YN4NYFxKhzZMDPseV4ZK5aKUBxbBQm/I
	 Ru09V/ojQblj1tQaHMoOm5vZYsf39e42FCS0YKxxMJIA1apBdyJ0Bujm2h+YJpqFYYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055582;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QAcZs9tr2LjAWmZa2Tt+upG2HslWE/LWQMZRS9fD7dU=;
	b=ovoY+QwsIVgO8PoTaM1KlFkGKjmn/iyypthJmSk7BVbW+Zd6w/+lqV1jbaj2lsJnSwUE
	 SgMy13cv7MMJ2s3f0EPcgiV0Vl/dCmxrA6pDSXxf7QWyzSZ+HeVP/KXHb5kv6n9TVVvER
	 F8ZF3cFmMNNjfdFPUxta1kHKySIbYxaSYhnmBA2C9H9FnEAl6a3kgRyXcVBjDkZyEDTDO
	 sr15teRclPQ5uyeZxHo4REpyu/eAetDj07niiIJzoEFIvuvlxA3mb43sqHByz9XAUJDPU
	 M506AQc8CtpxlY/TrsaBYjE1jPT0SjJJiPhwze02DYvyPvRBhQujgpY/LBdC/52WP3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jieMhj9j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.33
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012033.outbound.protection.outlook.com [52.101.48.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F82A606A329
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 16:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F82A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jieMhj9j
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mMoD42NQL7kZlwKx6XmLZ6/Z9lg9/uvz3hh1KEXTfapoX8KrAACOBNllAyLDCpNxjemPORhhfl4O4bE+UsErz6gHendpZXO9gt8gmEtFyFIupePVFJKfq8a16y1wzwK1aW99oaSTrYCfNM/6DLPboAsdodRMq6LnxyGgeRUvv6SrsNW9mWbUXMDs2NVMpCs72MojO7MUXDGQaKH9HCMTVA9TojBuT4wmPWdXBRdaqr9UDY2wn0tDpfQnypTm6sXjegBnMq8X6L8tte+Rmr2SuH1usx3oDqHHkL/7ZQrCzXAMnMkCasMXc9G2z8j8lnIvG0ix7GLBf7xFjTkoY2wXEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QAcZs9tr2LjAWmZa2Tt+upG2HslWE/LWQMZRS9fD7dU=;
 b=m9gBopNOOzrpF7tcQtgbTcJ1fgEFwMKPpuAY42aBDvLBdqxDZMmcdrpU/ZL9RKEBf2UJz6GW1i0bm72dSAJzYytfLTp/ThHDb2dWvixwWBm2FVFXY0JMD/XtS5N6cFhAyjdkCW/5Phy21SyunBkamCfLIYAiTpDniSWoSV9cHMUsJtgMIUXq9aXO0Ue7PXTbu9ZsFKD3pNE3lmvU4iRD+zHHtEIeUEbIZO26zMIhdqJMqvK5FyjDyR/xNT2HrQqJNffsY/jNCIJnqeslXlPVMX/CkqT3Pz1AS/fUiM71yx/DY0aJ3yBfpvlln3sOhRouLWaN2+0Gl36mHhfe4M3yvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QAcZs9tr2LjAWmZa2Tt+upG2HslWE/LWQMZRS9fD7dU=;
 b=jieMhj9jB6HnVOLg39c9TjYon5KJ16lxBKmJk+2ANXqm7UhIdz3dnkTDWwWGnAR46yWdO12MZztoXxa/hh8biRl9Ibx8+g13YqkFZJaPG1Ke4XM/TwcjRV/yOvaATziZvcy5bT1Yqm7DwABYX6sMgJFH2Y1jOIVATqFnUuAaubW54Wm4eIVQHmauH2xF0Yx6t/x7DNU12STl1U4K7BshjLkpdQG3JHBwLfhspLpx2B2iirpETCpWlepfhVXPOnhmJ7qyX/xBGTGUbupQ21ENe4kVT9m4TVK2GXy6i+abHk16NXV7FLNKeiu69ABaE/I0nLNIy8sTUy/ga2BCiJwNIQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by PH8PR12MB6793.namprd12.prod.outlook.com (2603:10b6:510:1c4::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:19:38 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:19:38 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Masoud Aghasi <maghasi@disroot.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] sched_ext: Fix unbounded format string reads in the bstr kfuncs
Date: Mon, 30 Nov 2026 17:18:28 +0100
Message-ID: <20261130161913.1379563-3-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130161913.1379563-1-arighi@nvidia.com>
References: <20261130161913.1379563-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA2PEPF00039310.namprd11.prod.outlook.com
 (2603:10b6:80f:fc03::231) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|PH8PR12MB6793:EE_
X-MS-Office365-Filtering-Correlation-Id: 750ee790-d1bf-4c1d-83ab-08df4efdb998
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|6133799003|18002099003|22082099003|3023799007|11063799006|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261022105027099003|261022113327099003|261022115727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	4lc3mEMm5gW52GtWqQHWJU4O1i3nocX5qHSLsG4zBwRMKF+lXnzv3eI+6aa3YBvIRFhKOLTsHFXQ/ZPI9fAnegz5l2W9pzuoIRT4ndLieWReZfqepkNmKaaK5qO3usXUoZ4CvHGjv2avOkuqnE06xnPIdelEbgh7Hrfpz0ZrC4xLBdAYp0jPa11zJg+3GuHEXPeEJUJfUksbtP84rSX7Dqw62B18GQh9TwTjnApNh8oZUZMjeKCeOrW/iqmkJWCTe4k+6c0nsMOSenN8He+7SwrAQqwiHhATd4hUIaToXL29bOECSRhjhiQdHxJ+lRD7alZeK/amVqjjGF3j2wz9BojW3ZfbAeABve6IL3+uxQxWuMqSXr2aHnkpIuCVpjfjU3Aw1yzOJaJPan9/aqWuE+SNHn+TjCxm5iROJdtcLdgBQwbOwJSO4ZngpqWvbzgD90lS0nK5J8nUM05es6pU0fEVy5xLK1p5wG3Pcp/mPZeb3WMS1lKRhuHv0+ziC1DayYgcZxtRnhpIysYMPxyZPIMLLluC1jBdnZcyDI5P8+Kj3GHJm7LjKEobvMef56gEu3c/NcHRDwZvAB9k5Q0BIC12NRCJpW23drSMvYpJGi6Ld64C7EBsqbZUzTUZw5CDBu+yuPBYv8ig2m6V6gEa6MWcjN+QnrvpVZ6F+TQtrNM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(6133799003)(18002099003)(22082099003)(3023799007)(11063799006)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261022105027099003)(261022113327099003)(261022115727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OhXrIfx2nF/hG2pimwMDLEAuIfwPHOp/KrnRKvsA581mnmyU6j1YYFVahzcK?=
 =?us-ascii?Q?m8oMNowXJI+xRvdUKHrJtj5u92gSx7aoFX+SDl3KaeRaFsyV4idVMNrsWuii?=
 =?us-ascii?Q?Wo+w0nCEBhxJpJKAISJsIyudke+fmlaWCP3XbfPchdlISBAjK0CqQv2EVo+4?=
 =?us-ascii?Q?S8G98uupiiKFlzRFJsnD1Z+LuXA8QHPyM96dCAxCfk14jdHG19nVe5l9wAc0?=
 =?us-ascii?Q?Z7dfynQ2Duh0Wmgzh4BS4/vGvUXuKaXmx9u+HQPMGTiYBahKdCNPuuXf+vyh?=
 =?us-ascii?Q?VgywtB6iX9eA/13C4O/lo/5tJ0Q+Gd6HKJKLD9pJPd4IIqo2gLO7R/wfUE37?=
 =?us-ascii?Q?kKCB5O0FKa5BByu80Pa2lAm4JQpfLR/J6CsPcri2jz4E0TV1xRgK8uR6VTkY?=
 =?us-ascii?Q?6Qc5TzdKDAv59MOC/VGuT63FnZGmEg41jr+fEufMAoPbqbi4ywZbUsCLJMWQ?=
 =?us-ascii?Q?b+2nGOQNNZBgNsxENRsbmXXnBb2IbDlWmiaXUfvWwLWKPY9JKSUOFogyf2VY?=
 =?us-ascii?Q?iiHxGVrCm9wbI5oGmZKd8heY/z3uqX7D2Ohc1Zs18UqcxmLjPCbMXxOGfuFq?=
 =?us-ascii?Q?vnYlYQJKj5xERCEQuiDI3Ce/+EdtCaHwUzknLCT/MLUXL4sDWafCsVhH9VJw?=
 =?us-ascii?Q?6JsYQ8b6xNeEAWupRL3ZxjXESmW4mg3ajh/R/bxP1WcUWXKAWMLfC6FAv9ig?=
 =?us-ascii?Q?H8WZ0NAMQhtqW9MO8KPCZ3D4C//7tm+OeU2UtRyPE9WX8u9JJjambB03iJnL?=
 =?us-ascii?Q?MtXUDGJty0pQ8Xn68TU7WNW7vnA9nB39UxJIub3OToG8mgBIB3dQ8T3uo258?=
 =?us-ascii?Q?vsN8+0J3z0MKYelo6UmqfPPNyEWWuTD/1CS64gy3tJ74yON8U9vl1WgPp9Iz?=
 =?us-ascii?Q?By9sgBxA9sl1d4jjL7CITr3ojDlWKm9pdzQxY1g42uy58ECCVTLU77LN/p2F?=
 =?us-ascii?Q?vVa+k4LWTPlE8HAWczsVao7BpgAQa8LK60pdGrIq45Xn+YDdx7Q5C6WbLgUI?=
 =?us-ascii?Q?TRYA1EB06Vw0NU7VdP94oCfpaAmyC/Qc4fwmWiABrA4rOKhpsJ/EGGNCxsTr?=
 =?us-ascii?Q?4vaFpXBx8WZIaD460aFTFkMvSwe5po/h2W35EA0fthleep2YoVyH/dY+i2/0?=
 =?us-ascii?Q?vYZLi0IElxs15rocu5mxy98UGb6AzbyxLw80IcjrhHT56gGQBoGRqUF8hq0w?=
 =?us-ascii?Q?LquNTp0KUttQUi+eM9RL5ben12gvtFYmvgLNgacbg0dhtMrCcqPLpbnp7cuB?=
 =?us-ascii?Q?qp/3GbbAjO6Av50f3okmJ/bQpa/n1p4ckG4/TYbjvfJ9A2IQkr3P2vRNrKKE?=
 =?us-ascii?Q?VjDHDiEGVT1132NWmqh+UPRNOfIeNq4GaB+cP/XWySj9SAGBhVhcMul4azHP?=
 =?us-ascii?Q?Ixjg7hVmJOTEB9m1hyFNhU4syY8GH13VK993ZiYPGxQV8Pg4IRa4xQYQBFJR?=
 =?us-ascii?Q?xmydhONGZhVZ/pnYuzbBQ8YYZZsV3arQCtDTOQyHyQxdQpEIaMXJBFsoNsuF?=
 =?us-ascii?Q?FcmWBNa5nfj1aoZPyfg18NcS9oHly8xZntKQ9xAv1A0at77iyScWPeOyvoPF?=
 =?us-ascii?Q?s0Y+bhh08TAwNRJdeIYU+2ChXZdtigkqUG8ymCFcnQWzpGDv1SG0Os8P6GzW?=
 =?us-ascii?Q?aPTOhK46eOG5L969r4HTnN6W5QG7y7Of0KaOZ9Iqk8ZTXj6PT4jQ90TChiiX?=
 =?us-ascii?Q?bZXdgDp3tgGk0waUColjBgS8rYlsh1cKvgMjh3NRjPURNhtOPAhHyi6EUmP6?=
 =?us-ascii?Q?GQT5FX8Vtg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 750ee790-d1bf-4c1d-83ab-08df4efdb998
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:19:35.8237
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qUksFgVE2YUv3T5zHvz+jjsJo7mtPi+wHLTEbhrsuzAuuzp80+4/af3WzV8GRtdyztbqS67X6xhGWE/MdkOjiA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6793

The format string arguments of the sched_ext bstr kfuncs
(scx_bpf_exit_bstr(), scx_bpf_error_bstr(), scx_bpf_dump_bstr() and
scx_bpf_sub_kill_bstr()) are passed to bpf_bprintf_prepare() with a
UINT_MAX length. The verifier only checks that the pointer is readable
for a single byte, so an unterminated format makes strnchr() scan past
the end of the BPF object, possibly into unmapped memory. If the scan
covers more than INT_MAX bytes before finding a NUL, it can also
overflow the int index of the parsing loop.

Moreover, the format usually lives in a writable .data map, so it can be
modified by the BPF program between bpf_bprintf_prepare() and
bstr_printf(), making the latter interpret arguments that have not been
validated and prepared.

Fix this by taking a snapshot of the format into a private kernel buffer
using a bounded, fault-safe read and using only the snapshot for both
preparation and formatting. Formats of SCX_BSTR_FMT_LEN (1024) bytes or
more, including the NUL, are rejected with -E2BIG, which doesn't affect
any realistic format, as messages are already limited to
SCX_EXIT_MSG_LEN.

The snapshot is too large for the stack (these kfuncs can run in NMI),
so store it next to the existing output buffers, which already have a
single user at any time: scx_exit_info (per scheduler, written only by
the winner of scx_claim_exit()) for the exit path, and scx_bstr_buf
(serialized by scx_dump_lock) for the dump path.

Note that the bounded read may still access memory beyond the BPF object
up to SCX_BSTR_FMT_LEN bytes. This is not a concern, since loading a
struct_ops program requires CAP_PERFMON, which already allows reading
arbitrary kernel memory via bpf_probe_read_kernel_str().

The kfunc prototypes and the BPF-side wrappers are unchanged, so
existing BPF schedulers keep working on fixed kernels and newly built
ones keep working on older kernels.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Cc: stable@vger.kernel.org # v6.12+
Reported-by: Masoud Aghasi <maghasi@disroot.org>
Link: https://lore.kernel.org/r/20261130054957.570822-1-maghasi@disroot.org
Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 kernel/sched/ext/ext.c      | 50 ++++++++++++++++++++++++++-----------
 kernel/sched/ext/internal.h |  4 +++
 kernel/sched/ext/types.h    |  1 +
 3 files changed, 41 insertions(+), 14 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 928652dbeb1b4..c98a01eba04f1 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -7389,6 +7389,7 @@ void scx_bypass(struct scx_sched *sch, bool bypass)
 static void free_exit_info(struct scx_exit_info *ei)
 {
 	kvfree(ei->dump);
+	kfree(ei->fmt);
 	kfree(ei->msg);
 	kfree(ei->bt);
 	kfree(ei);
@@ -7405,9 +7406,10 @@ static struct scx_exit_info *alloc_exit_info(size_t exit_dump_len)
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
@@ -11355,14 +11357,35 @@ __bpf_kfunc void scx_bpf_reenqueue_local___v2(const struct bpf_prog_aux *aux)
 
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
@@ -11375,18 +11398,17 @@ static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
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
 
@@ -11417,8 +11439,8 @@ bool scx_exit_bstr(struct scx_sched *sch, enum scx_exit_kind kind,
 	if (!scx_claim_exit(sch, kind))
 		return false;
 
-	ret = __bstr_format(fmt_blame, data_buf, ei->msg, SCX_EXIT_MSG_LEN,
-			    fmt, data, data__sz);
+	ret = __bstr_format(fmt_blame, data_buf, ei->fmt, ei->msg,
+			    SCX_EXIT_MSG_LEN, fmt, data, data__sz);
 	if (ret < 0)
 		scnprintf(ei->msg, SCX_EXIT_MSG_LEN,
 			  "exit message formatting failed (%d)", ret);
@@ -11513,11 +11535,11 @@ __bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
 	}
 
 	/* append the formatted string to the line buf */
-	ret = __bstr_format(sch, buf->data, buf->line + dd->cursor,
+	ret = __bstr_format(sch, buf->data, buf->fmt, buf->line + dd->cursor,
 			    sizeof(buf->line) - dd->cursor, fmt, data, data__sz);
 	if (ret < 0) {
 		scx_dump_line(dd->s, "%s[!] (\"%s\", %p, %u) failed to format (%d)",
-			      dd->prefix, fmt, data, data__sz, ret);
+			      dd->prefix, buf->fmt, data, data__sz, ret);
 		return;
 	}
 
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

