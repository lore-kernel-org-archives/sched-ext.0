Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025489;
	b=xmPnFo27ediEcg3g2vF+USkU3fNs004hi227RWMTBhpFFtTH3EsG0AhzLdgrLKI9uWUQ
	 hfWYomP7WbBbjng/vtoEf6XIFqCvgIcm6Zlh4irQNK6obYw1mI/TLTUSEAMMmcu1RfEXm
	 wGpO0hYm+9G4N3e8Dde0WJsl606IzGYhkBF21n8VRLysLDiaeTeVjucOGvDRYbGqzInXM
	 TjJG9JxUdwSrfoUhzRZao6zlhMjnftIMx6eeGS7yA7flzATrTDIEO6vfF6WelV0nH0AUs
	 71/WYhMqpZmEPoGrYwQLwS3yC+Fk6sgn+g1mrHBRQtOZslxITYcZ70WEelAf6xHBqbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025489;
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
	bh=o3a+FzfFfSwe2xpXqFPUljDb4ePZHEiWW8uoNEUt0Gk=;
	b=i3V69TAzjXkysB5Adj0w3IWIaK9WduBcedsXf0XhQj+kg5b2fcKHAXv8tKpWIBrpwWKR
	 q1A4Wq6uJGBN+V0MdDzkkdyhpRTec0mw90XqhIjNnBjtS2nQ+zUFvtIbfdfL5SJOguazy
	 0O2f68ms6124c4nMG0PBucL8k6IA1QiExW0gwLS/4/CSCYFyeNrFWX7amk5fbYxcA+wdh
	 8fid2lTscC8QYucVhJg3s5c90ku4/r4RBpd4c3rAWy4DIaf6Uvhq8/vnfa0xu9Gq/IwST
	 gmTNKQ37VW6ErPLn3rIhAUbQDZULwfxE0QaudLq0i1TM4DBOgB+HVTxYUr4N0KjI5Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=q62ChTNd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.50
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012050.outbound.protection.outlook.com [40.107.209.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DFD606A32A
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 07:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DFD606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=q62ChTNd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XmnjlfSHy1klUqawSulKk3IdDa9tFOh8AUGgSIAL+Gkj2+HL+d3aZ661G9TXTNdkzB02BatIoC2cwlM71cldr7toe7udzr/ysTD3gCHKdD/SyYTtra/bIZPlJHwWn2W5GHrSbKOU8aSJ/m+bEjTbzUAIGWqYzuZmOOHG/qzhe/KWQ82cOBiDw/fWmMqvwBjBJot8wiLMBTeMBLh47e11b/ittQM9DIIMeJ9vaGxJPMsUg3bC09lZHBhTVbwM3gPbvFIhcx9/OLZ/tx5FxCP5vHl1b1iXIMTG68ArI/gKJNIEm1GBF6dZZFANDfOcHsX/AZqpdQ866WxCcuqlZHER9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o3a+FzfFfSwe2xpXqFPUljDb4ePZHEiWW8uoNEUt0Gk=;
 b=Ce/N1bavp/9s+/HrSKoqLWD/I+Mtruss8m1Ykm3uXLUbBd0/5LDzbU3hKsvfc4mBiqseACRAFonJGaUz9mjfiKsOm/V/SaGvC3QCPkrJIho22WmqIihnrieDc0w5h04387r+PhLUSoDQaRxwGGwhLx9UR3u62+mh6Gh43/ho6rFRbcu5BFHA9HoW0xIJIYbOakSj1G8d6YIqwKO/7V7meMD/QFtD+es+z6MNLgUxwfe4G7CD7T64VL9a3KPJxlAfzaka9b6I2mb2UnDdw8esfWKpY3NP4peqvsxoyHSxLpbMh54KnDfj4fH9frKp26+4M28Y6aq9qgoNSBW7zQaeWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o3a+FzfFfSwe2xpXqFPUljDb4ePZHEiWW8uoNEUt0Gk=;
 b=q62ChTNdBupzi1f4yLuv/1eysv2PMeXIyKM8KqTBLIYkdQz5G5d9g4gHYn7stuCgI8S4xLqshgVONfFRipDf7gK+bMFpoTNRkwu7eyX7T+nn8nwR39R5uyVITyz36+iA8fl4EGLDJgdZuF1iBxXvCVgGvrxEbNEXy/zosG3qOzSBSBQr2R0iOtxNDkob7e2Ybk8+LPmNqXru/1g9RAeDBGURaiYgBlmlB8hUSYcbVYVbyowpSNNJLN4a3CxXxDlEefvKTyVUn1znzEhK/laCmtJf/rURcAgNYyxg0FdQ4f2ma2GUErRXEY4x1rb4lO4RjnR0KTLS75n0ZuVNdupHkw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DS0PR12MB8246.namprd12.prod.outlook.com (2603:10b6:8:de::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:57:53 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:57:51 +0000
Date: Mon, 30 Nov 2026 08:57:44 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Masoud Aghasi <maghasi@disroot.org>
Cc: sched-ext@lists.linux.dev, tj@kernel.org, void@manifault.com,
	changwoo@igalia.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.4-fixes v2] sched_ext: Fix kernel OOB
 memory read in scx_bpf_x_bstr kfuncs
Message-ID: <aw0sePKGSuoI1Erk@gpd4>
References: <20261130054957.570822-1-maghasi@disroot.org>
 <aw0k2SsiRs5NRtAv@gpd4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw0k2SsiRs5NRtAv@gpd4>
X-ClientProxiedBy: FR4P281CA0094.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cb::11) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DS0PR12MB8246:EE_
X-MS-Office365-Filtering-Correlation-Id: f8ba7f25-a953-4d14-4f71-08df4eb7a1e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|4143699003|18002099003|22082099003|3023799007|10067099003|11063799006|56012099006|261028144727099003|261022115727099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	A6SX+28sV5rsoUz1cByJ2RFCgPMAmZ5ke9JCz69BlbcUpX3YBkdkCUht5YECREyiWVSxGCX6R6bbLWVngjSQyDvMWA11StXdd3QEbD56JI2w08SokNrSyIZGBkNDsTxifkYuCb77GA94iiNkMrw8/OjVEZDKQFRuBcrC3D40/nkycezclWcHMYqn1Yq48mx0lWQADbfvlsh/naaEmL/vBXTcI+nGowiAz9L0HObXS8zh2lshmgrimPsggS1Auzf6oEAbZXVWt5UzHdiwXtyclUwdwnbxJgtQG39o8mdq92iEJ6qHYw6PUHyu/xLCE1tAkWnVsJS154PizpJq1+V3QQIPn+5Lb+VmPEvxeSQXEvMwbXn5uhqzShcv8MNaTEuHvkKCuA2ZLsXoVk4Oxzwd0YF5YKf2Zxc+YnHNtp6Q8amOAqWYAbl8c+7deZX644WTl97Uaih0UvsXyV0fNO71cYyMCNkOlclX4ViVowBPGGSb3o3N6Q4ieoDZbVyGLpWzkVwxetd/aeFVqCemv+9LHCCjU3AjEbic9XMgIKbzM9E68xTFkP5Vx2Fx9jxqNXu/VMBEcTSHaBbwuIVNXTlEscRUxaoPoYu1RNctZgCULoojyc8OwJXdM9ENsOPtdc4w57v6b5uUuvo/KLp1dqPKDVNdfsSrfC4uqqz7TrG46QQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(18002099003)(22082099003)(3023799007)(10067099003)(11063799006)(56012099006)(261028144727099003)(261022115727099003)(261022105027099003)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9LCJQlbauVH/QKa8fVqynrWhlEdM8fTdcdDeO8b2qjMABVjv+BdcMVd9bCY7?=
 =?us-ascii?Q?QxHAyEFnnhiHbvNNOFzDc+XqSSxYu8rbHrU7pXi5OskjLSYm+geuiz9wBmgd?=
 =?us-ascii?Q?37jojtWoYwj686CwbHCUi269It0+w/6YfhQcCcLG4s9UFG06J8PObVLHwAsD?=
 =?us-ascii?Q?YfZSVHOVJ/k4GoOdW9LtNCkwH2pGNgAtFPUJQa88yJMx/kppXUIut5xbBT7h?=
 =?us-ascii?Q?4NVd83mZM9p/c/FJtzP8kOer5/awaham4ATLcPbwnPAC+7KIl9r6Y/riVYt4?=
 =?us-ascii?Q?SEJ05hwnQ9In7vwPSYA780mBIeKEiuogI8UJ2OvpcYu/wKCD1wIukPgDL5eZ?=
 =?us-ascii?Q?+2gChi0xLVkgf2Nlw0rT2mYLLd/HvXIpLhJvJYFIZRNaQjORkCnhMSYM5fDh?=
 =?us-ascii?Q?CZ2LLER4hGumgqevMxhHdQwuHQTrrUVki7YKjg2EN70a7wF+dKQN+X9K78Xn?=
 =?us-ascii?Q?YT2dlYVvWaLEiBNUg3WeVEgrlHAnZ/A0EXA/QDyX8mrg8WN69CeDfFzGJz3i?=
 =?us-ascii?Q?ElOXs9fKhOKjbVOxg6p4/kewckF+vgSEWTMXPi7diBqlcPvvqu3K6h/+UYOt?=
 =?us-ascii?Q?KNMdVEuNh+PnQ63xoRfihBKStwITd2miBmwsFlVu1c3j8jiwf/NrzX3On1vJ?=
 =?us-ascii?Q?TAl3ZSufjlBmq5zy+g4wQJmMAjNrmmX3ylIZIDh6Mt40bbVw13QQ2JpyHwt4?=
 =?us-ascii?Q?wd3lXoMD4+yUVtQl2mtdGwLRdOc+Ro0rxQXmzHaXIr4VXeiJfjqmik31J2gA?=
 =?us-ascii?Q?yd5Ty4Yc7bvoXzYgKQKO3L6pyJ0oIwIY3a1bovGSs8YCGHr7JO862CeVZRX6?=
 =?us-ascii?Q?7HQ1atDThn2OJbb5wWhqBkP+USe+Crf/bNi3on/Pt2cMGgZxuLqGW6/Nbjxc?=
 =?us-ascii?Q?xgaoLC//goVISk6osOxofZeCiJJU9yz+O1aYqOZQ50y1ckgEalHpqsWS1oP5?=
 =?us-ascii?Q?16KPb5ORWd5aPc68ynDxneZPYsBS1cCoSCTKPvHGZm+zcZPeKcnU49xBmLqP?=
 =?us-ascii?Q?IfBH7jOXqGqXGKeKSnw4CysaK2cuDXhQ/x96w4aGvw0nHOk1zofp4NA19nJI?=
 =?us-ascii?Q?mVGGckCAGlnWfBzI8TfMDGWWXhpSI8jZfADMMqwtGw4Vx1MB7ziOG8WgYvaI?=
 =?us-ascii?Q?3VYTakYRqc4ynZRPT3rIwuoFri9GiCHcPtCdKAyEsHrNCWW8/PbdTaw3r1d8?=
 =?us-ascii?Q?4StYEPcFt8IdIeqYJ4nuGs1fVjHXqoh9xnaVyCljOufzHMbySwvoo2rr7pX2?=
 =?us-ascii?Q?1CovJVdgt6kwcFaWBq02cmyMGBfaUwz9iJHLEui8LCWenhsYmTPcYZ3Pzt5U?=
 =?us-ascii?Q?chct9RRG6TXJVK5BJbdeeNCFAtuY3arOIiCW63b9Xx2rWw5swULoUn9O3zwE?=
 =?us-ascii?Q?pXwO0AOGdLqySTkWgQQd3ZO8/WGfp8t0mHCEty3S+t0KmAarLmEIi3hnl624?=
 =?us-ascii?Q?gFoIwN5OuFQAmNhNNeSO+fweO7rTHW+4XDesz1gcbCdMI6wQheu1xps/neQk?=
 =?us-ascii?Q?v3PmFJsRo0Xq2f78tWNrMB+tSl7cIygw/YRuZIR+H8RnpfooFanqRzgyjwVb?=
 =?us-ascii?Q?qnpaH2SWk+9OE3xXEBnTY1SRmGmjS5YXzN8y6yH1Jl8L9MtKP2J8jz7PyjDd?=
 =?us-ascii?Q?q6yQsQc8CgFTTukIavrnjCd9IqZvf+kDEU3tZeXSUgMLU//WuoaVEaIi41c3?=
 =?us-ascii?Q?veLHuAovzPkL15VvOvqOZCiEfCu5XXbzvzNZq07V6lbeBO5G?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8ba7f25-a953-4d14-4f71-08df4eb7a1e6
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:57:51.3335
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iHIwDw9UlhtFqG6Gu3Y4jSNSHSbwMiJQn9MB0p3c0OtbPoqHAlruKiT5GU0WA/c7hsnXIUqhORnGsBrkpYMSKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8246

On Mon, Nov 30, 2026 at 08:25:13AM +0100, Andrea Righi wrote:
> Hi Masoud,
> 
> On Mon, Nov 30, 2026 at 05:49:57AM +0000, Masoud Aghasi wrote:
> > The format string arguments of the sched_ext BPF kfuncs ending in
> > _bstr() are passed to bpf_bprintf_prepare(), which searches for
> > a terminating NUL using strnchr().
> > 
> > Previously, the verifier only checked that these pointers were
> > accessible for a single byte. It did not guarantee that the format
> > strings were NUL-terminated. Consequently, an unterminated format
> > string could cause an out-of-bounds read during the initial
> > strnchr() call.
> > 
> > Additionally, format strings larger than INT_MAX could cause
> > signed integer overflow in the subsequent formatting loop, which
> > uses an int index. This could result in out-of-bounds accesses
> > regardless of whether the format string was NUL-terminated.
> > 
> > Annotate the format string arguments with __str so the verifier
> > validates that they point to valid NUL-terminated strings.
> > 
> > Also, limit the maximum format string length to INT_MAX to
> > prevent signed integer overflow in the formatting loop.
> > 
> > Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
> > Signed-off-by: Masoud Aghasi <maghasi@disroot.org>
> 
> There's one issue I didn't consider in my previous review, this breaks
> compatibility with existing BPF schedulers in both directions (see
> below).

This should fix the issue maintaining backward and forward compatibility
with the BPF schedulers:

https://lore.kernel.org/r/20261130075303.1261456-1-arighi@nvidia.com

Masoud, can you take a look and see if it makes sense?

Thanks!
-Andrea
