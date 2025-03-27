Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C2FC0C3600B
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 20:46:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txu77-0007xY-9i; Thu, 27 Mar 2025 16:46:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1txu74-0007wx-2V
 for grub-devel@gnu.org; Thu, 27 Mar 2025 16:46:06 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1txu6z-0005q4-0M
 for grub-devel@gnu.org; Thu, 27 Mar 2025 16:46:05 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52RJttsC031928;
 Thu, 27 Mar 2025 20:45:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=ReAzsGgbOWwdeV3RN/iQZsewo1+y9rIIXXiylouP9CQ=; b=
 hPe9ktxcJI9K8AtiwJYL12lYu0fdnV4woNYPNLk57L2zYNDmxeNKJpD3OjcwZWJL
 CEwNRBTs9H4Rpjd/sHcy2Qg+atgo/1842zqNOvD4cHJ1euxBGE44N4wFXdhvoJ6j
 MzpiSSCi4YUUR6w2aqwWc6dFd/giku7PPx66gmqJ0+yv8zBG4vHYJCknblGwd9Nt
 P4YnnJ6y6QvoI3H/HnbEERREyaM4ehustYw4CLctzht4VMHTddAhw25PIXDL1nPx
 FbTjBBBXDEJztw1pB5ZSEdNdMv10WOsHi7/MNSXtJ9zkhXm1+fag6UBSSwQ2niTQ
 CFRgBGTouwWqSIwVzljn2g==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hn8bdv6n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 27 Mar 2025 20:45:54 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52RJClSM028779; Thu, 27 Mar 2025 20:45:53 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2041.outbound.protection.outlook.com [104.47.66.41])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 45jj6vwpg9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 27 Mar 2025 20:45:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m0TKg5xOaiH2b/JbBaEcXubgooV2m9IjeyDbX+IaRRYhT5Fpz+2sCqqaMRghaKPy8Taw3izqgX2AxvBTUhnYEresoI3jDSUkNSGZ0HfGUGZIPHnnY8/7WorQquvrOluLsKaCERyOZoao4GD//miN2xGKbx3gt/n9AmamNeIqDO1BmbhSX10nZT0qN3oLZWzHDcPbZCclQi8JYSrxzs21Cih7ICTbesR/drmhjmz0EHKHhiL1jK63F25aSjpk5Fm8hCHHtF5SYi2HbxZmjzIbMNCC7VP4vJj8w7Vn/frJDp+oC5wpewRGVbHdwtOGPDpbWknMYQr+I4MrFqG5NkwMZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LCBM9bSDNohHjp1kxSwfLrh3b5gHnSDdGj5bymoM6JU=;
 b=D303FHxBOOczCD8wsY1l9WWTvip7SVr8Gk+nbFibjX46wSiCQpS/YvPNBuplmUh1yvlfC8Fn64B7SNB2DYmJIBjNEC+yLDCubo9J8NjadQrTzfEj5+3JYAhfQcpM3vSkDNvgHIeWOzmhXmEhi8woNfatS7uY1Ve46xTwN/Aq4tOirFDyJwUggtutAqxUbKR/5W689BorrjaJepvcu1UM9PScfqU4fPgIHr3NqYPteYL7VjTxSr/zVvFrg2AXhfXvhD9NI7q0L2lBcvF6uPQN9958Bhm96i32ETdhHMVfB1TjHZZHo91xQGMAnxaSRwIwSvgB4ysevHtizo3NwShvlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LCBM9bSDNohHjp1kxSwfLrh3b5gHnSDdGj5bymoM6JU=;
 b=H/VGhFVYz8INpwcgN04hsjrjsW9R6D29qloCNvKMNcg41RN7ihdeB240LG5RPxCh5wiwCrUX0s4IdvCuUCKh+iPn/vguK3C2zEi2pDwethxEsqpKv2mKKV2dzafkr+CMMhp2XHvj9lN0o4cUeZpHeLzz+tupZKK7BqqIDl+nYyA=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by MN2PR10MB4398.namprd10.prod.outlook.com (2603:10b6:208:1dc::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8534.44; Thu, 27 Mar
 2025 20:45:51 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%4]) with mapi id 15.20.8534.043; Thu, 27 Mar 2025
 20:45:51 +0000
Date: Thu, 27 Mar 2025 21:45:45 +0100
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH 3/5] loader/i386/linux: Fix resource leak
Message-ID: <Z+W4+VnL0XA15yct@tomti.i.net-space.pl>
References: <20250327175635.925615-1-lidong.chen@oracle.com>
 <20250327175635.925615-4-lidong.chen@oracle.com>
 <CAEaD8JMdYjcBUw9oPvtN9SC2k_YxopybQP3EM9QOuOMQidqz5Q@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CAEaD8JMdYjcBUw9oPvtN9SC2k_YxopybQP3EM9QOuOMQidqz5Q@mail.gmail.com>
X-ClientProxiedBy: WA1P291CA0002.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::26) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|MN2PR10MB4398:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ae7eb93-9a58-44d8-0858-08dd6d705c68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?iso-8859-1?Q?WhiMiMyD0Hw5cipYrHzsG4eGTtqQ669HMXh1wWrgOHbhxvLbXcfKK8DFmf?=
 =?iso-8859-1?Q?m7Kyl9yevM1r1/PWpkXQvWNGTrxUcAqDECe1pZcS6YSJHslIaxWUcrPzov?=
 =?iso-8859-1?Q?n/vnMvYCqczpLpFzvLA6ZBvl6cv/4oNRovIuqwsJAMxVFJKBGwY/bePYmc?=
 =?iso-8859-1?Q?Dd36KVXe/r3GBiwR+8Nevr/1X3TM5PJnX5zp+fJOQi4ht23ejY6o3WTLZy?=
 =?iso-8859-1?Q?eygi+4iuVWk2nNg91sEpjKHriowgC6pt7BRjTkJY7bOku6QupMTW/BiSCg?=
 =?iso-8859-1?Q?7QfjJ5Xw7X4cKXbtbj/zifz0SO6GGtLx+V2RpwuTWuJyfOAXS6ckZTDjJt?=
 =?iso-8859-1?Q?Zq6lUTHn1RrZymaLKFDhEVn4dNaE2B5cqk6OdmDvQvqqCrwkQABwW2qZwG?=
 =?iso-8859-1?Q?SaYbdVneL2gIQBKnvJRvc+Mx4AT1bYbGCVQvf86F8wMET1M97J0BbLGgTy?=
 =?iso-8859-1?Q?1bcibAvzq49OOKykMzFho0IdQ+uwzHy2v2DFWcB+0ENYRc26K20uAwu098?=
 =?iso-8859-1?Q?lIWdptORBslbPmDQWguNZDyIzpcUwuDT6Y6lrAGolWwkAahymcjy5Rsw/1?=
 =?iso-8859-1?Q?/ITBt94hHLPPfDkVAEH/8YELuOgN94Byar2roxUczu4vupbUjVoS/RYMOb?=
 =?iso-8859-1?Q?ci7rCrKEYq7VY6XsK0nhqRIYGMV0+4ggmZ2xUEGP1GBDDmvI7HnrjZP7Sk?=
 =?iso-8859-1?Q?gZ17yvMc9RqhsVgDuTPnE/MiUNB9tZsFBK3n9A98gq4h2XWDu/0EhCrU1b?=
 =?iso-8859-1?Q?1Onu6eoNFA6m7zolXE/wn1kTI8PQWF5lh44s/Sd5+v09jgZgo22nmKaBP7?=
 =?iso-8859-1?Q?/Rt9rQd2c8zDj/m9cW580UBK8eD+DuZ2JtkH419pmrT7LN2ERguPwaaNjP?=
 =?iso-8859-1?Q?K3pzjXVxNGkN5UBemX1FdllSThuPZNDQO8OGc7sjAFDkjUDTQYjsRa5wtL?=
 =?iso-8859-1?Q?OOsYXwxpVv2tvWvI2poFYKDlA12cvuGpYIIwVnDvnSdpr5vcx8KrIBkaxY?=
 =?iso-8859-1?Q?by91bMDb2zOFnBQvYQJMzsVUNua+10Lo6JG1TJQhuwr9srFZaOFjInaVoN?=
 =?iso-8859-1?Q?et1TVrS2d9tsa2Nu3EjMcLUhqmdlzBexjxnTsf4LfvrQEEWwtELGODECGC?=
 =?iso-8859-1?Q?JF834/ceoOtumWDXGaJ3LTwUBzpz8xqg4C3nZSuynS5BxpWJhfDe7Xb4Xf?=
 =?iso-8859-1?Q?uMEJq0HqijGkGaNR+Ss1qIVREaIibuxzVHgmoDKPj3UOa4VFC++84HYlaH?=
 =?iso-8859-1?Q?YjTSBh/CjTiRxbZAZqQ0x3uKbzjq/b0KIlFwMBk1PkZeToguyAQfbBb3Wk?=
 =?iso-8859-1?Q?/umx8qRE3+HuqktH1m71GJLyAzpE09p7UGlZZeDlRUeRVaEKHVbh2cXT+8?=
 =?iso-8859-1?Q?kWY1Gs5XBpPjF6HGc5sK+xTwl6bE8m3zI4gxhEXJaVbm1ZVaBLhS/rD00Z?=
 =?iso-8859-1?Q?y43xJso7xmxDylPZ?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?jNwwhC31xvoMVpRkFr1y4s3fZMcK/uzBitdsSzc6FEBqvfGCiMilQFBP1n?=
 =?iso-8859-1?Q?69OvHmqU8MwegGgfzAShOQyveko58//OxCHbr23D1bKi9to0UhML+detz1?=
 =?iso-8859-1?Q?A61kah3YyV89lb9Obi3IDKsfzqWwfvbd63k+rS89DrZmoVswK+soTfBbSL?=
 =?iso-8859-1?Q?2Hhn2IaNe9Im0AD7coRPlE55PVYA4nxLoNtFaya/p12sv7ueBf2XfMqDSg?=
 =?iso-8859-1?Q?C7DLzdG9wuOG/akocOjvTNzo24k4Ob0oLOiFEWyLwxfsNAfvxoWcILe8mt?=
 =?iso-8859-1?Q?hXFqVNOGErXOvx6h59Yc/aZZWragB9lhg6+QDL94bxc9vAo97aCm5bfydQ?=
 =?iso-8859-1?Q?AnMQzW5Riwdb9LtiKTmdqHnwJeLZOahTHZ2jebsQI3tBPc2gXHiT4zb/Vz?=
 =?iso-8859-1?Q?htI1rvbFqfCOCprJFTO8xk+1zOz6x0L0Sixy/2Bmf6QDyumt/mUedVR8VR?=
 =?iso-8859-1?Q?CJ7mpNxLX+Uc/mmT4acCfDPIuZ9MZQMCxLyXrioMe+DqZtrZ8H48rDz1xa?=
 =?iso-8859-1?Q?0NGNaI1ppN3kvPiMb7IabAMPJRTvdkCMiOTop3jAwnkLZWOfgSWlDc1aD1?=
 =?iso-8859-1?Q?tsIhNMQPs5lDLqbB1WNX7YIKRDReD1bGio+iK1sJ6yhhXVF0pNHKc6pm+6?=
 =?iso-8859-1?Q?We8OywLFvwxGus2aHOHgfb8ZO6FzPCOKd9NUn4TNaWfGWM9Ee/yTNdcKNh?=
 =?iso-8859-1?Q?LJ9BhlmN/E9Ao2K+Q3s8AdmyCRLzzvU/ndjOY3sKoUhbNGJYxykQPSw16J?=
 =?iso-8859-1?Q?9fUZkVfWAsgLdLoPNldhkfRPB17RKX/74xn3rC4eHyeugzMFWXjqOFqYVf?=
 =?iso-8859-1?Q?IN5X3/hxNw4pnUqZUzw92rhZI6TLm7ctVGpY8gcyM+TNnhldlzT8cfA7O8?=
 =?iso-8859-1?Q?RIiMvD/w4yBgS9kBceIGaO1IGTLm4DG1nXVkYTTl4KbeRq0ijqeYDdKhjJ?=
 =?iso-8859-1?Q?kOjcxhGna4yUkDdyLar/X1w7phuunzR7G9tMTsAG2bBlMFEmGn96YMyL0o?=
 =?iso-8859-1?Q?vSzqRERxbvr2m/27mSA1zwjEu2q7QhKgdz1zFw/25dIQLIsFVs5KRFtvLc?=
 =?iso-8859-1?Q?vGXOVA6v+AbuCLiI3Kl7mqq3gKA8IUutBG2zgskU/IjN7zmzOGc+PoELoo?=
 =?iso-8859-1?Q?gXBY+4pNf9OyHZ5iI6hVog1rx7FuSpFX99ZVTNrZY87laJX/fh/OI8e+DD?=
 =?iso-8859-1?Q?baMKlwDskNcXNuHeUyN1cDldA7+XKSIZuJuaZ8OD1OMcWsWabAoR8VMh+K?=
 =?iso-8859-1?Q?dDvL6LShXH8VGVRf8qGUJqj3A8mMicfZ+TSASLc/Ws6URYme++yOMcZtPt?=
 =?iso-8859-1?Q?ZrTdZUsHUmVpFydz//afyFVUXFfzXbRxL8qtJWU66ZUOKTdnbpzNSpDPov?=
 =?iso-8859-1?Q?xeUeiPjl0PQAm35ozaeh2rQnDqfBpnioOba/wF9C4ZyjQpALO9IK+/cn/K?=
 =?iso-8859-1?Q?JsVDzxGx8Fmg0jI50D3iXUZklvUHD2JUP06ExUWyXCeDn2LLDBsv4QpU8T?=
 =?iso-8859-1?Q?kO0r6dQXrCMv+IM9EWa7kXLh3TBMVM5ZCbF23+S4Rc8LtJbgsUhLJkanag?=
 =?iso-8859-1?Q?39DXgk/AnxeNbU6V25Yfz3vlhrju+9RgCID+Es6pBNFbgmypFVWHnliRxt?=
 =?iso-8859-1?Q?Ivks4MI92jjl5ExGlP/vGvY38AvrwuNMp9?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: vXhj8l5BF31OaY1w+Z/VPqW4/8VY7bEwItM7uMDvXzU6B0JXfoGfxvhiyk2ZmaM/mqsiDr79WU6fe5ukq/RuC+L2H8ISRmaqTsD+a8EnzrqP5yXummAJY7tiAZuVZTzT0Wco/zkaPFZYGdP6iQs0TQ/TUYZmiREgQ3pZUfobpyH8PT4sFtoN7t81QZNFxYPWnKM/Evx6MeLDEk2W3zpTVYdUgxodOdZPm3cgrbsudzU5sfw90trgf2SQ7q30oAQ5dzXPBfqRXF5U27EQVUfs2bcQkli5yPPtb1ueyPYmU49nyiJI8CL9lM2G33csi+dvYlkc9TtybKZEzlxsUiYT0mbqbuCdhz2i25l3altq59y6AOiyWjcay2aBkQVSKZdhQQf5o6yNss+F50LM858xIvif1yVbL1dnmvEpjGfD8qGpfjGR8c35P3JNUNj7CVXYjOYlGPrvYdgvxEfnp5dVsrXQkWtWit2bC0UevNOFsW4GCngZoFdiTw4hgDKSyihFZ0HfMhVJRcyQFoTf08JMWZGQEVZfl93+DYT9MuYO/dIDEQKxkfmnAxyYLrH4MgD2vkC563JdVnsbwhHd9Lhgftql7itLkPanZ2tYqMuwx+I=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ae7eb93-9a58-44d8-0858-08dd6d705c68
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Mar 2025 20:45:51.2016 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mPWuVJz6mIZ46b4cPzc2YbrxHZpQABSq3Jig/Ddd7J6iomJyjuminPuPR/UPEKOULvohPl6sKPy8E9x1EXxRvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4398
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-27_04,2025-03-27_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 suspectscore=0
 adultscore=0 malwarescore=0 spamscore=0 mlxlogscore=981 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503270140
X-Proofpoint-GUID: Lrd_bvkdmeZUzD6t_hZiEOPJKNUNzM7P
X-Proofpoint-ORIG-GUID: Lrd_bvkdmeZUzD6t_hZiEOPJKNUNzM7P
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Ross Philipson <ross.philipson@oracle.com>,
 Lidong Chen <lidong.chen@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXIgMjcsIDIwMjUgYXQgMDk6MTk6MDNQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4KPiAgICAgICvCoCDCoCDCoCB7Cj4gICAgICArwqAgwqAg
wqAgwqBncnViX2Vycm5vID0gZXJyOwo+ICAgICAgK8KgIMKgIMKgIMKgZ290byBmYWlsOwo+ICAg
ICAgK8KgIMKgIMKgIH0KPiBncnViX2Vycm5vIGlzIGFscmVhZHkgc2V0LiBObyBuZWVkIHRvIHNl
dCBpdCBhZ2FpbsKgCgpJIHByb3Bvc2VkIHRoYXQgYXNzaWdubWVudCB0byBtYWtlIGl0IGV4cGxp
Y2l0IGJ1dCBJIGFtIG5vdCBnb2luZyB0byBpbnNpc3QuLi4KCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
