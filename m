Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578190;
	b=1xZrA3GXH/4Q8NB1e5zKnYl3L1o99RG5HSj2tA7v+/uknrFoFU0A2nz6Ll7X+lLCNKx1
	 5VYu0do+saiXb3a6Od6GVSboaz7v2lJA27PwozPj6ncde/8da+nYcIM8QHuaXi0rZjT/7
	 MUy2i/naLukBzeYwC7+yBeV10tG64xScsH+/szTWoFXSR+kORaLS+NdkokAEyaFPU+UQk
	 jIHTjQqQdRLCvBg5SoySRSe85HoHt0Gxz0le/d6j4E7+9/MJ+dPnWYx2ayBNkXMFeQk9g
	 GhGVO4smosPX9He2/3CHUDuLIkDpcW3ELNi698ttRAcEmiMelpA78uzS4TnSXlNpEQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578190;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=AqnnewZCk+Y5ugs+Q+CtBvRRTGgH4WdxC4kCm084kfg=;
	b=SbXNey74l42xXXLDcO0hSeWCjHrXsOICwTDblDuxnTSd6Ziv40f3A4f5jeYMrENdLGvt
	 Vx2mnWjzGHpcr30AIxx3khz1sjsrX2yXaT6/O3nSfme+75KdZJrKhAZizJ4XjY8inGdUM
	 /a5zf2TGXf8nLuMmXdJbZ4OMH++r50VGLWWBstvNT8nckwt4DxVlNIvLKnhpUQFFTc+2A
	 lw6EhEsd4B2izNm9/XgElWZxdwEek5o2Le2+3XX4BCWQTIBe+SEjxoLPJF1ZBKq0qt4VT
	 a4+4tfVO8L+y78MmipvKCyH4QoVwGTBjKI0egJzuey99esSYPoTol8xGQcPRGosjdCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XjEUJ64F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.35
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012035.outbound.protection.outlook.com [52.101.48.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D77606A332
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 07:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D77606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XjEUJ64F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=htopOr1o+Mnb54QKPKoZj1X4wej6l6hkMgUcdkcTGeOKaCEq8pEvE4K0XID/YAeFGNjyaec/YABsBYu7D5lgYFEImwx6V1uvZy8bcsj+fOFbsoZL3pocF5AlM/0jGTaEzm20TBNpNyBfPsGRWUtRJ0ZJyFTGxlh1ocQZAq4nK+dzTS/dvZm9LOPBfAwOl/u7Gbyr06+8oyAaLphF1mtEEEk+lO0/9XU2zKrol2kvnUVfHIPh+YJKSV63H66j4YZeY/zvCiXTXf4Puaucy0gJkw6ISmp3BhrZjMCWM3JZGiP146t7MHWTVR4o7kwA3VFx9c6qz+3gvjY8bz4yI4xehg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AqnnewZCk+Y5ugs+Q+CtBvRRTGgH4WdxC4kCm084kfg=;
 b=YwdJyJHtJ0PPOZxTHSesNxIDP+O2p5uVKEgZ3Tb3emoq5PhhxZycBtDldSiBQsR4YehpYtsH0xc7oOgHD85IQW/SlShtOvW3g5WaGyAnAseKYWVtfRz1QZAUHLIDCi96T16v7mh4N90oeJw666F0EqyQ7/HtyZgfFvX0K4aW2DMIrg0IP6pR2hAJQYxzDRpTQEkPrV7h2eLE8Jn/ygJm/uSRFZFERsBtPawy1rf0uqvZn7gjCPBDwqk4PucqC/veWW6B4l4SEmqAns4sM91ZmVhBr/OV7OsjjQKL2OhDQbEpiS5Oz9555y+mTaO7PwzssA5zzpmChu1Dixd9czA88Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AqnnewZCk+Y5ugs+Q+CtBvRRTGgH4WdxC4kCm084kfg=;
 b=XjEUJ64F0jJj+aao30ewQs42FP8l3Yyl51Lf3JNwRsrblZ6s/hl4FPf7fiYt6GY6Z1j4xmZBpy0Pg7GPGBqXq7yLiDzoW6ipVb8bX6XNiNRXbjLU6ilAJ/4l3yRtMNMGiXG41BseMcKIpUcqUKrTUj31D5GVAlqAd7tFf1huUmnYJowJ/M9xbQps8LFUDbzGii4oYYE0kr8ADKsm9ncUyL/E78L+d3NrIjR5OD42/NcDgv64zl40xaaNfRliHsmaZ/v4U8bsKGpjrCPXdTfqiCMiSol3WJTLvjM/imTeOhAE6QE9Bjoh/k+2rbcjgzlc/Yx9i8B8+ZNQK7k8DYJfKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by IA1PR12MB8518.namprd12.prod.outlook.com (2603:10b6:208:447::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 07:16:24 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 07:16:24 +0000
Date: Fri, 18 Dec 2026 08:16:10 +0100
From: Andrea Righi <arighi@nvidia.com>
To: John Stultz <jstultz@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, Tao Cui <cuitao@kylinos.cn>,
	Peng Huang <penghuang@google.com>, sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] sched: Let switching_to() decide whether to keep a
 retained proxy donor
Message-ID: <ayTduu5ftLA6KXVt@gpd4>
References: <20261217165341.2976299-1-arighi@nvidia.com>
 <20261217165341.2976299-2-arighi@nvidia.com>
 <CANDhNCoscWBZeqS__jkJMysq6RLoPT7FLCd0V_vFFemY+SNPgA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANDhNCoscWBZeqS__jkJMysq6RLoPT7FLCd0V_vFFemY+SNPgA@mail.gmail.com>
X-ClientProxiedBy: MI0P293CA0008.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:44::13) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|IA1PR12MB8518:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d6149aa-45bd-4568-abca-08df5cd6d2cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|11063799006|4143699003|56012099006|18002099003|22082099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4AHNY4HdGeLgt/xN6inP82eAMg4kbjIZN4Y5yZU2mn+EvHL+W6gSAE0HWHA0ja0B3DHCqniX4/iipTfDnPeZ1gVHnhs7TkoiTL44m7zz1USMbO6u4OX2uzsnX+aEa3+aF4rgDGzJKnK8st3a5yN/vU3Cz6p5J2cmC0+6hRQE3ZZa6Y90wKikY6dVtOhRRMc7/PrZmBltqu4OZqaw9bS91q5dlYK7zCPiFA8Q8AYd2U2z4qbDHQUJiFPd3iYONhoN+HNF2Nd0Zs0+h2Wd3NRuaDBbYRhZMBOeIFvuS+hzHKnn3FTDgdjyxEPDaDbxHIGB1yDuo0+qoOnnw9JKYpCs0zmn5IVoEQSCEBzFSjU5dByIhSRA0eSmiAUVYicdFgL9pSmsXoPQPJzMEF1OyQn4d6ZOxISQU0nrCwzHEm1XjydZ6FlV3piQPkF9tzVoIM2xEB3K3pWlEtJnyPcCO7kTbPoBKedTTsGS2AzxQ21djPkv6nzkOmZk49OsIOGowW/g5H8FgfGzTyLzI7gOIhZDShsfZw2CiC8TIceDDub/5A0Sxyf8qKccgk/Gq2ogzIoU4fcjzO3GRUcU0Y11EW1HyeYNqHvK18IGGjsDVXHFPverCr+ICOw8BBkZVnetwUutQGaw7XSBfyPSCZcwvmK7LeO6PgCrEg/RGB0a5iG1Vhc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eHRPQ1RWWTJqM0VXdVZLL2NsakYrKytBODQ5OFM5UUdoYjZITVhIWDRzU0VO?=
 =?utf-8?B?V0RacnRnL1hNMFJRVFptOEFBZmkyclc3WmVEdU1iVE83OFFRcWprTGZpc2Rk?=
 =?utf-8?B?dE9DWjFENk1TbXN6OVJGb0JTYXg4Y2JwZkVGaFQwRkFGSTBBbUFsS1dMZlpa?=
 =?utf-8?B?RGllWFFQTXFJMjNlQWxETVg5bE9ZYkp3K1lJS3ZlV2ZldDNXKzF6SWc4eTd5?=
 =?utf-8?B?ek8zQXNEcFFhdkJoajNJSStxK1F3b09abWpsMFp6Y3lmY0JQQ1ZUeWozZThM?=
 =?utf-8?B?VHBLYUE5TlRVUXE0OCt4ZWxuelBuYzU2RG1RTU9yZjJzVkxUS0lxUGxOb2FL?=
 =?utf-8?B?cHZEWDR0NVBNTWZmeE4vT0l5U0xSczN3RlB6ZGtaNW05MndFS1NhL3EzUVNW?=
 =?utf-8?B?aUZzNjkwL25veUVXckswYVRYdEtvQ0pFWjNtMHhqbjFRSFcxUXBFQ1ZsM0dH?=
 =?utf-8?B?cUZuMGMwMDBwdXZXU0YwMzg3cHlEMDdZdTBLTFF5NFZFbkFYSnRKOXhFckJL?=
 =?utf-8?B?MUNUOFl3SnlLdzFIbEF6RHlOMzY3MUh1QS93YkVFNnNsUEVPUVZuWGZudm9s?=
 =?utf-8?B?REJmMVB2ZE56NTVNZllIWHpTcXhobnhZSytweEEzZG9jRTVsdm81QldjcEdH?=
 =?utf-8?B?WGcrZnFOOVJJMnFjbnkzbllvaXc4Y2NzRnAzakhnemFMOVNURnNKNXlEQlNn?=
 =?utf-8?B?QjJNMWxRMzl4Rm1IbVVzRTRqSmpWazhuWWE3YnlyRDJ4dlhpYnRUWk4rMXpp?=
 =?utf-8?B?eFhONE9oMEJjdE5sUEVUQUlMdldCMVpxOUJFQUZwUHpYY0p4K040cGh4QzV4?=
 =?utf-8?B?T1R3WnRzNmgxc1VLRGtEWmVZdXFNM3NGR2prVnMwaDVkMklZR29OeFltNFJj?=
 =?utf-8?B?U2pmNEdXamJ6endFY2Y3VW9XbUp3Q2dqU3NVZG1odkJ3bXlnTVF0MkZOd3hT?=
 =?utf-8?B?Ukx4YXg2WDc5MHBOUzBDVXE0bVhqekFwaHlPYzJoa2FjUmg5dGZBam5VK0tR?=
 =?utf-8?B?ZEV5MFdMTmdNcVN2VFpsd3BDb0VqaEhMZjN6aVlXb003UnMyWjZXWGI5NVJS?=
 =?utf-8?B?amFKT2t0OXVyZ2lqS2N6N1BxSmF2bXlSL0RsS3JWWElHVVZxaDhLNVJQMmpQ?=
 =?utf-8?B?SytMZklNRitiRjlFUWJaRHUwUXcvbEdDb1B3Skt6UHluZ3g4dTJ1LzFkdE43?=
 =?utf-8?B?ZnEvZHZQcFZJeWdWWXNIZUxKUEcxM2dIMnhOcnZOOE1Bb1JYWEV1T3BEcXF5?=
 =?utf-8?B?SjJ0SmZsL2FHcHJ0aEMvZVdDNmFUR054b2dGSGFiRzNEYWNDRi9BaUFZdThY?=
 =?utf-8?B?YlBzZVZNN1BWOG1wVGFqSmQ1YUFWeTd5RWJ1endEaFczbHByZHlLWUtCS1U3?=
 =?utf-8?B?TWNMRWN4blYrU1RtbUl3YWJreHVDdDB3VjdDZ0thMHdDTWxEV1AvTGJHQ0hE?=
 =?utf-8?B?S2ZMa1c2MGdvSllHMTBqMXB1MHF5RW9DL1NIYkVuNnovSXNZUksvei9rRHBK?=
 =?utf-8?B?enRDcDZwZGFqTk8xZi9sLzZMTVRUdC9BQklQK0ZzdkI0L0tNRXlSYW5rYkRm?=
 =?utf-8?B?YzBKbXIzOFRHUGlJdlB4NmQ3QzByM2RrSEdJRkxCU0RCbjRWSC9UTkVwTTY5?=
 =?utf-8?B?WVdhTkZGWlgxbU1WWnVWS1R1WGg4N2YrYkgza1J6OVluL2JWVGh0clY5Y0Fx?=
 =?utf-8?B?bXU1UHozdmFlT0dLWmN1RTdhNFl0UWhwUG1IbFBxWk1IOGpFRTJlL09xQUxG?=
 =?utf-8?B?dXJYWmRHcWFKVklPNWxmK21PU3VacFJzRUg3NE1sU3ZyVG8yKzRReDh5eDQ3?=
 =?utf-8?B?bzUvdXJ3K1NrNVlrNC9iNlZEZUZIMHFpaVRCS2JiajVqa1dHQWowSk9GcmdT?=
 =?utf-8?B?bFFUL0RDNlM4WWo0b2JZRy9lQjJ6R3pVVTlQVHlPS3FTN3R3OFhVYisrcm1C?=
 =?utf-8?B?NUJGYnNNOWZkWkpoK0l2SzFweUFFVkJDR2xsNjM4ckJ6Z0JBalVwL0owWWVh?=
 =?utf-8?B?VFg3bXBIRVlTSnJMdERSN2Y5SFBOMnZGRW9rT0dua0laSFJvQVZac3U1dVIv?=
 =?utf-8?B?K2xrNXFYbDJJamNWSFBwb2xHSjllTTZ0ajRaakt4bDRzMmZIMUluc1FhVGgw?=
 =?utf-8?B?NnJsQ1ZyUTBPa0VwOUdMNzJ5WTZJZ2xQZktvQUNHbDBJRG9xeFM3cklUb2VJ?=
 =?utf-8?B?WW1lWG9LNkV4Z3U4MENpdy9DUjMwZmhCT0pqSm9VY1VNd1E0dmhKenJzekp5?=
 =?utf-8?B?ZkZQTTUxK0pBVXdML3hvY0UzMkthbGhkb1pWampndm1ZcW9xTm1uU2R4cTJX?=
 =?utf-8?B?MktuMHJFZDYySllyTTJVU1pQNUVYQ1dORlg3R09kN0orQjNzZUdTQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d6149aa-45bd-4568-abca-08df5cd6d2cd
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:16:24.1486
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gKJUxzZkrSwJtLvEBaAIMOAFSD6JbPvI+0+6X76uTa3eaEFDB2Jyc/PwRBz2LIZxZNobGM5MCm7VxjpUhaR0MQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8518

Hi John,

On Thu, Dec 17, 2026 at 01:56:30PM -0800, John Stultz wrote:
> On Thu, Dec 17, 2026 at 8:54 AM Andrea Righi <arighi@nvidia.com> wrote:

...

> > +#ifdef CONFIG_SCHED_PROXY_EXEC
> > +static void zap_balance_callbacks(struct rq *rq);
> > +
> > +static inline void proxy_reset_donor(struct rq *rq)
> > +{
> > +       WARN_ON_ONCE(rq->donor == rq->curr);
> > +
> > +       put_prev_set_next_task(rq, rq->donor, rq->curr);
> > +       proxy_set_curr_donor(rq);
> > +       zap_balance_callbacks(rq);
> > +}
> 
> So something here I'm trying to work out in my own fixes series that
> has been driven by AI reports, which collides a bit with your change:
> I'm thinking of going back (basically) to proxy_resched_idle() instead
> of proxy_reset_donor().  I've gotten a lot of different issue reports
> that all come back to proxy_reset_donor() being called when a
> rq->donor is woken.  Switching rq->donor suddenly from what
> pick_next_task() gave us, to the owner (rq->curr), means we can end up
> running a task that just blocked, or a throttled task (which can cause
> list corruption), or with a sched_ext task where we skip
> dispatch_one().  The older method of breifly switching the donor to
> idle before rescheduling seems like the safest approach (though I'm
> trying to recall if K Prateek's original suggestion for
> proxy_reset_donor() this was driven by a corrrectness issue or
> efficiency).
> 
> I don't know if that might reduce the need for some of the logical
> changes here, or not, but I wanted to raise it, as this seems to be
> the source of a lot of trouble in edge cases.

Thanks for taking a look and raising this.

The same issue affects this series: sched_change_block_task() hands the
donor role back to rq->curr the same way proxy_reset_donor() does, so it
inherits the same problems. Sashiko flagged one of them in this v2: if
rq->curr has just blocked in __schedule() and the pick dropped the rq
lock, a concurrent class switch of the donor ends up calling
set_next_task() on a delayed (or already dequeued) task. The balance
callback zapping and the rq->dl_server handling in v2 are also there
only because of the hand-back to rq->curr.

The rest of the series doesn't depend on how the donor is replaced, so
for v3 I'm planning to:

 - leave proxy_reset_donor() untouched, so the series doesn't collide
   with yours;

 - make sched_change_block_task() switch the donor to rq->idle instead
   of rq->curr and resched, letting the next pick choose a task through
   the classes as usual. This also gets rid of the balance callback
   zapping, the rq->dl_server copy and the "is rq->curr still runnable"
   check.

Two details that differ from proxy_resched_idle(), since this runs from
sched_change_end() and not from __schedule():

 - it needs resched_curr(rq), not set_tsk_need_resched(rq->idle), since
   rq->curr is still the owner and may be running on another CPU;

 - it shouldn't lower rq->next_class to idle: this can run while
   __schedule() has dropped the rq lock in the middle of a pick, and
   that would hide a higher class wakeup from rq_modified_above(), so
   the pick wouldn't restart. Leaving it alone is fine, since
   resched_curr() forces a new pick anyway, which resets it.

Switching the donor to idle also makes set_next_task_idle() report the
CPU as idle until the resched, while the owner keeps running. I don't
think it's a problem from a sched_ext perspective: a BPF scheduler gets
ops.update_idle(cpu, true) followed by ops.update_idle(cpu, false), and
at most places a wakeup on a CPU that is about to reschedule anyway.
It's also consistent with what the fair class sees through
update_idle_core(), and with what already happens in proxy_deactivate()
and proxy_migrate_task().

If your series ends up adding a helper to switch the donor to idle, I'm
happy to rebase on top of it and use it in sched_change_block_task().

Thanks,
-Andrea
