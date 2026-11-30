Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025197;
	b=WDcO7Cmfm06G4ZzWGWq6KZ1afo1MS5xnIWsjUptDPenLTTExzTLUggyayR19MokDgEsj
	 8eLniR6+8pjfTNLdauYywddmDs1AqlViZWCjKiTIZyyQdX1nIzn3KcH2SZC31j4r9UWb4
	 3qLRUcxyFGcNY4FIJx6g6cPAlOBYAiGdXv8pyzAlSAzKEL3/Iv7Yt2pW7HcYHIIIGVuNI
	 gHxOqjVn/JvW9zS0hufPsuxDQzLMfGfUg7RRhPJKZNDXQDH3Cp+TMOiSKk3lmjIW7MENi
	 /pHpDq7cFJokoDCHDFb/aVD0E/48FOTmE60FDnHCl6C7mAbsx0zWJ4VzQQpN8bn7N+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025197;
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
	bh=FKEU8qjCdrosVWEuEJrduqDSFYXCCtHl2TiCxqXmebw=;
	b=Wr8LWNVlSMdVJHFfp6UAWSichkBZhKMuF8mD19Pu+bKqwWLjOe59ZzRJzPG7rcSnMl9b
	 88gmfgeYa6faPmR+4E1rRJuHqiGe5PfJ7wN5wLhO1OeVzejzCkxzTqaNpx+iex8pehyAi
	 frld6o/8AhdRLKb7bZs52hAp31Rhfc1ys5ol9gHuGb9b7he9KryW/svMORVteZckjQHQi
	 Mzb3cn4z/jM1fQ9TuwBq/pLWvaVGbgudupp84D8JJM2e2YL7eVF5Tu67XY3iy8FWfInt1
	 uLEje6rzjeWCmuCiJ5DWGSegnruPkAyMF2W8qh/Zttky00yVyyF+F4oWDz6+ykahX3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W1vn1hxE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.59
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011059.outbound.protection.outlook.com [52.101.52.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56691606A329
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 07:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56691606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W1vn1hxE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qxe8b5o0DkYjFa8ZCuwJ9iqLLmSt7KNKltnpDCzP7TamsG1y9jhEr1araZdVqor9ba5ETBc4xDrDKTYyZYkIXlauOWy+t2b+1Y0P7j0Y7w9NOkOvsgzbWZiuq2eLHyDfQWQ3xilhEXvr+KfVQYAvIhG7R2599xDnW7OksEHwM7GvOOjlfIVNFk5HCHG+gfXDUKpdKvWsESQOnGNC/6Rf7BPfdDzebZ7A0p5nCOJS4LrYFxOOQm2xtDNsnupEO1Lzmy1+SJ7/vN3J4lxD8XNM9ekq2eIojyq1eo8AugsVhNnGbQ7wflF5FinIuXxuh5iG8zqJCA3k3510jhtLCpj6sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FKEU8qjCdrosVWEuEJrduqDSFYXCCtHl2TiCxqXmebw=;
 b=tcOyG0WRivmQQmfIBC4Ka2gqOmn2U2yYYo3tunoDTfddsbWDHLsBR+uxYScurtda8kQH67Gr7whqkc8dOozo+60yhqo/EYxuE8XxeK6afeIeRD/+AL7sHzyDGEbZAVeZai0CxeYIso5q2Ot3Agi35i/LjUl88bnjPl1hjUMVd7PDOT49lmDXq8CO4RLZ56WKwOdXJr15KnQ+jXJyxPD/9CU7eSGQjZaXIQGG5DiTIM6Hls/By4bunKwJCEso2XBaqxLHce9UgA9xlhj9ktUTtHnoHh4FOTnr+D+ebxYskAAQfErJ503JLSEFYRnUpG4DZrG3DLCt76dyQgW4/BhJqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FKEU8qjCdrosVWEuEJrduqDSFYXCCtHl2TiCxqXmebw=;
 b=W1vn1hxENOn0qdEmBsv0iC1+HeZDKxdIxEGKZ4bPGcll783EY87d/pXZoiCYZN2M8IV0EGLhPoFNGUQD4qE9PLHRc6kDPsw0bzc9b/FxsEQQp95Wyy3tI5fethV/kTgZcdzlVH6d7TcFGnOFHXakqtC8vezgkLqREvl9FmS2sc41cGzq3IqEK7YPmkQKubP1ml6UcyZJl9Wco1atjpGTRnw9p+ahiaVtBKICCSd6HGin49bZ9NZ4o72o7ZtVPFYKvluwu1kDfIJUg4JDy3HUVvs9mSpRmxdizbzBmZAPS1PjvpJVCJzJRG2ciZZHPMtiLeMxLciBK2CSQbPJEtVB7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CH3PR12MB7523.namprd12.prod.outlook.com (2603:10b6:610:148::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 07:53:10 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:53:10 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Masoud Aghasi <maghasi@disroot.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH sched_ext/for-7.4-fixes] sched_ext: Fix unbounded format string reads in the bstr kfuncs
Date: Mon, 30 Nov 2026 08:53:03 +0100
Message-ID: <20261130075303.1261456-1-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0149.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::15) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|CH3PR12MB7523:EE_
X-MS-Office365-Filtering-Correlation-Id: ae8342a3-228d-4953-7ab6-08df4eb6fa96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022115727099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	uA1h8TkO8oWLHTqt4bA6BE7ipN0TzBqGh7Sj9On+qV+Ed5fAIevjINbDwQ3Vd+qp7p8XKnyZ87CXWHn7koDWmb368xdTCs8CfVqiEgFAsGpWWtjZ2yRCRM0BSxZ01biQFLK3kOFkBMq9qMpjDAZEr257+5Ua/bz6QxQeZ1U+xvuOKI1rRpWaDvTE1Jom/69I1dBOIcXTv6mHQnDPE1QrOpSbQ8QZ6xbjM/3BSO+sKoHP/6MIAhjvBbMQoMTYqrx8D9Kbt7vKZ/D1ve/72uzyJUc9lxJgFaQwfo2eVnnLkEz159mgWGZhlWNDDUvWzuidVSOFcxNdjMQweJePZFcvFcL7YN59lpbA1VjAT/GWOd28X20PtFKC1YDgH2hgQeC0QTMCe2gn4FBVSRLED9bkMyuOjonxj4AMSixRpIwXsbdYakdQPlPnphTtUKojRy4/oeIDysIK5WHb7Ifwlr/CKty/MYQkku/dP5FwJlWaATmeUnmYuGVltQimCgcyRXNZApPPY7zI+/KvtB+QRgvA8vSsN69Ehupl9WA6JnRPIE4j0lOY1iNjR2G1xFXogzkJNJue+dTIhynglASgSN7P2wBqX6XScHPlJc4/nYm0Tu3U+B+YZUUPeSbhIHTED/bzcPLC6Jg6NHhaF3YPVY8udL2rE9gQXHey7eMEuHAb45k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?notU1nQA5IcWetYaUiE9rLNQPdKArGOezh2AwjjJxHa55bd1F7YD3Dh1fYWQ?=
 =?us-ascii?Q?lqeXygdg+KTPtbwULOsUwS+oWs/Qa3jxkZrmnCs0XXakYV/0r0SEEBQ217gC?=
 =?us-ascii?Q?ZpmcLoBxsntAjWRD1JogucdhrCnWfNNgr/bSqyIU/3E5N5b8KGXCvTLvTx1T?=
 =?us-ascii?Q?hNCcfscVdIC0/PQitQkSw4lrsLYhAXTdIyF3d78M6Rxv+tJmYLmPA2zLOUoy?=
 =?us-ascii?Q?Gq15UrFTuORuTejhnoeqjQmVGKUmm8cOXxGFJ4GyEa1oE4E4ayS2wsvayL03?=
 =?us-ascii?Q?BY6xI2E8ppRtG6SOARWMny5VzEErg3E5++tNanHd1YefWWYdz98sw+vYOi2h?=
 =?us-ascii?Q?MAXeaHQJGbvyiP4ybvfQKE7jFzDDqocOBVLITb4nZobYxuIDKN4RRb4HDJNY?=
 =?us-ascii?Q?I19P9BABjI5EsS3bCQYAKXLnseCYCLgXXc17sDjeOvwhHDydaVKbN2G0J8DO?=
 =?us-ascii?Q?WCn/fQaN2xzRkfieoGc6xVDsUyfgDsnJzch+qt/5nGbC08yqi8zPV7JCJuTC?=
 =?us-ascii?Q?JXjXQNn65+CAoibY3VCjjhwH62x4ihMYkoMIwIzK1YYcFRBLdS2xIOBqPeel?=
 =?us-ascii?Q?9VQn1syHKD4wdov1NYAsCbEzBHpywxEQJJzrOc6ZjzkmwboEPIbm1e06HYFi?=
 =?us-ascii?Q?8bQ3EecQI5dqvhFcjZdOEAeYGuUCZnwej47rKxehk/S7iYGf7taCswE/XrBJ?=
 =?us-ascii?Q?odLgK8zW7NB4RqnT2+J8zVkwjLQN2d3Ot9uc9uEitQpUnatwTKkMhNy4MHyy?=
 =?us-ascii?Q?vwFF4Esb+7SE2vxwcaqL/yASlA50BDZPSwu4AU5BDBA9D3J4eTvGiTo3jLn+?=
 =?us-ascii?Q?w7fN1EQ7hO5+PGa5kJ5Sah+TqvfmZi7DKA0EVC0imqG3/XCdcgCB60E93xMs?=
 =?us-ascii?Q?aPLRCKebzzMwu117WmRNFjZB7JWUNMFOdacOqFIjuu/JdDAOcmOfJXKCErKo?=
 =?us-ascii?Q?gyG6szBBdxjISZ+efj4hL55jeyLXlYkt2VjBKKr0D9Cpm4TMjl8mXSRoOm1n?=
 =?us-ascii?Q?hcreNltQAQY/nFIs7jufXJEeDO44DlTVavqsrQ0pEkkoeZwxmr55dsu/ijI1?=
 =?us-ascii?Q?oXKd/qfHCQd3p5XdX3wSCIXbJFcZKC0r3ShKjubeZZkYhLbQL4tPQVgBRVDq?=
 =?us-ascii?Q?jPVFF+Ifa4K8Gbs0ulu4gk5K6VU6jbIPZdNVMqtHpLofz6XdmYkZ/8X6KqPY?=
 =?us-ascii?Q?kX6+ZkKdRIOFzUez7f7cMROVxKBkBj4mrchBIAiycHjY3lrXIdFQSoOh5Vni?=
 =?us-ascii?Q?DYPfHKUSq+GHwFQ+H1/KbmVG1HVydT4qF3rGDW/0waA/YId7lZzPDqNS9Lmp?=
 =?us-ascii?Q?XD36Sq8+wZV6M8atAluYvZTg4aDrlhHeizbUS5mTOY2kU545aT0F1DzQRUoN?=
 =?us-ascii?Q?CLbr+oaqN2M522VPnIInK/Z78docm3CoZvLuhLzejO9d0+Shh4NfzVjpzpBY?=
 =?us-ascii?Q?RUlRhsTLaFNjUm/2jYZlll+EKL4svGSCjq3zx2GWPzv0+rapjIxLJxYnwXCR?=
 =?us-ascii?Q?zXSWoY2xWZfAX1HZisaihVdN0QsWsUiI/2jdPsqTV20Fw/YAEU1A8rk+6V4j?=
 =?us-ascii?Q?jXcRoFLx0mraUM3fGeqApVlooxTSMLYDsOF8noKRCCKDDosGsMDIkIoygOC1?=
 =?us-ascii?Q?moGVYhnJk4OjNu6LZykDbnTnyDyC/OShGXiF6BxRMQAku+FiUXY6902DwNo+?=
 =?us-ascii?Q?tI9336h2Zjt4xPisvrvLW52kxJfvrq/NCio8tcItn0r+qJV5?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae8342a3-228d-4953-7ab6-08df4eb6fa96
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:53:10.6436
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fyWXOfawfrZZoC5ZgIqzB4dlIJdfpv01fQUhsISRI5GcfYdpehz+YXmA2TWGfYoldkU7QoKHmVpfioomwPmLug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7523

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
index a4a93ed97f7b6..e06bd464dbd28 100644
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

