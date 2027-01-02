Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798885669;
	b=wl+2FXAVdclVdtVeslraiZ/SfO4+x5ICSxNl0mGbCqMUftyUTQnxpJ3xCpY9YfkBWqOW
	 I8T/ECTWZ2mixiL9kaIAjDmvOUIPsY6WEIg9RQr0PGUkAmGYVlE89lCNPPuqe8fUkQDwy
	 hXZM9ozFDOKWGLMJFN22mgVCYSTC1B4ZHf/CTN2FRktjM6p3rBHiHLZ3NSN59kEyj0Quf
	 OcIRhYdQP3K8krE8paH6+LXEGUXMR72w3rK+oKyCdvHQtHiGd/ueE66ey6C9rP81Fo++B
	 6rp9RKCIxRrwjQyJhJVgKgSzBxRurJVLITdj0D0Kkh4IetCAsfptVsMvsYTBGnnvzXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885669;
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
	bh=1elPM7Q3ymlK5alYe/11bf2XOp0d0rZQjgchUoQDrBM=;
	b=tWVwushDI9tKaNZZc5veAVhIGWdM2jf2u3v2qiklBwO+uU2yXqZu5d3kQgbd8IxElexX
	 JZP/qCYyPxNlqz+7Ef0Q8ee8Q3RHFWX0aPK8PJoYV+cokusWqAOPK9wiD+LAWik+11Fv1
	 XJrJQNTB5PKLPZhqGOFTPpj6TxlGxq7aV/IPbOk3kE9n13cLD4VI74HE0vcHdSLz4mVA8
	 y+30uwoZiF+i2mjKkKjYVW3Hl7Qsf/gbYohxvT/INE5Ce9gTARCOAsA3YEWhPWcXlsYrp
	 Tl19de37DWj5hgX9G0wDAcar79J/hQZ2EG28RRSQntNNxEJTViVzQZXNwv+ETQfCkdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uZLZqwFo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.63
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010063.outbound.protection.outlook.com [52.101.46.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45EE606A31F
	for <sched-ext@lists.linux.dev>; Sat,  2 Jan 2027 10:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C45EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uZLZqwFo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ba1rF4EYb9f8Cd4X7Ljao57AHo15rgLKa577XnzkFzo45dLHso0YIS9Xpgw2TraP8fjz8+1h9ES/raZ41rEyPfbOG8SmILiWCawswwHKaK+C47F5bd7pAuH9qKRF9KfIBGbefbHLmfcW5L4sTXG6zMS8qGld+Pj5HFuggDTI/94RI55QOngrj4BJgd6SkFjPybUgMIHQKgACUU4HqHcODZSdSdzrD12Ka9s7/thyFWdEXi4j+I4VA3QO7ojG9xgjSSIKWdM7fkkZNYeAMOkl3HYGL27FKCGk6XDM3d4yXJL+7QZfnGgiggltFh9jXpQiIVrXu3ihwhTmE7Gq0VbhKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1elPM7Q3ymlK5alYe/11bf2XOp0d0rZQjgchUoQDrBM=;
 b=O7TYQMp9P/EdauqWWC/aaWcgabtHbhmKehrueZChaVZXnL+BeU+SB9TDUsWMlaYzjiERwZ+WJNfhcASt/kNshdYZDXoYI6jkxDeCHeYCsisBZTS4Xe3L2CBDqmJs+0AN3OoWVKCmtIVLiJ6ZADz9xvZRPVUl/0+UPjWwzzMgbdfwoaGt8ggYbHX5MCZp3Z/BwYM/rN/wPu8dYwOekfni1Wvknf6TGtrvV1HyeocLC7tsXAMissrb1AL+R+9zZUJx4DeVb2yCNgZ64P2csmXXErzYNbStGxi+6rrbp0QRpFM6XgrtCIU50IiXwdfVuYXoF+CQGMDD5+FLkgse/aLyWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1elPM7Q3ymlK5alYe/11bf2XOp0d0rZQjgchUoQDrBM=;
 b=uZLZqwFoGIsdm9uXgt30PUjEoNFYcSuaX5em2OuPPm0X3VgYJRX7sV5TnruFsW6GkEo5W+1iGoy0sOQT9LMTSMNRaK0c2rNWzdAh/3d5H2CulvvkRgAKhz57buXPbdoM4ldRnIEF3Yat1LMaK181IqB1bUHsNX1lfxPMVcEqSiUtLuhNEyrg9tkx8YoGB66COvkM3KHjb1er91iKDm6d++pS/5VQEeLsmXz4V6jYqRk0B+vdJAXoIDOxRp8QYs5OK9WnhzPHS7qd+QU0JaROYGsOgsqO+nSq+Khdw1m8CJ4xj9V31uGy0sgmNsEwYpFTkXubHSw6b2oOb6APn61/bA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CH3PR12MB8281.namprd12.prod.outlook.com (2603:10b6:610:128::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Sat, 2 Jan 2027
 10:27:41 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0779.010; Sat, 2 Jan 2027
 10:27:40 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com
Subject: Re: [PATCH sched_ext/for-7.6] sched_ext: Avoid self-IPI for kicks in wakeups
Date: Sat, 02 Jan 2027 11:27:21 +0100
Message-ID: <179888564144.427632.6833035065465479532@nvidia.com>
In-Reply-To: <20261230011132.f3b7@ccyhp.duckdns.org>
References: <20261228164716.15516-1-cheng-yang.chou@linux.dev>
	<azKl11IznqkLmrcY@gpd4>
	<20261230011132.f3b7@ccyhp.duckdns.org>
User-Agent: kpq
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MI1P293CA0010.ITAP293.PROD.OUTLOOK.COM (2603:10a6:290:2::7)
 To BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|CH3PR12MB8281:EE_
X-MS-Office365-Filtering-Correlation-Id: 8aafd2b7-b3ce-445e-2cf2-08df68bb0792
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|1800799024|366016|23010399003|5023799004|11063799006|56012099006|4143699003|6133799003|22082099003|18002099003|261028144727099003|261021121427099003|261022105027099003|261026121527099003|261021135927099003|261022075727099003|261102123227099003|261021123027099003|261026140227099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	NF+J/5J+e3osBPUrRDJxSvc/VOyRWFK4grUcqxY4eJ84MaXTE4vt1x+2ql6RD3Goee5Y4vfuTg2PMbbGM/V2aIDYxCarwfnO0beoCCqE5Z28emtmaK0frGIgFhm4aY4uR0fofdX/g/Jjfpm+026uXlcLhpQ3Uu3NZnM6jkVgGX0b4xFiz4/fwQ5D0tpLaMG9177NhxlsUiP0rE6HWCkLzshGcrxFXVZKsvoJjQ7QLDYr+lHiraVwJLBdE2JUUAyUIzUvrporqNxKJ7i453Olkd4Kch4Q5UCCyPIaQ9PPEdlFVGdfoqyJDfGLwtUER4+zOttPhdoZvJLNRdVkRzJOzbXHELug59OcSh0703ophK7rpUmphbNv+cwTYNby2tu2Iv4jfu6x8r2aZjnh0wTpQBooCw18wikeAknjorK5zZlyNyQrUccop8ouOqpOV1zBgA6wzIv0jT/UbDty+V0sgoFBwVZUOqZot83UuAJMZX6JZ0hZXAcOoymS8AcqJTEzoeuVzSY1I/j00s6VCJDrUKB6YM7b8IChk2w50uSafyavcF/5KH/W/VZ4p8obKU5TTgHwPbCiVEkY0fLC5q6aGhrElAgBCRhhEiaIP9klwB7fYm9QpJdzmQCX38wjOgnKmzPGGlmJaFY0IerijAUOZ+/PxeKjagWoCxczoPXI+v8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021135927099003)(261022075727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022113327099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NGdQcE0yRkkzQ1VLR1p0QTVLNkxkMWkxL2QvSjluTGlMekFORFY3b2NTZ3VR?=
 =?utf-8?B?Z2lmMXRPblpTdUg3aHBNTTlEUEZVd1F3SzgxOEpDTVphTXkwVERqeFFHdUNt?=
 =?utf-8?B?bTBqZFhISlJQUDIzUzVrblpFa3JGUmJxNDZiajJHOVYwRzBvUnU4c1NSZ0VJ?=
 =?utf-8?B?RmZaSHFtaCt3RjR3N1VUVEhHak8wN0ROVE85ZnJYTWxpRHlSUUhTKzY2UldE?=
 =?utf-8?B?SVVIaThLbXpmamNhZXdoa2pXUm01Q2prUk1lUWpTa29SbWdCMFI3d2NySGFG?=
 =?utf-8?B?YTI1N1hlZlVGMi9XV3V2bzlETHdqcUZWNUpicnFPTDBPdk5kMHUyK0h4Q2dQ?=
 =?utf-8?B?ZFZRekQ1K2p6bC95OHM4VE9tNlBIVUtGaXlMTGZyZWNucUU0VWI0TkdZVjNP?=
 =?utf-8?B?VUN5TkNnU3BMdGl4cWhTZUZyU0crZU84T1ptaXRlMTllS1JLVjFuRnhrU3NF?=
 =?utf-8?B?QXg0ZDVsLzZCdFVRRlIvdGo0NGdKVVFDdkx3ZDgvUWd0VVdFQXNsT1hna3dB?=
 =?utf-8?B?cjRSdnFrVXBmY3JucmZBb0hSM0xxUWtUbTlTaTQwQUpZczRoZ0FrZUdLdURj?=
 =?utf-8?B?Q0JJZ2dXNk9yNUkzTVNmcGgxTkxscm0yWldHckpqM2VIdzdrTnUwYVlqbXRG?=
 =?utf-8?B?OXJYT2Q3WlZlRVo2MUtpd2hCV0lBTnVSTENsNTMvK3dSYUpNWG9zVFFNQWxa?=
 =?utf-8?B?MmphWklRSVNFRkQyYU84VmdzL3hSd0tVRFFHTklNcHd3RCswMVdJVTBuZzFL?=
 =?utf-8?B?TTBvbmVKZmFkWk9YTEo1cVVBVGdPVVZuNUhvR2RVYkhGTllhYjVDNmNvZHo2?=
 =?utf-8?B?bXBuWTdUc0txekpkUzlnbGI4UlBGSGRVbW5oSy9mRWJ3RFI1aVZkRmlodHhh?=
 =?utf-8?B?YmhXTTFsODhjQ3BJclJiRkJJQnFMUGVCbjJhNDM1TmFhNWZvSUsxeWpEcm9x?=
 =?utf-8?B?ZWRueWhkUkRZUmZxaEt2d245aHJ4aENvNzhjSWJmM0F2aUZiaHNtVW51THlv?=
 =?utf-8?B?b1NkZVFmbjlxWUg0Q1RFWFp1Qy8xV211YUJIZnJld05HWXB6L3ZLaUZxdnlM?=
 =?utf-8?B?L21LZ3RldWYybXFxSWNTVldpemJuWThVVmF3M0pkeXlRYVRnWjlheDhDRTA5?=
 =?utf-8?B?di9FenBZdzlHNURiYW51eXZocXdpdWlnL0kxcXFCMkZGazI2SE1oSXRtVjRm?=
 =?utf-8?B?MjVCNDNYT2NJSlNMUnRTSHVZOXJQeW5Qa2lXZUlQZjl0aFFtWjRmcHkvbU5L?=
 =?utf-8?B?dHN5V0Y0RldSTUVpeE5FZnpERXVmaVZzeDBqN25GVU1FY3lOSml5bEdOR2lN?=
 =?utf-8?B?UDZlNXhQVkRUVWJKMFg3QnpDR1NJeDZQYWFCUysxUXRPdmEwQVk4VWRhNmh5?=
 =?utf-8?B?T2tWTmdYbWE1N1NMQ3ZVNWtuZ2FvanVOZXpKOGpjellGeWs2a0Nmd3kyaWha?=
 =?utf-8?B?aVBjOGFOQldJcmorN0FJS1NlUlFpNlkyQ0dPcXR1bjNMb3V6Ulk4Q2RyOEZv?=
 =?utf-8?B?a1NvQmNTRm1rNWpJZTB4WVNiekZOUTF6VkpsbVRKZkZKOGw3ZmlHWTBJTVFC?=
 =?utf-8?B?R2pVaGgxTGRNRXZ2M2tLZlJ5QnkyTnZ4b0RQSElZWVNpVDNhL2hpRWs0cTRm?=
 =?utf-8?B?ZVFtQnNLN1VvL3M3UjZlUkJJakhFQUp0SElONTh2aGlsRkRyejFZVDh0TDRm?=
 =?utf-8?B?WnNzR0daRUpUVi9vUWJJNHVNTWZrUXYzTC9ibWZrRUFXb29qTTIrdFV5eUFE?=
 =?utf-8?B?N3h5eng1bDhuL2hGRWVUNlV4SFdVaXZBRG5HTVpGUm55NWtVWlhlN2ZlR0Fk?=
 =?utf-8?B?SVdWZXpMNnF3bUZoZXJ2NDc1anpncUFsR3ZmVFZGTkVnRlNDaXU3OEN3b0Ur?=
 =?utf-8?B?bFJwZFYrTjA5aGJ3ZEM1SHN2c2xNSUJlSGVYK2VzSWo1ZEYwZjVHdi9oMEtT?=
 =?utf-8?B?ZTZZbHhmZmdDTmxBVTVtSHZQNjFUaEtjRnkxMlNncFNwV241WVVBWWl5aHJM?=
 =?utf-8?B?aWpjS3pNQzJ5cjMxZnlQM1dMaUdCRW9XSFNKNnZjVmd4SGpSY0xGMStOaEFZ?=
 =?utf-8?B?VW9CeXFJM3Y4N2tqR2U1RmVwdHVnMzJMY1VFWjlEMk5SSVl1dHlIekE4RUdK?=
 =?utf-8?B?Z3ArZ2N0YWx0U2tFN2pLS3VQdXJFV3R1OVB0eEtIWFM2emJsell3SXBwZnVm?=
 =?utf-8?B?dlBnVXdkdHo4TStTUmNLT1NiWGlQZC8zejI4MkpDVEhjZFNmOFdibFRTbHBC?=
 =?utf-8?B?TzBRRngvTWhHOXljMnRSK3NMWCsvSm5BdWZEWkF5eTlpYjN1RDArbm5mNkdE?=
 =?utf-8?B?Y1JPMGpFSDg1bDRwY21ib2hRM2srbW10UVE5MmxKNmZLUkw1dWJRZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8aafd2b7-b3ce-445e-2cf2-08df68bb0792
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 10:27:40.8134
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oAWKFm6uiofDAynYmn9Iyfm/cl6G0w/NRB2lCW1orIgArAoAcACDDpmgJI0OCCBGgTO1I8G7WGbgfHIAo+Qc6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8281

Hi Cheng-Yang,

On Wed, 30 Dec 2026 01:36:57 +0800, Cheng-Yang Chou wrote:
> Hi Andrea,
>
> On Mon, Dec 28, 2026 at 07:09:27PM +0100, Andrea Righi wrote:
> [...] 
> > > 
> > > scx_bpfland with one CPU hog and one thread waking up every ms per CPU,
> > > in an arm64 VM and a nested x86 VM with 8 vCPUs each, and on a Raspberry
> > > Pi 5 without a VM, average of 4 tests:
> > > 
> > >                          arm64 VM       x86 VM         rpi5
> > >   self-IPIs per wakeup   1.03 -> 0.01   1.02 -> 0.00   1.02 -> 0.00
> > >   VM exits per wakeup    4.67 -> 3.63   9.30 -> 7.12   -
> > >   wakeup p50 (us)        20.6 -> 14.4   54.8 -> 35.8   5.59 -> 5.06
> > >   wakeup p99 (us)        33.5 -> 25.7    119 -> 86.2   7.10 -> 6.46
> > > 
> > > The p99 change on rpi5 is within the noise.
> > 
> > Does this test cover cross-CPU wakeups? With this change the resched IPI
> > is sent while the target rq is still locked, so the target CPU may end
> > up spinning on the rq lock until the enqueue is done.
> > 
> > It shouldn't be a problem, since SCX_ENQ_PREEMPT already does something
> > similar, calling resched_curr() with the rq lock held, but it'd be nice
> > to have some numbers for this, e.g., perf bench sched pipe with the two
> > tasks pinned to different CPUs, plus a CPU hog on each CPU, or something
> > similar.
> > 
>
> Mostly not, nearly all wakeups in that test are local. I measured it
> now with perf - scx_bpfland, a CPU hog on each CPU, and a process on CPU
> 1 that wakes one on CPU 2 about every ms. This is the time from the
> wakeup until the process is back in user space, average of 4 tests:
>
>                          arm64 VM       x86 VM         rpi5
>   wakeup p50 (us)        22.5 -> 17.2   64.8 -> 37.0   7.48 -> 6.87
>   wakeup p99 (us)        33.9 -> 26.1    166 -> 142    11.6 -> 11.0
>
> So cross-CPU wakeups get faster too, only the p99 change on rpi5 is
> within the noise. perf bench sched pipe between CPU 1 and 2, also with
> the hogs, shows no difference. One op takes 1 to 4 ms there, in the VMs
> mostly waiting for the tick.

Great, thanks for testing this. This addresses my concern about the
cross-CPU case.

>
> I also noticed something in scx_bpfland itself. With "cyclictest -a -t
> --policy=other", 1 ns timer slack and a hog on each CPU, some wakeups
> wait for the next tick. On arm64 with HZ=250 these are 8.7% of all
> wakeups w/o the patch and 13.3% w/ it, but that varies a lot between
> the tests.
>
> I think this comes from min_granularity. A task that wakes in the first
> 100 us after another one starts running does not preempt it, and nothing
> checks again before the next tick. The comment in ops.enqueue() says it
> waits for that long at most.
>
> With "scx_bpfland -g 0" it is gone. W/o and w/ the patch, average of 4
> tests:
>
>                          arm64 VM       x86 VM
>   default p50 (us)       19.8 -> 13.5   53.6 -> 34.0
>   default p99 (us)       3474 -> 3975   1501 -> 1713
>   -g 0 p50 (us)          19.9 -> 13.4   55.2 -> 33.9
>   -g 0 p99 (us)          28.4 -> 19.0    113 -> 69.4
>
> Is that intended? If not, I can look into a fix.

No, that's not intended and your analysis looks correct. The 100 us
protection is intentional, but the wakeup should be delayed only until
the end of that window, as the comment says.

It can be even worse than waiting for the next tick: if the running task
still has some slice left at that point, the tick doesn't resched it, so
the wait can be up to about a slice + a tick.

The min granularity is there to prevent a burst of wakeups from turning
into a burst of context switches. An older version of scx_bpfland had
wakeup preemption without any protection but I dropped it, because it
could trigger a storm of context switches when the system was
overloaded, see commit cc76100db ("scx_bpfland: Rework preemption
behavior") in the scx repo.

With -g 0 we'd be exposed to the same problem again: a CPU hog could be
preempted at every wakeup of a short-running task, so the context switch
rate would be limited only by the wakeup rate. So I'd keep the min
granularity and fix the missing re-check instead.

I think the safest approach is to do something similar to the hrtick in
scx_eevdf (see preempt.bpf.c), using a per-CPU bpf_timer to re-check when
the window expires:

 - in ops.enqueue(), if preempt_after is the only reason why we don't
   preempt, arm the timer for the remaining time (if it's not already
   armed),

 - in the callback, if the CPU still has tasks queued, kick it with
   SCX_KICK_PREEMPT and let ops.dispatch() decide, since keep_running()
   already compares prev with the head of the queue. If a new task
   started running in the meantime, preempt_after has moved forward, so
   re-arm the timer instead.

Note that bpf_timer_start() from ops.enqueue() goes through an irq_work,
because irqs are disabled, so we'd pay a self-IPI again, but only for the
wakeups that hit the window. It'd be nice to see the self-IPIs / VM exits
and context switches per wakeup with this, compared to the current
default and -g 0, along with the cyclictest numbers.

This is independent of the kernel patch, so it shouldn't block your v2.
If you want to look into it, a PR for scx would be very welcome!

Thanks,
-Andrea
