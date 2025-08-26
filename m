Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73D3DCA0EFA
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 15:27:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqvYm-0002mH-Cg; Tue, 26 Aug 2025 11:26:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqvYV-0002eJ-5Q
 for grub-devel@gnu.org; Tue, 26 Aug 2025 11:25:55 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqvYH-0006y5-HQ
 for grub-devel@gnu.org; Tue, 26 Aug 2025 11:25:48 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57QFC4Hh010484;
 Tue, 26 Aug 2025 15:25:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=A7oS3O5FgIPBZ4NTZf
 QG08huwwWW8wVjjZpr4fsoEI8=; b=btrIPrSAh5fT/EAk516jiROMqeYb18RBry
 eUbAAQRAsmJbsSO6K0W0YwPJpjk+4JAq+wELZEdB/FkxUs94ySBIiT98GB2YWqPT
 NYs8s8AvOUVEqx1jhetHeDYQ3HYUUSk6Fix/rO0rFN9khrpRUwtQ2NmpUkI6+tVO
 cigLAYLul/SCHapEpIbxz4mbzCp+g85BbjvVgwN8QDCWMtMiLf1PQmLUSrROhJ3g
 Bmr634ebBC+x+LQV7goxgVe2Zk+PhjmbZwAixYZdmuvSTT+9RBgALfplQLis3cR5
 pzp0tDoqhBQ4gwZFMdaXtDl7YLgvCLaILYXTfkkaRNmUmolBVhCg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q5pt4sp3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Aug 2025 15:25:21 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57QFG8iX012230; Tue, 26 Aug 2025 15:25:21 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12on2059.outbound.protection.outlook.com [40.107.244.59])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48q439ndp5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Aug 2025 15:25:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TRnyhTdttYUw7MUyLDdUFoswEDUAALBvHvkRJA9Zue/eNicf/RFzcXN138tRjBivqA/BZgRsDBkMpZ2QuHPfEr83wX+AS0i9VOAzK5wtGNF++gJxyhDlp5v9k8A+OTXDFSe0eDTJXAqvURV0vnPtam7YO/nHxEfWI22qsm4DXFTuvmEq2HuUo+mOrt4eOiprobtCVO0V1phdVuoHB9dHCwZn4Arwicq/pYhlju+VuTdiJT3cUGe7LAf0rsNBTtyHqM3xhlIpOHlbm7Qk3A/q0cyl1JnaIE5PSERtle4HJhfdjRMsBXYjZUEmEoATteS7KCHaUyTFnM67sYIwOTdteg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A7oS3O5FgIPBZ4NTZfQG08huwwWW8wVjjZpr4fsoEI8=;
 b=FldJ56lfDg3+p+OTMDyh4j6gf1YqhDS4FcB2dea09vHcUrd6N6TYQSgpzoGriEFZuE/tETgi/vtvfjKdDJTPxAVBTJiAT3nCCs2b5zOzRKeJmOBkhIN1jvPKktFuJYg2CIdKx1rRi48ftNVV+EhTsdZs75mXqbM48c+k4236xoAaHxvcFYeIP/9vY12376piURpSD14tobsbtKVrMvkiRMtVV2ostIKlA8nAmVmsOp65JMj3qMfFzdQKIOVEnXK0GrB0q7rQMfXELcjLj10C7qGmGT9LhZqR/PMwsWij+DGYUgCKysYAMBUPuEeDR5Mj/Du0rUhmaHOrPYmolQij8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A7oS3O5FgIPBZ4NTZfQG08huwwWW8wVjjZpr4fsoEI8=;
 b=yDCAZeytT+e1G1Eee16Vl7wMXP+vl2j9AhfcsiSSvIFarLgt70iE2HEG9bjI5KRllp5OiRMFeh5H9yna3wsCSbOsJjdrbFO0pY516xXgBDIYQ7SkI7aStm/hGkPBNWvk4oDemoKxesBHCrPlilqLMxGLjulb+m80EhnV30xp6kA=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CH2PR10MB4264.namprd10.prod.outlook.com (2603:10b6:610:aa::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9073.13; Tue, 26 Aug
 2025 15:25:17 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Tue, 26 Aug 2025
 15:25:17 +0000
Date: Tue, 26 Aug 2025 17:25:11 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v4 2/2] date_unit_test: test dates outside of 32-bit unix
 range
Message-ID: <aK3R1638IEh07kVk@tomti.i.net-space.pl>
References: <20250826031738.86977-1-adhamilt@gmail.com>
 <20250826031738.86977-3-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250826031738.86977-3-adhamilt@gmail.com>
X-ClientProxiedBy: WA2P291CA0042.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::14) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CH2PR10MB4264:EE_
X-MS-Office365-Filtering-Correlation-Id: 100810c1-70bc-4011-d887-08dde4b4c2e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?7lGpdB3uMVd7Pv9Cb9dZF0uByRr1n0HmEWRp878fqM1XYbyjZvggYHYnME/4?=
 =?us-ascii?Q?cadGYwOZM6Dw0/1eS1QBgcWC06WPee2/C08s03CQ+Ptw7Tn8J4lDuM42Sb8f?=
 =?us-ascii?Q?jj6gxzinZO+8sBqLWrODfnbjYzHl08v9enUDdFIv/udSPL3dfzlX5IKHVBZH?=
 =?us-ascii?Q?ngjJ01u5IzBAaClmDeUqvIL2gDSZa/gJc8jp0jEyUCAJALrpDSeRStMMMxnF?=
 =?us-ascii?Q?negn4wthtazU/AYT1hoCLnKehEYjI84s1tSZCeylCkAUaLIwh8u7yV0ixUvM?=
 =?us-ascii?Q?GqV9ZDB4OBkOdx0A/LxCdm29icK7MWSZGHIjPC8uXLRrWH2qj20xiHRiXJ92?=
 =?us-ascii?Q?Grqytq5TXmWx8G7OI5XuR8SEwnW4DDPmFowxOc4+HOi9nzBSsl8pD3QIGIEF?=
 =?us-ascii?Q?aY89JLVPG16ATxy03T+ven7QWjcjuYK5IeuIDwsoadrn1STIO0ZMO//VYyOF?=
 =?us-ascii?Q?BAbKxNIjnJoLaVR4kLvDiovDZTl7+5b/VuupzBajhUCt9OFyl8Cl7Xzfm+3C?=
 =?us-ascii?Q?FoHHjSVY3Ui2dxtbxAsvyXAL/fiTARKDSE2oozME7K+QL1WeqOGrjIAW1nZe?=
 =?us-ascii?Q?nuQvGiWBrZKI+ryq/yiZ2WNJgI3/zlzUVO+wCYfzK0s22L3KdNKetrKuKdZs?=
 =?us-ascii?Q?Ghtr3x0jJzYqNdbty1mgD663nbtpJdrQWWJyrtQ9SSVtAOYc+dmoKSuJtzWd?=
 =?us-ascii?Q?NXPhKGoHGv9S1x2kfusz8dvK5IEqAvb0i2vGicIU57Zpy5jkA9zpAu8Lw8v7?=
 =?us-ascii?Q?5OkPUXNiS9PEGhs4zXf6sViOeQGDI3xNve7VdrDT876U9qkWXU5JTlAjDieW?=
 =?us-ascii?Q?xQxYFLYYiL+guJrgN1LkFU3IWHptWGHZ85J7kdFvGP/MD4pDijG4m3eNoPk8?=
 =?us-ascii?Q?P5hZomWM5Z2hSQ0QNqqgc9RBnFjYqV3I5NdfAiXomik4MIX4fpCSZ8GadRmr?=
 =?us-ascii?Q?b+lAtJeWrE1SfLKJgJXcA/PGeY/YNzCyL4dJo3zn3ZY5pqygqkv2H1xO8oEz?=
 =?us-ascii?Q?OVuyf5VoHlEZB3D0Bc5duy73olO5iPONfldE+BszFjPcT7FTBEmUumGEgLEn?=
 =?us-ascii?Q?g3c5DMQfGUingjc2V3M0UVn3b4Wf3z8N2uQgCAjbd/uzmbZt90svxgWOEFRt?=
 =?us-ascii?Q?jFJMYrUQJHd+9uhUeHYgDwaElrZPvs8ay0fYN5OULG2ncLxAGKWCfL+RjWuq?=
 =?us-ascii?Q?uEXT07eBk6bw8bNGfw38sRiSedL+sWBP7N80PHAo37cy/A2gJ6eGTqT4sD+/?=
 =?us-ascii?Q?gGwXUUYJ6VZ7zixzw8m/kuW6g+zBVe0kQh3+NDM60zWtcXfrUkpmKgQZZvLW?=
 =?us-ascii?Q?8H3tI+mgKGr801ZFogbZE/NwUKPLjvMyUsTu9iDS44QT8nQKx/o+7j+vGjt0?=
 =?us-ascii?Q?0LFxP3I3i2xWshM5ZoVLvi9yMJYtBkVoQw3Aip0jvUCny4E6wHPf7c2mFcKO?=
 =?us-ascii?Q?ankboCeC9ls=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?y0m6I2/hrGfwr488uHNazVF/1TpmOLr46aiv3sYubFaOjCdU+zzsiPhbZ6oP?=
 =?us-ascii?Q?u5BX4O8z6NPRNc7yvhWbXvfMCJaoLa3EohqRZHrIlW5tiwrSkbQIiwZV9q9i?=
 =?us-ascii?Q?j4gLW4x0+Pvat3526zvbRC+I1xAU+ZXL414Enk2rLXCMAMsiEcApjNjWmyGi?=
 =?us-ascii?Q?VgAXpOuJa93GOP3hTNZCdlxAYJvx/cGHsLBrxlVo3IIZqdVyW83kiVQ4cM5r?=
 =?us-ascii?Q?iILT8UoX6ue8QwEGPZwxkqhS3U9vf1INNBr6NZ586GyT5Bh3ki0N7F4MX0c7?=
 =?us-ascii?Q?rFqkMpsEUHPE0AEXFH1g5bs3JR8SWexUM9CrJ9wIVQ2THF0QoGtjtrW1Uzbq?=
 =?us-ascii?Q?ySkbyAmvR8og3NrnsgnsGDARNt8vzvknprXYYQm7nKnYxrPdAw3tfbjUoRl1?=
 =?us-ascii?Q?xfD+MmR/vElb6hTfyoRwPewGHAq1D3UAoCR8r288bdYELX1+P95PcRrxcNsq?=
 =?us-ascii?Q?u8vyAXo8G3qaRzMEOfrIjwQq6RATWt8NpXnn4H6UBOa0cMETT05uFByvn8E4?=
 =?us-ascii?Q?s3xwZAevS3VJP2CqNH+ODFkaglYdh6faWwz9IPNtNu2b29Jv8HF5+RhohcfQ?=
 =?us-ascii?Q?9t2hY6ek4B4U9i/0bGtiLbXQaWBwxDdYrnngtZN66YO4D6mK0LcbRh4aKFnB?=
 =?us-ascii?Q?XUSCuXzePgSyOPXzPW/juJMUGiw3Sdg0XqtEy7dlVOwSTpK8bp73pdixk+1/?=
 =?us-ascii?Q?S/FkntTDYsO+F2L9QauqdJaN32rufWuZMCAeiek+5aDUtUUGUhNpZenW5tpj?=
 =?us-ascii?Q?NXBir0HyZTbzgIVKhXI+aM+EYSWpFJAXFaiyzV2HNY8nGF2fhfTcanXNa5pI?=
 =?us-ascii?Q?vLYx3VkXfZkCrQgUcognOSNA5fb2QMwTKK+wm2sMcUVBGJbqR+YGAjyj7wTw?=
 =?us-ascii?Q?W4GlXszhAgig8nSgp8hErILy3gT+CWh8LoJHfXvT8DHNo+UUwavokBSzgWPs?=
 =?us-ascii?Q?9EK375wTVnSV8xt7GR82bQSjCwA+AGuYGo71qrI4DiLJGKzoJSRtygcPGl8c?=
 =?us-ascii?Q?pHw/7NQJZ/I+q+kTdNr3NTj8uUhuP+oX92hXoU/L4N37EMrqtfIX+gFIr14c?=
 =?us-ascii?Q?RG91yccwIe5vuHFPVKy5eXb+boT9NpcMWK5+vEbhxPOBZqmtl69attOXYbx2?=
 =?us-ascii?Q?hs4aDlQh3r/+hGF1d++soUW2b/16wMAN51XOvLO2M3SlXX8RseH6+3O71bqn?=
 =?us-ascii?Q?vFjWsGyYq0T4XRnTDQt8boo1aO46ZeVjrPxUKk7Dp6wjw/0wCCKyDL+0Nd9c?=
 =?us-ascii?Q?sgfkL3aN13X2+lnhqHn/t9cTwfd1eaJ2a/VFYTKFyCd8UiCrglUC9uhp8b53?=
 =?us-ascii?Q?TnpS1JcssNWAucmMkhsJbcrJQ0IGhhjBD+VBY4h6KETDe3LDI5PISEJVTX/H?=
 =?us-ascii?Q?BbdRzwKeMj3kAqtnSbsi+rHZTdBK2gjs5aZ+iYbugCQcvefRlwLxZSsbUC07?=
 =?us-ascii?Q?gnGU9oR0hjF9uw+ytegj371npXqaGx/FhqL6l4X6Ygt8/fFoWYq4lHwTM1N8?=
 =?us-ascii?Q?g1hrPAGNiWaeIEAS5jBhEMbmZVSR2OlxJFAiN+9KwTM00Ad+0gAbFoIrhUIY?=
 =?us-ascii?Q?CeoROMsAL6OUFI59rarTSlSPX3ttzclZ20JhGKw+?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: WbUeU8WE6nCkbBGyiAI8O6qUe/fWGTXqbKF3QeAot+a8xFVlwaY4ks6az3k3zDcOcOIs01uuXb7ahhln0pDyyjrYGLABDppkS0u2H3Pc54fqR2qTSVatD0wNw2gRCRUy+WtHDdKlx8g8ZmDzfC0I9whItGXyihHEovkCvUeygVxyJhAwtmxhBmavjSq+In+gWoLpSSjR1xJA2rlU3ZOPLoMyujR5krV0TmgvjRYemIY8OK1mxaLEH73eKjhmj6cmIQznFErp7TK7zexXGdeKYDq5eXsPOxALbPy7UMoAse1cZ8pzeN6ZRQMh0vyCgkNI7U5RvKttmUBMxjSXssDl//wqaMvgqIaDW7YrPU7l46jglOXaaEac7cnkLS2eBSF96QufA7tsWKLRNNKnjTia/QRtg8X9EKEnmn/8znIyC1vepSuKaiiJlv9v7izN81a9x20RHRTF/3/JIRuhwbYiG2kTT8wIl+lgVY01if/RrbwVE6qFS+dvy7E3rKzuz9bffdoztIv/UiYvG5LmuscZAJDOKt/5NiVfBafCyyO8e4JsVJYW+WA4y23kU3Qu6WjqWhOKNbQztGvgo5Tdn/Ez4MNOOVRdyJg5tA8YE6I3rAw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 100810c1-70bc-4011-d887-08dde4b4c2e3
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Aug 2025 15:25:17.2492 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HUbgt9HpqRu4+Qdli6qSS5RgsBidEWGgh2g2Jv6QfrNvjZBRmOafhjsILnfgoPankkNlqMwD6SwS3fm045/gaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR10MB4264
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-26_02,2025-08-26_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 malwarescore=0 bulkscore=0
 adultscore=0 mlxlogscore=999 spamscore=0 phishscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2508110000
 definitions=main-2508260135
X-Proofpoint-ORIG-GUID: 7tpBPHQkX85QlKdwvwA2Tx7p2ZuT-dC3
X-Proofpoint-GUID: 7tpBPHQkX85QlKdwvwA2Tx7p2ZuT-dC3
X-Authority-Analysis: v=2.4 cv=EcXIQOmC c=1 sm=1 tr=0 ts=68add1e1 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=pGLkceISAAAA:8 a=osDMEZQV0ej2Qu8LUagA:9
 a=CjuIK1q_8ugA:10 cc=ntf awl=host:12069
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAzMCBTYWx0ZWRfX0OO8NLK/FX/W
 lock480kH617Ov0T6fomQkBxubZCNVqpis6pcuq06iUaXgOmJs1ZhQS6+psKAM2BPb7uVwRv9N+
 nYjLQWwT4zKetoB/FIxjYiV7hDgYSi5LQZCT1+YnevUy0eUZq/nEON92ClKxgZs/GkGgZ4NfVG2
 ln6syMh/tR5M/n/rOVxtHcQZQckYgThcb7Nr/97az14r1RTeeyLkf0L8AppFzMm9fTMhIG+Hug/
 EmqyE6WMmC96xb8bQfIiiOTfT3e6VF6VCTAYLW9rCzpoX8K9gUjbVVmeX0NOP/vzrCz+9l/3u3N
 7C0N2OXeV20f6i+skY5Vf6ZB2MpD7MD1HKASMOIvs4FFN82c+xv45D5CQlX52Hun4rW8YqBbM78
 3oBSH52haqLyA7sfUhHXngmAvWAn1Q==
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 masayuki.moriyama@miraclelinux.com, andrea.biardi@viavisolutions.com,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBBdWcgMjUsIDIwMjUgYXQgMTA6MTc6MzhQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEFkZCB0ZXN0cyBvdXRzaWRlIHRoZSBkYXRlIHJhbmdlIHBvc3NpYmxlIHdpdGgg
MzItYml0IHRpbWUKPiBjYWxjdWxhdGlvbi4KPgo+IFNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNl
cmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1p
bHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgo+IC0tLQo+ICB0ZXN0cy9kYXRlX3VuaXRfdGVzdC5j
IHwgNDQgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tCj4gIDEgZmls
ZSBjaGFuZ2VkLCAzNSBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdp
dCBhL3Rlc3RzL2RhdGVfdW5pdF90ZXN0LmMgYi90ZXN0cy9kYXRlX3VuaXRfdGVzdC5jCj4gaW5k
ZXggOTk3NzRmMTk5Li5hZWMzZGMzZTQgMTAwNjQ0Cj4gLS0tIGEvdGVzdHMvZGF0ZV91bml0X3Rl
c3QuYwo+ICsrKyBiL3Rlc3RzL2RhdGVfdW5pdF90ZXN0LmMKPiBAQCAtMjUsMTIgKzI1LDEzIEBA
Cj4gICNpbmNsdWRlIDxncnViL3Rlc3QuaD4KPgo+ICBzdGF0aWMgdm9pZAo+IC1kYXRlX3Rlc3Qg
KGdydWJfaW50MzJfdCB2KQo+ICtkYXRlX3Rlc3QgKGdydWJfaW50NjRfdCB2KQo+ICB7Cj4gICAg
c3RydWN0IGdydWJfZGF0ZXRpbWUgZHQ7Cj4gICAgdGltZV90IHQgPSB2Owo+ICAgIHN0cnVjdCB0
bSAqZzsKPiAgICBpbnQgdzsKPiArICBncnViX2ludDY0X3QgYmFjayA9IDA7Cj4KPiAgICBnID0g
Z210aW1lICgmdCk7Cj4KPiBAQCAtMzgsMjggKzM5LDQxIEBAIGRhdGVfdGVzdCAoZ3J1Yl9pbnQz
Ml90IHYpCj4KPiAgICB3ID0gZ3J1Yl9nZXRfd2Vla2RheSAoJmR0KTsKPgo+IC0gIGdydWJfdGVz
dF9hc3NlcnQgKGctPnRtX3NlYyA9PSBkdC5zZWNvbmQsICJ0aW1lICVkIGJhZCBzZWNvbmQ6ICVk
IHZzICVkIiwgdiwKPiArICBncnViX2RhdGV0aW1lMnVuaXh0aW1lICgmZHQsICZiYWNrKTsKPiAr
Cj4gKyAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fc2VjID09IGR0LnNlY29uZCwgInRpbWUgJWxs
ZCBiYWQgc2Vjb25kOiAlZCB2cyAlZCIsIChsb25nIGxvbmcpIHYsCj4gIAkJICAgIGctPnRtX3Nl
YywgZHQuc2Vjb25kKTsKPiAtICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV9taW4gPT0gZHQubWlu
dXRlLCAidGltZSAlZCBiYWQgbWludXRlOiAlZCB2cyAlZCIsIHYsCj4gKyAgZ3J1Yl90ZXN0X2Fz
c2VydCAoZy0+dG1fbWluID09IGR0Lm1pbnV0ZSwgInRpbWUgJWxsZCBiYWQgbWludXRlOiAlZCB2
cyAlZCIsIChsb25nIGxvbmcpIHYsCj4gIAkJICAgIGctPnRtX21pbiwgZHQubWludXRlKTsKPiAt
ICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV9ob3VyID09IGR0LmhvdXIsICJ0aW1lICVkIGJhZCBo
b3VyOiAlZCB2cyAlZCIsIHYsCj4gKyAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1faG91ciA9PSBk
dC5ob3VyLCAidGltZSAlbGxkIGJhZCBob3VyOiAlZCB2cyAlZCIsIChsb25nIGxvbmcpIHYsCj4g
IAkJICAgIGctPnRtX2hvdXIsIGR0LmhvdXIpOwo+IC0gIGdydWJfdGVzdF9hc3NlcnQgKGctPnRt
X21kYXkgPT0gZHQuZGF5LCAidGltZSAlZCBiYWQgZGF5OiAlZCB2cyAlZCIsIHYsCj4gKyAgZ3J1
Yl90ZXN0X2Fzc2VydCAoZy0+dG1fbWRheSA9PSBkdC5kYXksICJ0aW1lICVsbGQgYmFkIGRheTog
JWQgdnMgJWQiLCAobG9uZyBsb25nKSB2LAo+ICAJCSAgICBnLT50bV9tZGF5LCBkdC5kYXkpOwo+
IC0gIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX21vbiArIDEgPT0gZHQubW9udGgsICJ0aW1lICVk
IGJhZCBtb250aDogJWQgdnMgJWQiLCB2LAo+ICsgIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX21v
biArIDEgPT0gZHQubW9udGgsICJ0aW1lICVsbGQgYmFkIG1vbnRoOiAlZCB2cyAlZCIsKGxvbmcg
bG9uZykgdiwKPiAgCQkgICAgZy0+dG1fbW9uICsgMSwgZHQubW9udGgpOwo+ICAgIGdydWJfdGVz
dF9hc3NlcnQgKGctPnRtX3llYXIgKyAxOTAwID09IGR0LnllYXIsCj4gLQkJICAgICJ0aW1lICVk
IGJhZCB5ZWFyOiAlZCB2cyAlZCIsIHYsCj4gKyAgICAgICAgICAgICAgICAgICAidGltZSAlbGxk
IGJhZCB5ZWFyOiAlZCB2cyAlZCIsIChsb25nIGxvbmcpIHYsCj4gIAkJICAgIGctPnRtX3llYXIg
KyAxOTAwLCBkdC55ZWFyKTsKPiAtICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV93ZGF5ID09IHcs
ICJ0aW1lICVkIGJhZCB3ZWVrIGRheTogJWQgdnMgJWQiLCB2LAo+ICsgIGdydWJfdGVzdF9hc3Nl
cnQgKGctPnRtX3dkYXkgPT0gdywgInRpbWUgJWxsZCBiYWQgd2VlayBkYXk6ICVkIHZzICVkIiwg
KGxvbmcgbG9uZykgdiwKPiAgCQkgICAgZy0+dG1fd2RheSwgdyk7Cj4gKyAgZ3J1Yl90ZXN0X2Fz
c2VydCAoYmFjayA9PSB2LCAidGltZSAlbGxkIGJhZCBiYWNrIHRyYW5zZm9ybTogJWxsZCIsIChs
b25nIGxvbmcpIHYsCj4gKyAgICAgICAgICAgICAgICAgICAobG9uZyBsb25nKSBiYWNrKTsKPiAg
fQo+Cj4gIHN0YXRpYyB2b2lkCj4gIGRhdGVfdGVzdF9pdGVyICh2b2lkKQo+ICB7Cj4gLSAgZ3J1
Yl9pbnQzMl90IHRlc3RzW10gPSB7IC0xLCAwLCArMSwgLTIxMzMxNTYyNTUsIEdSVUJfSU5UMzJf
TUlOLAo+ICsgIGdydWJfaW50MzJfdCB0ZXN0c1tdID0geyAtMSwgMCwgKzEsIDk3ODIyNDU1Miwg
LTIxMzMxNTYyNTUsIC0yMTEwMDk0MzIxLCBHUlVCX0lOVDMyX01JTiwKPiAgCQkJICAgR1JVQl9J
TlQzMl9NQVggfTsKCkkgdGhpbmsgInRlc3RzIiBhcnJheSB1cGRhdGUgYmVncyBmb3IgYSBjb21t
ZW50IGhlcmUgYW5kIGEgYmx1cmIgaW4gdGhlCmNvbW1pdCBtZXNzYWdlLgoKPiArICAvKgo+ICsg
ICAqIFRlc3Qgc2V2ZXJhbCBrbm93biBVTklYIHRpbWVzdGFtcHMgb3V0c2lkZSAzMi1iaXQgdGlt
ZToKPiArICAgKiAgIDEuIDU3NzQ5NjUyMDA6ICAyMTUyLTEyLTMxIDIxOjAwOjAwICAtIExlYXAg
eWVhcgo+ICsgICAqICAgMi4gNDEwODcwMDcyNTogIDIxMDAtMDMtMTQgMDk6NDU6MjUgIC0gTm90
IGEgbGVhcCB5ZWFyCj4gKyAgICogICAzLiAtNTAyOTE3OTc5MjogMTgxMC0wOC0xOSAyMTozNjo0
OCAgLSBOb3QgYSBsZWFwIHllYXIKPiArICAgKi8KPiArICBncnViX2ludDY0X3QgdGVzdHM2NFtd
ID0geyAoZ3J1Yl9pbnQ2NF90KSA1Nzc0OTY1MjAwLAo+ICsgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIChncnViX2ludDY0X3QpIDQxMDg3MDA3MjUsCj4gKyAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgKGdydWJfaW50NjRfdCkgLTUwMjkxNzk3OTIgfTsKPiAgICB1bnNpZ25lZCBpOwo+
Cj4gICAgZm9yIChpID0gMDsgaSA8IEFSUkFZX1NJWkUgKHRlc3RzKTsgaSsrKQo+IEBAIC03MSw2
ICs4NSwxOCBAQCBkYXRlX3Rlc3RfaXRlciAodm9pZCkKPiAgICAgICAgZGF0ZV90ZXN0ICh4KTsK
PiAgICAgICAgZGF0ZV90ZXN0ICgteCk7Cj4gICAgICB9Cj4gKwo+ICsgIGlmIChzaXplb2YgKHRp
bWVfdCkgPiA0KQo+ICsgICAgewo+ICsgICAgICBmb3IgKGkgPSAwOyBpIDwgQVJSQVlfU0laRSAo
dGVzdHM2NCk7IGkrKykKPiArICAgICAgICBkYXRlX3Rlc3QgKHRlc3RzNjRbaV0pOwo+ICsgICAg
ICBmb3IgKGkgPSAwOyBpIDwgMTAwMDAwMDA7IGkrKykKPiArICAgICAgICB7Cj4gKyAgICAgICAg
ICAvKiBSYW5nZXMgZnJvbSAwMDY0IHRvIDY4NjkuICovCgpUaGlzICJSYW5nZXMiIGlzIHN0aWxs
IG5vdCBleHBsYWluZWQuCgo+ICsgICAgICAgICAgZ3J1Yl9pbnQ2NF90IHggPSByYW5kICgpICsg
KHJhbmQgKCkgJSAxMDAgLSAyOCkgKiAoZ3J1Yl91aW50NjRfdCkgR1JVQl9JTlQzMl9NQVg7CgpX
aGVyZSAxMDAgYW5kIDI4IGNvbWUgZnJvbT8KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
