Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798486448;
	b=r55T6gZheK1HQ23zIghCvZ0/DqoociNkY2quU6xanStDPwscDN4F5RdReVyM4t+U3lFi
	 R2Rtd2MnD8FO4t4FuccTa4QdqmYGvjRTVUIL+7xqKVoMW0zZyIhGKlBxYEX+phZylgLqt
	 Tot6hS6hUtwgEWpsk6wGMvRf4k+GVPGmbBnEfAJumRBUSkKOnagBG71R3YpxHleMAcvbB
	 rHdt3oS9pE/ThsnykwWkwovA2n/DmhzVnk1mtBel8V9N46SDvG7hHTog5bSf3cL+pkijI
	 FVYudCKoz50lfO8YxSq+JeQKtIBGg0qar+zMteo8jWaMLzl725DzLrIsticAUTCr24A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486448;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=VoJC5wfG9m3ozxsFgdD5w+o0W/xTY/oHolvXUB6NQbU=;
	b=3udzSPo6Fl3fifAm5fc/G95W/yK2XAtctcI4g0sZetm6xCiGlGxxDyDk4Rmn7z2YrDf5
	 j1316ZQjU5Ok84ABEx/CYXBFI8hY+q2N4rMHcK9+LQDzw9EydTHAezkLvEku6B8sXQp9V
	 /p6IwNXBS54f0TQLpjH7wfblkqnXGrHKSe4KUqfS0UY763r7yxP+Wjm9CHe9KdqbKYFlB
	 zr8k/OzaPC7ma2CUTERokFgIUPQ2jWXH25h7hqhljatSrpOehZOgvHaYRb4QxuHYHr+l6
	 fTU/+qPlTJ4vRxrhy2PUGQ3N57l/uPdPeYwALqqUrE7aKIlcI6aRysIfjydNEQxvfRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M0n4HUAk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.60
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010060.outbound.protection.outlook.com [52.101.61.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CD6606A683
	for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 19:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CD6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M0n4HUAk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tXVEeAomXRKZjl79XWVXoAjkZ6S6LlXJxUYvoe0hkfvtQck+htD9gg1ld+mtbfAU3t+G1r9N6N8i7ICGewedz1YiU0GJCzRsSjTgeuxxUa94G5vMOYo3UKgQneLwVnLWYsBReXuzyvmvfJ6mAVjdrMLdQzv+ku7tJqsXrA4PoUFmEir7sQf1wH2NZ04T3Va4qFv90SDe8JXaJy9z5Kd1XRSgqdHaNOeUo5StSQh4BkFofj1e/n/ybvbFJy4fB+I4KLwkPSJm0jwEMhBnYRlWY/W9T1XNz6d8Rso43fwI0s9auU+wjFgiYSqYqnQfGFAdBDIqdsdCb4sCYQSGzRphEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VoJC5wfG9m3ozxsFgdD5w+o0W/xTY/oHolvXUB6NQbU=;
 b=yp54hcrvb07mIay6+Cd4z03/YRfHvVv6qyWFIOhi5FRbVVt//+gKAZGM/8Miixg4HF50nwSyX3r3PQxqXcsOQC3g9/mLbX28WhU1Jsde9nHvtRhUBymnI5AWa83HcRfKRMIxgkkkoYH1M8lZ+hNwMw7fe1zhC5bsNloXWAGC7USO0lfNLxwVql65ZJbLLPdqI0pqgj/mBQae6Ve3zNsw1YA9DB0VkD1soWmQ5RdF4INbZ5rkPTCEeQKqS5qDsgpc+txcdXUx9aeKOwbdWxpXL5C+d/zmzWXGPUzWa4zyC+DEBtw0IT2KHzx/PyoBOFlcPPpf9g+HjJicliAPmHLMKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VoJC5wfG9m3ozxsFgdD5w+o0W/xTY/oHolvXUB6NQbU=;
 b=M0n4HUAkDSNc/fVRdzaq6rkseCLpglCb6iXkXlbHKoaG4r24gTFjH9GL3jquaA2l+TYyzAgeozjot8wFIEnGs4IL3OJX7AwLbexOBr2WdtGFB8JzF/o4JRgiWSTKqKkBjieseHf/TqnvGcQivxDZwgnsdsmlXweoLnCHCN7IgvmzT8beQSceJFha/O/DtIy+aabAfH4j3QTh/yx+2WOfq9vsUm92KDHdn+GduvJArVXRi4uH1NT4/3Fix3XjAgmWxkDXSkcB4kUQekGgGFdt3pUhCmoXwxzosmmFCSgT8iv7+bms8SHLDQtNeTGQCAPPw1BqCT8WPpqwngzJtOEaFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 19:34:03 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 19:34:03 +0000
Date: Mon, 28 Dec 2026 20:33:55 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Changwoo Min <changwoo@igalia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 1/2] sched_ext: Check the owner of p->scx.bpf_priv in
 scx_bpf_task_priv()
Message-ID: <azK5oxjfPBXWoO75@gpd4>
References: <20261228144751.613288-1-changwoo@igalia.com>
 <20261228144751.613288-2-changwoo@igalia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228144751.613288-2-changwoo@igalia.com>
X-ClientProxiedBy: MI1PEPF000015B7.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::658) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|CY5PR12MB6549:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a97df48-95d9-450e-0255-08df651987a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|22082099003|18002099003|10067099003|261021135927099003|261021123027099003|261021121427099003|261026121527099003|261022075727099003|261009223027099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|6133799003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	WbsCwEX0gp+o3XJEZr+ul55mT2t/tRq7ELiiE19jjznr+FbWEtzdGZW/tioRieTUbcfpND8UK/NBaxMmkTD1VVvsHZCKJ/WovJCu5L61m6baH170R+09vaeRgWEds5e9jHK+rWiKmdaCq0SvGHolbHFHA8e6Mpj9wAqMKLka6+4wtP7qqPAL2OmqcGFSH9++M31JHnYc3q0mSLO9TED0NLH32mXH2pXwuK/CLbfU78AbjBtDA3rc42LmtprCA4wLICDIXxFB3Oe/QFBzuQTpvdLyvpt/OqRCIgOBCbP4yvgS+WayuikVD3Xv4DzQVjKnybdeXA6qLFoemD+5r1rsh/UcVLnXxnN/J4EbPtEv3ElICevH/PUoPLcFHvLAu7berjUxjsJFweubkAYsGe5u3TIYRrTj/txuBxtQ259p1UDGjmv1SY1gjhtN/YM47psOsS+YNxGd/9oUxdrA2nkXBsy20UDeSOmBoS7O1tsmbF3wACkAs/tRpGnPQdY6zMJ/wk1y+aPCSuGImGid/7YjsHzbNLzzn4zXi6tOLZm1OorG/Tn2djPnOgbujZLOsIMwYbEXO8UVxiB6UEGrdjIeF7wqHAK2HsyG9/XzfUrYUEKF3kXL/jyafkaK2qIUNuv0epn99EbvtxqlaMkeae2swrZNchqhgM0yODpeRw5+8yA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021135927099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261009223027099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(6133799003)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hRLPAG7kDWSdKNcliU+jOyo6TkXYVVh+aWrCfaszbp1WiR3hnkQEvtSAWFO2?=
 =?us-ascii?Q?Zm54vpTBbrncs80fQDRkYe6FWO/I1JUJJoViOqyw3dUisDIRJUsW+SWllM+O?=
 =?us-ascii?Q?36aNgoq55k7bt8gvoviMtHfuegzWGyiTaGnTo0z6prIHp+V6DrecQZdKtMaj?=
 =?us-ascii?Q?2X4q0J93tuzHJN3TVkqB3yHFds9JXxJCZujyJmW5y3qctQE/ltgX3/VpZZgW?=
 =?us-ascii?Q?ATjNj5DqWSlmicJmxYI08solFvDtZVNUiao7axUtvI40gyqhfWNbe3yXbqNu?=
 =?us-ascii?Q?lHpDYz29a0BS6cBx+u6DPxwpES8904C+0lfIqKGzoPw954/nOD2VbZcsBqqA?=
 =?us-ascii?Q?+Pzqr4ukc1FJlzJL6+TXkgqamCWJmn7UnM777YsX7fE6oGbjrWJAz+wTng7y?=
 =?us-ascii?Q?yQ45iXD2cg7r0oqeEQymLWcGJjjXLW2Xy4a+cp8ruxzKbRFask7BnwIGL9lC?=
 =?us-ascii?Q?UPF/43mTG4e+oJpPC3yIvFH2tmucXY34jKruMChDROpzX6CryrXI6FlTyTTo?=
 =?us-ascii?Q?7a1l+Rm++3YxoSg57RydwhRBgsbNiJ67euCyoaIbC+RHrKdMlNk6Gc6YBTuz?=
 =?us-ascii?Q?HQcXFVKzENYrKuxq/6Y5SkUxPDlNju3TtyXLmoEC7+1BucCDcu8xyixFj/ua?=
 =?us-ascii?Q?sT6ljYo3JzCxBIJib7amdIsGbWW6U3nFEI7xWzyTHxPklr9BKThol9h2fOSM?=
 =?us-ascii?Q?qivQGaMKkdktAw663sV8GbeWSA+5GHc/tpHQsOaAn8eFejK8sBVpExh/IXn8?=
 =?us-ascii?Q?i7kem/T8VRTYt7L+MNEsDT3FzFAGVJ966fGqLqImUNjiH91Poz9MBZ56uLtW?=
 =?us-ascii?Q?8wYSyUh7Icqdt3/GqVWA3MqkKxKYqLKNgHzZZ0uqlhXD6WTIht0eaf4pfTjP?=
 =?us-ascii?Q?3Ernx9aB6W7DrXw7SQaN+COOVJFVUr0yLpkctGHn15mhnN95c57V3hXzSi8+?=
 =?us-ascii?Q?WHBqHI6pjsdsIKCaexxzKBifoTffD4tQQQBUpLTgyYY5y12y2bKd7fRjSwb1?=
 =?us-ascii?Q?spKg2nBROaqyT/fcKVKeBh//bfwcSOeJNso9KsplHjp2uDXA7LygRnvlTirT?=
 =?us-ascii?Q?PQbrTCDc391RIhkvpCIhPuUW3nvVp2PqfzrX3W3uy8THm0pQNV04mtsJzbcj?=
 =?us-ascii?Q?4QfxzPas2Rjh8icBIWhwQ8Fo+ljGxr+o1J63cxVRM6n8K3NG/kAx6GGDU4Le?=
 =?us-ascii?Q?rVW9zviJZtXGgYLp9Y0E+ZzRMn82nqx1JmYYepKVL1FB/k1tGKePcIMrwhtx?=
 =?us-ascii?Q?74uFedNyHAITxFRNGyHn28CUrJyGO6A2g3p+jahJGNdceegAfCD6vCrDxCtg?=
 =?us-ascii?Q?ICPFhLZ2G/Aw42Hshr4z3pvm+WoPE6p7rsocAWcTZ2Bo59kOlmQ5a6LfNWJh?=
 =?us-ascii?Q?x2Gp/N7tFe/YFyYxFjPrQQHSiod8Xbg7X4IyreRHh6HQ5DK1opeQ21jnzujG?=
 =?us-ascii?Q?XIyZBK+KGO+0k3r0VKwdXzRfFjbrTW8Ff0bvezAxTqNsWgTc71KGxHbuJOoM?=
 =?us-ascii?Q?Bsp8hCareSpeEVyhkDOG5INLJYr7xOzkYLnFum/kaJz8KCAmhdIlhPjId3Hi?=
 =?us-ascii?Q?o2SVC2EcNcY1hm8zBC/DkD9GniaALUkNqLxoAMKY6whGlsdO/YqOnRrslMyX?=
 =?us-ascii?Q?bcCjKBjq7021u2ru9qWadjs7yLuMCAqVSaR39in5j9kV3WkuQPoPpYV0P0OV?=
 =?us-ascii?Q?Y+n+GqNBS+deTgQMaBcmDLqOI4IMI40zrchesjLQXZxLj0YjDqTVU2JFQtm1?=
 =?us-ascii?Q?I2qMoDsVhA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a97df48-95d9-450e-0255-08df651987a8
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 19:34:03.6516
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n+vK1Q3YiUrLSBsM7Se3PXusd3VWoEwF0TTSTMZqTDGldI4TIVQlOGvccjmUb24IRFPwtXg7Ft/CQW8qtZ0ckw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6549

Hi Changwoo,

On Mon, Dec 28, 2026 at 11:47:50PM +0900, Changwoo Min wrote:
> Commit b07817f20c61 ("sched_ext: Add p->scx.bpf_priv for O(1) task
> context lookup") leaves it to the scheduler to check that the value is
> its own. With sub-schedulers, a task can move to another scheduler
> whenever its rq lock isn't held, even in the middle of an op that drops
> the lock. This is too easy to get wrong.
> 
> Record the owner's id and a sequence count next to the value, updated
> under the task's rq lock as with a seqcount. scx_bpf_task_priv() returns
> the value only if the count is even and stable and the id is the
> caller's. The count catches a task that moves away and back. Like
> p->scx.slice_oob, keep only the low 32 bits of the id, so the three
> fields are compact and, where the layout allows, are read from a single
> cacheline.
> 
> The reader orders its loads with read barriers. The verifier rejects
> load_acquire on a task pointer that is trusted on one path and RCU on
> another, as in a subprogram called with both.
> 
> Suggested-by: Tejun Heo <tj@kernel.org>
> Signed-off-by: Changwoo Min <changwoo@igalia.com>
> ---
>  include/linux/sched/ext.h                | 22 ++++---
>  kernel/sched/ext/ext.c                   |  2 +-
>  kernel/sched/ext/sub.h                   | 26 ++++++++-
>  tools/sched_ext/include/scx/compat.bpf.h | 73 ++++++++++++++++++++++--
>  4 files changed, 105 insertions(+), 18 deletions(-)
> 
> diff --git a/include/linux/sched/ext.h b/include/linux/sched/ext.h
> index 185cd0d47394..ecedab84059c 100644
> --- a/include/linux/sched/ext.h
> +++ b/include/linux/sched/ext.h
> @@ -282,17 +282,23 @@ struct sched_ext_entity {
>  	 * scheduler's ops.init_task() sets it in scx_init_task_args. It's kept
>  	 * in @bpf_priv_oob until @p switches to the scheduler, and handed back
>  	 * in scx_exit_task_args, also when @p never switched. Cleared before
> -	 * ops.exit_task(). Any BPF program can read it, so a tracing program
> -	 * can reach the context of the current task with a single load. A
> -	 * lockless reader can race with ops.exit_task() and see a context
> -	 * being freed or reused, as with any arena object.
> +	 * ops.exit_task().
>  	 *
> -	 * With sub-schedulers, @p may be on another scheduler. A reader
> -	 * holding @p's locks compares scx_task_sched_id() with its
> -	 * scx_bpf_sched_id(). The value and @p's scheduler change in separate
> -	 * stores, so a lockless reader tags the value with its own id instead.
> +	 * @bpf_priv_sched_id is the low 32 bits of the id of the scheduler
> +	 * @bpf_priv belongs to, see scx_bpf_sched_id(). As with @slice_oob,
> +	 * the id is truncated to keep the fields compact. @bpf_priv_seq counts
> +	 * their updates and is odd while one is in progress, as with a
> +	 * seqcount. Any BPF program can read the three. @p may move to another
> +	 * scheduler whenever its rq lock isn't held, so a reader checks that
> +	 * @bpf_priv_seq is even and stays the same across the reads, and that
> +	 * @bpf_priv_sched_id is its own, as scx_bpf_task_priv() in
> +	 * compat.bpf.h does. A lockless reader can still race with
> +	 * ops.exit_task() and see a context being freed or reused, as with any
> +	 * arena object.
>  	 */
>  	u64			bpf_priv;
> +	u32			bpf_priv_seq;
> +	u32			bpf_priv_sched_id;
>  	u64			bpf_priv_oob;
>  #endif
>  
> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index d690cca8dec8..c051714fd31b 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c
> @@ -4852,7 +4852,7 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
>  	 * readers can't find it once ops.exit_task() frees what it points to.
>  	 */
>  	args.bpf_priv = p->scx.bpf_priv;
> -	WRITE_ONCE(p->scx.bpf_priv, 0);
> +	scx_set_task_bpf_priv(p, 0, 0);
>  #endif
>  
>  	if (SCX_HAS_OP(sch, exit_task))
> diff --git a/kernel/sched/ext/sub.h b/kernel/sched/ext/sub.h
> index 8de707c41626..b79e24e2ce1a 100644
> --- a/kernel/sched/ext/sub.h
> +++ b/kernel/sched/ext/sub.h
> @@ -12,6 +12,27 @@
>  
>  #include "internal.h"
>  
> +/*
> + * Follows the seqcount write protocol. Writers hold @p's rq lock, or @p isn't
> + * visible yet. See sched_ext_entity's @bpf_priv for the read side.
> + */
> +static inline void scx_set_task_bpf_priv(struct task_struct *p, u64 priv,
> +					 u64 sched_id)
> +{
> +#ifdef CONFIG_64BIT
> +	u32 seq = p->scx.bpf_priv_seq;
> +
> +	WRITE_ONCE(p->scx.bpf_priv_seq, seq + 1);
> +	/* Also orders what ops.init_task() stored to what @priv points to */
> +	smp_wmb();
> +	WRITE_ONCE(p->scx.bpf_priv, priv);
> +	WRITE_ONCE(p->scx.bpf_priv_sched_id, (u32)sched_id);
> +	/* Readers that see the even count see the new value and id */
> +	smp_wmb();
> +	WRITE_ONCE(p->scx.bpf_priv_seq, seq + 2);
> +#endif
> +}
> +
>  /*
>   * Also without sub-scheds, as BPF's scx_task_sched_id() reads it. @p's value
>   * for its old sched never reaches @sch, which gets what its ops.init_task()
> @@ -21,11 +42,10 @@ static inline void scx_set_task_sched(struct task_struct *p, struct scx_sched *s
>  {
>  #ifdef CONFIG_64BIT	/* only set from ops.init_task(), see there */
>  	if (sch) {
> -		/* Lockless readers may dereference the value */
> -		smp_store_release(&p->scx.bpf_priv, p->scx.bpf_priv_oob);
> +		scx_set_task_bpf_priv(p, p->scx.bpf_priv_oob, sch->id);
>  		p->scx.bpf_priv_oob = 0;
>  	} else {
> -		WRITE_ONCE(p->scx.bpf_priv, 0);
> +		scx_set_task_bpf_priv(p, 0, 0);
>  	}
>  #endif
>  	rcu_assign_pointer(p->scx.sched, sch);
> diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/include/scx/compat.bpf.h
> index 83d37e51572e..90aa96c9e2bc 100644
> --- a/tools/sched_ext/include/scx/compat.bpf.h
> +++ b/tools/sched_ext/include/scx/compat.bpf.h
> @@ -524,24 +524,85 @@ scx_exit_task_args_priv(const struct scx_exit_task_args *args)
>  
>  struct sched_ext_entity___bpf_priv {
>  	u64 bpf_priv;
> +	u32 bpf_priv_seq;
> +	u32 bpf_priv_sched_id;
>  } __attribute__((preserve_access_index));
>  
> -/* p->scx.bpf_priv, or 0 on kernels without it */
> +u64 scx_bpf_sched_id___new(void) __ksym __weak;
> +
> +/*
> + * Orders the loads before it against those after it. x86 and s390 don't
> + * reorder loads. Elsewhere a fetching atomic, which BPF JITs emit fully
> + * ordered, does.
> + * load_acquire can't be used, as the verifier rejects it on a task pointer
> + * that is trusted on one path and RCU on another.
> + */
> +static __always_inline void __scx_smp_rmb(void)
> +{
> +#if defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_s390)
> +	barrier();
> +#else
> +	volatile u64 v = 0;
> +	u64 r;
> +
> +	/* Use the result, or clang may emit the unordered non-fetching add */
> +	r = __sync_fetch_and_add(&v, 0);
> +	asm volatile("" :: "r"(r));
> +#endif

As Sashiko already pointed out, on arm64 each successful lookup now does
two fully ordered atomics, just to order a few loads.

As a potential follow-up, I think we can make load_acquire work here:
check_atomic_load() can pass allow_trust_mismatch=false to
check_load_mem(), while plain loads pass true. Pointers that may fault
are already rejected by is_load_acq_unsafe(), so it should be safe to
pass true there as well.

But this would need to go through bpf-next as a follow-up, so it's not a
blocker for this series.

> +}
> +
> +/*
> + * p->scx.bpf_priv if it belongs to the calling scheduler, 0 otherwise or on
> + * kernels without it. The kernel updates the value, the low 32 bits of its
> + * owner's id and a sequence count together. Read them all with the count even
> + * and unchanged.
> + *
> + * The caller's id is cached in a static shared by all programs in the BPF
> + * object, so the object must not attach more than one scheduler at a time.
> + * Like scx_bpf_sched_id(), only programs that can call scx kfuncs may use it.
> + */
>  static __always_inline u64 scx_bpf_task_priv(const struct task_struct *p)
>  {
>  	struct sched_ext_entity___bpf_priv *scx = (void *)&p->scx;
> +	static u64 own_id;
> +	u32 seq, id;
> +	u64 priv;
>  
> -	if (bpf_core_field_exists(scx->bpf_priv))
> -		return READ_ONCE(scx->bpf_priv);
> -	return 0;
> +	if (!bpf_core_field_exists(scx->bpf_priv_seq) ||
> +	    !bpf_ksym_exists(scx_bpf_sched_id___new))
> +		return 0;
> +
> +	seq = READ_ONCE(scx->bpf_priv_seq);
> +	if (seq & 1)
> +		return 0;
> +	__scx_smp_rmb();
> +	id = READ_ONCE(scx->bpf_priv_sched_id);
> +	if (unlikely(id != (u32)own_id)) {
> +		u64 cur;
> +
> +		if (!id)
> +			return 0;
> +		/*
> +		 * Unset on first use, stale if this object is detached and
> +		 * attached again
> +		 */
> +		cur = scx_bpf_sched_id___new();

scx_bpf_sched_id() is not KF_SPINLOCK_SAFE, so scx_bpf_task_priv() can't
be used while holding a BPF spin lock anymore. I tried to call it with a
bpf_res_spin_lock held and the verifier rejects the program:

  function calls are not allowed while holding a lock

The previous version was a plain load, so it didn't have this
restriction. Should we mark scx_bpf_sched_id() as KF_SPINLOCK_SAFE? It
only does an RCU lookup and returns the id, so it should be safe.

Thanks,
-Andrea

> +		if (cur != own_id)
> +			own_id = cur;
> +		if (id != (u32)cur)
> +			return 0;
> +	}
> +	priv = READ_ONCE(scx->bpf_priv);
> +	__scx_smp_rmb();
> +	if (READ_ONCE(scx->bpf_priv_seq) != seq)
> +		return 0;
> +	return priv;
>  }
>  
>  /*
>   * v7.5: Add scx_bpf_sched_id(). Ids start at 1, increase monotonically and are
>   * never reused. 0 means no scheduler, including on kernels without the kfunc.
>   */
> -u64 scx_bpf_sched_id___new(void) __ksym __weak;
> -
>  static inline u64 scx_bpf_sched_id(void)
>  {
>  	if (bpf_ksym_exists(scx_bpf_sched_id___new))
> -- 
> 2.98.0
> 
