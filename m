Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589508;
	b=M7fvcMHS61b2WeFAVDMBPBlaE2TsVY7jLC7wHNWBJ2aFHNxSdhFAzpFlwbpT4FQSMEnS
	 28vAozXM4SKxG7JF80qS8rACUBtVzBFeYbKoCrek+y8YOubIOrw9bJTKJNxSgKMCT68jD
	 ivugyhVGBWI6hUe/AqSyqTI6iw1u5iZBTkuxKgxHSJpm4zGj+/q7LVsjZtbyIVFK4eku8
	 pCWgO49OHvo+iUpZM9b2W8cZ4B+dVeXGvhDAi/lzu4YDmzv8Nq+LpDqnymSIE9d9aO+yE
	 0GaejtwPk4mVbG66diFJb8scdDIxt5d61Qjte6d/YYWTNtqzIfChRiJ30EPI4Lk2oKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589508;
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
	bh=u6yhWW34nVhpjU9UtrcjOyEUgcfcB43yRsYYPg/yAoI=;
	b=q5JkcR+ntVopilnWKlapLBQmUzKvQWyClrO5xQSsfC/MIhvzmUG/yGmpTpWT/mfpja5y
	 z6jz6js78Lmd+hCko+FL3PVK1IdOdX9VbLHv/jSgb9kCqYvzOfg6z+nt1h+vAZh/YLnnH
	 CmrehBNn/LCyY8hvA+KW2uOJKoO8nuZCPr2Yzmzk0r4PHy6rIL5Ra/qzwtlipoiJW8nYz
	 +ycLjs9MWLfk1uhOOde2rBjDaKN7BFNMbLM38b6tUTrUuyenNhGwNaiY5sMsw6wE8iLtT
	 jK5JeEyNqI8GvyVKG0lC0mdii10YbqFSh1FXsqqWAV36/nN4VwKAbkWqge1aR+hCLbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SvdY82qY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.22
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013022.outbound.protection.outlook.com [40.93.201.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43565606A333
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 10:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43565606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SvdY82qY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U6bvco+1/G+l9oni/HPkXnKsCdwTAbVoL3fCJEh7xuYYxXtGaIXFRDP0eQSr2IejhuhW1veU3ucZSZ+Bt8Cdh5wTS2qISEnA5TFg4pCC3A1h0BTkbk12SrKt04/Ay88IVMPKLgab/J97Nur26G0fzQ6spgL74lx/61/ZDkhfAunCEqrZUQh0ZvjSYFLSxyETxYWwxQ6StD5UJqZvkRt1yLCOHX7qdWYZi+K/efBJxWzHtD34vTZTRDdNo6e6b38K4hPRH6T0BtX9n0X2lFqZgvGxyLEB3DIak00SZ2D8+AvGbQiQagkF52b8xfbUlbJNwwfE9fU3QNXzXgjAIkt6fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u6yhWW34nVhpjU9UtrcjOyEUgcfcB43yRsYYPg/yAoI=;
 b=DKB+8ne1mQSMzknh8b73ClRzRFr5Dix5OFyPl4nrq2rkfSB4sxxBqzjJSbvB3Yv+LbTldY/w7cFe34joB7p67Ks3iJBna3ZuQI7rqLN3Mcc8Tl17/U3bdx0ld+pVUm/37ZTdzrFKd85/KFqHXWTEeieLeFLyyKj5htEt+gTLxpu0siKj2HswVMN2mkl4V2brYoGGjwSz6g8QW4kejrlVMsEORK+4VpR0J0AknpqFSZB1i58FyAtd84DeJhXBQ7CA1NpkkSRf+c26mHMcW2dpY0yzsGZITx1Ra59rlSxXGqAFBoeZQqL6L3UBBlYBLI0GDGt2polCqrMbzJXnhITzvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u6yhWW34nVhpjU9UtrcjOyEUgcfcB43yRsYYPg/yAoI=;
 b=SvdY82qYoIw6OWMpXkRVrCk+VxNQiV5O/Te1LWj1q9bn3/DUkIeU3qm/5x0DfZmhSC5WWPDUTDtN5d2fmbO2hBPIXdMH3JRvmKRhwO4P163WLbucVSkbOabipSrCgonEOWWBmDWL9LT1PE4Imym9d+N95NSOmBVwwH8667Cgqsfebyluvy1SY57GG5bdi6KgEIzgnDlRuDiiQ3/OeCFq1WkGw5bHbhNHrIMhMZhRw5wbxq2go4gEqPjDiYIvuKNCfpj3t8fOiMA8E/jX+DRFn04TSxIt0XTGt9zsuiuFSKE4Q3YXsWgKUE5waVDODcgzZeDCY99Uy1cD89Hkaz70gw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by PH7PR12MB9152.namprd12.prod.outlook.com (2603:10b6:510:2ec::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 10:25:02 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 10:25:02 +0000
Date: Fri, 18 Dec 2026 11:24:51 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: John Stultz <jstultz@google.com>, Tejun Heo <tj@kernel.org>,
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
Message-ID: <ayUJ8yIgOLvi-IIe@gpd4>
References: <20261217165341.2976299-1-arighi@nvidia.com>
 <20261217165341.2976299-2-arighi@nvidia.com>
 <CANDhNCoscWBZeqS__jkJMysq6RLoPT7FLCd0V_vFFemY+SNPgA@mail.gmail.com>
 <20261218101401.GC1480904@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218101401.GC1480904@noisy.programming.kicks-ass.net>
X-ClientProxiedBy: MI3PEPF00008C02.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::46d) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|PH7PR12MB9152:EE_
X-MS-Office365-Filtering-Correlation-Id: 132be3b0-2b45-45e2-1892-08df5cf12ceb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|18002099003|22082099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261021121427099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	HoSBJPT9wIx5r2EGcnnXkKiYSILLAuB0cFjwrsW/Rv4ue/SFSQmZNPkfxXExKXs5GiMUj34HGro4WrNY1xHgk4Qj8QXLOiKQPDFiJ2C9vHBL0NOZFZfOXpiTqNab1H4NoxgjaxKHcudhL5NNOKcP0+xjZYVmCQxKi5PyYbzm0pjisyTCK9vBeogYV8h8nnAa785gCWLnM5+lZK4fqJWCSs77XDKYFwKDTN/fb3JzAmxAKUaMFhx7bgNWkx5CxpJD/nrsYMIOQPoQrJrbw4DYv4DiB4qI/nxQjfZkIfKEs73Im5bjdRJ8UgVYE6RVMoU5VgHGFqwihLbQ63isPL0GYDG4+c32MWLS9+fhIxjHTRV2gVF7QPHnAmMqQsaAPTw8RpsOk4aq1Zsb+WZyTFJdwGhEhMEOBwBLKFjCIFpHsdpHVLOhqqPOUAXRTKYaPzNW9vCa0cM8S7VznfHu0tMdDVeR+LK+LPaYXBVSQ3U67acJLCg/v7RM/xCYXXC1h3tOd3MKTm87aaPpEUKz/ceh2SA/6pZLk8HB57Mgz3G0mE181+LQhcDFP2gHOftUfZe4y6FikvSC8KCWUZHPzc+Sj8yej+2jFnlA7rYtdA6k+PEl5LQPLDWWcdC403Fm1DyyWRFp5oPb/Xv4s+oyqwFn7RnZgfU/7Ph47UdJX6mQNMQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021121427099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SXZPRVRqbXBxYlQ5K2t2NEV5ZGxBVWpuT1dPa0hadTdSQ2k2VlFwMFVDVW9B?=
 =?utf-8?B?Slg2TVlxcWZxWFVFNTlSL1VZSGtyTXVRQ0Z0OXVJNlRmUnEvNzYvNVlRQVdZ?=
 =?utf-8?B?ZEtia2tlRForVGVBQmZ2VTdxZ1dlZjdCRHY2WmE0Y0JGRlZsOVYxc01FdUU2?=
 =?utf-8?B?RWFLczA1S241U0xkdlFoNXFoa3ZUL1VtWDl0NmhaeHloM2h4dUQxV2d6QVlI?=
 =?utf-8?B?aXJURnRrM2lVVXZPSnpSM25IZ3JBNk5EMnpTYVZNbHBLT0d5dlMya2F5QmNp?=
 =?utf-8?B?Y29XckJqNHpVSWthYmg5U1p6NktZUWZteEI2K0lObG0xV0xLc09mcFFVQkp1?=
 =?utf-8?B?N05zUFN2cFBHRmtXWXVNR1l4UitKZWJMbTRKMzdrVzc0NHM2NCswVDB1Mkk3?=
 =?utf-8?B?dUFGNlZJRjhpQ0dhb001NFVsL1JsVjhnVHpNbzE4Tko2OWhGRE1ZeVZVYUhv?=
 =?utf-8?B?YkcvWm5IdTJBUGVieTlVcTZsTE9Jd25HQ2pwMzhLb1BUa3VMbVptaVN4ODFH?=
 =?utf-8?B?ZTVLMTNLV2R4bzhYcncwSDBuKzlqSXplUjdNbDBQTEVXRVdwRzBqV1Z4cGRF?=
 =?utf-8?B?N0tvYUhwNUFNZ3Q1ZUNjdTB3Z1hWRWJGM2xMOEY1Q0J0OWNMSEcwVkt0K0xu?=
 =?utf-8?B?UDZoQk1pRU5NaFlrVVVJVFVZRjRySnN4Sk1mV1ljQkVZRFlvOXhtR1NURHNr?=
 =?utf-8?B?V2FHUk5URTFUa2hOWjZKN3ZPcExaQUJRWGxiWDdRZU1JVk1lSmJ5dkpvZ1pQ?=
 =?utf-8?B?WWROenluMU9KV2l3alkvSkRIK01UU1NhK2lXMWx1SUlEbHF1Z0FQVUx0Tlcz?=
 =?utf-8?B?OWlmcm11cGJ2ME4zNXdJamdiUmgxSVJtTzFXVFFQR2ZCZUYzWlJ1MHlLNG5T?=
 =?utf-8?B?YWRXcENiUVFHNE45S1BzcEMxclljeE9WM1RQZ1poZ01FbWVabW1kczhuajF3?=
 =?utf-8?B?bVgvaGFxUFRDR1dNZ2NMRUdFNDArQW00ODBjNUNMZi9aUUxZRnpEWU1veXRI?=
 =?utf-8?B?MGdFMG1yR00zSTRodi9iWnVia1hjamVtNmxzdDdnYUc3aHM4elFDS1FjWGZN?=
 =?utf-8?B?M3oyNThseGFSc2dIWFdlQWVhTm1NL09FbUxaVVR4aTljMWt1MHlDc3NxdXBs?=
 =?utf-8?B?M0VRTnF5WUdJRDZOMzJsMzdjVnlFdTZGbDl5eVBiWUZ6aWFueHZKdnE4cnhW?=
 =?utf-8?B?dTJRbU9rNGRpTXA2RmRadHhVZDExVndWYVJ4b21SRUw1VWdTVU1YWHh0OFlv?=
 =?utf-8?B?RTBOdTZoRVJ0MjJ3NjRBcXMycmJ3WUh6Q2FBWm9pbCtZb1o2K3BSeWM3RmRF?=
 =?utf-8?B?R2Y2eFp3SVRndnB4c0RnTzQ0akhyNTdKZUF0TlNRM29lV2wzQXZYTEg5U0pk?=
 =?utf-8?B?MXlUUkNvVUNGU1RsL2N4bnJZS2xVMXBYays0a0pzRlVSKzhyTVF5bk9CcHJF?=
 =?utf-8?B?N3FlUTd3U1JEV1dHZVNBTzlnd3J4R3lFbFpnc1k4dm9hS1dRVmQrRExSaVdB?=
 =?utf-8?B?RmNKbmVmcURiRmM0SEJhVFVycDFaVVkwRTloTHlvUVNONmlhaW5RL0VZbXFX?=
 =?utf-8?B?NTcxMUJaRW1PR3ZaVXhYd1RmdzJtdnlSYm91aTlYaFNZdTBiK0pXZG9VNlI1?=
 =?utf-8?B?YkZsNGNoc0NUN05MbXFVaVZzN3FXL0YvclhvZURPZDc0a3Ntd1V4dVpsbXhJ?=
 =?utf-8?B?UVBHWWJGQVNJZ1p5ZzFrR0g5RzdVcUtITjR1VXpiVGVLV1BuS0Z4ZExENTZq?=
 =?utf-8?B?bFBDSXdwSWtHeHNvTHBjVEpKZXlkL0w3UHlNdkxmbGM1ZWwwSU9UeElTZE12?=
 =?utf-8?B?QnpURkhSeUd5OE5ESlFZVmo1Si9xL21QM2tDUVJIb2x2U2tQRVBZVWlyNWNM?=
 =?utf-8?B?dE5kRXNkNUh1QmQrMy85WXUvMWw1cVhrM201ejFCTVNzLzM3SmhPTG9kaFZl?=
 =?utf-8?B?bllRcTNwMkVmU3lqWTl0cUhOeWN3ZFppNjlyZkt1ZWhLTHRYUzlPdEZ4MTQv?=
 =?utf-8?B?UjJsRjNLM2tkSm1zdzVXdElJalA0V01paXU4ZlBzcE01SFJGcUFsMk16dEJ0?=
 =?utf-8?B?SVo3QW5BVklNVmxudFRvb0JwblA4SlBwbTlVV2ZtNUV0YXo2bzdETWFpN01p?=
 =?utf-8?B?L3U1WHkyVC9zTmRSU3p3ZVBHbStUNUFUOFZZZjB4S1RnQktKbmo2dUlycVdq?=
 =?utf-8?B?UklLSkUyYVkwS0FIOWRJNVVpUitGSllIemlzTG1BbGpES3dURE44SjdiMFJB?=
 =?utf-8?B?WEpiVE1wQ3Q2dyt1OWp1bUFKN3VXMkZQRWdQMEFObzUrcWpCSFNldnd5RzBz?=
 =?utf-8?B?NURuazE0NFRnVXdjWDUwVTN2VEdTc010Vmx6WXpSNGRaN2o3Vkk2Zz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 132be3b0-2b45-45e2-1892-08df5cf12ceb
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:25:02.2030
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y5JO8WKg7chCYZDGl5THJRk8w3z35ewftokGsRbcUbIkL5B3Nnd/kDKO76ir6JMIn+tTV7K4QPtXVxPh4yLDVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9152

On Fri, Dec 18, 2026 at 11:14:01AM +0100, Peter Zijlstra wrote:
> On Thu, Dec 17, 2026 at 01:56:30PM -0800, John Stultz wrote:
> > On Thu, Dec 17, 2026 at 8:54 AM Andrea Righi <arighi@nvidia.com> wrote:
> > >
> > > Proxy execution retains mutex-blocked donors on the runqueue. A BPF
> > > scheduler with SCX_OPS_ENQ_BLOCKED admits donors that block while it
> > > owns them, but sched_ext is not currently designed to pass it donors
> > > retained elsewhere, regardless of SCX_OPS_ENQ_BLOCKED. To enforce this,
> > > explicit hooks in __sched_setscheduler() and in the root enable path
> > > block a retained donor before sched_change_begin() records its queued
> > > state.
> > >
> > > These hooks don't cover every way into sched_ext. For example,
> > > rt_mutex_setprio() has no such hook: an EXT task that is PI-boosted into
> > > RT/DL and blocks on a second mutex while boosted is retained by RT/DL
> > > and handed back to sched_ext as a queued blocked donor on deboost. The
> > > __sched_setscheduler() hook also only triggers when the requested policy
> > > is SCHED_EXT. When the BPF scheduler takes over all tasks (no
> > > SCX_OPS_SWITCH_PARTIAL), switching an RT/DL task to SCHED_NORMAL, e.g.,
> > > via sched_setscheduler(2) or sysrq-n, also moves it into EXT without
> > > blocking the donor. In both cases, a BPF scheduler without
> > > SCX_OPS_ENQ_BLOCKED receives a queued blocked donor it never admitted:
> > > the donor is enqueued without SCX_ENQ_BLOCKED and, once picked, proxy
> > > execution runs the mutex owner on its behalf, even though the BPF
> > > scheduler opted out of it.
> > >
> > > Rather than adding more hooks, let the incoming class decide: make
> > > switching_to() return whether the class accepts a retained proxy donor.
> > > When it doesn't, sched_change_end() blocks the task instead of
> > > enqueueing it; sched_change_begin() already dequeued the task from its
> > > old class, so finish the block without dequeueing it again: hand the
> > > donor role back to rq->curr if needed, account the sleep and clear
> > > p->on_rq. The callers hold p->pi_lock, so the task cannot be woken and
> > > migrated underneath.
> > >
> > > On the sched_ext side, switching_to_scx() refuses retained donors unless
> > > the BPF scheduler admits them, which covers every class transition into
> > > sched_ext, so the explicit hooks can go. The root enable path also drops
> > > DEQUEUE_NOCLOCK, since the hook was the one updating the rq clock.
> > >
> > > A BPF scheduler with SCX_OPS_ENQ_BLOCKED now inherits retained donors on
> > > class entry instead of having them blocked. A queued donor is passed to
> > > ops.enqueue() with SCX_ENQ_BLOCKED as soon as the scheduler isn't
> > > bypassing. The current donor, like any running task entering sched_ext,
> > > keeps running without going through ops.enqueue(), and gets
> > > SCX_ENQ_BLOCKED the next time it does.
> > >
> > > Update the enq_blocked selftest, which checked the donor state after
> > > root enable, accordingly.
> > >
> > > Fixes: be8be8acb268 ("sched_ext: Block proxy donors before taking control")
> > > Reported-by: Tao Cui <cuitao@kylinos.cn>
> > > Closes: https://lore.kernel.org/r/20261112144935.583937-3-cui.tao@linux.dev
> > > Reported-by: Peng Huang <penghuang@google.com>
> > > Closes: https://lore.kernel.org/r/20261122042605.2996910-1-penghuang@google.com
> > > Suggested-by: Peter Zijlstra <peterz@infradead.org>
> > > Signed-off-by: Andrea Righi <arighi@nvidia.com>
> > 
> > I have also been getting automated AI review reports on this, similar
> > to what Tao and Peng raised, so I'm glad to see this getting sorted!
> 
> Yeah, if only those AI things could actually search LKML and find
> duplicates and discussions on the issues they find... :-(

Hopefully this
https://lore.kernel.org/r/cover.1796838321.git.chris@chrisdown.name (and
similar doc hints) can help to reduce this noise...

-Andrea
