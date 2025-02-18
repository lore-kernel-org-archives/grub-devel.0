Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97C68C021B0
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRx3-0006Rn-8x; Tue, 18 Feb 2025 13:04:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRww-0006DW-8j
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:05 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwu-0005GZ-1Y
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:01 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMXKT010308
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=gkEbefx3tQ7Ae/ndmy
 dYHH3hvljII23f2ZaHN+MTPqQ=; b=NHaUOmavPyW4h2YH0R3JZ6UfiBuLTNbCvW
 HxrZMOIAMK0wtjyyfi+I4mYnlH0eT4AgW2ew71EatqlpOJDI8li76shOSUwbq38F
 y0mjZAg/k+++m+E4G7zLY8kCrf9mEmYOZ0SFjb1LTYBJUgjMz9TjmJqpmTIOkodt
 7Dk546j7QWeEkk+T8LvC3DyAenaPrXnOyMdP5ES6X1ehi7cysnvmbuTgn6BG2k77
 RG3e13Xqeo4DZqqZ7dXkerqwRH1OhVb+j67qDGFKkZARfYPK2JxXhl4FsluXQ1QG
 Amctpl7vugVQDl/4b1fwm5/edszTX5V85Uxii9s99ukxErr5o6CA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7j6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:59 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHQBKT034447
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:58 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2044.outbound.protection.outlook.com [104.47.58.44])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cc44-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mld4Zk/BxeNSCFxfqQbtS/6XjVPsf4j8BL6cRt1uPD6wndE++xMDvp8eMWZc3J7p7pEeefvO2TNwhW5f4txom929rtGgq3kltDgyzDVU++ka9vlEWvHr44AZAiDaXT4/xIK9Xdt24IUBQJ0eZ2EX0v/jMSVreHgChJQ03O8hev4fz46mRsZHLNLUSY4dSZK7kcvvDmz9XwVSWg4+9ZaEbMmvr+9m92ZlUx8McMr+8XwNOPvxcuhxYMiNVO302QLwsAysL3l1SRx6Ga495U4N5wGdC+X7JUS2w32Rv8JIQiW2db1w+xf7xLuHxsRZKo28BA6okAx4aglm6iSZrabUFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gkEbefx3tQ7Ae/ndmydYHH3hvljII23f2ZaHN+MTPqQ=;
 b=asFjyguvS4iisHc6kUA333OhUXo2DHZb4luValFJdxkUTB6UbFWlTkFbUAtBtkNMQtzlATh2foNQXtSMWRw2V8j1NpggTxzX8uHGWKHGk3xsYkv4esGHNC6xf9taoAE0+TdSatvCJq39VBv1NCiT9lQ4r6g2AOPSC/Un5PVqrvlSPsmbT+BxnxBEkcBvK7DCX3XnwTl2FKto2Bhtw6TIZI+MGxtIM7qkq9VPMg4XfW5eGos1HFLRCOF1Z+6v6FY4Ud0c5NAEeLAcn0E8OoJb/45HxCLk+kFnAj5TEQYXdbTSo7Rial86hN+gN5Rc2Tjh/CvdoHqO83A1fd/lJscIgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gkEbefx3tQ7Ae/ndmydYHH3hvljII23f2ZaHN+MTPqQ=;
 b=UOKjN7RFmUB1R9L+yTfTKdlsK0LPSN1j1fDpouh4UpetYp/qLBT4/TsH3kj2Tq2gYziML+bLXtV6gpSrlhAifWD6qzcu9qQnG4iB92Ds/i7iyRC+BCsbBDTc/AHTC4I1iZ9K0HthjmZMBBU8lXlP74G99sxLPGj01VidHMQooDc=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:55 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:54 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 46/73] commands/memrw: Disable memory reading in
 lockdown mode
Date: Tue, 18 Feb 2025 19:00:52 +0100
Message-Id: <20250218180119.16617-46-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0031.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::12) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: 2606c819-de13-4798-a3fd-08dd50469bbf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?9VQo1jcjKkZZ62pyOdXTkvUUH1jcGzGplu/w5ULesx/l4yP5rqmK4eo2RP/e?=
 =?us-ascii?Q?RCKF2TDFGi6W+/8kXMYzxNNwxDoxMSJAofAFTkcIogCQ64B5D40gvh+9S6aN?=
 =?us-ascii?Q?rF+gSP1CY1pBUtBW64gOsIqcqjU5Bq6tK+j+fsaZyjc3QcW9epucx83Pn7Ug?=
 =?us-ascii?Q?luJ4inmKI/6zp0X8raEaPzsHOpRkXQb7t1BnSBkpDdmx00rQ+FAHqNb07oEV?=
 =?us-ascii?Q?/2uvISsHnhiSZY/YtR51ZESitkbQh7zWfbqb+YK2kYJ8aN11ZyGXmzDfH28x?=
 =?us-ascii?Q?GsmDE5r1A+xMA1rvBf5PMnmqNgO3hJcjix5OxnOpJViDnKfOpSMJ4IxRstQs?=
 =?us-ascii?Q?VIMT6jnf15+Os96/Vc1373c+hAlzrYoG3PB9sjDuvFT8HFyi1YYqRfUDdm3A?=
 =?us-ascii?Q?JSEoqU93rpsS6ibfDe6bd0VC3oGoWtOeaAHJlYFDlMNob8+tYJ98ugLYGqEm?=
 =?us-ascii?Q?7Wb4kXHxRz/RkkGj+LNHMWgBiXfeZdUeiCHCj7goDKYBUfuJZFnKCk4xlwEJ?=
 =?us-ascii?Q?CXF6aOqXkG8Oh5La1/kS31gHQpR7dgBzzCyvjv5WgRFosC5XGRWZphl+mqDy?=
 =?us-ascii?Q?Ol2+KWQBoIJH+z7PA6qYv/ywC+FJr9KirLn3K9gwWPseTI+6/HBXlFaxX1yS?=
 =?us-ascii?Q?UZ7LTntuuuelsXthZX5/KUWyTaoBQSCcTXMctBbLy6QR2PyhfUyIGERBmicY?=
 =?us-ascii?Q?iKDxMiRO2ftpUs6VNnveOOxO6HhSR8dHWKKZMBQP/uxPylzUSi2p/e9Z/l+H?=
 =?us-ascii?Q?V+VT6SHee0XteMweNaUN3OsnLcUb/Rd86PFtbHw8AHs9VKrLST6zwbBcOWyc?=
 =?us-ascii?Q?anZ36LrrbzA5WYL3gY2Ta8FC/h5C2t+tT1NcqfMwtSiCdWLmWhKb1P+Me2mY?=
 =?us-ascii?Q?FfXGBBkqY2jFdK8h8qlu41tYSm902vkCo4YChKFbZ1J/Qy3mtab+fZ7qEX+i?=
 =?us-ascii?Q?10Gx4ZmxlJ37tbBFzcXCIl970c5UTZVkF2yDOX8L0gQSEisXQzX1Xk6xQq8B?=
 =?us-ascii?Q?7d7lnp1eiz1TJD5uV9XHpDhE023gpaX/MOg1mHQyuFT4r0T1ctX8YW/GAc1j?=
 =?us-ascii?Q?n149fagXdM7iRtQEmxlsimrnVjxfRHDtMX5eJ8kjdYKqpD5OG3ZDCgcWGkuI?=
 =?us-ascii?Q?z5DW/a+d5RNG/Bf5op/M4znoODDw4qFEfsephewNZTXwKshZSvc7dlYQajqw?=
 =?us-ascii?Q?xSzFI8oTCTOMTR6E5unm/kePSB6fbOGyIhjdPWIRwHGvXc1fOEU7N9RDYZMA?=
 =?us-ascii?Q?uyt+hZp4LTBGNzigVQ3o8K6P5GxH5U51NDKEYvws7NJrszXs7iykRBt3Fgy4?=
 =?us-ascii?Q?ZUalUlgYYnOqmzO7HvOBdS20V0hzwDpXAQIEx+TcGtEyo9VGZ75wiY0Dd0bi?=
 =?us-ascii?Q?PyUdrsMRKd0GihMsOyUde8Q54nbF?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Uyy3ZvJKDUQv/g8ZSvXuqR27GUV4TkJkvtt3fgU9Ggu6WV4XHjLTjBynoPXi?=
 =?us-ascii?Q?6ReznwK9EgP48MDLKEVhDbNhmXI2cztc57yPmYB3kZzqjfKXab71EqHT0daQ?=
 =?us-ascii?Q?LUgCLzJFxRTibcuXcQG0FpSelpp/EGaOTzn90CBvYMCzcQIhOPCo2frH2hKJ?=
 =?us-ascii?Q?NtvlH8cF35h8IPodq8THnw9i4uXjTbOXAOa89UAVSLcuKCu5Q2KnbkRGqrjy?=
 =?us-ascii?Q?gJsDXxHmlinv+VHo2KuCRJXPwSSHR9AyK+uEWM2x6kHcT22RBjbX1Xt7TqIP?=
 =?us-ascii?Q?G4tFha9UNB2HAfl1y7WPizYrO4s2x/xLeXYqIrptS980B85Z0Xlzn+zjyHKW?=
 =?us-ascii?Q?HyPg90b+cBmGOW/EVyDL2EpgDEX8R101s56oqGQx3r2Pz9glsbpKyKokedCJ?=
 =?us-ascii?Q?u9Vow+OEYAEZYHKddDCQjQpckyHKx5P/b6eW5r8FpK4ioJWzcc1KahO2O1gu?=
 =?us-ascii?Q?VrP0xRuD/LvBHRapcSShVAQQvtMR3vSwszM8Ruc0Pm30fIm/m6ozOmAeZc0L?=
 =?us-ascii?Q?ffq99EkDeLXDPG2Eddin8XnjhWi65vN9LrWukpsR8N7VnhO7C5DjtNtm4uLj?=
 =?us-ascii?Q?z+jtVBWTn343+HiNXrUa8flForXkQKYthIBeuyNThIn2FQry0gp8Zvbu9UKg?=
 =?us-ascii?Q?TKyy32XHCX9ajS87q77DyInBc6Hwk9hdMtDYoz5LlqSzgZKz0dr2bhwY02fO?=
 =?us-ascii?Q?iJhCQWiJFg9VWIuj+6+mUjFHMT6lLfVjOr/s/7/VLunpbhWwvAmV5dTuYSEJ?=
 =?us-ascii?Q?4TiqasnSL7n1OaKCKJhfi23d3CzjSun4LLTaV9RY9VQbLRAywAh1jgdDDaVQ?=
 =?us-ascii?Q?pDoi8y6qjUSr6UiaSsQOy+onJAD2Oj++Z12wSYgqh3Owa7lM9rzNKubu1h9j?=
 =?us-ascii?Q?XnJyb5VH0jueclZ3cytIrd5u40+5KO7P76BswKVa+fNJuOw8iTVLCBUZ2UBx?=
 =?us-ascii?Q?UvUWX8IZ+1O6/lq7DhEHt4Cf4htyx2ET9mLnoDpR36Nxg+RFtNWinC0KZnCR?=
 =?us-ascii?Q?xFwIZDasVUl9Xu8cQZptYpw/sq8mVrCc+j1STZ2Rz4yveeky3/BwoJE5ncXd?=
 =?us-ascii?Q?S76A1EClSqzwD+6ncA8Q4iSYCx8NxEXuY1ul2JcWP07qOH67aRMuCRgHydpB?=
 =?us-ascii?Q?y6OppMCD8rW8dH1RbvmDajHMKB9O4GGQfuiSPEgXy8/dnszLjTJwn1OJawqL?=
 =?us-ascii?Q?iD59Ma49abIIL1lAUJEse1CO1MsIApudPbLF68IRLSbko04wWrpbbDtHvfaU?=
 =?us-ascii?Q?mSsKA0z3/JEyBFFtX7IqFxm3M6OsWqgylX339lyPizrDvM/leCGQs/uC8G87?=
 =?us-ascii?Q?5ZBiAe/Yr8q5SO0TdyrLgJrISufmnCOOzX7PTNUn+KHXHP6ByYjW/OkZBUTl?=
 =?us-ascii?Q?Jywf1rZr9tmWH4o1jMexB5KBsJgi2bdBHO0e/X9IWkww0LgjQ1z6npY0ud11?=
 =?us-ascii?Q?cYmjf39UVJQfqQcRkeGKgSpH/0sHBIHJVlJYv4fWgR7pA/FbpmHMEdBtOu/f?=
 =?us-ascii?Q?uzx+vRRb1k7MV7OEpWnz7mVD3/bHUZBqGpaIGzqIlzrYHaD7xl+i0ssTgveg?=
 =?us-ascii?Q?kSCqeeT3y2nAjZ5aud4WeEa59n+6n3IaEXvzMqEJ2vqFjqfHL+20DaffaPY7?=
 =?us-ascii?Q?fQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: hNt62MIDjsJpAOdLt0sOcypkRr29psWDlJ2F2MliJ2xipkZev2cWRGU1x6WW9x8dnoNTHQdaNZB/FNDtKRTJE+NFeLTUlhx0r3MUHVZ1G4nppWnLLymouzweZsBgn51hAxdLmuUGfS61OdMR7bfNZVGoEcZKit/HAJYVOD5XHxEhg/RzZEsE7Y5wtmk9YOu0EhSK2NIHllLcGHxIuXL0zcuJv8dmgyjfv5aLAmnj9eLCeHlrzsZ4vK3c1SQJoLOW4G1uhBn38OnbWMSkpRkKVAOTwuyDcyAInu+IFqWip8+osab4Mp8Vud7b95gZ3jdwnX3maDFbNalSyVa3B/5YNGoGQPqQdvLF8uncW/5OUsCY2n+zmbJz1P0AxgRsLJE1ZIz1OebAOp7r6yRp0pvFiubPgn/e7EVYKJR3XQ3YWVzZ6k+XQwKckC4ga24kH8JvPF/8MsouFoHTT1nquKVH3b6/Q9GwPjeKCm4+fAzY/sYok+luq3UGxL7hmb3+lNk9uhjQCj5jQ+pbyGQ1qR3aJ7rjr6LRJuaVZzKRLofgUhmaK1+SxFkVV1rVm5vbBvNiVKnys3cJVN2FOo3dKh04cEaX70VKiyMV5QF3aCCbW/c=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2606c819-de13-4798-a3fd-08dd50469bbf
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:54.8099 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 60q5vmeBV0BgdgW3OBwVuVAdIAxtICbEBdwd0M3rW2lEt497R4WyHaMW+vWDmp9Nw15IVErBZp69N/qwiboPRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 spamscore=0 mlxlogscore=999 phishscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-GUID: W8Szg2sak5DUrcLsnqyrQ7NJlSoiplY2
X-Proofpoint-ORIG-GUID: W8Szg2sak5DUrcLsnqyrQ7NJlSoiplY2
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpXaXRoIHRoZSByZXN0IG9mIG1vZHVsZSBiZWluZyBi
bG9ja2VkIGluIGxvY2tkb3duIG1vZGUgaXQgZG9lcyBub3QgbWFrZQphIGxvdCBvZiBzZW5zZSB0
byBsZWF2ZSBtZW1vcnkgcmVhZGluZyBlbmFibGVkLiBUaGlzIGFsc28gZ29lcyBpbiBwYXIKd2l0
aCBkaXNhYmxpbmcgdGhlIGR1bXAgY29tbWFuZC4KClJlcG9ydGVkLWJ5OiBCIEhvcm4gPGJAaG9y
bi51az4KU2lnbmVkLW9mZi1ieTogQiBIb3JuIDxiQGhvcm4udWs+ClJldmlld2VkLWJ5OiBEYW5p
ZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9jb21tYW5k
cy9tZW1ydy5jIHwgMjEgKysrKysrKysrKysrLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTIg
aW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29t
bWFuZHMvbWVtcncuYyBiL2dydWItY29yZS9jb21tYW5kcy9tZW1ydy5jCmluZGV4IGQ0MDFhNmRi
MC4uMzU0MjY4M2QxIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbWVtcncuYworKysg
Yi9ncnViLWNvcmUvY29tbWFuZHMvbWVtcncuYwpAQCAtMTIyLDE3ICsxMjIsMjAgQEAgZ3J1Yl9j
bWRfd3JpdGUgKGdydWJfY29tbWFuZF90IGNtZCwgaW50IGFyZ2MsIGNoYXIgKiphcmd2KQogR1JV
Ql9NT0RfSU5JVChtZW1ydykKIHsKICAgY21kX3JlYWRfYnl0ZSA9Ci0gICAgZ3J1Yl9yZWdpc3Rl
cl9leHRjbWQgKCJyZWFkX2J5dGUiLCBncnViX2NtZF9yZWFkLCAwLAotCQkJICBOXygiQUREUiIp
LCBOXygiUmVhZCA4LWJpdCB2YWx1ZSBmcm9tIEFERFIuIiksCi0JCQkgIG9wdGlvbnMpOworICAg
IGdydWJfcmVnaXN0ZXJfZXh0Y21kX2xvY2tkb3duICgicmVhZF9ieXRlIiwgZ3J1Yl9jbWRfcmVh
ZCwgMCwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgTl8oIkFERFIiKSwKKyAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgTl8oIlJlYWQgOC1iaXQgdmFsdWUgZnJv
bSBBRERSLiIpLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBvcHRpb25zKTsK
ICAgY21kX3JlYWRfd29yZCA9Ci0gICAgZ3J1Yl9yZWdpc3Rlcl9leHRjbWQgKCJyZWFkX3dvcmQi
LCBncnViX2NtZF9yZWFkLCAwLAotCQkJICBOXygiQUREUiIpLCBOXygiUmVhZCAxNi1iaXQgdmFs
dWUgZnJvbSBBRERSLiIpLAotCQkJICBvcHRpb25zKTsKKyAgICBncnViX3JlZ2lzdGVyX2V4dGNt
ZF9sb2NrZG93biAoInJlYWRfd29yZCIsIGdydWJfY21kX3JlYWQsIDAsCisgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIE5fKCJBRERSIiksCisgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIE5fKCJSZWFkIDE2LWJpdCB2YWx1ZSBmcm9tIEFERFIuIiksCisgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIG9wdGlvbnMpOwogICBjbWRfcmVhZF9kd29yZCA9
Ci0gICAgZ3J1Yl9yZWdpc3Rlcl9leHRjbWQgKCJyZWFkX2R3b3JkIiwgZ3J1Yl9jbWRfcmVhZCwg
MCwKLQkJCSAgTl8oIkFERFIiKSwgTl8oIlJlYWQgMzItYml0IHZhbHVlIGZyb20gQUREUi4iKSwK
LQkJCSAgb3B0aW9ucyk7CisgICAgZ3J1Yl9yZWdpc3Rlcl9leHRjbWRfbG9ja2Rvd24gKCJyZWFk
X2R3b3JkIiwgZ3J1Yl9jbWRfcmVhZCwgMCwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgTl8oIkFERFIiKSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgTl8o
IlJlYWQgMzItYml0IHZhbHVlIGZyb20gQUREUi4iKSwKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgb3B0aW9ucyk7CiAgIGNtZF93cml0ZV9ieXRlID0KICAgICBncnViX3JlZ2lz
dGVyX2NvbW1hbmRfbG9ja2Rvd24gKCJ3cml0ZV9ieXRlIiwgZ3J1Yl9jbWRfd3JpdGUsCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBOXygiQUREUiBWQUxVRSBbTUFTS10iKSwK
LS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
