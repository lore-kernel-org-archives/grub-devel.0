Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5B037C87FCA
	for <grub-devel@archiver.kernel.org>; Fri,  1 Aug 2025 13:25:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhpkz-0000KE-Ro; Fri, 01 Aug 2025 09:25:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uhpLk-0008Mf-Vg
 for grub-devel@gnu.org; Fri, 01 Aug 2025 08:59:07 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uhpLi-0001db-MG
 for grub-devel@gnu.org; Fri, 01 Aug 2025 08:59:04 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 571BKZZP010947;
 Fri, 1 Aug 2025 12:58:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=AHLmvTH7nlPdHA9/HY
 AbpyhQCUebY5fM1ZSr/gkI4Jc=; b=S5Glucdon+IA0IuiEWusOzYZEjeRDAMHQH
 wUFk/aV/Rowp/J1PHpNWT8SHxybrn9j3gLK6M6QwrkOHmgeA8uC77vMA0GVcEFge
 BjoJ0gVKbLxIIF/FXlVUXyDllfl50bbzNP/hAkTWo3f+ZUCQqJqHeqCRj3ES84rn
 HrRFLCwXojxIXZ7KagbQpWpiBHKw55q/w6xTqzQsQzl/N2zjaeUZltM2hfC1L9F0
 a7fkIH0k03wWNm7oDuEA8Ggt/AnKxiJmhvYy6eZRCpelWMTnqirlgrcbmV3dCd7j
 XP9SXUdmf3uezTiF96TSlx6gzp0IrXIFC++Vso0WDrUBcJqkZ+Xw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 484qjwx91m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 01 Aug 2025 12:58:46 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 571CVaSW020481; Fri, 1 Aug 2025 12:58:45 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10on2069.outbound.protection.outlook.com [40.107.92.69])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 484nfm4sr7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 01 Aug 2025 12:58:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hfAc7q1U9C/nPK7sp3FYXvKDyuIkhPoO/ibqbUJozxVnS1rfXG5NZaw0EIkyEEgnfsIJS+4lIOrgkDOD6WByy64u/VYeOlhSVIGe1dJ+T54vJmJqCx596CNub/t4pGYeRwFZgAgqYaPrpEHlVrQ+N63MYSMOIT36B/etWplBr4Z6bvxiOFbqG74WRJLHwKFg+5h2sFTYsfoVZuXqRrDrBwTnH7GICpfdMMpkUGWpaBvsCSsEF4pAfmhPiH23fDMTqag/6r7SR8ykVvvxhGkk3WiAYTId8LeTVJjyECTUFBJ+nZcDyAleCdcGaXNNzz2NN57jQtd98Rmh25aJss4x7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AHLmvTH7nlPdHA9/HYAbpyhQCUebY5fM1ZSr/gkI4Jc=;
 b=Sv/o+hHtO2oNml0iSXp866cJnHJeyeca736CpA++JsxBzVU963osQ7Sd/BQuRV9GWZXz4w59mS50OnlS2/a7TfXK/JJJLpknZeGszWLsjMPYMoteEWwiVqm8bSN1cJImOHIrPx4j71qmauw1v9j/NYo+Hr6XalA0+hWTck+8L0V8knfZIV92qCIJqa/r6m7ScqliqiakOBRouIngbPz3IcNF9VSNh4xoyBW3UTyDn6EnQcUoIBm7+1uORAiXkzP9TILVvnwnEPAoI2e2jk4d4SyH4lZFictXEOUgSYhXzBtB5xeRREqVA6m7/xpIQwDjsqFDHBjbyH64EsJnQsZp4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AHLmvTH7nlPdHA9/HYAbpyhQCUebY5fM1ZSr/gkI4Jc=;
 b=cSTYgEqIeBPW6ZQinctBNFJXf6ct55hIAsXCTnC4sVhGF3l84OHL8ThEPErL5D/DiRYgKqJ4X/ApQIA1Z/FmpKXhiVNBUJKKSnbvIxBysT3k8sr1qh6iJm7wVKO17BSjtuQfIndrDM5sRH8JpdCRMDMEcOqH/lhMZHu9jx9hy5Q=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA2PR10MB4506.namprd10.prod.outlook.com (2603:10b6:806:111::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8989.17; Fri, 1 Aug
 2025 12:58:43 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8989.013; Fri, 1 Aug 2025
 12:58:42 +0000
Date: Fri, 1 Aug 2025 14:58:36 +0200
To: Alec Brown <alec.r.brown@oracle.com>
Subject: Re: [PATCH v5 1/5] kern/misc: Implement grub_strtok()
Message-ID: <aIy5/JI19k9floMw@tomti.i.net-space.pl>
References: <20250727015436.250101-1-alec.r.brown@oracle.com>
 <20250727015436.250101-2-alec.r.brown@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250727015436.250101-2-alec.r.brown@oracle.com>
X-ClientProxiedBy: WA1P291CA0023.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::7) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA2PR10MB4506:EE_
X-MS-Office365-Filtering-Correlation-Id: f348e9e9-73b2-4297-f44b-08ddd0fb2434
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?8a2K3X35mtAuqQ/G2MwKPGC+gBcvDqAb5wiL5qRBNhbop9fqRDG2VwyE5CJQ?=
 =?us-ascii?Q?Atb8y4JHww0jElVJAVqxd94EDFsndlifuBD2p9YxYIO+Xumcl35Vs9XdNVnF?=
 =?us-ascii?Q?pxy8/peakMvU1AxA+Eo8dpzWQJi+LXJEqxkg1H8eL6xTCvuUZmex+9a3O1RX?=
 =?us-ascii?Q?GzzjaUp0O3+JtDP/17N7nWY0P3m6Xz2pH6UbXvlkdQg1/1UE79+yFWluMJTy?=
 =?us-ascii?Q?aVrDRHefMc6Uqo6BV37iVR8p7SiJG5D7JSbrIQfuzlXrsYpxraaYKvjKzi3Q?=
 =?us-ascii?Q?aP216k2bdN7hfucX7WyfqiRMEuvaZBdnQcFJknW4x8kcthwycgQ4jlrcQZE2?=
 =?us-ascii?Q?IL/Kj1YvrkfFf5i7+PDO/rP9txkYYiUZ8gSeXXxPv6tb+UkHetZqOT/QnCPm?=
 =?us-ascii?Q?JECQdhcKP4zeBzpShyYxpiJmWo5tSCQ621dlV6ECaKMph7tBv23olyXs8FuD?=
 =?us-ascii?Q?/3zLKHJnfsysbVBgOSHROvOdm316RAmK+pf5rDVwcrZIOG38zNiNAiO77Tsw?=
 =?us-ascii?Q?Lfbv3q9+lhmd6YK0PatPC6Qr6uC9bmLv+2dsBdu0TzSc/Nh3NXTOHJ19WXXI?=
 =?us-ascii?Q?PzHlpQdZEL0777H6nPRvF2mBYcLJ7nDKJF0twIStoDdHgtMKYmbz6L/T7ibT?=
 =?us-ascii?Q?wIPX31OoyiWFG1y0sqqZhtW/16ot1pJehF7RypqeTOmuWKNHAERNOpmKrgGG?=
 =?us-ascii?Q?nmLM3xdGJ0Li9QnYAoTr2hbgpx9jXogR4rJjBWb3T0o4uvpPFe1VHZkflf1u?=
 =?us-ascii?Q?T4cU/ZimqS8PwJp7fMOObz0wjgKu6CcYNLhTtAZBky8FgiZ0HdGu8rMJlqFx?=
 =?us-ascii?Q?y75gBgZY3Fdv3JKFcmQIWPDpmYB3KuBh8scXWSsnsTGJ8IqH0YUPyrxtPZql?=
 =?us-ascii?Q?ehh1hDX46ag56K8VaRUivhJesWlEhAV6a29jzq0z/52GUmxoMYIIdGQIJwDr?=
 =?us-ascii?Q?GDNHQPka7i6WG+KPv69/dNQJ7jNi95dQO6I5xBWi4yyYzH4zo3FMSaJ3GqtB?=
 =?us-ascii?Q?F5ZKZ9ciQezn9VdukeGWSApnVq9svpoZDBY+IYDhBGsr9/22fgRw+F1qWAfb?=
 =?us-ascii?Q?CrB2IqyXfhENQsU74fPkcy91Z/jsON4fVdA3Xl6H0oiSTtYI7oesfIawQUFM?=
 =?us-ascii?Q?DYMCVexnzImDuSH2CN8GPvPjVL9auBZb+ME4TXZjqx+7A6Tc+eKqJpF9Fnwo?=
 =?us-ascii?Q?sIRXFSIF2GW26Zvtqo7pRluby4PtYjn5gvBYY9F5kXh4o0sxT3xfF90abvhs?=
 =?us-ascii?Q?bndrzw0Im4GfLHNLIveWkGjwfvxE1n+RjvS60LvFiPwFazlUSq9cTdr5piNk?=
 =?us-ascii?Q?wP2V6dmtxGu7nnRg5z6Wt5sBfuV6Rg7CyF3Pb1LBUXKakfL/teMlISfqdu4P?=
 =?us-ascii?Q?v/m6e4Uvd+83vALz3U8sECG1XC8KdbaxS8gboprOOvHEf6bhh0i5G3TEty2X?=
 =?us-ascii?Q?UQim7W58zyQ=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MzmI3qvO2SWwQdLtPKJWSI0UNHEYCTI2ClnXnhGW4UEIvVGq4/edvitlGKNe?=
 =?us-ascii?Q?XyVBQUxZbhZInNuYTeeodR9/q7mim/D43sVvwrFtapjbE7jBsHZvZbPmJuUj?=
 =?us-ascii?Q?nywUJ4d/3HpZth2ep0e+DTcbFSq2Jpk5GaWTreCGSyx6ciHrWAg/wVznuWJT?=
 =?us-ascii?Q?TNsfnScB0Nm2A6a3xmAP1OQCpmu7zUvOEjLFoSIsufY+KYE5fGSeBFXWK2wr?=
 =?us-ascii?Q?F56apOK9E+cZRkQsRAOeEdwu3rS3lnk3vMhFsPVhG5PnDbKonAHKIJrI674N?=
 =?us-ascii?Q?i+FXW33UQvh86DvRQ7MjlQ1MnrV0QRTKOE3VlONZAxiw8Ik+rFjoOPrSnp32?=
 =?us-ascii?Q?HEC/np16kkF2nzVUPtQ6V+RpILbiraB4P+HTfrRr0mMwO5MtOyspucr6o7Qi?=
 =?us-ascii?Q?13M9U86MUvA6yEkgBVEhlvnTA3gGvn6N/5EKt3ljuQ0QscZyaGjVZuOdvjFL?=
 =?us-ascii?Q?DyMcqunjnNZxuLKgaP2qrL5iHmz77Rh4G6PqR2HzOxXCLiMh8RyoAq5IpNXK?=
 =?us-ascii?Q?3Rf5aJErwBv3WlQkQE7IqJ+dvDbpyiLHoyG2BZNq6/WRA7TcR0lGFhggtbUU?=
 =?us-ascii?Q?ccdFVGPdQzUK5nKJjZ9eeu9km37U6d2w7GbFNiWtye4BgJBISVzflPqntlz+?=
 =?us-ascii?Q?w3djCU9Y9iUZZplQ34WYDDyXnbaNUcQyeiIJ0cqzbQ2k/5pvSslsAQLnIr7J?=
 =?us-ascii?Q?CM8dX+10qNcQBRqXRhb+0Nn/TsWYvtLYOma6yY9nZlvpzuSzk5kD5NRTspE6?=
 =?us-ascii?Q?ChyMitGOlTgxQMgEzMuU8Z8TX6ZFPVs7sWsGly7f+z1jXo/EZGYF7Kzx2r/1?=
 =?us-ascii?Q?uxNaZZz1lT1SsdOSMJ68tLJCkbSS28zW2QgyT/0fuoCfHtPM7BgTvFSCSpm/?=
 =?us-ascii?Q?3mnMWkuECmmSxq3LrZiEkRaO9meCTzhL6fjLk2vZ47P4IJn3F7auNZxLNVnZ?=
 =?us-ascii?Q?JH0BV96tWyFTCdiH1IQ5r2Ed2c9dbrF1bsxSJ/9FpBm6wbOaTWXnu9IZ55Ai?=
 =?us-ascii?Q?Likw+2Q2+We7SUEoc99u00K+F/c/V8ogLJj7PRcMfTvochjJdFMj1esdLT3H?=
 =?us-ascii?Q?Yo+mldBqSfa6O2TqcbW3cRjb3bwSpzfSJfdIp0GSsaWxrIDnFW4vRCb2yiqf?=
 =?us-ascii?Q?APcluzCFVk89UlXaeaxmH+VNWL3lmlojhj2khB/bb23+w2LEJKOEFU0ll1wA?=
 =?us-ascii?Q?9GhceWJ72t96eIDXu4c6blF1llQKDYeVg+/s96305fN8W66zk7hBW9MjRg97?=
 =?us-ascii?Q?t/xGVsZpJdS6o5k0RZYTmWUIpZQxANVOfaHylLM71+NcjoSWriDyAqWgmfCi?=
 =?us-ascii?Q?fwNUTqsMfzNwvSS9JKbjzquqJrxPLj5TzpdSG9a8iTjBUwBIKTHee4Gd+BmY?=
 =?us-ascii?Q?OMoVNSbA6t7qQsalRbkqZdRCI0cO6ebfxTwZZn/lii5If9l0/MHlr2Du6/rp?=
 =?us-ascii?Q?g0s3JSVVVeFSpwsllZbsYxE5IT1IF7/uplQPJB0PvYuSRWjKR7hr8SNm7nXZ?=
 =?us-ascii?Q?G9EWzNywLtcpLbiz63n7Xbd6vi/ThGjxlSDsfsh6YJ7KCPPvagMlyvDY0SY0?=
 =?us-ascii?Q?2qIX08hemvlG9vZAomvQN+VPy53JnBXwgkIz9Lk9?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: eRNnJ8bmRq9KWYqlBgkRl5drJBdhluNOkfFqARIW9ENf9Tl25FR9IyZ/ODEAIGK3w+qk8bFu5xiqPRcVSKTFfMyFsxBOyf/UemSf0arxkqc1SSQCx6FhLWkhkeBpL6hUKvf/J8s2nsd6fwdcaiC9K+zrLwdDUDNbI2MBs3vD/GndMHKSriaPTV8LmY3fE/HfZt/0Co6hAJtYqU45Dvws2sCFX+VvRTNBa3FVeqpLPr/sBc/Xm2w4uWxSdkVt4YFZeLP9bFohmZnG/Gk0zROAsisgN0rTQn7YJOaMYtMBTmcc/IRT8QapKn10Mc1Iz77e2i0DUZcdZU5zjutFLl7xF0LoH8fIwL5j35uUb1M7ytWKRSvfWc40JatFNsBmuFzzOrfKOb3T07xgsAy5uYS+YEN3Vn0MTRrrsAhiCpicSGNwsAAWE/LRMPdFC2vC007YA4+3Rgl9ffvwLhAZQX78UMVBb1mPqPGvrJCaEDCC3YXh7PwIim80t7YGSAy557MIjw/oNSshXWhr2M4P3O+AZzgsVDy4WOjAQ4GMtcBwe9Xx7wRjzp9yqKBVzY/Q49f9ogn53glbtoEPVgGd3EfY4NOVAiTT32GtSYCdtPLAQRw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f348e9e9-73b2-4297-f44b-08ddd0fb2434
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Aug 2025 12:58:42.1276 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VlZMLWUqEMHiRwF5r9Hqu0H/EVdGFBNSjmc6ZZ8hkRopzkHOwjYEVnpgZ+YvMoIQpe9sBfkpIX07H/8eGlVnRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4506
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-01_04,2025-08-01_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 suspectscore=0 bulkscore=0
 malwarescore=0 mlxscore=0 adultscore=0 mlxlogscore=999 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2508010097
X-Authority-Analysis: v=2.4 cv=OvdPyz/t c=1 sm=1 tr=0 ts=688cba06 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=ZU_cP-UlFt_SH-oUzDoA:9
 a=CjuIK1q_8ugA:10 cc=ntf awl=host:12066
X-Proofpoint-GUID: -dUzFupF4kLcBEJu3GV-ofi1m0bXp4k5
X-Proofpoint-ORIG-GUID: -dUzFupF4kLcBEJu3GV-ofi1m0bXp4k5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODAxMDA5OCBTYWx0ZWRfX4EfcM1FFh4MO
 1BXcEnsN9wCaj3g7Bdtk/Y7TSFDS7sDELiNe0Plva1AIi/xaLtaGllxeE6g1M5nXzAthac0rNVX
 q82FVf/Ldi3+pNqPiYSdTyR1sys++KV1UoHgNfS9bA5SJlAIq5/H8C99JU7Id37S4fyHY7E4SAT
 OM0UxnGSJQDliG6dE2678THnkm0xIoa209z95hn92Rc4nA1d4WxrL8uKlivF8dXVUvQT83YcZix
 p3dYqHAHpBik/PuYoFiKMWJOdC2cGg3Iv0cwWwMzO0cu4Z2p44j3xpCDlHSqzmQe37TJiOenr+v
 isXImIV9yoZeRniFOgJ25TFCQ5U/1FjZejEcJ6/HKAR9gWpaZPvQfN7IibOxMgc+U4DC2v3xNWL
 Co0c4ieRMDRZYDTex4KeU99yxPeNCgNO0NWew3kuXVVWY3pPemN4wFOOZ9EmdQcNHqHL57F/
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
 christopher.obbard@linaro.org, jan.setjeeilers@oracle.com,
 mate.kukri@canonical.com, pjones@redhat.com, lsandova@redhat.com,
 mlewando@redhat.com, ross.philipson@oracle.com, 93sam@debian.org,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBKdWwgMjcsIDIwMjUgYXQgMDE6NTQ6MzJBTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiBBZGQgdGhlIGZ1bmN0aW9ucyBncnViX3N0cnRvaygpIGFuZCBncnViX3N0cnRva19yKCkg
dG8gaGVscCBwYXJzZSBzdHJpbmdzIGludG8KPiB0b2tlbnMgc2VwYXJhdGVkIGJ5IGNoYXJhY3Rl
cnMgaW4gdGhlICdkZWxpbScgcGFyYW1ldGVyLiBUaGVzZSBmdW5jdGlvbnMgYXJlCj4gcHJlc2Vu
dCBpbiBnbnVsaWIgYnV0IGNhbGxpbmcgdGhlbSBkaXJlY3RseSBmcm9tIHRoZSBnbnVsaWIgY29k
ZSBpcyBxdWl0ZQo+IGNoYWxsZW5naW5nIHNpbmNlIHRoZSBjYWxsICIjaW5jbHVkZSA8c3RyaW5n
Lmg+IiB3b3VsZCBpbmNsdWRlIHRoZSBoZWFkZXIgZmlsZQo+IGdydWItY29yZS9saWIvcG9zaXhf
d3JhcC9zdHJpbmcuaCBpbnN0ZWFkIG9mIGdydWItY29yZS9saWIvZ251bGliL3N0cmluZy5oLAo+
IHdoZXJlIHN0cnRvaygpIGFuZCBzdHJ0b2tfcigpIGFyZSBkZWNsYXJlZC4gU2luY2UgdGhpcyBv
dmVybGFwIGlzIHF1aXRlCj4gcHJvYmxlbWF0aWMsIHRoZSBzaW1wbGVyIHNvbHV0aW9uIHdhcyB0
byBpbXBsZW1lbnQgdGhlIGNvZGUgaW4gdGhlIEdSVUIgYmFzZWQKPiBvbiBnbnVsaWIncyBpbXBs
ZW1lbnRhdGlvbi4gRm9yIG1vcmUgaW5mb3JtYXRpb24gb24gdGhlc2UgZnVuY3Rpb25zLCB2aXNp
dCB0aGUKPiBMaW51eCBQcm9ncmFtbWVyJ3MgTWFudWFsKCJtYW4gc3RydG9rIikuCj4KPiBTaWdu
ZWQtb2ZmLWJ5OiBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4KClJldmlld2Vk
LWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
