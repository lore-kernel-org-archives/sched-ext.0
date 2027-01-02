Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798896775;
	b=kBay3h3t7tqmbAAb6C4qMTNckX+6MSaXOfAs79VIbPTix0u2uir6oI24oZJ7v9z+85UH
	 R5smbn7VT0XA4gdFEwpJ2s+u9QLCyXKnR09cpzn5A6p4L5iz/zleYvXbD0Q+urQGo042q
	 5gQT+Fn/WYUGpXn2lYpteyyaJU+eiyh2t7KpPLbIpMwwed2mt9UuJRc6VRwY68c9N68z0
	 7ZHjL5hiZuP+XlMcWni9SP27guzi/sU9n4z2TMurt9GSrjt37FmKj6Vt6yL+xWcbRg41i
	 duRhd8CCdfRfpM8HuORSAnUnZzXZnWnSRMFzsWqnpnFVOK441iuLXnoPkv/7F1O0nFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896775;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:User-Agent:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=hymZIuD77c0vcYFyeTEoXHoGqkHxpen51vK8aD6vOrQ=;
	b=Yvhb58U9cHlpojZ2nyLK19XAIt0N0Jq4gLyBoGeQU0Kbvvg+dsf4aXHOfASaj02SHOa8
	 htvGhV3IYF/bT98t1Uzvu/qZFyrl8ukSb+HdXeqYABwrJqeP+RjIe7+vfL3bsIO4pqEOz
	 cE4h6eHZ8cyuH1D348svAw0DZwX9JD+tRRFwZfTvL+jALl2TM0pTcoB8bhRbpG4C/6z+j
	 IkxP5e8SETKs/lblqPzdts7g+Pw3UsNJvHE8IKCGrs5eK+I0CqnogVLKIILbAcEMCFVMG
	 FT9f53x10Hw2mSR9HFWS85C1+y4rntrmocdjcmfom7TkxVHuTDz2D3tzmz6Y4ZyHdSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="N/MFpsfb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.21
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012021.outbound.protection.outlook.com [52.101.53.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D9D606A689
	for <sched-ext@lists.linux.dev>; Sat,  2 Jan 2027 13:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9D9D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N/MFpsfb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BJzd2FTc4a63JD81t0L8UzvdqkKEJvETf6r9lK/MvA43YhTi5fbXVxgXNBWpZB+CIWeklAa1kVyOQfdV1QjFySiqsiDt3YsQBqUa6E0uz1Tvl8ttvp8tqOpKj4hsXVmBER13R+aDial1PMs+DJ+FAZygKipbtUwEXSoWqRdhe5/6Ev4R+zP2zt1fFhRGr9exCTFuD6tN9mWvJybFaUscLalHz2XTuYjb2QP14AcsHDS5RSxJxpIFOy+ED95w9F9U+7cImj14TgihxEIYH5Y6/Yuf0AxPNOiOg+60vmiHowrvDqbRjlfqUHllWIJSukCjDHDQZXl3NFBP71DmU9nH/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hymZIuD77c0vcYFyeTEoXHoGqkHxpen51vK8aD6vOrQ=;
 b=LCuiLVpGmB5J256xzHRrWdut//GQxDRKLo2ACLf0k34heXzyd2YBqwG7LjrpWEwaqWtaLHitpgngwzR8yOlPueSWElZxj1z8CSn5Cvmt5jfADmVWnWNj3Yk2ZTymkHxidD3IDUUr5hzmoVHChy235Y/MiLhH4QSgWym5jSZhkP0OgPCCHMb1NhdVYUb3dYw++iAESw1OtFkZmCpYl+wraVSC37d6UFsMKJewYXYuNpu1a+RtJVBQlKGpO2QK64Qw5cTWDHe7/PIjsLKSu+LvL/JKoBmTy3KgiX7CDjRzLp717k3EjUHOV4laWTGvCZ0hh+i5MC7ahFKwjFCFrpz8EQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hymZIuD77c0vcYFyeTEoXHoGqkHxpen51vK8aD6vOrQ=;
 b=N/MFpsfbR7lP43dX5EwGJSOJ8+hIY9v4AS8gB+jGy7YRyqSNN9J4iDYhgpBThf76Jb5mLjfofskoeK8pHtl+6c8PPzVqiRjY7f4V8A/o7nhXRfVsvuY5wXOv1YIva7W1vy7KwPLbSjaUcOJZyGAMmyYoU2KHf/gIFKmJZfYXxm5cWZQWOBCzwGKa+kt+0+9kv51pyVJNxCERPL79ubvPPHhCJJzbEYkuMAQwK1q5DS7/6T4lOCzfeDBksP+Q2eEi7z0sjUSN7D6vFRR92uRXDy/P4VchTdyrjPl9jONqI8fW2LMeBx0p+pveWyUCr5j9P0k6OwuJPPLL7I49rBZSig==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DSVPR12MB073533.namprd12.prod.outlook.com (2603:10b6:8:3ea::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Sat, 2 Jan
 2027 13:32:48 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0779.010; Sat, 2 Jan 2027
 13:32:47 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5-fixes] sched_ext: Update stale rq clock after ecaps sync
Date: Sat, 02 Jan 2027 14:32:30 +0100
Message-ID: <179889675036.613266.388027438382338257@nvidia.com>
In-Reply-To: <20261227180901.5081-1-cheng-yang.chou@linux.dev>
References: <20261227180901.5081-1-cheng-yang.chou@linux.dev>
User-Agent: kpq
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MI3PEPF0000753F.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4db) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DSVPR12MB073533:EE_
X-MS-Office365-Filtering-Correlation-Id: e6266f4e-26f6-49ba-7a72-08df68d4e364
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|5023799004|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	7dBcXaX89bEpmTBRBQr7MCCxgDyHseqX1mZ77kaKUDbtGoLlClrSOMERS1iBD1ZDx8cBVTfHw5NNenc9dAa6PA/va8MWTCeI5+4EwGLwlh7PUb/Go3+QHJBpm0PHetv39SdzrNejyVBXKEVTvhhc2HyF+eCEexH+y5hIetNIjlV1j6JlWENHk2efrCpXt9Lv4zP2wUYVkEjCQ7J8dlmOtQXZX1IG78YjkS5/1HZG/1XZ2bpQUrXRG+QQOSb/8StDnpV0Ob98Ioooqwit02RUF8RMytRSFwDXWunI89ksDvhD7e5Qs1pEgU0BH3d6kR8PyPnp/IAYBvmUYYQJeDXMhCuxrrYx5ZLHMc9FPTd196yKpUnr4HbL1uo4b+kkS+Q1lcHMXeOSXtKZs/+ljMq1R18jSPDPQ4eJy67pOoy4cnCULYcBZZyKVD1Tr7u0VccbLieiHBSpea2LuxNtwvAFTxAW0Rwp004UAPKn5YX0HPfzBDfHITpbArKHsJvwnn1c/cPtp87kupalp3n0Y0hdE2k4tLbnnYpeYk95naZCjHE9f8QxRYqHA0STCj9sjd2c43o3c8L8o5w1GFqku7JPdYJ+6fj+OruP7Ts+Q/GgLofuLKeTGqk8Ww/E4VgqJjcx5TROQHdKHc5vTL0Slw937x+cnw6Wkl6NrEz/VOfh/64=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(5023799004)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K2IvcE9ielM1eTJZUTBYVmFIOU1odlFMWHAwNnVlUENTLy8wSUgwdzVpSTY3?=
 =?utf-8?B?OW1pc1g0ZHJIRmc3UDdDZDIvSXUrS1U4dFNkT0pSMkVmNVJmOUs4NVhqdC9D?=
 =?utf-8?B?K0IzU0pMSVQwZzRuWmhwNCs2d08wb3JlOHVMWFgwOG44ekczY0R1S291bHNz?=
 =?utf-8?B?VUVlUmNaOUpidkUxc0VlQTNkYzBtOXZ6WXVnYVE0WVhWZGtXdUFodmF5ejZI?=
 =?utf-8?B?aXJtWXdvb0V1eVdmM0tVYTBabFRFY3ZRYXUwSUpNMHoyV0hlTlpEbUxkWVFY?=
 =?utf-8?B?KytIVTRMRVB1cjljWjNmS0p2SFpHTHlQeDh5cHY1clV5MkM2c3ZHb3E4L0hI?=
 =?utf-8?B?WWFYUWJVUjZQcnVZa2trYUI3dlRtNVlBR1NJUkFUT295S0Rsckg3S0hqeHF4?=
 =?utf-8?B?MlhvYUl5dTZHdTIwaEo5UElCRUpPOGVnUEFtaUhxRWVuejBLZkR1c2wwZjlo?=
 =?utf-8?B?UU45ZERzYVkxcWVJcmZhY1BKTU9qWllzTXRMd0RqM1h0Tmt2b2xKTVV3NFVP?=
 =?utf-8?B?VXFsR2VVbmQ5MHYzYVE2aFAzR094UHN6TTZvcm9MeHZoVHM0NVFxRlBpS3B2?=
 =?utf-8?B?M0labFp5c3R4cVhUdlhTb1hzOFlaUFhEOEVNSTFiNGptSldoWVJiY25QK0Iv?=
 =?utf-8?B?cXMzVGtNd1RXM05NK2twazJPNVptcWx2TURTcGVNUGYrOEZhenFFc2RZcnNv?=
 =?utf-8?B?RjU1U3F4d1hNQW5PZXhzc3Vqck5COVpEZTVoTmJWa1JQRHNFTjNYVnNkUXk1?=
 =?utf-8?B?KzNJNWxONEZGMEY1M3lUNE1zT2Q3R2d6b3BvV1NId3hzUWxlbWtCZytacG9z?=
 =?utf-8?B?em9DNlVleUxNUlNCWGpmRUJsTzBwOVllTGJOcVlUd3RaMWgrSndyYzNDQUt5?=
 =?utf-8?B?aXNZNG1FL21ZdW5LRTlrMXRlaEo5WkpBV0VsNXN0WC9ObkhuOFdTWHhzYnh6?=
 =?utf-8?B?SVN6L1ZuaHhUTElPNG01TjZ4THVsakUweUl1cUVMMGtCb25Vb0FFdXdlMDRD?=
 =?utf-8?B?eVBxMVgrQWtxbDNTdWh6S2FLS3BZTjc2ZFZnMGdJRVZEQkFKaVo0SUJrT3pn?=
 =?utf-8?B?YmFDbnBzWFB1NEVSVldLWk9uUGF0aHZhTlFETlQzVi8xb1hUQjNHV3B2aHN6?=
 =?utf-8?B?ZVBLL3NRdHZpaVZCUXFyZXYxMER3Tjlyam5ac2RrYkFUUEUrLzB1LzRKc051?=
 =?utf-8?B?YmFDNFZueTZtZFJIT3htSVUwMVpBSS9BcjVRQmE2NGNKNEROU3Zvem5kS1Mv?=
 =?utf-8?B?M0srZzlqUVdVTFhWOGpENXg1OFU2MmNUZEc2cWpVaU1UZ1NaSmFQSmNJa3BK?=
 =?utf-8?B?eXZLUm9FMGtwMy8veEVHc3dZRXVlMUJLQk1zdEdsOGYzUFlBakVVSi9mOG9m?=
 =?utf-8?B?ZTd2SkMzN1JlemZHc3QrdG5XTmRGdXFFT2RHUitYOEE0M1IvdjAvM2ZwbGda?=
 =?utf-8?B?RkVONGpJRmg3R1FzdjJtUEs5TVFXWlYrRlNzYTZmb0V1TFp4Rm9UOWt2dGJJ?=
 =?utf-8?B?L2sybDU1YnZpVGk0a0ZKd2hCcjdpUmtVNnpDTlc1cjYxNHZzZkRidGhYUVNX?=
 =?utf-8?B?V2VUa0o2ZkMzRkRFVmxiVng1dmJhSXI1NHNXNDI3M2xtNlRlOGlLc1BRVVJm?=
 =?utf-8?B?TWNsU0FpL2ZQK2ZnNTJjVVc0cndwQ0Y4L29zYUhLa3lnOEl4eWJKSTV2TXh6?=
 =?utf-8?B?dHc2dkUrRHRaK2p3ZzU2Y0RRT0s4RXFXZm1YeTRMTHFPUWt0ZERVTlJQTVIv?=
 =?utf-8?B?VkEzWmcwc0pKa3IzYjZiaFFVNVBUelBsbC9VUytLaHZlVThmQ3BDMlp3S0tu?=
 =?utf-8?B?OTBHYkdOK0hNYUZHWjhkYTdtMnNjQnd1K3Zwb3RWbkNJQzluK2JNMjhCSHNH?=
 =?utf-8?B?VjNrdm5XU0VFSTVhdk9Qc1JvdTgvRU50elZEMTc3aFVndXRjYk03ZE9BMG54?=
 =?utf-8?B?Q0hmbVNkb0hiZTVyNWphRU0wV2NEMHloc1hxUyt2bGV2dVJacXVqaENIR3hl?=
 =?utf-8?B?ZHB2bnVRdW5xcEJ0eGdKY3JGYWpSdFU2dkEyRGY1QXpkTGF1bDRIYVpQTGd6?=
 =?utf-8?B?R3BHamNmZXJhVm1HUEQzdDBvNnp3WC9aK1BVMkEzODJPcThZT0JVUnNOTDVk?=
 =?utf-8?B?QVVScTgyT2d1QXRORlZIM3NnWDZka0RqVW8yU3JXSTFORkEreElla3ZSVU8x?=
 =?utf-8?B?dS9ZTkF0TmVOczdFenVoQlNwN0UvQll2VFlDRHNxWkR1Ung3L1ZtUm43c3l0?=
 =?utf-8?B?T0ludDQzSFdsTityL1ZJQ0NLcFowemVPQ0NCZUZuU01Nckd2TEs5K2V0SlVI?=
 =?utf-8?B?OWxGVVVGU0dhNE42K1dJVE5wSUNOQjR4Q01tblRsWG5ZcG02TkNXdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6266f4e-26f6-49ba-7a72-08df68d4e364
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 13:32:47.4652
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xWCu44gjEG14oAcmHLX256Rf8YNgqo1GhzTrE+mfkI5dI7eFDDYxr2+7WlbNtDcQdsBUHk+9D/e8Mei8/2eKbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB073533

Hi Cheng-Yang,

On Mon, 28 Dec 2026 02:08:41 +0800, Cheng-Yang Chou wrote:
> ops.sub_ecaps_updated() and ops.sub_child_ecaps_updated() run at the
> start of a dispatch and can drop the rq lock. If another CPU takes the
> lock meanwhile, the rq clock is no longer marked as updated, and the
> dispatch warns when it charges the running task:
>
>   WARNING: kernel/sched/sched.h:1880 at update_se+0x325/0x4d0
>   Call Trace:
>    update_curr_scx+0x28/0xc0
>    dispatch_one+0x4a3/0x870
>    do_pick_task_scx+0x1bc/0x430
>    __pick_next_task+0x142/0x240
>    __schedule+0x145/0x18b0
>
> For example, when CPU B kicks CPU A:
>
>   CPU A                              CPU B
>   dispatch_one(rq A)
>     scx_flush_dispatch_buf()
>       raw_spin_rq_unlock(rq A)
>                                      kick_one_cpu(A)
>                                        rq_lock_irqsave(rq A)
>                                          clear RQCF_UPDATED
>                                        rq_unlock_irqrestore(rq A)
>       raw_spin_rq_lock(rq A)
>     update_curr_scx(rq A)
>       assert_clock_updated(rq A)
>
> Update the clock after the ops if it is no longer marked as updated.
> Otherwise it is still valid and a second update would be redundant.
>
> Fixes: b81a6c018cde ("sched_ext: Add sub_ecaps_updated() effective-cap change notifier")
> Cc: stable@vger.kernel.org # v7.3+
> Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> ---
> Reproduced with a root scheduler that dispatches to other CPUs from
> ops.sub_child_ecaps_updated() while other CPUs kick the CPU. It warns in
> 3 of 3 boots without this patch and in none of 3 with it.
>
> This patch was written with the help of an AI coding assistant. I have
> reviewed the patch and verified the tests run by the tool.
>
>  kernel/sched/ext/sub.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
> index 8850894ce9b2..863842a8342b 100644
> --- a/kernel/sched/ext/sub.c
> +++ b/kernel/sched/ext/sub.c
> @@ -1314,6 +1314,10 @@ void __scx_process_sync_ecaps(struct rq *rq, struct task_struct *prev)
>  		}
>  	}
>
> +	/* the ops may have dropped the rq lock, which can invalidate the clock */
> +	if (!(rq->clock_update_flags & RQCF_UPDATED))
> +		update_rq_clock(rq);
> +

Looks good.

I think there's a similar issue in scx_cpuperf_set(): if an op calls it
after an earlier flush dropped the rq lock, cpufreq_update_util() does
rq_clock(rq) and can hit the same warning. It can happen from the ecaps
ops in the loop above, and from ops.dispatch() when scx_dispatch_sched()
loops.

Can you send a follow-up patch for that? Something like this in
scx_cpuperf_set() should work (untested):

	if (!locked_rq)
		rq_lock_irqsave(rq, &rf);
	if (rq->clock_update_flags < RQCF_UPDATED)
		update_rq_clock(rq);

For this one:

Reviewed-by: Andrea Righi <arighi@nvidia.com>

Thanks,
-Andrea
