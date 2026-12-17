Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797526468;
	b=XG3UyWY+msZbHwLp9UxhsrqxHccZ7fvXyOE59nTMJKpKvHHgA/MNya2kpsfyZZw8Dyqx
	 5YxtprpNFeYQXt0LTktneGTBxdFKmD6pHvCGodzsFpDHgVWZrEZRUJhhSHtCbwB2G+oCU
	 EEZ62F7xvEzfD0Uav9pkGJXggqUXls+xUfAT7/AfHJ/xs2Z3KxXbTpLHn1KqDdS6VIcOk
	 N2g3EhADwjd51Cz7yqP5MMT+erE8myzlNaFekveSmC+M6A4OknU+PYTnT9T2EkTwrr4Il
	 SdE5ILngAjsJOb6CtFhMzIpI85ZFrrYzUjTgz/KaeYQy4HuI8KLCuw0PIQTy0l5+D+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526468;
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
	bh=IYVXmocDeNg1w7B41lCL9E+8/GpF/W39Hb2ppufDmoc=;
	b=z4xJAOae0W8dP8/+Htad+OanyD9vOd+EGZeqwx/Bpwg0smmRzL1H8oxUUQqfUhn11J7e
	 cogd6xpwR2Ue1pjcuQIWASwhcQOvGt5n8oD0ZW0JKfTUW0Nc5eu3TWvHy9XHFDdhfM54I
	 yz+zc+cJK6jG4aathdYgpvYl/BZjVtkrWof2a/mFir5EzBvBCxbqhOqKm7rs1UNroHsOt
	 nhCaDEUBnzCB3lnAmCzeSTkrPideUzqdXlul29wFgvF12JwfCH7WgGy22X5TCGCB/on2f
	 jzf+885fw6WR/nPcRC1NYbexm6v90CNNvTIie5t0v7aiW92nRm4yaufaKJKKdtie8JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DAbYJdqw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.0
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010000.outbound.protection.outlook.com [52.101.85.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFB8606A697
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 16:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFB8606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DAbYJdqw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CMhgdQmmL+p9bFv/KsQApAQKi8hov+EWLFV2zuJR8AlqNaTAx6hKBFvx3Teh9UgPd1W38jtt9qfR93QRVP3UZE7He3ZaeAzYcAlchaxmP7OKjjuZxG+Vlp+EwdjEyB2xOu7Gckey2zTi2yCuIIfhG6DSATo7Kkxa7bD0CjWcjVqLvcqnisGY2ja3Oi22WR7MY02N2JNz9dzAZZhjVoud/kg1yG4AomUEM9i1WWJARBmmB8i3ZYYmVzdyLbw4TQ2X9bZCw6bfIECbxhm1hA/ijsGNzvHN3O+eaPD4g6hoG+UyayLvo+2Rmo1TTDMUtik59whDU4kcn3qfaoBEzYKWTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IYVXmocDeNg1w7B41lCL9E+8/GpF/W39Hb2ppufDmoc=;
 b=hB07dq0/jhxqCCteXDa8uAEqqmEM9ZYRSBl6hQm2oXgWli9FEKGrLZ7reok3ToKc43WpgVThRgGZ4bf7gj+cxzcBO1HL82KaRQ4p7q7awa5PKQGDdyknLZaeY4MlD0I58G2UKpedgD9ry+rIje+UQfqXNzGeeqnKJDcUZQg9Bo5CiihvnVWxiVuS7U80glsq3Rm2KBEdDz44GSuI307Y04y3WoXqfUlm1bxDWFoPi8j+v+HewBMrLIiECOzmKthgEFAuK3j2oRSMnQ9TzLKCJJiBsgj0wzCdrTi3jRvuzAMtwibmumwF2J08wHgvofP2ln9baFxGdeSOrIgv2IqOUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IYVXmocDeNg1w7B41lCL9E+8/GpF/W39Hb2ppufDmoc=;
 b=DAbYJdqwXU5LikRFav0x4f+yYNvHzV86gKVRlGwVyM2rvB88DZdnsE7751Fx/mlLII8AUItUprPmrvDZr1RSMqWjsWoQlBBjbUukIPnvVHdrLvFIv+7CjF0KuRr6hg/D0av2JbMrinxPPN98RPK/dNUq0PVWIcfHiISfv4x97ozN5iyXCBTQLvafWofPj50LphFWPmdBSQsY3L2XOa2RCOBau1mu1+sPWh63cGW0heHv6PIwDh5VEaG60FIisXA3zxQSjzu+lwr7TfgWW77IQI3i4qJybKziOD8yDuZzq/j9tlhOOK0CMSZ5EdPm1m+lMf+V/vHAr8dFJjmOzzgn/g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by BY5PR12MB4243.namprd12.prod.outlook.com (2603:10b6:a03:20f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 16:54:25 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 16:54:25 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Tejun Heo <tj@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	John Stultz <jstultz@google.com>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Tao Cui <cuitao@kylinos.cn>,
	Peng Huang <penghuang@google.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] selftests/sched_ext: Check that blocked donors are never enqueued unadmitted
Date: Thu, 17 Dec 2026 17:52:37 +0100
Message-ID: <20261217165341.2976299-5-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165341.2976299-1-arighi@nvidia.com>
References: <20261217165341.2976299-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI1PEPF000015D5.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::606) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|BY5PR12MB4243:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b8e783d-1978-406f-8f4c-08df5c5e67c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|261022075727099003|18002099003|22082099003|261028144727099003|10067099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|6133799003|11063799006|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	N3x212c0laxEwn0Q2KyOurh1LuB6fMdluTzQzl0qf5vgYBBdM1rwJvDF7n6EAW3o6Zx3tStZ+f5fvou12SQaAr/GmmDMpJUCZCkwO3J/VUuvABfLKtAHhH0Q5NoHMOE1dUNuqzYLTCGgZGixJEOEA6F9MvYPt8Mnqutulz96OzadBbNugE7BFudm2+X9KpCZJ63B8uzRkXcaF4QXlIeYQ/xWogT2gTkY4Dw+zePgTlmbE9fUgVGRmYmJ3XJ0lJrm2MAcgKmFqsbZy17ypUuzrVLKeUCnfxJv18rT+/HZrC6r8gmJp1kt9z+rXYIpMbjggDroaBFymkXhKBnIeOF846FnvxX94a5ryIT1r6MxOQOqYGbVRrQ+H2Wr4oMG2klC1+hh/uduc4gH3Cdes0s2vaZiJqtc+nJC368kvz9VsJdFPBl4u3PaOOgsP9Go7MJGxB11REbX0XaQ6LdktqsThn7o1ILo3TXUnA00QUjqc9OIMliq268yn+uwy9vtlT27pc1AeBnxCH4GsaLFKD/n0L8CTdIftZ7qpSzDnB2HcYy9KtyHu6XtEfLNYfLaJtHQzkWwDbCsCvgWsBn47QC0U/EJNC0DO8rVgHkspzZQ3A/7RgnV5o0sZX0Xpn8gps8ca/Th9QG2PQCKhOKogetwsth01DmEVRTYuZxR+bmBE7I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(261022075727099003)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(6133799003)(11063799006)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rqO1qW19OLCkdGocK6W99EnGRv0ggr7Bq2AAqB/PEFnTS7prrqfp7pNWevxM?=
 =?us-ascii?Q?m8wfqY2pQO1s+BxF8YLqjVMCEGljIWwPjg7Qb9f8m5z7xn1TZP4HF1412jqK?=
 =?us-ascii?Q?v1TxUtNxcFKsW1TS0qxTmIEC0jK6AZu8qw3bYENwfhB1P+h8gJTMhnVHT9rg?=
 =?us-ascii?Q?cdwBlvGPsRNhbwinj27p/khTL3OK78sTdp8OPRPTTOzbdSoNcpcvArjJ8Re7?=
 =?us-ascii?Q?9L0U0XhBfG09AENi4hL5EDMOhGaM0QY7PP2W1c1HuhW2MPWVsM+RKphYr9bk?=
 =?us-ascii?Q?mFbz/yfx+nWp2U6q3KVzJnTRVooHsnOvclKJjI8hdtplkjt9N+W/azXCAfBO?=
 =?us-ascii?Q?6NqwoUZZUxE5jYqZ2S8eQTfRs+xb0rsT+wMg96/a2RmGRW4oRe/cUJlxvoPC?=
 =?us-ascii?Q?+eqcK4jgqyDZyw7IhmVLgKIHCPcH+W6bYCmgxvffTonZirptPP5pGizTNGUI?=
 =?us-ascii?Q?MecWSXD6rD2Sa3ctILZOhSCzfii8JUlz22FT+mXBxCAuC7gtFb36CDz95FYT?=
 =?us-ascii?Q?OeXrx5hlGwcw3Z4xMSYMpx88RA4KQ6/Y6e+dmqFQu1xlg/J8PM0nfLHWw2YB?=
 =?us-ascii?Q?bGYE2LQGiW2qkqKPvHttM7TvDOw98c2vVQh4QeU0sxRd+hBPB0BtrQQUOO1h?=
 =?us-ascii?Q?xHedhrFCvF5D9/SVALgD7JqdAS1nRs2erEVhjmc8cZpDJRPeOR77EICLNcxD?=
 =?us-ascii?Q?XxuyHlQ1kX1Whmw34LNFWlTOxHsp6/ny1eP1itDgtteDxfcQ0hZ8liecDtwr?=
 =?us-ascii?Q?gwtAFRsQha28lbO3IIpm6311h6KsNIgVkJrrK/s77YcLVSMSmOYXjP9eTnoT?=
 =?us-ascii?Q?Y0pCUdX0rA1B81Im38KUtnIlT/ncRaNitZ/cK33ZCMXmwe3rzmN36ggj9d6H?=
 =?us-ascii?Q?qzAlQRhSG1zwgRV3EjZyIZQUK9h9GfPiEbEe4CkojuDdd6xFRyjFmqzry/h4?=
 =?us-ascii?Q?kdQuaw+dUl27UsPf/8WxKjcYMnO6cwySMg6cRyyinRLQTlfm4IDmxtLklU3t?=
 =?us-ascii?Q?5cSUblYvBYrHdUwY3WUKncWsWvhJjhh0VRroVTqNu1EMCzUERS/7v1DoGAJ9?=
 =?us-ascii?Q?rFeLIUkBlIaAAxjPHyM/ATxqNRmLFsHzjG9tKB4OPI5atjUvpdsejdNdsS5h?=
 =?us-ascii?Q?kmFGpXsk7IC4XsRxiNM3frUYit5T/6iDdrBASsa/tIwej9eFVi5E/VUf1Q1i?=
 =?us-ascii?Q?wTxduFNVrK9bVtoqGVvPS40wtF3PIAcp9AM5E4e4gl//qN6ST75WU0dhXQJf?=
 =?us-ascii?Q?pOAoUuJrL3VmRTPoTdM7vzYJJ7EH0WJpYtmSoKfwiy2G9xMsuX6aoz11JNkM?=
 =?us-ascii?Q?FHRv/kNxu3MUAH0EhD39FDWKAY8vFuj9WlvmV1n5ba4iXYgkmKF+CSg5oFZH?=
 =?us-ascii?Q?d/JTUA8m50do86XIh2xJ0/hPklKzRxgGAY0WNc2zGmnrSYHCGSu5Lf6yVNP1?=
 =?us-ascii?Q?r2PustL4FXsPVh1in31vu6OdKBCFApWBdiMrluiWiWXH9sscx6F9mBNsDwU2?=
 =?us-ascii?Q?iKZjY5d3Tro0qrNmFosaSflp0N3UP2cpcgXpRNCGzHRHiUBuRBC+1ThNE0Ww?=
 =?us-ascii?Q?nNGUXNisvU3VX0JdBwvZaS7thoocXC16hDrv8UXaK/2BEg8y5kNDijGFPUTj?=
 =?us-ascii?Q?gofYjNf6AXXGzn/oVLMDZzfe3BxvVG6LDJbjjDWaWDbzwZrUBZ9peyt8Oi7n?=
 =?us-ascii?Q?VEGAF85v2wvIEBMRi1Pqt19b0ka8QOvnqxSeYeNaMAqRdEUwl4tWlAE6BZqY?=
 =?us-ascii?Q?GGb0PeTBYg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b8e783d-1978-406f-8f4c-08df5c5e67c7
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:54:25.2677
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Mq73/+TFQDlFZ8jLklYzn8T9RasVGCnXIBeyoGLmAXlRPUoNPytrIOawLeWoyAq0grrN6XEos6bMtOrQfQc6iw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4243

enq_blocked attaches the BPF scheduler while the fair class retains a
mutex-blocked donor, so the root enable moves the donor into sched_ext
through switching_to_scx(), the same path taken by every other class
transition into sched_ext, such as PI deboost or sched_setscheduler().

On top of the donor state checks, verify that ops.enqueue() never sees a
retained donor without SCX_ENQ_BLOCKED during the whole run, including
the scheduler attachment. A full wakeup enqueue happens before
is_blocked is cleared, so SCX_ENQ_WAKEUP enqueues are not counted.

Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 tools/testing/selftests/sched_ext/enq_blocked.bpf.c |  9 +++++++++
 tools/testing/selftests/sched_ext/enq_blocked.c     | 11 +++++++++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/sched_ext/enq_blocked.bpf.c b/tools/testing/selftests/sched_ext/enq_blocked.bpf.c
index 212690bf4e07b..72d562f16b694 100644
--- a/tools/testing/selftests/sched_ext/enq_blocked.bpf.c
+++ b/tools/testing/selftests/sched_ext/enq_blocked.bpf.c
@@ -20,6 +20,7 @@ u64 nr_blocked_enqueues_donor_cpu;
 u64 nr_blocked_enqueues_owner_cpu;
 u64 nr_blocked_enqueues_other_cpu;
 u64 nr_blocked_wakeups;
+u64 nr_unadmitted_enqueues;
 static u64 vtime_now;
 
 UEI_DEFINE(uei);
@@ -34,6 +35,14 @@ void BPF_STRUCT_OPS(enq_blocked_enqueue, struct task_struct *p, u64 enq_flags)
 {
 	u64 vtime = p->scx.dsq_vtime;
 
+	/*
+	 * A retained proxy donor must only be enqueued with SCX_ENQ_BLOCKED. A
+	 * full wakeup enqueue happens before is_blocked is cleared.
+	 */
+	if (p->pid == donor_pid && p->is_blocked &&
+	    !(enq_flags & (SCX_ENQ_BLOCKED | SCX_ENQ_WAKEUP)))
+		__sync_fetch_and_add(&nr_unadmitted_enqueues, 1);
+
 	if (enq_flags & SCX_ENQ_BLOCKED) {
 		int cpu = scx_bpf_task_cpu(p);
 
diff --git a/tools/testing/selftests/sched_ext/enq_blocked.c b/tools/testing/selftests/sched_ext/enq_blocked.c
index 54ee5633c5720..ec6ffb9625fb8 100644
--- a/tools/testing/selftests/sched_ext/enq_blocked.c
+++ b/tools/testing/selftests/sched_ext/enq_blocked.c
@@ -497,7 +497,7 @@ static enum scx_test_status run_one(bool enq_blocked, bool cross_cpu,
 	size_t i, nr_contenders, nr_contenders_started = 0;
 	size_t nr_contenders_joined = 0;
 	u64 nr_blocked, nr_blocked_donor_cpu, nr_blocked_owner_cpu;
-	u64 nr_blocked_other_cpu, nr_blocked_wakeups;
+	u64 nr_blocked_other_cpu, nr_blocked_wakeups, nr_unadmitted;
 	struct enq_blocked_stats stats;
 
 	err = select_test_cpus(cross_cpu, &allowed_cpus, &thread_ctx.donor_cpu,
@@ -815,6 +815,7 @@ static enum scx_test_status run_one(bool enq_blocked, bool cross_cpu,
 	nr_blocked_owner_cpu = skel->bss->nr_blocked_enqueues_owner_cpu;
 	nr_blocked_other_cpu = skel->bss->nr_blocked_enqueues_other_cpu;
 	nr_blocked_wakeups = skel->bss->nr_blocked_wakeups;
+	nr_unadmitted = skel->bss->nr_unadmitted_enqueues;
 	result->nr_blocked_enqueues = nr_blocked;
 	result->nr_blocked_enqueues_donor_cpu = nr_blocked_donor_cpu;
 	result->nr_blocked_enqueues_owner_cpu = nr_blocked_owner_cpu;
@@ -830,8 +831,14 @@ static enum scx_test_status run_one(bool enq_blocked, bool cross_cpu,
 	       (unsigned long long)nr_blocked_other_cpu);
 	printf("  nr_blocked_wakeups=%llu\n",
 	       (unsigned long long)nr_blocked_wakeups);
+	printf("  nr_unadmitted_enqueues=%llu\n",
+	       (unsigned long long)nr_unadmitted);
 	if (status == SCX_TEST_PASS) {
-		if (enq_blocked && proxy_enabled && !nr_blocked) {
+		if (nr_unadmitted) {
+			SCX_ERR("ops.enqueue() received %llu blocked donors without SCX_ENQ_BLOCKED",
+				(unsigned long long)nr_unadmitted);
+			status = SCX_TEST_FAIL;
+		} else if (enq_blocked && proxy_enabled && !nr_blocked) {
 			SCX_ERR("ops.enqueue() did not receive the blocked donor");
 			status = SCX_TEST_FAIL;
 		} else if ((!enq_blocked || !proxy_enabled) && nr_blocked) {
-- 
2.56.1

