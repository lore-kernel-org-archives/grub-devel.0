Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AF98DC021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRvS-0001BE-GY; Tue, 18 Feb 2025 13:02:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvP-0000zi-Sm
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:27 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvN-0004yI-KL
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:27 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMWaT021256
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=bPH06r4X7O1FkRKzZV
 iyJ1uY04LH45Cp6z0UfCmT1iY=; b=boqsIQ2H1oNJ4G7O3RcLuQL3Thwu1cgsDx
 0Q6izE5fCBWdeJdqCqiZdzXL9uBu0E0iCJmh7BrP6tNrb2THApHpMKqIlPF6i56q
 8suI3Co1Bvz7tFmcDWNYS75mPXIOP8uATObcyMSPosmOd9/5CUBJmUCMaPz6fDRh
 vDgAydpiQNC3NF9lXVGqZouvlNw3PtsDM2O0JLY5pR2M2IYVwz2yF8iKAUinoDgp
 bqCz1WddYyV64QfO8+AEOeEV3Q4HyK+sNIjqzFY3ILX3BcTLLVhF4abFmEFp5ycM
 Mnud0mxHu4bQY1Jq0AXAQ595dfuY2z0KiSO6DYBq/4D+4xEkF8+g==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44vw5agbs9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:24 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGbUsR039176
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:23 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2176.outbound.protection.outlook.com [104.47.57.176])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcangku-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BgQZX3Sic0QAaAI7znkffgyfdUgwLwSV5/2XkykIJiothX4JYacze/8BPNX+G0fT08jpIa/9mtFs4mWYs7IN+ui2fT4aWlGgRuT6zTzfMu9Hb2F73zWeDlUt+/0wjZWJvHjwy98ouLd7GOwFESKClWOL7AmXsJb86zPzuPqJQqlo0+CBs3GJwiObvGaNJIF1fvoYKy6aFx3iFb/XYTxGmjmJiu5cOShqpynPD6NFGqRUluC7ooBQUMSblnt5ktl/NgeZaeyhyeJBJ+8CbZKc735ShlkUgpyxGTT0sc4QhsMPsGTAnIBvUv3lwOwOMaWYHt/DGmoHwoL4eHrS4WMdIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bPH06r4X7O1FkRKzZViyJ1uY04LH45Cp6z0UfCmT1iY=;
 b=V2gObwG6QNaUA62fzKi3kQ7KNa/F5PffcElp3031uuszAdYUa6LFFp6/QKOR0J+Wmnv8dcwM5tuqKD2uK7FkpzONxNDFqvN9PxmBTS0XlPl3ofLmxU0iwL2jf8Ropza7hexsP4s5R+W8ZiIpV/aGPSMWVDgQ7CTDNugim017GqLu+TyFG0W9x0aBQHaaNzHRXKaeMtqtAWhh2yX10RQcG9oIXRnnVGZSGnia6oKgoCCoOR9wY6+O+esbV8WvtIJXFOcSJu63wJG4tzM+hs+lAdvx86WBor46Igwy9vBhCiMh+APQN5RBcqko0TiTaAMwn7F0gmi6M5pG0MP1+V5Mag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bPH06r4X7O1FkRKzZViyJ1uY04LH45Cp6z0UfCmT1iY=;
 b=eaEMNgrjvGxSlMrIWG/s0Gz8MjVah1RxaIOUaZGlyWDO/6El56u1DTBn4ATDpqBGHHGGb36bcIA8+mQDbpgdvbbZwa+6TLsh9NqwEWGk8uygiFS3GGdxwPBU4wgZN9LW+tu7rs1st9LnFx1GBv+CCudyCP8Ar2H6H6eGT8VRi9w=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:02:21 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:21 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 18/73] fs/ntfs: Implement attribute verification
Date: Tue, 18 Feb 2025 19:00:24 +0100
Message-Id: <20250218180119.16617-18-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0039.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::25) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: 6761739c-d005-4255-f102-08dd504663d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0; ARA:13230040|1800799024|366016|376014|13003099007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?c2AVMcn2R+5a2LAWTUTr/7Ns3hHhvhlWBjNFY8OajPlP4hqqDFeXDH6QuMMr?=
 =?us-ascii?Q?w91HruI4xaRgy31lV16OjyiWz0bYwuuWiH1ppqPaIyyMpb3qqgNvOOqrQhUB?=
 =?us-ascii?Q?01+U+asb4M4Msl0XYHovmXd5ovUusvgK6OV1rtLhFC4KdPA3OgdTqh+9AofM?=
 =?us-ascii?Q?UpGlb2ZQb6M+L55bKLRkoZy2/qojhz+aNhF0Br1A9SSGLPLj+cQLKnBEex8/?=
 =?us-ascii?Q?mjBh+i4OC1pl/CVZOH+MOSNueBISxTbkgNC5vlokrl3/KGIX16r6jJ3pxo7p?=
 =?us-ascii?Q?gJAIlsDX6eSdt+db3xcguz3sYDjeBdR/YFgeIjeyNVq5h/+nzGizT6QyghIQ?=
 =?us-ascii?Q?floqUhfAHWojCFIzMHpkIPGKo2a9TqTSCeAidWsK5nvJ/n2GAnP7krod4Do0?=
 =?us-ascii?Q?CgJULuqiZKb9A94J3nF2l8X+LXeFkrkVv/UYvMe6fBk35kLBcTHxlMdhisbV?=
 =?us-ascii?Q?wZkLNdEO6C6W0ubAvxQ3+ymFT2nlAwALJNbBDN0/DSHVHpPOfgh4BIQiAS9g?=
 =?us-ascii?Q?lbNDb3DJ1cLNb8J7naUCSGxtXquyJTffLled7ZTHbGh5sOlo9qjIGaxYVL7X?=
 =?us-ascii?Q?ONJRdagQsd4q1KN2fWtLLxO6SzU0ghVrTFUTrFTSsd3IkjiNtnJv20j8sE+L?=
 =?us-ascii?Q?SPmg3rG1VV9Igh6XPPVso+hgiGEAeMAsdaO18HeCb7Xyzf/YaztH9L8T+D1x?=
 =?us-ascii?Q?brLLmdbMuYsUAd+Ye+87uADtd8PTLuHkLxdMlzUmj7eXciFyVfxGaamwVdIt?=
 =?us-ascii?Q?fwcZqScM8cYmOublk75VCJv9POxAah6qJM63NS0bmcR73xbOrydNSuUmPUbR?=
 =?us-ascii?Q?EkMLogsDGAQssiVASYaT1to7NvQPIiM+HxPWyrcXhWAvNt4DKeeL6Er/dLiJ?=
 =?us-ascii?Q?mjKepC7sonCyk/FzwiMlwaluKQX2BxBHCmJnsizFGIfkSwLC6kXSy5l5J9YP?=
 =?us-ascii?Q?Or3nxfG5PQCaLEZCtLFlc22iAbF2SuS20+oUN6bBfX7EN4Le2Evyrx7UclYk?=
 =?us-ascii?Q?45Ekhf0AY0I8CaXuuhgeTNS3VLluTk/a0bjAkHn9V5vSB3z21UxjJ7PvCved?=
 =?us-ascii?Q?vBrGFKhY+FvacfEXt/grbJ/cSV+lK9t2Hy/XVWpKtCPfB8/pkJY0ecFD3KiZ?=
 =?us-ascii?Q?IXOT7ayKuBa/lSK64JyP7r7hNy/SmPb3ODMHWrr3GpPJOUZoAuPUSYXlPelS?=
 =?us-ascii?Q?dx0wZAad2FbnaxzMY2CO130HkN4jsOEpQK+kW7xeZmsvno6ONWAHc+c4+8Nb?=
 =?us-ascii?Q?oibzN6c4tmjIm4kwPp2Yb/z0lx2NskK2wV74yfNcfseEY1A+HMjKBed4p5ur?=
 =?us-ascii?Q?AiVeM8nCQUSVWvz/d0ysC6XZevtCrRBdtF04gU93TA7zQQ=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(13003099007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hVzAd6Jdjnb9btZHst6/1CJCWDV+xmsuKU99iA8JWQu37Ms98oh5Qt8Z10OB?=
 =?us-ascii?Q?qGwlRiqm9620CIrSZUQBkrCc6pm1iKWx3zyrMaY5AfRSn3XO0t3IX4E+x3dD?=
 =?us-ascii?Q?098Pf9FBxVdj/6WJLGiz8vMbIMZ/w0twEpIhT8sLbOYn/T41UBKvCSDC8Y+o?=
 =?us-ascii?Q?PQMbzVGFpbSG1Wzcx92XQOHpcSLYUjBY+MsbkxTWBQHP2lXL3Vs4sKJK6w1t?=
 =?us-ascii?Q?OJENRV1VTekl2B3M4Buoi7xlVIArhHeXj/YlyQ6f/mcucKchFynfyelqbkri?=
 =?us-ascii?Q?SQ6/c58rzWOw6ynu7P1jzMnk973R/PF+gd3GegGpIS4JOkWkVRhqgmEEUWas?=
 =?us-ascii?Q?MZ6eLyeRK/tpp6iuou+IPJQ9/oHJ9mq+z2O7afkNcZt6ZZ4k8lvt5Z2ZMjbO?=
 =?us-ascii?Q?t8AJ8SA0x6mwLyQiygZtWi3YfSpmFQZO+b1SK1prBjBeJYaonWaIpNSJji4U?=
 =?us-ascii?Q?DpsBlPbGWmkuxAyoVrbhnZ4k2w/+pbRaCnBwnmjUFnBrZVHkIinnRCAxVHiG?=
 =?us-ascii?Q?TNP0OwmIRdZA8CG5hKFvGGZxdJFk3pA/zMH5Ch9Z6xYc5nKhK2oO9Zwi6RDS?=
 =?us-ascii?Q?L7Y8fgccqND3tV+H+LiaxLvZaj0s1ZmXS1+SIdsFavz7JYBe+l+z4yktbciX?=
 =?us-ascii?Q?2ta2/IMbSY9go17YCIzB6qmMImmUE0gEFWzXlb0BBi+V9FglhGVOK7QxDuvc?=
 =?us-ascii?Q?X96fhi1/WZeRC9FhXVVuStxggj8qujy171OkMpv1Uq/a6S9zp6wdGrjT6ZKU?=
 =?us-ascii?Q?M7Bw98PLS6sPci0/IPm4spGqi7B2Eg/0YKpZMy4QSXj5YU/cE/5om4iScm47?=
 =?us-ascii?Q?cjXDBs2yEyQkSNxNcXO/06aWU5pUrdT2PrTgAMxOgJi2bm59XNvDYpwlhZ4d?=
 =?us-ascii?Q?ZIYATz5grR+DtaY0MfyJUHkiw6NlUrU07c6BluniemGdhIDUadbDKLT6arX9?=
 =?us-ascii?Q?KVFoAk8N5Bu+PQaTTTOvOp442xBFN29NVStPJ1RHg6cbCCIuKAaeKhB0r0VI?=
 =?us-ascii?Q?V/86XIDz0yOLRBTZUKrxnbkTrg5PjgfyI9cdGgQ6gn9Qb2wok6mzXlNyYmW1?=
 =?us-ascii?Q?OyA8WdUaMS8kYi3+pTGRVimtmkm0H/tDGIPKf8o3ijRwzdE7nD089mRXEtQq?=
 =?us-ascii?Q?LIvPDDMsVkf9jd7A9CXzPKQB9+LbGXepph8QwBr6YP1t3FNekiNiURuIsxnR?=
 =?us-ascii?Q?l608KnZy6BnHJ1JmO50d+FlTU5323UoJsB89nvRNH7v4UGmYP48FdkmYSlcy?=
 =?us-ascii?Q?Z/0cSWgvsLSQ3sS9C3RjlpO9RlRrHUZAfkOZIi1mRFA2cyrRFzrKHpYXppUI?=
 =?us-ascii?Q?gRH6eSrdUK10Z56y/uJTp8HwJwJZp8x5xa5HorgKWKLyfnVD5Efqrbf0kt3j?=
 =?us-ascii?Q?4g2Hl3ZM5CVIOTaNW+DADEXTw/Bg7FsfMIJ/a5nJj0f5JXeLQgROw7MUe/Qp?=
 =?us-ascii?Q?3eRqBm6NHBiZTd3lwss4I8bVKRq2GjMWOxJRkR6tDQnBeEWbErF7j3zXDQyA?=
 =?us-ascii?Q?bgIiBelsdyZ3oGdL5tLj9plQNnbBhZbbAmn+rqr9kT5D5eVuMLbSq02zSCs1?=
 =?us-ascii?Q?lAggtKUtJP/EB4JVLENXk1YU+Naf9TzgIqeADsCqtg5ub/+OQOkJcR4F0Ffu?=
 =?us-ascii?Q?LA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 0HZisaTkJDN0GWc/rth+WEhQlhM2NL22RYw6nNwEXe84HPGzxxi6SvCRprixmtHyl7rtmUfd9kN7dRnWJR3RpLoJyDA2orbfuI9MKdat7MZjrpDEcenQYfi//l85Z+0BTIHq9LazRxp2wMbr6oVAviT8DCJqm55CnKayXrCvxs09QgTjZTSEpXDkWe8h5qFVlZCCuCUSCfWsyA/dhTLYrgiBaMVnklgjvZ/5olXOaz1lySBRpOFAMzutL1uKrgjLq2sg3O8PiElSWeh3ZH+MfvXw0E9RuLCCbKjq1T1sevtFWpTlRBjLT8iqJzmLI8srEVkyVW7RAfcftMTnig4x9/PNSQEHgiFrgcKLyf3PT82Cb51DsnCt3XJXu5ftHsC28KbkVVFitdv5grFkvnqPq00GjHL5gwuYGmfRgIVS6FPbblb4zZm+v3fp3h270DXjdyPS8dSMfLiEZ7xEuns/M3dSqgca5sL6U5bG3bTDauKOzm0dQxznm+FIAXhNKdvHBIFUtUMlDBR6pXIAZRwFcGJdmpGT7AhmDBpYxrQkhcCZg+WIcveS3drD1lEc4FjKfwWk/zDwQUhfUaqY8kTme+Rd3ufKtU6ImESITg9pBZ0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6761739c-d005-4255-f102-08dd504663d7
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:21.0240 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +Hqs0tWWyjC6GBKPdUq/xENc2SdsVP9bdeYkmlFfDiBXD5yWBR5bXQNzMC1oiSHd9vbytU+B72F4So6wfReCpQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: -vPVMWblSTw0B3blxwMkZYzzAN2WgWcu
X-Proofpoint-GUID: -vPVMWblSTw0B3blxwMkZYzzAN2WgWcu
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpJdCB3YXMgcG9zc2libGUgdG8gcmVhZCBPT0Igd2hl
biBhbiBhdHRyaWJ1dGUgaGFkIGEgc2l6ZSB0aGF0IGV4Y2VlZGVkCnRoZSBhbGxvY2F0ZWQgYnVm
ZmVyLiBUaGlzIHJlc29sdmVzIHRoYXQgYnkgbWFraW5nIHN1cmUgYWxsIGF0dHJpYnV0ZXMKdGhh
dCBnZXQgcmVhZCBhcmUgZnVsbHkgaW4gdGhlIGFsbG9jYXRlZCBzcGFjZSBieSBpbXBsZW1lbnRp
bmcKYSBmdW5jdGlvbiB0byB2YWxpZGF0ZSB0aGVtLgoKRGVmaW5pbmcgdGhlIG9mZnNldHMgaW4g
aW5jbHVkZS9ncnViL250ZnMuaCBidXQgdGhleSBhcmUgb25seSB1c2VkIGluCnRoZSB2YWxpZGF0
aW9uIGZ1bmN0aW9uIGFuZCBub3QgYWNyb3NzIHRoZSByZXN0IG9mIHRoZSBOVEZTIGNvZGUuCgpT
aWduZWQtb2ZmLWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL250ZnMuYyB8IDE1
MyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBp
bmNsdWRlL2dydWIvbnRmcy5oIHwgIDIyICsrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDE3NSBp
bnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL250ZnMuYyBiL2dydWItY29y
ZS9mcy9udGZzLmMKaW5kZXggMWM2NzhmM2QwLi42NGY0ZjIyMjEgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9mcy9udGZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL250ZnMuYwpAQCAtNzAsNiArNzAsMTQ5
IEBAIHJlc19hdHRyX2RhdGFfbGVuICh2b2lkICpyZXNfYXR0cl9wdHIpCiAgIHJldHVybiB1MzJh
dCAocmVzX2F0dHJfcHRyLCAweDEwKTsKIH0KIAorLyoKKyAqIENoZWNrIGlmIHRoZSBhdHRyaWJ1
dGUgaXMgdmFsaWQgYW5kIGRvZXNuJ3QgZXhjZWVkIHRoZSBhbGxvY2F0ZWQgcmVnaW9uLgorICog
VGhpcyBhY2NvdW50cyBmb3IgcmVzaWRlbnQgYW5kIG5vbi1yZXNpZGVudCBkYXRhLgorICoKKyAq
IFRoaXMgaXMgYmFzZWQgb2ZmIHRoZSBkb2N1bWVudGF0aW9uIGZyb20gdGhlIGxpbnV4LW50ZnMg
cHJvamVjdDoKKyAqIGh0dHBzOi8vZmxhdGNhcC5naXRodWIuaW8vbGludXgtbnRmcy9udGZzL2Nv
bmNlcHRzL2F0dHJpYnV0ZV9oZWFkZXIuaHRtbAorICovCitzdGF0aWMgYm9vbAordmFsaWRhdGVf
YXR0cmlidXRlIChncnViX3VpbnQ4X3QgKmF0dHIsIHZvaWQgKmVuZCkKK3sKKyAgZ3J1Yl9zaXpl
X3QgYXR0cl9zaXplID0gMDsKKyAgZ3J1Yl9zaXplX3QgbWluX3NpemUgPSAwOworICBncnViX3Np
emVfdCBzcGFyZSA9IChncnViX3VpbnQ4X3QgKikgZW5kIC0gYXR0cjsKKyAgLyoKKyAgICogSnVz
dCB1c2VkIGFzIGEgdGVtcG9yYXJ5IHZhcmlhYmxlIHRvIHRyeSBhbmQgZGVhbCB3aXRoIGNhc2Vz
IHdoZXJlIHNvbWVvbmUKKyAgICogdHJpZXMgdG8gb3ZlcmxhcCBmaWVsZHMuCisgICAqLworICBn
cnViX3NpemVfdCBjdXJyID0gMDsKKworICAvKiBOZWVkIHZlcmlmeSB3ZSBjYW4gZW50aXJlbHkg
cmVhZCB0aGUgYXR0cmlidXRlcyBoZWFkZXIuICovCisgIGlmIChhdHRyICsgR1JVQl9OVEZTX0FU
VFJJQlVURV9IRUFERVJfU0laRSA+PSAoZ3J1Yl91aW50OF90ICopIGVuZCkKKyAgICBnb3RvIGZh
aWw7CisKKyAgLyoKKyAgICogU28sIHRoZSByZXN0IG9mIHRoaXMgY29kZSB1c2VzIGEgMTZiaXQg
aW50IGZvciB0aGUgYXR0cmlidXRlIGxlbmd0aCBidXQKKyAgICogZnJvbSByZWFkaW5nIHRoZSBh
bGwgdGhlIGRvY3VtZW50YXRpb24gSSBjb3VsZCBmaW5kIGl0IHNheXMgdGhpcyBmaWVsZCBpcwor
ICAgKiBhY3R1YWxseSAzMmJpdC4gQnV0IGxldCdzIGJlIGNvbnNpc3RlbnQgd2l0aCB0aGUgcmVz
dCBvZiB0aGUgY29kZS4KKyAgICoKKyAgICogaHR0cHM6Ly9lbGl4aXIuYm9vdGxpbi5jb20vbGlu
dXgvdjYuMTAuNy9zb3VyY2UvZnMvbnRmczMvbnRmcy5oI0wzNzAKKyAgICovCisgIGF0dHJfc2l6
ZSA9IHUxNmF0IChhdHRyLCBHUlVCX05URlNfQVRUUklCVVRFX0xFTkdUSCk7CisKKyAgaWYgKGF0
dHJfc2l6ZSA+IHNwYXJlKQorICAgIGdvdG8gZmFpbDsKKworICAvKiBOb3QgYW4gZXJyb3IgY2Fz
ZSwganVzdCByZWFjaGVkIHRoZSBlbmQgb2YgdGhlIGF0dHJpYnV0ZXMuICovCisgIGlmIChhdHRy
X3NpemUgPT0gMCkKKyAgICByZXR1cm4gZmFsc2U7CisKKyAgLyoKKyAgICogRXh0cmEgdmFsaWRh
dGlvbiBieSB0cnlpbmcgdG8gY2FsY3VsYXRlIGEgbWluaW11bSBwb3NzaWJsZSBzaXplIGZvciB0
aGlzCisgICAqIGF0dHJpYnV0ZS4gKzggZnJvbSB0aGUgc2l6ZSBvZiB0aGUgcmVzaWRlbnQgZGF0
YSBzdHJ1Y3Qgd2hpY2ggaXMgdGhlCisgICAqIG1pbmltdW0gdGhhdCBjYW4gYmUgYWRkZWQuCisg
ICAqLworICBtaW5fc2l6ZSA9IEdSVUJfTlRGU19BVFRSSUJVVEVfSEVBREVSX1NJWkUgKyA4Owor
CisgIGlmIChtaW5fc2l6ZSA+IGF0dHJfc2l6ZSkKKyAgICBnb3RvIGZhaWw7CisKKyAgLyogSXMg
dGhlIGRhdGEgaXMgcmVzaWRlbnQgKDApIG9yIG5vdCAoMSkuICovCisgIGlmIChhdHRyW0dSVUJf
TlRGU19BVFRSSUJVVEVfUkVTSURFTlRdID09IDApCisgICAgeworICAgICAgLyogUmVhZCB0aGUg
b2Zmc2V0IGFuZCBzaXplIG9mIHRoZSBhdHRyaWJ1dGUuICovCisgICAgICBjdXJyID0gdTE2YXQg
KGF0dHIsIEdSVUJfTlRGU19BVFRSSUJVVEVfUkVTX09GRlNFVCk7CisgICAgICBjdXJyICs9IHUz
MmF0IChhdHRyLCBHUlVCX05URlNfQVRUUklCVVRFX1JFU19MRU5HVEgpOworICAgICAgaWYgKGN1
cnIgPiBtaW5fc2l6ZSkKKwltaW5fc2l6ZSA9IGN1cnI7CisgICAgfQorICBlbHNlCisgICAgewor
ICAgICAgLyoKKyAgICAgICAqIElmIHRoZSBkYXRhIGlzIG5vbi1yZXNpZGVudCwgdGhlIG1pbmlt
dW0gc2l6ZSBpcyA2NCB3aGljaCBpcyB3aGVyZQorICAgICAgICogdGhlIGRhdGEgcnVucyBzdGFy
dC4gV2UgYWxyZWFkeSBoYXZlIGEgbWluaW11bSBzaXplIG9mIDI0LiBTbywganVzdAorICAgICAg
ICogYWRkaW5nIDQwIHRvIGdldCB0byB0aGUgcmVhbCB2YWx1ZS4KKyAgICAgICAqLworICAgICAg
bWluX3NpemUgKz0gNDA7CisgICAgICBpZiAobWluX3NpemUgPiBhdHRyX3NpemUpCisJZ290byBm
YWlsOworICAgICAgLyogSWYgdGhlIGNvbXByZXNzaW9uIHVuaXQgc2l6ZSBpcyA+IDAsICs4IGJ5
dGVzKi8KKyAgICAgIGlmICh1MTZhdCAoYXR0ciwgR1JVQl9OVEZTX0FUVFJJQlVURV9DT01QUkVT
U0lPTl9VTklUX1NJWkUpID4gMCkKKwltaW5fc2l6ZSArPSA4OworCisgICAgICAvKgorICAgICAg
ICogTmVlZCB0byBjb25zaWRlciB0aGUgZGF0YSBydW5zIG5vdy4gRWFjaCBtZW1iZXIgb2YgdGhl
IHJ1biBoYXMgYnl0ZQorICAgICAgICogdGhhdCBkZXNjcmliZXMgdGhlIHNpemUgb2YgdGhlIGRh
dGEgbGVuZ3RoIGFuZCBvZmZzZXQuIEVhY2ggYmVpbmcKKyAgICAgICAqIDQgYml0cyBpbiB0aGUg
Ynl0ZS4KKyAgICAgICAqLworICAgICAgY3VyciA9IHUxNmF0IChhdHRyLCBHUlVCX05URlNfQVRU
UklCVVRFX0RBVEFfUlVOUyk7CisKKyAgICAgIGlmIChjdXJyICsgMSA+IG1pbl9zaXplKQorCW1p
bl9zaXplID0gY3VyciArIDE7CisKKyAgICAgIGlmIChtaW5fc2l6ZSA+IGF0dHJfc2l6ZSkKKwln
b3RvIGZhaWw7CisKKyAgICAgIC8qCisgICAgICAgKiBFYWNoIGF0dHJpYnV0ZSBjYW4gc3RvcmUg
bXVsdGlwbGUgZGF0YSBydW5zIHdoaWNoIGFyZSBzdG9yZWQKKyAgICAgICAqIGNvbnRpbnVvdXNs
eSBpbiB0aGUgYXR0cmlidXRlLiBUaGV5IGV4aXN0IGFzIG9uZSBoZWFkZXIgYnl0ZQorICAgICAg
ICogd2l0aCB1cCB0byAxNCBieXRlcyBmb2xsb3dpbmcgaXQgZGVwZW5kaW5nIG9uIHRoZSBsZW5n
dGhzLgorICAgICAgICogV2Ugc3RvcCB3aGVuIHdlIGhpdCBhIGhlYWRlciB0aGF0IGlzIGp1c3Qg
YSBOVUwgYnl0ZS4KKyAgICAgICAqCisgICAgICAgKiBodHRwczovL2ZsYXRjYXAuZ2l0aHViLmlv
L2xpbnV4LW50ZnMvbnRmcy9jb25jZXB0cy9kYXRhX3J1bnMuaHRtbAorICAgICAgICovCisgICAg
ICB3aGlsZSAoYXR0cltjdXJyXSAhPSAwKQorCXsKKwkgIC8qCisJICAgKiBXZSBzdG9wIHdoZW4g
d2UgaGl0IGEgaGVhZGVyIHRoYXQgaXMganVzdCBhIE5VTCBieXRlLiBUaGUgZGF0YQorCSAgICog
cnVuIGhlYWRlciBpcyBzdG9yZWQgYXMgYSBzaW5nbGUgYnl0ZSB3aGVyZSB0aGUgdG9wIDQgYml0
cyByZWZlcgorCSAgICogdG8gdGhlIG51bWJlciBvZiBieXRlcyB1c2VkIHRvIHN0b3JlIHRoZSB0
b3RhbCBsZW5ndGggb2YgdGhlCisJICAgKiBkYXRhIHJ1biwgYW5kIHRoZSBudW1iZXIgb2YgYnl0
ZXMgdXNlZCB0byBzdG9yZSB0aGUgb2Zmc2V0LgorCSAgICogVGhlc2UgZGlyZWN0bHkgZm9sbG93
IHRoZSBoZWFkZXIgYnl0ZSwgc28gd2UgdXNlIHRoZW0gdG8gdXBkYXRlCisJICAgKiB0aGUgbWlu
aW11bSBzaXplLgorCSAgICovCisJICBtaW5fc2l6ZSArPSAoYXR0cltjdXJyXSAmIDB4NykgKyAo
KGF0dHJbY3Vycl0gPj4gNCkgJiAweDcpOworCSAgY3VyciArPSBtaW5fc2l6ZTsKKwkgIG1pbl9z
aXplKys7CisJICBpZiAobWluX3NpemUgPiBhdHRyX3NpemUpCisJICAgIGdvdG8gZmFpbDsKKwl9
CisgICAgfQorCisgIC8qIE5hbWUgb2Zmc2V0LCBkb2luZyB0aGlzIGFmdGVyIGRhdGEgcmVzaWRl
bmNlIGNoZWNrcy4gKi8KKyAgaWYgKHUxNmF0IChhdHRyLCBHUlVCX05URlNfQVRUUklCVVRFX05B
TUVfT0ZGU0VUKSAhPSAwKQorICAgIHsKKyAgICAgIGN1cnIgPSB1MTZhdCAoYXR0ciwgR1JVQl9O
VEZTX0FUVFJJQlVURV9OQU1FX09GRlNFVCk7CisgICAgICAvKgorICAgICAgICogTXVsdGlwbGUg
dGhlIG5hbWUgbGVuZ3RoIGJ5IDIgYXMgaXRzIFVURi0xNi4gQ2FuIGJlIHplcm8gaWYgdGhpcyBp
biBhbgorICAgICAgICogdW5hbWVkIGF0dHJpYnV0ZS4KKyAgICAgICAqLworICAgICAgY3VyciAr
PSBhdHRyW0dSVUJfTlRGU19BVFRSSUJVVEVfTkFNRV9MRU5HVEhdICogMjsKKyAgICAgIGlmIChj
dXJyID4gbWluX3NpemUpCisJbWluX3NpemUgPSBjdXJyOworICAgIH0KKworICAvKiBQYWRkZWQg
dG8gOCBieXRlcy4gKi8KKyAgaWYgKG1pbl9zaXplICUgOCAhPSAwKQorICAgIG1pbl9zaXplICs9
IDggLSAobWluX3NpemUgJSA4KTsKKworICAvKgorICAgKiBBdCB0aGlzIHBvaW50IG1pbl9zaXpl
IHNob3VsZCBiZSBleGFjdGx5IGF0dHJfc2l6ZSBidXQgYmVpbmcgZmxleGlibGUKKyAgICogaGVy
ZSB0byBhdm9pZCBhbnkgaXNzdWVzLgorICAgKi8KKyAgaWYgKG1pbl9zaXplID4gYXR0cl9zaXpl
KQorICAgIGdvdG8gZmFpbDsKKworICByZXR1cm4gdHJ1ZTsKKworIGZhaWw6CisgIGdydWJfZHBy
aW50ZiAoIm50ZnMiLCAic3BhcmU9JSIgUFJJdUdSVUJfU0laRSAiIG1pbl9zaXplPSUiIFBSSXVH
UlVCX1NJWkUgIiBhdHRyX3NpemU9JSIgUFJJdUdSVUJfU0laRSAiXG4iLAorCQlzcGFyZSwgbWlu
X3NpemUsIGF0dHJfc2l6ZSk7CisgIHJldHVybiBmYWxzZTsKK30KKwogLyogUmV0dXJuIHRoZSBu
ZXh0IGF0dHJpYnV0ZSBpZiBpdCBleGlzdHMsIG90aGVyd2lzZSByZXR1cm4gTlVMTC4gKi8KIHN0
YXRpYyBncnViX3VpbnQ4X3QgKgogbmV4dF9hdHRyaWJ1dGUgKGdydWJfdWludDhfdCAqY3Vycl9h
dHRyaWJ1dGUsIHZvaWQgKmVuZCkKQEAgLTg0LDYgKzIyNyw4IEBAIG5leHRfYXR0cmlidXRlIChn
cnViX3VpbnQ4X3QgKmN1cnJfYXR0cmlidXRlLCB2b2lkICplbmQpCiAgICAgcmV0dXJuIE5VTEw7
CiAKICAgbmV4dCArPSB1MTZhdCAoY3Vycl9hdHRyaWJ1dGUsIDQpOworICBpZiAodmFsaWRhdGVf
YXR0cmlidXRlIChuZXh0LCBlbmQpID09IGZhbHNlKQorICAgIHJldHVybiBOVUxMOwogCiAgIHJl
dHVybiBuZXh0OwogfQpAQCAtMjkwLDYgKzQzNSw5IEBAIGZpbmRfYXR0ciAoc3RydWN0IGdydWJf
bnRmc19hdHRyICphdCwgZ3J1Yl91aW50OF90IGF0dHIpCiAgICAgICAvKiBGcm9tIHRoaXMgcG9p
bnQgb24gcGFfZW5kIGlzIHRoZSBlbmQgb2YgdGhlIGJ1ZmZlciAqLwogICAgICAgYXQtPmVuZCA9
IHBhX2VuZDsKIAorICAgICAgaWYgKHZhbGlkYXRlX2F0dHJpYnV0ZSAoYXQtPmF0dHJfbnh0LCBw
YV9lbmQpID09IGZhbHNlKQorCXJldHVybiBOVUxMOworCiAgICAgICB3aGlsZSAoYXQtPmF0dHJf
bnh0KQogCXsKIAkgIGlmICgoKmF0LT5hdHRyX254dCA9PSBhdHRyKSB8fCAoYXR0ciA9PSAwKSkK
QEAgLTMxOSw2ICs0NjcsOSBAQCBmaW5kX2F0dHIgKHN0cnVjdCBncnViX250ZnNfYXR0ciAqYXQs
IGdydWJfdWludDhfdCBhdHRyKQogCQkJCQkJICArIDEpKTsKIAkgIHBhID0gYXQtPmF0dHJfbnh0
ICsgdTE2YXQgKHBhLCA0KTsKIAorCSAgaWYgKHZhbGlkYXRlX2F0dHJpYnV0ZSAocGEsIHBhX2Vu
ZCkgPT0gdHJ1ZSkKKwkgICAgcGEgPSBOVUxMOworCiAJICB3aGlsZSAocGEpCiAJICAgIHsKIAkg
ICAgICBpZiAoKnBhICE9IGF0dHIpCkBAIC01NzIsNiArNzIzLDggQEAgcmVhZF9hdHRyIChzdHJ1
Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgKmRlc3QsIGdydWJfZGlza19hZGRy
X3Qgb2ZzLAogICAgICAgZWxzZQogCXZjbiA9IG9mcyA+PiAoYXQtPm1mdC0+ZGF0YS0+bG9nX3Nw
YyArIEdSVUJfTlRGU19CTEtfU0hSKTsKICAgICAgIHBhID0gYXQtPmF0dHJfbnh0ICsgdTE2YXQg
KGF0LT5hdHRyX254dCwgNCk7CisgICAgICBpZiAodmFsaWRhdGVfYXR0cmlidXRlIChwYSwgYXQt
PmF0dHJfZW5kKSA9PSBmYWxzZSkKKwlwYSA9IE5VTEw7CiAKICAgICAgIHdoaWxlIChwYSkKIAl7
CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvbnRmcy5oIGIvaW5jbHVkZS9ncnViL250ZnMuaApp
bmRleCAyYzgwNzg0MDMuLjc3YjE4MmFjZiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL250ZnMu
aAorKysgYi9pbmNsdWRlL2dydWIvbnRmcy5oCkBAIC05MSw2ICs5MSwyOCBAQCBlbnVtCiAKICNk
ZWZpbmUgR1JVQl9OVEZTX0FUVFJJQlVURV9IRUFERVJfU0laRSAxNgogCisvKgorICogVG8gbWFr
ZSBhdHRyaWJ1dGUgdmFsaWRhdGlvbiBjbGVhcmVyIHRoZSBvZmZzZXRzIGZvciBlYWNoIHZhbHVl
IGluIHRoZQorICogYXR0cmlidXRlIGhlYWRlcnMgYXJlIGRlZmluZWQgYXMgbWFjcm9zLgorICoK
KyAqIFRoZXNlIG9mZnNldHMgYXJlIGFsbCBmcm9tOgorICogaHR0cHM6Ly9mbGF0Y2FwLmdpdGh1
Yi5pby9saW51eC1udGZzL250ZnMvY29uY2VwdHMvYXR0cmlidXRlX2hlYWRlci5odG1sCisgKi8K
KworLyogVGhlc2Ugb2Zmc2V0cyBhcmUgcGFydCBvZiB0aGUgYXR0cmlidXRlIGhlYWRlci4gKi8K
KyNkZWZpbmUgR1JVQl9OVEZTX0FUVFJJQlVURV9MRU5HVEggICAgICA0CisjZGVmaW5lIEdSVUJf
TlRGU19BVFRSSUJVVEVfUkVTSURFTlQgICAgOAorI2RlZmluZSBHUlVCX05URlNfQVRUUklCVVRF
X05BTUVfTEVOR1RIIDkKKyNkZWZpbmUgR1JVQl9OVEZTX0FUVFJJQlVURV9OQU1FX09GRlNFVCAx
MAorCisvKiBPZmZzZXRzIGZvciB2YWx1ZXMgbmVlZGVkIGZvciByZXNpZGVudCBkYXRhLiAqLwor
I2RlZmluZSBHUlVCX05URlNfQVRUUklCVVRFX1JFU19MRU5HVEggIDE2CisjZGVmaW5lIEdSVUJf
TlRGU19BVFRSSUJVVEVfUkVTX09GRlNFVCAgMjAKKworLyogT2Zmc2V0cyBmb3IgdmFsdWVzIG5l
ZWRlZCBmb3Igbm9uLXJlc2lkZW50IGRhdGEuICovCisjZGVmaW5lIEdSVUJfTlRGU19BVFRSSUJV
VEVfREFUQV9SVU5TICAgICAgICAgICAgIDMyCisjZGVmaW5lIEdSVUJfTlRGU19BVFRSSUJVVEVf
Q09NUFJFU1NJT05fVU5JVF9TSVpFIDM0CisKIGVudW0KICAgewogICAgIEdSVUJfTlRGU19BRl9B
TFNUCQk9IDEsCi0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
