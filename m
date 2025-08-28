Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 424F2C8303F
	for <grub-devel@archiver.kernel.org>; Thu, 28 Aug 2025 14:03:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1urdD5-0002dy-PT; Thu, 28 Aug 2025 10:02:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1urdCM-0002K4-WF
 for grub-devel@gnu.org; Thu, 28 Aug 2025 10:01:55 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1urdCH-0002WZ-B7
 for grub-devel@gnu.org; Thu, 28 Aug 2025 10:01:54 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57SCiqrA000661;
 Thu, 28 Aug 2025 14:01:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=k8DZ54oCevhQp001Lm
 05IdqRafkWrqQX1RGCXyX4ErU=; b=VsQszHLKlkT2+TsK7BBcXpvGD+fdS5rYKv
 ZPogU2aXrqIfCWJ0NxpebCkJ0KWGvVrNcHr73zeMzw3/t7vaPzQKcXe5Nc9qlNGU
 qTb6H/up8rNOgk3JVLaMJEyHu9wJlt8a+4MM1LmJYH98H2F/DEKr16EfJCW6GL76
 ED/CKQmtH0ATbR0dSJBaId1GBw69bURIpnArsEsbq5ze4oO7/IrVq5k1Klkvepxq
 fuxHZPAXK6FK0LUQkbqYpPbcX4+1qg+C0H4VIBi59c1/nf296MXea+xiMguubdUN
 Un8siWhnnuoSH+i21NvZx1n5lyzR2l0W1gF0PO29nRcQxn0lOUeg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q48ernwk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 28 Aug 2025 14:01:37 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57SD2UND014626; Thu, 28 Aug 2025 14:01:36 GMT
Received: from nam02-bn1-obe.outbound.protection.outlook.com
 (mail-bn1nam02on2050.outbound.protection.outlook.com [40.107.212.50])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48q43bx3kc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 28 Aug 2025 14:01:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vvuIkgThi0+ruJqFv9H7zK/+qI3xU3bcUoGYmJPXXE6mfb1JwMUBDjh9JMjVQk2SVi+GlJZOdv6ZJSJM+tDYQjMc9DPTFb8TmBPso9VcKyEVRxXfOTX5cD1EO243dHsBsDEL9cLefJKa1z4GmPjp4WNVFp21vLtzxuSjIW8SXnanHyNgp0bHTifLkc5ZUP+jWsy+TXHggrBlhAvHU1iC+1qO4B9+hkuuyzl5JBD7wmBL6krD6QkdHMbi/PmNeToIIbJhBUBUy1Tdm4exrKV57psyFQMvoZWblqfSz3Ok1xHba2Uu/2haXH3nl1dOGvsmwpPtiOESEXB0pYwbZVLD/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k8DZ54oCevhQp001Lm05IdqRafkWrqQX1RGCXyX4ErU=;
 b=jY4f6faP1JuoLVz67ue9rQDfRSloUlsD73fIXc390mVyUGN5vQTfXpVoO9z5bz95Z5zE2zC4r3khOwABDj4JgUcdW1P6NhRW6gLCIuLv7wphmXYy5uyJYhm0/SZZsNN55kM9ADUibX5rjKpv3/v0r1MxXBAZhwXFk3GHXY1r3IXnyHRUOj2hM37KxSfYgNxLSnsgV4OxOvG2jcpvg6yd6qCu7BmLYe+t4p5KKzZteE/tQ9pfIwfgXnLoLc0UNJ9PL4BRA7Q7Iu0iYTcM/zz6yLJZfE0DeKrmesGYxm0k2DhQwY1BamaXbXTZHuDQTBLrb/zm6YwEzX8Qha7gaH7Fxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k8DZ54oCevhQp001Lm05IdqRafkWrqQX1RGCXyX4ErU=;
 b=W8P9m8w2uFMPS3mUrbbQAMlDUIjatyDLB0LfKIEG2Rok4NheY1+X0J4ZthhRMFhGPRbiw/ik55aSeYhuUOZfOLN1xy5tXkXuA0F29LLzeWMImZ4ox8/8obXz9d3ktysmm3j4tSxKVO+t7syhdQHUpBUV4+4NQXcqJcBRVvM48rA=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by BN0PR10MB5110.namprd10.prod.outlook.com (2603:10b6:408:114::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9031.25; Thu, 28 Aug
 2025 14:01:31 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Thu, 28 Aug 2025
 14:01:31 +0000
Date: Thu, 28 Aug 2025 16:01:27 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v6 0/2] Support dates outside of 1901..2038 range
Message-ID: <aLBhN3jkJzry0cwT@tomti.i.net-space.pl>
References: <20250827223214.31474-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250827223214.31474-1-adhamilt@gmail.com>
X-ClientProxiedBy: WA0P291CA0008.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::24) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|BN0PR10MB5110:EE_
X-MS-Office365-Filtering-Correlation-Id: 6cb7df8e-af62-43de-ffde-08dde63b640c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?kbbn7r5uomcn/4fe7z6K6opNbB1iiXjUS0nCBaKWMP8Wo/GvkLs2SkNUC9+h?=
 =?us-ascii?Q?FvpAugvlB1GS/U4xAkxnQnAIv6hPgeoxx7k1Ou4jf61nBWrDjxwSp2oZJImL?=
 =?us-ascii?Q?65z6lwl6XxsnZjI18PTQGp4iVJtFrIj4oYuBJ//hlZnMAVWDvju7WvIxjcrR?=
 =?us-ascii?Q?VoB8h3fw50g7j8dD6YN2ZmoNJ5HmemzGjZVfg6XFUXJ4UPOHuXIj4nELLKPO?=
 =?us-ascii?Q?v7f90WeENkZ20edLd42jLASgpFtkqqFy57gHABf5Pgl7jpEatgIuinOJnUZC?=
 =?us-ascii?Q?t+VRRIr1EX66lTfXN+5xRL+5p8UDabKffoB1jEL4hTB5eWuoxiwUz+WmwoB1?=
 =?us-ascii?Q?vyKVXp7lpJ5agSB3xzVzBZ8FkeqfMm+HC6tYxOs5DDyEBpIvGUVDmC68IpUo?=
 =?us-ascii?Q?buCCZDN48X2b/kOURRyfTkJJPTOWrivmjRV2n0d+204IzpJvkjyuRSoT2PfB?=
 =?us-ascii?Q?ucZWyJYu9KlYXg30o3vfZrgQl90comGfcSJW5iBXW5dgGgOklJME1P6cZPHC?=
 =?us-ascii?Q?AmCmuHRyqKxZpx0npVsQnvawtoeMhXyLJMyOW062I2bhbWSxG6iVw8VSNt5B?=
 =?us-ascii?Q?ST4cDe4i/nVqva46x7V/FY7DrXFMLgz4JguFDy273uvM6SNtGtEfnBNV5m+V?=
 =?us-ascii?Q?srhbWJnI8SqPupae4owaNXRqyKqdicdGdSw1DuW8z2xm+hxbIb8qJg9vIyQX?=
 =?us-ascii?Q?CBi29pLfgfbFQqPM5thJjeU0W1cNJmlJs843QCEWXynbNyuO9eNF3yc2qos8?=
 =?us-ascii?Q?IeB42fW5SXni6AvSfsDIaOdZBizV5NMI+XEt7iF0lGylG+kbPeFS9k8oabHL?=
 =?us-ascii?Q?7sL8X0r+IXDix+Lglyrkw3taUDSQQx9avNiWJDvpV5mQdO6qsTi+pUV3HVU/?=
 =?us-ascii?Q?LqGfZVgEaDnI9qtHKLkWUa23XaB/hGuZJGI8r6EnWbtpBO96NXzXwtOH4Tyo?=
 =?us-ascii?Q?tGYpqs1X2Lr7hY7qGF6Zx0AH6pi6d/M6GNbuPkMbU2/JzfIs+BSsGEvIGHns?=
 =?us-ascii?Q?yyX/G1MkPT9Uq7e3Bnq+ZPi09qPpvF5CDi9KvWZmhSJeaKXBvZmsFJS/fCsO?=
 =?us-ascii?Q?qjcSoO68ACRdLxPom88XceTO8Y/ZtyOqDFNKBp7+FMUhecYht7HcQ6uQe5tf?=
 =?us-ascii?Q?0yWzib8+f7Y86s7P/ecJEluySKDKwITI8RKK5mpDYj/JbKwYujc87dyPvE42?=
 =?us-ascii?Q?mR73bYLpWgew4SkGHXa5enlPFBWaVBy77FTxryYZumt56Z1TEBlZ+N0aT3OE?=
 =?us-ascii?Q?tvi5qKnzhiXerZt9IV6qHmNRXGsrYOW0hSMy/zRedjmbogGdMz8wttjp1FiX?=
 =?us-ascii?Q?EVDKwECcTG9xkKr+Q/qutHYoS4Iu+KTpg3eRnVPHw9H0pXBC7oltG0wutHsm?=
 =?us-ascii?Q?pBf4OJrPAMvIKGQzHFnC3pIfO9AmcjZvuqwrT8w+guJUvoPBH9DAaiHSla4l?=
 =?us-ascii?Q?Sdug+J4/lFU=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3grBllVAaCqOgW6pZ+MD0F2moeCpdzzhLGolDThy96JRRg4hPj9CHBH/jYhu?=
 =?us-ascii?Q?oC9NZ+h2X7xpUEEMh0jqcrsaq+dyS2CZTkZ2jYNtF8D6BNnfSZJLYNJQ5f50?=
 =?us-ascii?Q?AMmdpPk7NZ6hI4jm4p4Qe2wvn6/XK+958n3kRD7/x21XOdgx1liJc+FqnV/7?=
 =?us-ascii?Q?96rk2hOBDYTu4HgzFM9n3CkqpGGF43kPT1FkT8phi1EOOdjyoKWnoAQD/q1z?=
 =?us-ascii?Q?ALXV8nUsELhXHg4RYEPSrsM+vu2Hr/Z5Tf64bmek1QdPFUZwbcTrKzLVlEf8?=
 =?us-ascii?Q?ROCldQKaF1Jko+sFtKu2TpYIrsnNa86hteeQlEcojjOgG2QJ2nnxMCc6JyIp?=
 =?us-ascii?Q?7mO1gg5fe4o4SUwPvUIu6b85VOQmbcDgsJitdOms/TzG+WKb2Z/IriBfwrWG?=
 =?us-ascii?Q?lAGqFbBIvAGhSbRL1ii1YcMai677NedTjraut8XQQxdZFCtREa6tEfpT8CAs?=
 =?us-ascii?Q?ctZbZ4DHBqXNUqDAaA+k3UGvyXApRWHfcca5nxpabQLGfC1F5N4fkKc75ZcX?=
 =?us-ascii?Q?qT7LGpvMkkOxqxRjzzQMYGHUoBOmwCFD2fWSHw/RvKALzDsWPwoepOqBE/8s?=
 =?us-ascii?Q?CtV8XEyNM07OXxY1pHtL9N8i5iS9g0wG3AaMYEfxmye4Ft5rplJsxmBgusf9?=
 =?us-ascii?Q?o2jVC2IMhH0LcmUmUF03S2WtlnXOFFKKiqPV9d9t5+5liz1rL/WOlGoK2YlW?=
 =?us-ascii?Q?gUpN+YjaPU5RNxGdtStxQpxIVQ0Wks/rnr9TPX+ucaVvHHtlxxQz86jNfmU3?=
 =?us-ascii?Q?mo6JIH5Sq+Bq2u5evf9mMzA/hOt8rjqm/VSh+ZXhdO4YmcSWHzEXrhmg2pNq?=
 =?us-ascii?Q?9OAz13xz1JYkkPtREhQQEA2Rg/FJ6RmaSK0WYUqojrWvieY4Zsm4gfkL+Kk+?=
 =?us-ascii?Q?F0Yo8rSErAWjN+lOQarEDpvPRqZfPTfsQ+xWsdQeQMHFsLeBIAKem++ydLtp?=
 =?us-ascii?Q?q9ach1Zct+I+x9Pij0a0QunRz8X+Mwlcn31lfkpaFu6A5KzigswVwzJc5Z1t?=
 =?us-ascii?Q?7MDKjs52Si+z/Uv7ieck7rXuqp84tkygBfmKui83Svo2VvgA+FQmG4aGoNPg?=
 =?us-ascii?Q?LdnsvRmO05/lUNloB5hz/kTbMSzgnr+tIg0om+/Bt1+HQZC0WB7sQa8Q4Dix?=
 =?us-ascii?Q?qFq1VfgHj37LPAdtUDe04ARqwp9TXDvve/crrUHDSIPYcVzbFj/8ha46yTb2?=
 =?us-ascii?Q?e2v9JNxGbz01axYBgm3gHJsP6XmA/qg7TOxCI687G9RrwZpjY27qHQGSqG9m?=
 =?us-ascii?Q?byQRFrwxLMBGVPR7kRlQc9o6JCS6tR34WFE5P1FvK4qh7Nr62aZZfz6z6Vfu?=
 =?us-ascii?Q?Qy/iOmBS/XyJhSZduYddICuc2FxLCa6t6UpV8RTXGHBdvbODmKDbbe4cDFgI?=
 =?us-ascii?Q?JTH/gPQKWPOfmsOITV//n6Sv8qyhDbKLxmoYKNWcaSijM9cJYnWddQudZpp0?=
 =?us-ascii?Q?jzyfs11KNfWJ/OFkp+TUREjc12B2IABW3QNgAijqv17IqzNTtwNCvb13CsHJ?=
 =?us-ascii?Q?TxuTva8jaxXqp1mGE8n+hrd3cUiilkOYDZxxrr0U6nAL2XKPgwfRB2DqnvDg?=
 =?us-ascii?Q?wWTuU8Kn3IIATrfnooHTyQ9NKxktMhChGEta5jCJ?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: tQ1rHZNM2yLesDBZG8Wq9d6AqwIwr8thHtDnYuqLC6GJKLqxn99HQmYGEatnO7F28hccEyJDnVMl6vpnWHHrKrVB5nLipcRoXetS3Z8agew8hdnNow9fs0gqXCBo4oP/xLUBP2wcwEjBlJw7aGnkRdTAVXtTkm3drwYK1YA1oDjefw641zaKgXdl5jDEHUh+FWr7Kx3UTbNeOTjb1HLlRYvz3iZAd3rR3/ovdcOzGAPJUHqkonvjKceM6OF2xJQNuQp5x0V1mD52+dVi8hSYUb2Ijnb3Oeo763tmCKAp8MQqjfL0NMrYYhQ2R1p2Yyzh5dlHYJuq2eVpJZC6GfQTsMfSweDZYuv3easUdeizOuBDSfF76tHHdffM8OF29jgY486dcZn2P3YHiIM69YGrFj9klQ+cHwqHggR6DdRA/Tgdszx4AWQZFeHgMgAAHvKcRcEvI+q6D+TKfn8prsD9z0VLSEN1aXalVja+u9SBuCPnsqjXnHgBAYHdEDfUN8f5L5oRkoVBASqZ0+MbdbPZx/GMRurJgotKyov+dsN7dFFpyaQkvVElREKlq4RAozaIdSs0M6eic0FpqeMaMMTfIoISFkXUUvw1pLFsOsIsEB8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cb7df8e-af62-43de-ffde-08dde63b640c
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Aug 2025 14:01:31.6710 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5WiIYLHyIUFerclYEH9dmMw5oDPXoeol3Qj7BF3SB3i14icD0zBPraW3KH1+k+zCQALW7pVgiskkHfMG9iAldg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5110
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-28_04,2025-08-28_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxlogscore=999
 mlxscore=0 bulkscore=0 phishscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2508110000 definitions=main-2508280117
X-Proofpoint-GUID: jIn7uhgEWOAggf435-wtUm1Gtn7p09RL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAxNCBTYWx0ZWRfX4DVwDMuTKjug
 vUUhp+8bqjMZ03QT1rE1DFpkaYrWCAVYSD0DZ8pFwLUvcvVojrAm8ShzIWRBbT/NNzoYV3iJZ4u
 PEANpRDeQn3tWd6ZjmP1LEe5DMhUAuLq3rHTUUYsX9D6TMcRxNtiuZKxhd9TZ4ltJRb6fG3bAGD
 2k4y+6+MqyYmVhbRyGxWGLnlbvDyt/fIqkPQBCupRQrdAhzwdTcYa+5UZZ/+SCOkh0Fg5kK/+C4
 WxS+/R6l8NgVPEKsI4lAdyQcoeQtdgUsrUJ2cBfEOabWU9GCpzSTSbO4Pn4/kmzk5T3jlhO1ll1
 ipQJlYGGiKb48fXbR0TLGabcusG8N1IWVeXodDs7at3rbkX73xdyo7SfviTiX6odedYJtXLJE/+
 /VIVpL/ClmvTqso1QX720nPUATymOQ==
X-Authority-Analysis: v=2.4 cv=FtgF/3rq c=1 sm=1 tr=0 ts=68b06141 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117
 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=mDV3o1hIAAAA:8 a=KIROb2Re3LRabx0XbSoA:9
 a=CjuIK1q_8ugA:10 cc=ntf awl=host:13602
X-Proofpoint-ORIG-GUID: jIn7uhgEWOAggf435-wtUm1Gtn7p09RL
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

T24gV2VkLCBBdWcgMjcsIDIwMjUgYXQgMDU6MzI6MTJQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IFN1cHBvcnQgZGF0ZXMgb3V0c2lkZSBvZiAxOTAxLi4yMDM4Lgo+IEFkZCB0ZXN0
cyBmb3IgZGF0ZXMgb3V0c2lkZSB0aGlzIHJhbmdlLgo+IFZhc3QgbWFqb3JpdHkgb2YgdGhlIHdv
cmsgd2FzIGRvbmUgYnkgVmxhZGltaXIgU2VyYmluZW5rbwo+Cj4gRml4ZXM6IGh0dHBzOi8vc2F2
YW5uYWguZ251Lm9yZy9idWdzLz82Mzg5NAo+IEZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5v
cmcvYnVncy8/NjYzMDEKPgo+IFY1IC0+IFY2Ogo+IGRhdGV0aW1lLmM6Cj4gIE1vdmUgY29tbWVu
dCBsaW5lICJUaGVyZSBhcmUgdGhyZWUgMTAwLXllYXIgcGVyaW9kcyB3b3J0aCBvZiBsZWFwCj4g
ICBkYXlzICgzKjI0KSIgZG93biBvbmUgbGluZS4KPiAgQ2hhbmdlIG9yZGVyIG9mIHRlcm1zIGlu
ICdkYXlzJyBjYWxjdWxhdGlvbiB0byBiZSBtb3JlIHJlYWRhYmxlLgo+IGRhdGVfdW5pdF90ZXN0
LmM6Cj4gIENvcnJlY3QgY29tbWVudCB0byAiTGVhcCB5ZWFyLCBhZnRlciBGZWIiIGluc3RlYWQg
b2YgInByaW9yIHRvIEZlYiIKPiBBZGQgInJldmlld2VkIGJ5IiBmcm9tIERhbmllbCBLaXBlciBm
b3IgcGF0Y2hlcyB3aXRoIHBlcm1pc3Npb24uCj4KPiBWNCAtPiBWNToKPiBkYXRldGltZS5jIC8g
aDoKPiAgUmVuYW1lIHZhcmlhYmxlcyAiaXNfYmlzZXh0aWxlIiB0byAiYmlzZXh0aWxlIi4KPiAg
Q2hhbmdlIHNvbWUgYm9vbGVhbiBhc3NpZ25tZW50cyB0byB1c2UgdGVybmFyeSBvcGVyYXRvci4K
PiAgQ29tcGFyZSBib29sZWFucyB0byB0cnVlIGluc3RlYWQgb2YgY2hlY2tpbmcgImlmKGJvb2xl
YW4pIi4KPiBkYXRlX3VuaXRfdGVzdC5jOgo+ICBBZGQgYWRkaXRpb25hbCBjb21tZW50YXJ5IHRv
IHRoZSB0ZXN0cyBhcnJheSBmb3IgbWVhbmluZyBvZiBudW1iZXJzLgo+ICBSZXdvcmsgdGVzdCBy
YW5nZXMgdG8gY292ZXIgZnJvbSB5ZWFycyAwMDAxIHRvIDk5OTkgYW5kIGFkZCBzcGVjaWZpYwo+
ICBtaW4vbWF4IHRlc3RzIGZvciBtaW4gMDAwMSBkYXRlIGFuZCBtYXggOTk5OSBkYXRlLgo+Cj4g
VjMgLT4gVjQ6IEFkZCBhZGRpdGlvbmFsIGNvbW1lbnRhcnkgZm9yIGEgZmV3IG1hZ2ljIG51bWJl
cnMKPiAgYW5kIGZpeCBzb21lIGNvZGluZyBzdGFuZGFyZCBpc3N1ZXMuCj4KPiBWMiAtPiBWMzog
QWRkZWQgYWRkaXRpb25hbCBjb21tZW50YXJ5IHRvIGRhdGV0aW1lLmMgdG8gZGVzY3JpYmUKPiAg
dGhlIG9yaWdpbiBvZiBzb21lIG9mIHRoZSBudW1iZXJzIHVzZWQgaW4gY2FsY3VsYXRpb25zLgo+
Cj4gQW5kcmV3IEhhbWlsdG9uICgyKToKPiAgIGRhdGV0aW1lOiBTdXBwb3J0IGRhdGVzIG91dHNp
ZGUgb2YgMTkwMS4uMjAzOCByYW5nZQo+ICAgZGF0ZV91bml0X3Rlc3Q6IHRlc3QgZGF0ZXMgb3V0
c2lkZSBvZiAzMi1iaXQgdW5peCByYW5nZQoKTEdUTS4uLgoKVGhhbmsgeW91IGZvciB0YWtpbmcg
YSBzdGFiIGF0IGl0IQoKSSB3aWxsIHB1c2ggdGhpcyB0b2dldGhlciB3aXRoIG90aGVyIHBhdGNo
ZXMgbmV4dCB3ZWVrLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
