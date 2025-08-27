Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 188A0CA0FED
	for <grub-devel@archiver.kernel.org>; Wed, 27 Aug 2025 13:47:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1urGTx-0004Jf-12; Wed, 27 Aug 2025 09:46:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1urGTn-0004IL-Nn
 for grub-devel@gnu.org; Wed, 27 Aug 2025 09:46:23 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1urGTi-0000UQ-1X
 for grub-devel@gnu.org; Wed, 27 Aug 2025 09:46:21 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57R7ttHG015106;
 Wed, 27 Aug 2025 13:46:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=6f+g5K5agkpVddfHB1
 Byv0si4GKK77m5Y9D5hwIe7bk=; b=eyDol4nyIK3v6XpyyAJorWewCvwL1f0BBG
 xA7Uk5dSnh5Pl7ZMmbzr3dJOQT8LBq3PQ9eLhWyxS8vn7pfbWDtikQTBeza1Vh3b
 eBzgEtX7ukDGVy6kI01SsY2QTFKiFqsNntnb0u+p6cInsl/IRiTkl5IYteK+NF/Z
 38Dm9z+ZGGBq4yWLMf4JDaYUT26/2YfmZk1n3n93lbYzYTgj6zbhabp2aDsIfWwF
 WQYanKdOVTnlhiY0qGBpRqM8scYFwCKAciyl9HBmSgsJqTXg8U0O47i29LS67BBb
 oZFIF9s8+/aPF9VTFPbxAfzPJwgU6Z1rhyFzBjIZaUJ5gkOgAMsQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q4japfs2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 27 Aug 2025 13:46:09 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57RDH7Hq005028; Wed, 27 Aug 2025 13:46:08 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam04on2055.outbound.protection.outlook.com [40.107.100.55])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48qj8axj2e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 27 Aug 2025 13:46:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uaViWI+AHoIBJMDTp4A7kUI7Yvh0qf+6SB40nF/1L616dMBcnFja00jbVBMo4QTB6STQDPUy/tp85VQV0MVk8G26qT2AwVGgF/MsFYJ/HWdEJ6fxkXVYjl7m8MtEgbl2oXsguFTbOFW5xVxgdqfbJEvaOw+xktXmAzi7SfL+kYDi7rDM7YNQu55c1IFpvaCAk2ZcPQykSZw9B3Kgb/Pif1IM5t1Mh82Y1RU1BS1osFC2nZQagbsPgFRWdenbKBL5EH2B9iAwMcgyAxAHnhd/uHQWcXJVc2B1G136auDv1RQvvoGeIM0Nb6R4dufa+R96xE/ZBqK3xdWVqgP35r3Udg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6f+g5K5agkpVddfHB1Byv0si4GKK77m5Y9D5hwIe7bk=;
 b=ivbdzJahGG0HD9/NS7gHnC8d6dztIKAUUCjaIKr2Y9wtpqvwX+kCRW0mAE2WfL8xRvLP1wQxK7MkKmX6qdAi9bVkgvxOrK+j/AW6FB3/NReIqVM8lXhHjhbuVhl3ElGGgu0FXLspM1cjmzjbu3R34Fk+knOCk6L7tIHk7khL0UfXeHAP3Z1ocB/5C41o1Hc6DA7n3xEwA7iR/T7Ey0AdLZ4vo0OPJusK/iVYAehTzvxlan5cu5mi21HWcBfGJY5FessofWkyxrLn4UdXXyYloLzF3oh/97lEipS6EQuW/24qXmmJJCfl/t2afq70QgpaipyJZJM0X3YWs4KjbPfrZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6f+g5K5agkpVddfHB1Byv0si4GKK77m5Y9D5hwIe7bk=;
 b=TFXPejmIJjmKtJouQ3ceR1rKkE1avY/NqQDfDAid/vv/KY+xorcwR22uNxpOOljZKGxkwrfehPgKYh0IubWfd8u5VCa9wEInWpbt73Y/JbA98nm6zqa+SiVaNyzlMWCLDKd2F+CjvrbxmYaa9Rh7BnzrDLNrKpLhKm/jI70gt5g=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DS7PR10MB5133.namprd10.prod.outlook.com (2603:10b6:5:3a7::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9052.21; Wed, 27 Aug
 2025 13:46:06 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Wed, 27 Aug 2025
 13:46:06 +0000
Date: Wed, 27 Aug 2025 15:46:01 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v5 1/2] datetime: Support dates outside of 1901..2038 range
Message-ID: <aK8MGSNV04a5X1RK@tomti.i.net-space.pl>
References: <20250827021110.39065-1-adhamilt@gmail.com>
 <20250827021110.39065-2-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250827021110.39065-2-adhamilt@gmail.com>
X-ClientProxiedBy: WA2P291CA0019.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::26) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DS7PR10MB5133:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ad1aea3-9e10-4492-b68b-08dde570121d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?uOrvICCtWV2SRrVJmKj9sov0/Khk9JFxQGo22SyuHcCgvYn9AZNuv1Eg7RfW?=
 =?us-ascii?Q?RLkn8V0/VkCwgaXlXYcK2wnGs4G3RD48m6yrpqJH2WzTKp7JwFef0SpbCRFv?=
 =?us-ascii?Q?+H8kIdi4Ueitr1bOTjjiONQIi5LtSFTUyW6vFucBuo4l8d/DAFZcSmwRJ/XL?=
 =?us-ascii?Q?solUBeHhH9w6XK0WAHOUfIZlCl1Xyaxc7FGb+NU53Qvf9Ys1+2zIiQNDT9hM?=
 =?us-ascii?Q?F53NBRdjDGSeiPeyOEBp8yR70nemS6YOuj5TfuC0n6Y+gS3d58DIj0BAPlVH?=
 =?us-ascii?Q?vHR01cx3TG1hElJSR0MXl3JdY9A+x0MkuJWcgs7xJ4la4h6pXBcKoFy49orB?=
 =?us-ascii?Q?t+gorV2oOe7oV4uL8x3kO/YhBatwWDGdKR/d6rycjBSAWd7IORE/3AULUoYP?=
 =?us-ascii?Q?LthSrcRgIVMtt0RVGRgNiH6Q8/HvoQ4x7K4VnWAga1PJykW651m2lMnEskNQ?=
 =?us-ascii?Q?1w+HybA4DJhyrYWlGyGSgXbHp960++dZpB5eRyAsvEa3bn2+4PRwn/jstwNz?=
 =?us-ascii?Q?GTuqu+e8cchYVP0cyHl6P2Vne6uWVBwFJSIjElFtFjZpAYwBz/zj4OiCFTlM?=
 =?us-ascii?Q?WZ8QNQuzrf/LO9ilywrHJTOAVNhBkgvS5Sh+qDFR+aKZ4vi24PDEW82dAVAy?=
 =?us-ascii?Q?CT3l77pJF6E6FYxFBg2yehPzz0holTkUbpGy/u0MVyYScm9npoENoWo3nBe2?=
 =?us-ascii?Q?BLfRbNQFlhZADV2BKucsloWIsZEe+lLfBClx94sXMMQWTjW81wxUEU6OQg+V?=
 =?us-ascii?Q?Bbt93dbKmFOvC28ujBvPzCD6x7psNXHJXyOJ7Hyv6kM4qTo7NMf21uOmg/e1?=
 =?us-ascii?Q?3/aeFQEGJSB9jvJ70Ikxria4reftVzSCb/K6JeSEJPaahtof+8sv9A45eIQz?=
 =?us-ascii?Q?z12C4NPDSaiFqOLdfeNHjfN5MxvU1XnjaadPU/gkb6ozPAaYUnSiFUeliOiy?=
 =?us-ascii?Q?1D/Fh9ZKU5CU4EgAoBAu/7ptwxaxgSsaY9/R1VKpdjag0SsVmY1M/aYhuBz0?=
 =?us-ascii?Q?jfuP05RB/UVdMtehGlhZtU5U7SrQ1QjJej42rf1nyAV5B2Ny/ZsmQBNp3Htm?=
 =?us-ascii?Q?8Mvq6ox/N20wmPVM9wFa7VFs2qkoOr7AwOkFVB/42wPYQYwvMoGovJs0NL/3?=
 =?us-ascii?Q?yj6eQlDkLTBXQ3dyeFoR63Ohb3SSm6lJXi22C/17Ut/IpjD1EeVxSVg9STNw?=
 =?us-ascii?Q?k4BSsGwqELOl9NN5hJBMsigxUgXtdW7P3fzqeaTRYQh8gR01yxhyulw7jhKk?=
 =?us-ascii?Q?9yoTpv2p0r8HkGUb4j4/uOoExsJbdoVibtKhz3SSTEBM3qG0404dSfi0jHiK?=
 =?us-ascii?Q?pfyZbE0ymsKD+lgqA8bsFe/1PxmHh85ELncY0LH7g8frMaGy4cffSVIaIAZl?=
 =?us-ascii?Q?z3hzsPH0b7fgbT//T/C9Zm1DkB8tzJvt8THSK03jAkFR80gLCEqO3cHvFwno?=
 =?us-ascii?Q?dtBXGS8I39k=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8kvKKIhhhwKRUZ7V1h6g6ZDZpxVOtUOwsJ+DE174UW6YI+zMJXs3HNLDZbvp?=
 =?us-ascii?Q?cOgZ/auvQXezO/Kw6T4hqtXn4hcUHAp/LE+WyR+k9Wt/m/xa2YJs7xii2cYj?=
 =?us-ascii?Q?bFczdpRjKvxFQFaKiiiKM9qwAVsl9EnPBF/EfLZrjhZzCLwRnt7cM57HAHOc?=
 =?us-ascii?Q?aIK5c1y05lotmOZiVvSP07a1bD8K8Z611oxiURE8YvKtOXdoY60v7wR75YQG?=
 =?us-ascii?Q?wuqoaoPHwIHHk+yHxU43KBGWQ0ELb8N7Qv3daqTn+3qmAGr3OFuH1UWaLQW7?=
 =?us-ascii?Q?bkpeFC48ZSOr4BCbr5ZmzimcLAqTdrtdQmzzRy0D5LoU47QwKiniOMq/76fQ?=
 =?us-ascii?Q?x3lMMjoilJ1OtXGoFZMynlExIjfmU3WAfToI4LGXSf/YFr1yU3N607SDOXz2?=
 =?us-ascii?Q?bz8Eok7i+JKKZPDIfNTLfagtx6i7cKkbPIU5QQxbPoNoms3sa0QyR1dekjv0?=
 =?us-ascii?Q?wSTVrIesh7KWobFPlKcAUXQ2Tk9mgviZAt7GfeNfVdKAD9C2uYIhk/iJje2g?=
 =?us-ascii?Q?oQWCjDxghwX3vY1cohpJjImtv/5NiQ09RJVt/kD62MAyDTOdvyrcP8lb+chT?=
 =?us-ascii?Q?HT2KpQvjPAWcCikL0AnbhMXqRZ+0UYY37P2W8JYD8Qc3nhBVNN4IvcHQqBKs?=
 =?us-ascii?Q?D+iuXXK47zb38B2PWEjsv49EmjtioE6m0BYcGiqBuyMHbM/ehE/ip2n8hWp6?=
 =?us-ascii?Q?Pf98R/aerM1tJIDHff4n3usbVLHA/GxC2ekW37F9F2snoIrhp0pZqm0LEIvm?=
 =?us-ascii?Q?No4Jpl3u08bLAGx00hKM3X64IHN1ipYLyVN0wtYT9fkCgl4l5qsesR9ZDrlC?=
 =?us-ascii?Q?EJehPhcDzJlAxBIIci26i9zVBp0/bYFziSVI0t0V7XAOCBRK6s+YuuaVxepA?=
 =?us-ascii?Q?0nITgWy+kSX6U1NyerQSZhl6CxYkitxCWbY0s86fooyBQFkH5UE8uQra8HCC?=
 =?us-ascii?Q?NYASg4lNb5Z35N9QuwFn0TpOBjYmTayt4e+fhEs7u3nu0uHAhgKgI0CdTdJC?=
 =?us-ascii?Q?TnXcNbDZBHiR9TM4hleufdXIHdO0ntW2ZzuJf1Mv5KAAGeQGhPtV807b10u8?=
 =?us-ascii?Q?la034xLLvLQySUtV4F/IYVBcxZSN1Wh8xkwhpN54aXu4okQ/sPuSwYlpT8BL?=
 =?us-ascii?Q?aY7y7tEFL6OBhYgo/ZTnW9LftCnzlJG+20dj41uRRmwslvGpDs4potP7QcC8?=
 =?us-ascii?Q?M9K0i4sBm50dnh7Hw8d7K5efAnMV1nBeOcSDfxl+o0cUIY0KMrveESpWkEvr?=
 =?us-ascii?Q?l4XCibLdHFLr2fnAcMMerJqeAgb1Cs4qTCTVhkf9nCRvvONKjs/dp/T/Rc1T?=
 =?us-ascii?Q?YZloqu7+h+u4euyl1YCZw/eLNG7nhi2emFo4x+rm8FtA9eBiB7YtGGWJtAru?=
 =?us-ascii?Q?x52DHbpRa0ZNZn13WxZorT46X51+C+DLch4MfX9hLgTxUbTe+L0Q22o3Us0e?=
 =?us-ascii?Q?TROsVL4mGeHASCSLMiN10LkVp8XqSblhVlUYJvxjdrhXh7aABwaCrHBcKqxB?=
 =?us-ascii?Q?R0WJ2pMwyKYj9R1h3jeGS+ro+CVUaW89pGoXGbchazMVVppt5CmR9l8aiehL?=
 =?us-ascii?Q?RJIHsXgdWGEj74ALi5XeoNuIrfzSWW0T/DmfNKCj?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: A0SIj3D47cw/Nn6Kzbw/i0NgS03ZHqgdylImzhTzxstcY5LRTQk7xoy0Gt90kfHq90XGSB79WpTLfAsvTWIKvAUnRcpFdv9KN0NeRFI4lnTG84rDshHu514KMmAiUvrKiNvVVQmpShltKFG/T/G4YlC8fo3T1dma15R7X9bO1lnDPAcNRhOrOOkyBxRHZz7cLtkL37ZPZPorJq4iN91Jf9THNBAR1L/aEoZQjdgGv/13mxRsNwkQ0R+57sneFLDpJ6fKI6OJgsw5vlLd3P6R13LXzjfjg6ofk6+14rWtwPAng9jCFh/vO0FuWqF9JiIRHfRxqkxZb0P8EEf5an+X8vARHpyikrH+BANV48y96etTy15+IhyPI+uFk6SeMkE68vDhwlZfw4CDk3E/RlbH1IRHFeFP6ZA9gkewoSyOXAsolwSMVJrTT7IWMW27dJN3g6/YgLo/2v0BF42E4gtwO3l03Fn/AeQyi4Ul6qw+Z7f8y6xcXPfksyiithmBkbRbPXTQ5uKOYuEuFhx55/wAdfBnQKOERVVMiI10dfMTs4AqqYIk2yYmUVUfpnedrYWpmFN3VAAzWKpPKk2tILzmH4P025WcL08QXAkac8lap04=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ad1aea3-9e10-4492-b68b-08dde570121d
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Aug 2025 13:46:06.5086 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w2IUCsheqTNSaxvvfmYw1Fb5y20xEpd7gnVyVTVHD2UQKH0DdoJlJVbVcpGK305Ryv+D1NTjvF4qGksNEfMAwQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5133
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-27_03,2025-08-26_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0 spamscore=0
 phishscore=0 bulkscore=0 mlxscore=0 mlxlogscore=999 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2508110000
 definitions=main-2508270117
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAxOCBTYWx0ZWRfX3g8439unjozY
 /z9OP3WhzWUBVSPrWAZNQsNkN6MLG038PDpUPkgITXR0g2Nl/mH3K1BeiBSIx3RyPETnuBsf87S
 5QRtjqGGK+dpt0khs/TTIIo/fmFJLEaTGVKkEiQhMdlQRypTSYLZlNBKqAGBO5vwca04HMMn7ji
 WOksiafuuHI0e9c4Ue3WeXTVHbdDglUSuRcihRMXLSu94COYZ7DB/qzGBj0drXEH/EB43oUxJQk
 onyBRvevANUEgjn8xF8L+3x55tMJRN4OTMRx6sTmhZkikS1p1imzzIf7wzR8UE3etsJK1o0fcPG
 tLY1ajKCVaMrw6Nl3jXRQYA3KI/U451BqmNFkw0TnLx8FaNX2fPNgqOotm1onzYFx69AVK72TOW
 /HxMEVzYgQjJ2oExN/YT88WVk0BC0A==
X-Proofpoint-GUID: -wptKszYx3PxedrOxlrmq9RhwrvMuIhY
X-Authority-Analysis: v=2.4 cv=IZWHWXqa c=1 sm=1 tr=0 ts=68af0c22 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8
 a=O2SUHak81sV6JEqAZlMA:9 a=CjuIK1q_8ugA:10 cc=ntf awl=host:12068
X-Proofpoint-ORIG-GUID: -wptKszYx3PxedrOxlrmq9RhwrvMuIhY
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 masayuki.moriyama@miraclelinux.com, andrea.biardi@viavisolutions.com,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBBdWcgMjYsIDIwMjUgYXQgMDk6MTE6MDlQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IFN1cHBvcnQgZGF0ZXMgb3V0c2lkZSBvZiAxOTAxLi4yMDM4Lgo+Cj4gRml4ZXM6
IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82Mzg5NAo+IEZpeGVzOiBodHRwczovL3Nh
dmFubmFoLmdudS5vcmcvYnVncy8/NjYzMDEKPgo+IFNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNl
cmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1p
bHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvbGliL2RhdGV0aW1l
LmMgfCA2NSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tCj4gIGluY2x1
ZGUvZ3J1Yi9kYXRldGltZS5oICB8IDI4ICsrKysrKysrKysrKy0tLS0tCj4gIDIgZmlsZXMgY2hh
bmdlZCwgNzMgaW5zZXJ0aW9ucygrKSwgMjAgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2xpYi9kYXRldGltZS5jIGIvZ3J1Yi1jb3JlL2xpYi9kYXRldGltZS5jCj4gaW5k
ZXggOGYwOTIyZmIwLi5lYjlhOGQ5YzkgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xpYi9kYXRl
dGltZS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi9kYXRldGltZS5jCj4gQEAgLTY0LDcgKzY0LDEw
IEBAIGdydWJfZ2V0X3dlZWtkYXlfbmFtZSAoc3RydWN0IGdydWJfZGF0ZXRpbWUgKmRhdGV0aW1l
KQo+ICAjZGVmaW5lIFNFQ1BFUkRBWSAoMjQqU0VDUEVSSE9VUikKPiAgI2RlZmluZSBEQVlTUEVS
WUVBUiAzNjUKPiAgI2RlZmluZSBEQVlTUEVSNFlFQVJTICg0KkRBWVNQRVJZRUFSKzEpCj4gLQo+
ICsvKiAyNCBsZWFwIHllYXJzIGluIDEwMCB5ZWFycyAqLwo+ICsjZGVmaW5lIERBWVNQRVIxMDBZ
RUFSUyAoMTAwICogREFZU1BFUllFQVIgKyAyNCkKPiArLyogOTcgbGVhcCB5ZWFycyBpbiA0MDAg
eWVhcnMgKi8KPiArI2RlZmluZSBEQVlTUEVSNDAwWUVBUlMgKDQwMCAqIERBWVNQRVJZRUFSICsg
OTcpCj4KPiAgdm9pZAo+ICBncnViX3VuaXh0aW1lMmRhdGV0aW1lIChncnViX2ludDY0X3Qgbml4
LCBzdHJ1Y3QgZ3J1Yl9kYXRldGltZSAqZGF0ZXRpbWUpCj4gQEAgLTc2LDEwICs3OSwxMiBAQCBn
cnViX3VuaXh0aW1lMmRhdGV0aW1lIChncnViX2ludDY0X3Qgbml4LCBzdHJ1Y3QgZ3J1Yl9kYXRl
dGltZSAqZGF0ZXRpbWUpCj4gICAgLyogQ29udmVuaWVuY2U6IGxldCdzIGhhdmUgMyBjb25zZWN1
dGl2ZSBub24tYmlzc2V4dGlsZSB5ZWFycwo+ICAgICAgIGF0IHRoZSBiZWdpbm5pbmcgb2YgdGhl
IGNvdW50aW5nIGRhdGUuIFNvIGNvdW50IGZyb20gMTkwMS4gKi8KPiAgICBpbnQgZGF5c19lcG9j
aDsKPiAtICAvKiBOdW1iZXIgb2YgZGF5cyBzaW5jZSAxc3QgSmFudWFyLCAxOTAxLiAgKi8KPiAr
ICAvKiBOdW1iZXIgb2YgZGF5cyBzaW5jZSAxc3QgSmFudWFyeSwgMSAocHJvbGVwdGljKS4gKi8K
PiAgICB1bnNpZ25lZCBkYXlzOwo+ICAgIC8qIFNlY29uZHMgaW50byBjdXJyZW50IGRheS4gICov
Cj4gICAgdW5zaWduZWQgc2Vjc19pbl9kYXk7Cj4gKyAgLyogVHJhY2tzIHdoZXRoZXIgdGhpcyBp
cyBhIGxlYXAgeWVhci4gKi8KPiArICBib29sIGJpc2V4dGlsZTsKPgo+ICAgIC8qIFRyYW5zZm9y
bSBDIGRpdmlzaW9ucyBhbmQgbW9kdWxvcyB0byBtYXRoZW1hdGljYWwgb25lcyAqLwo+ICAgIGlm
IChuaXggPCAwKQo+IEBAIC05MiwyNyArOTcsNjMgQEAgZ3J1Yl91bml4dGltZTJkYXRldGltZSAo
Z3J1Yl9pbnQ2NF90IG5peCwgc3RydWN0IGdydWJfZGF0ZXRpbWUgKmRhdGV0aW1lKQo+ICAgICAg
ZGF5c19lcG9jaCA9IGdydWJfZGl2bW9kNjQgKG5peCwgU0VDUEVSREFZLCBOVUxMKTsKPgo+ICAg
IHNlY3NfaW5fZGF5ID0gbml4IC0gZGF5c19lcG9jaCAqIFNFQ1BFUkRBWTsKPiAtICBkYXlzID0g
ZGF5c19lcG9jaCArIDY5ICogREFZU1BFUllFQVIgKyAxNzsKPiArICAvKgo+ICsgICAqIDE5NzAg
aXMgVW5peCBFcG9jaC4gQWRqdXN0IHRvIGEgeWVhciAxIGVwb2NoOgo+ICsgICAqICBMZWFwIHll
YXIgbG9naWM6Cj4gKyAgICogICAtIFllYXJzIGV2ZW5seSBkaXZpc2libGUgYnkgNDAwIGFyZSBs
ZWFwIHllYXJzCj4gKyAgICogICAtIE90aGVyd2lzZSwgaWYgZGl2aXNpYmxlIGJ5IDEwMCBhcmUg
bm90IGxlYXAgeWVhcnMKPiArICAgKiAgIC0gT3RoZXJ3aXNlLCBpZiBkaXZpc2libGUgYnkgNCBh
cmUgbGVhcCB5ZWFycwo+ICsgICAqICBUaGVyZSBhcmUgZm91ciA0MDAteWVhciBwZXJpb2RzICgx
NjAwIHllYXJzIHdvcnRoIG9mIGRheXMgd2l0aCBsZWFwIGRheXMpCj4gKyAgICogIFRoZXJlIGFy
ZSB0aHJlZSAxMDAteWVhciBwZXJpb2RzIHdvcnRoIG9mIGxlYXAgZGF5cyAoMyoyNCkKClBsZWFz
ZSBtb3ZlIHRoaXMgbGluZSBvbmUgbGluZSBiZWxvdy4uLgoKPiArICAgKiAgVGhlcmUgYXJlIDM2
OSB5ZWFycyBpbiBhZGRpdGlvbiB0byB0aGUgZm91ciA0MDAgeWVhciBwZXJpb2RzCj4gKyAgICog
IFRoZXJlIGFyZSAxNyBsZWFwIGRheXMgaW4gNjkgeWVhcnMgKGJleW9uZCB0aGUgdGhyZWUgMTAw
IHllYXIgcGVyaW9kcykKPiArICAgKi8KPiArICBkYXlzID0gZGF5c19lcG9jaCArIDM2OSAqIERB
WVNQRVJZRUFSICsgMTcgKyAyNCAqIDMgKyA0ICogREFZU1BFUjQwMFlFQVJTOwoKZGF5cyA9IDQg
KiBEQVlTUEVSNDAwWUVBUlMgKyAzNjkgKiBEQVlTUEVSWUVBUiArIDMgKiAyNCArIDE3ICsgZGF5
c19lcG9jaDsKClRoZW4gaXQgaXMgbW9yZSByZWFkYWJsZS4uLgoKSWYgeW91IGZpeCBhbGwgdGhl
c2UgbWlub3IgaXNzdWVzIHlvdSBjYW4gYWRkIG15IFJCLi4uCgpEYW5pZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
