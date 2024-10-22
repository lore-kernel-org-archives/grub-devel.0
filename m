Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 84ED7D2C559
	for <grub-devel@archiver.kernel.org>; Tue, 22 Oct 2024 14:04:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t3FUp-0001yb-BR; Tue, 22 Oct 2024 10:04:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1t3FUn-0001y4-Ap
 for grub-devel@gnu.org; Tue, 22 Oct 2024 10:04:25 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1t3FUk-0003Vs-C2
 for grub-devel@gnu.org; Tue, 22 Oct 2024 10:04:25 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 49MChdNm017026;
 Tue, 22 Oct 2024 14:04:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=uAbCqH0BwSL3eauMKP
 2vTQDgWk7cJfopKXRbdsTpmiA=; b=S7JpMzz5hsXow9hEkaRiJ5Z/knjYd3lw7D
 RyVRwHk5YJJkps9Dl52/2Lm1Yk7xD2ZNpWdYVJgsUvFWdQkTzVPstVpJnfFZ20fK
 mJURlrm/tjFGr0lHn7tHZjJpFSTqqCyuHaYT7LqsD+L069YcuvVfT+wDtUjvelYs
 EB36z/2IPzLz7/b0oc3HKYydayJhvzyJKzEjzVNyXod9uppwS7h+Tq3D9cOEv0xP
 tFjLe6pJzgaYzAkPMj6jO4lyJ1kIhFzVm/e1Cn2t2MDFqPUYKSc+g2pLntAEHHI+
 psLL/e2J22vD5Bg2e6VJnThdnoMpQpAEjJ87M09NQ/a5jCY7HkhA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 42c5asdnwb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Oct 2024 14:04:03 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 49MD7uYn019698; Tue, 22 Oct 2024 14:03:59 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2177.outbound.protection.outlook.com [104.47.57.177])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 42c37dxde4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Oct 2024 14:03:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YsALLBLD1uW12LPtROmI9NwY5FtU692HCRX9kidYLBtVNJx2UK/30XK1LWnNPTtmeRWJzKe9w7owiXaSudk5r0bSpbWRDW7EMgSEf0UdADaZzgrAbrlwGS1QxnKUzM0k+HK1Rm/cYLOVf8FUcwTnagC+j4DJVdk9G4VFPjQMzij5IkSfCk6mSFRj8nzKqW7wC296esXfdC04T8iFECxXf3H72XFzJYpdkTV6Gpkb8nImGzQzTqqQ7vJlI18g6R01k2v/yTrezoDLTsiZORShKabFnW4rrhxkmG/cudOo++TMJgThslEaeeS9L9SO8LGYfptyVvU3Ra1cqG52kbkrUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uAbCqH0BwSL3eauMKP2vTQDgWk7cJfopKXRbdsTpmiA=;
 b=rxlJ8OqM4YwoL82kDk4SZraKlgSfcDJPIpFOM4D/YPbMYDdhcq9PLKyl5CczT5rCFoqS9Dvby0R2kWIXiaMz1kmkR2fG0FYsQSVroDiCxK+7mMaXEyHhCED7BqtaxAYekkf0eeMztU3/vk+uLAA6cQf6GE3VTrQBeeE+8q6S//vZtZrul9/1Yf+1tmsuZVXGZk7tdPIcXwBZN6RUEk4P5MNTVvdzUdXY3vryb38TjGi2/59IbrR9+2Lwd+AE7rO+rEURzWXJR2jlp5fQk8chDiHhJlWKbgoDMgxOT1b0SVbiZqkz4gB4mHwe3+Gd6SB3O4qDZSeftYtN37THccWANw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uAbCqH0BwSL3eauMKP2vTQDgWk7cJfopKXRbdsTpmiA=;
 b=j4DvnHjrL1kXL13wvkeRBMo3ee+bG+NW4bVx5lgu7LMIgjNtlSGX6kaNvoa1j0T0lPV36X/+ESOBn3F4k97bXd1Y5s6bkv6QzQpTsnFfKQZ3c9rn/iGB8HhQceN+4aoQIhQRb2+vhyZRqFugPZkndm9M2nFpOPYY0ZRi7uxzpiE=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB5897.namprd10.prod.outlook.com (2603:10b6:208:3d7::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8069.28; Tue, 22 Oct
 2024 14:03:46 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%7]) with mapi id 15.20.8069.027; Tue, 22 Oct 2024
 14:03:45 +0000
Date: Tue, 22 Oct 2024 16:03:40 +0200
To: zhangqiumiao1@huawei.com
Subject: Re: [PATCH] efinet: Skip virtual VLAN devices during card enumeration
Message-ID: <ZxewvKbn9uwLV/xG@tomti.i.net-space.pl>
References: <233d567325794050a83aa7143c6ef221@huawei.com>
 <c6kleencenomz7n5kptovvoqgq3nqosp3cr4ka2xzqnjf6qf4b@gere45ffn3ms>
Content-Disposition: inline
In-Reply-To: <c6kleencenomz7n5kptovvoqgq3nqosp3cr4ka2xzqnjf6qf4b@gere45ffn3ms>
X-ClientProxiedBy: WA1P291CA0001.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::12) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB5897:EE_
X-MS-Office365-Filtering-Correlation-Id: 71b476dc-06f9-4e44-f67e-08dcf2a25818
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?oeUw0FSUbRbh16/KVer8BdQTs03VFHRUnP/JPcEwnwjINB6nDviGS/VNxbFg?=
 =?us-ascii?Q?zr7RMvMu5l7BUs3QTzoIrsHSOegq8gjUJ6oqAOsfPx79esSAgdmx3SSy+RGz?=
 =?us-ascii?Q?NJP0+Dq3qRihJDW4+TxmMglFd0I0rWNDTefhY6hG0hnvFwacsIqI43kgCr1M?=
 =?us-ascii?Q?wanZFTJjp1xt7a9GPmpnxVn3JuM3lDmVwaTdJT5rnI8YpEyB1+w6P26oSLL2?=
 =?us-ascii?Q?b3phgnr4PFNlkRZ9f3B+dctjNo+pxul75u6sbzBk9MOaGcSFONHjVI8HVxHP?=
 =?us-ascii?Q?SLzOaDv0tqpqBPSTkTgxd5rZ1ej0zQ4nfMhSjfXTQxFhpLKiWjUTUE0kGEe+?=
 =?us-ascii?Q?OntnSJCZPi03C5Qn0INKTTAYD7fPJNBqPa4I59b8xPZGlwChOQ4iCEDqGeb4?=
 =?us-ascii?Q?xbcSi3xoDtvNdpmvV96NXeHdKGHV9ttJUJzxoLfjrjrwjmLKY+D71XdiEOmR?=
 =?us-ascii?Q?II6ZeGdD0UDUz3SCSQ1KZMeS13Dj5UvRJDKHydH8cAIBWNerMQRCeR5Oadgv?=
 =?us-ascii?Q?xfybnAVevu1Rw4kUytgDQYdikdbqngvOR2sZIoYcfwNwttpfNmZV/mh3C+71?=
 =?us-ascii?Q?/aakl0NA8l4UIFvDwE2R41L6Ybzhho6RwfQXagBLnXGVM6zy4uxEyEJ0ynX6?=
 =?us-ascii?Q?s540fALQmNS7WsyZ5xC0ziikypjfMlK7ZuOkV8gnprBiUj+bo0XRShEXKRzK?=
 =?us-ascii?Q?ImCZMVq/Nu1i2qzJ+r1u98ZjZsZmGlpZdKiL2/TuEdp6SG7nTLA6Z+hZOTPI?=
 =?us-ascii?Q?5QjGjPZk/KA8+gO2aB1la2NvAk+//C3S/DSdXZi/Afk/E376TZLjvMS75frV?=
 =?us-ascii?Q?FXJ/U8uC63hplTJZtqaRoLANm3I5cCn8wVJYdm3BlKKiM6A8FrlRLiB8JWyk?=
 =?us-ascii?Q?lIXQymlmZt6J6eaDL18ofDNKaNENmZ2qEjx42V6H0sTBFx1D1boLT3RiSo/M?=
 =?us-ascii?Q?GlB4irsTf4MzODZD9ZNUQV/QfehwO60Vt1q6Ux56GFAS/n3wQNQIOfC0lOXN?=
 =?us-ascii?Q?76Jv3OLrDpKzvil3xAc4+/EcoQZ1YwKuA7pLcqzA6j2ri9wJQtCL+RmXysQZ?=
 =?us-ascii?Q?cQFvroS1pWFGQR0Raf+90wh15rSvAXD7iFQxsYHFWpwNSB+KxXjuHH7urbtQ?=
 =?us-ascii?Q?yLK9PAJFuM2+hFzp866FZFMyjNOAcmpJl6Au1D5j0dXf7wfw58O3gTvXQHUu?=
 =?us-ascii?Q?oOgOZr5JPACrsbTpFSd5cYxON7CffuYEb2rDqCSlwkco8e05QUED1ML/ARoW?=
 =?us-ascii?Q?UplGc5J7qFviCxXHQAAy5JK+ppyUxP2rApY6rBdHgBXTLyWlwZxCO5tMj9fx?=
 =?us-ascii?Q?SosIVWaf23h4iREgJtRq+bTI?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8Vlg21VW2q6OuIGjYk4TaUiX5p6UGKeoh6TEUVtCnD1NS5DV5rrhpJESwg1v?=
 =?us-ascii?Q?goLKKjhz5pIHlO0IHM7COwlgUx/lilcB5T1g5My5dKrHrKh8cmAfm9pKTw48?=
 =?us-ascii?Q?jAty0VsWizWGlNIMRWqhMWJ2SChM0u/ytJlS0xnhhRauLRcZH7PQLn+8QmaJ?=
 =?us-ascii?Q?fkTaYFpG/ss1mWGH+lOx2DmfK7wQKqDIaZmHkARj5nXVy+v3sWCqLTkOss16?=
 =?us-ascii?Q?hQUBa11+hpJiUZB8CgQ5GuEoaf3G/sxxNULMpnw9PjXhatzNX1bB22O80GLD?=
 =?us-ascii?Q?3+oUbOVv+NxjGa4wozTgyYIlWURIyPVNtd1aA9YF/Z7iWYqrs6UbojvEHCFq?=
 =?us-ascii?Q?glotu0IYiRUGVwVwZgj3FJFky5NJQ2/Pf+/+5hZBx2mc/W8tGV4YSC8OYsFE?=
 =?us-ascii?Q?HQDFscli/quEyH9M1eNrP42WfGouWg915h65CAUrLHLGc3m1mn9DA6OZbUcp?=
 =?us-ascii?Q?14hsB6x5Zok45FmWNvPygTy+9HO4NZKSZS69RuJ0QBUEI/dLJ9PTNQwwfI7k?=
 =?us-ascii?Q?xuMMvwkHpAwLClvXRQir7e2AG3bA3/kWtzD4K5e83Yc+2K3rcphNu2In5CHV?=
 =?us-ascii?Q?/3wUxr6/AYkVSujt5G22QdlVEccFnBzbcpFQLjyKSGyDIReIw54RUsgGceV3?=
 =?us-ascii?Q?5B80IZ4yi7lAufpmFcu1viwmWbH4K2MFhxRsclnQip8wKIxKPd6jsHYR+Ta8?=
 =?us-ascii?Q?evbRHmU3E/U9bdeseSa9YyLe/geFtRJm15zNx4R6YgTTG6P4JF7bNueBxiOY?=
 =?us-ascii?Q?AsYnpxOMWCMnoyOw7ltlljSAEWAeXnr8mXAwLvf+DKlXvUdREZVaiUm6RYLv?=
 =?us-ascii?Q?PRJZlwAGZLpYNT0mdh3SrCzZadimoPLUQdaoAEcotlEXie6Cx02hpPbKxqi0?=
 =?us-ascii?Q?sxbzA0Otb4hyuUoZNX+PFV1pacS3wBh4DgTEDV/bO8rUC/lRQxnvBK9WW7jt?=
 =?us-ascii?Q?gsDS5RER31kuboZBWs1RWXkz58rj0FIb8wlAP76eUSgMWeVVB8UlEJGl/b7J?=
 =?us-ascii?Q?5Tc6nwrqv5LUFIrMpw2NjEJalEBTaAQSpc43SXH1S0foV4hhK6LwD0MVmb+2?=
 =?us-ascii?Q?qFMLMzMXcBlrRKGPi1VED+mJ0sbxWhAprdd+e0Q8Nk7Ktb5X8LcvnF3r6GSd?=
 =?us-ascii?Q?FVPEBZX05TsTJ443g9Ra3/VXlBKK1ptxrcUz/OS1bE9GbS1YVfngsjKkOGmQ?=
 =?us-ascii?Q?oVargAUAkUVeu2j6dIV3BzIwuEtB4Y7GtFhyMQfGmOuMvVq2DZAvFvl/s7AV?=
 =?us-ascii?Q?eH5ZWA1SGGvRGCt6InVnNFhNgUR3wt7LBHrhfX9v7JbbG9YzIXz3XmvulRoh?=
 =?us-ascii?Q?7FpExZ6zQ/+y74XnXz9Z0YlraKZz3KATr01Xqil1JtliPUpspTY1rOUo8BzH?=
 =?us-ascii?Q?p/eUgnlR7gpe87INz14doYmewtMyjwbQCPRfzgW46gfsYxwNAwMedmlIvTdl?=
 =?us-ascii?Q?XbgU6JUMRdL4ZcQWH20Mj0REKi7xdsYmZqK8Pdtqc0kU0yqOOBizX0S7qfKK?=
 =?us-ascii?Q?Fs2uHaev5iYCojPkvo7W4nKiuQt1JF8DmC5OXDrfhJ6/pfGbEdyNL8Ygh1xu?=
 =?us-ascii?Q?bGwam8/bblw7O4tbYl4x/o2sBdx2/+iRWi8sQK+P?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 7KzAlZvybiWX3oQuhO2UpjTHdiARHl8TH6vti+ePxwHUlZF9u6iOUVm30GwcB1wdRHdDwo85+mO6UE6wCALUyElFbt9+hTpj9MhWkiWW5vAtLUyPt4Z9Zp85NSVRSoLDQv07fBM5V6P2MafWI0yrlHNbbyHAlJfWRgZhJJuGfw5bT+TDiIU0LdQU6nyCF/pbMmPDs5X161I0iSiYs7dJsCsQiZLKQ0tkQryiKCkmAFmyUDJVu8SLF6vGYX4NceahMY3vUE/HdHlznluJQ84P5ZpOT8XMgdHEOk3+USK50a2U1M8p3lwP5Ri5LHbjV848Us1jeTGlFJF3pm4gRmBTfDo2SNHOv0I/dvmAoeAOsMdMHJNV7MSKxWHw2Ai+rMYUfKVbUugjclsV5AbpSVsCLoZN9erwKazQW5ZYSKrBEiTYChww3jwIURe7J+tpLZOFoio2rl/eKuctsef7ZXGv+s+I5DEa6RTWc2g+4UUIw5GOoab/0BDPP9E3BapOtq0WDcF6f8mjCOGNbkUi3bAFLtXtBt3BUXS4zx+bAonw3hXuXr7n3+Bj+5VbqlNvjj8QuhdOz+OOZ3v2zzSkggBcXSWax3hLIr7MYDR9JV3H4w4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71b476dc-06f9-4e44-f67e-08dcf2a25818
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Oct 2024 14:03:45.8081 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c1vhtPjyweEU3AgNN72B/Rk2Vs33TC58zD3s5vRAPFQKReyRixyHD7RF+X0nt8/y3JKgH3Zcak0Bc2gMqWTPpQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5897
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-22_14,2024-10-22_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 suspectscore=0
 mlxlogscore=999 spamscore=0 malwarescore=0 mlxscore=0 adultscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2409260000 definitions=main-2410220090
X-Proofpoint-GUID: DxgPbd2SClMBs6BKa2DRXV-USs1q01Ic
X-Proofpoint-ORIG-GUID: DxgPbd2SClMBs6BKa2DRXV-USs1q01Ic
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Michael Chang <mchang@suse.com>,
 grub-devel@gnu.org, "Fengtao \(fengtao, Euler\)" <fengtao40@huawei.com>,
 "Yanan \(Euler\)" <yanan@huawei.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBPY3QgMTgsIDIwMjQgYXQgMDc6NDg6MjRQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB3
cm90ZToKPiBPbiBGcmksIE9jdCAxOCwgMjAyNCBhdCAwODowODoyOEFNIEdNVCwgemhhbmdxaXVt
aWFvIHdyb3RlOgo+ID4gPiBPbiBUaHUsIE9jdCAwMywgMjAyNCBhdCAwMzoyMzoxNVBNICswODAw
LCBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gPj4gU2ltaWxhciB0byB0
aGUgZml4IGluIGNvbW1pdCAiYzUyYWU0MDU3IGVmaW5ldDogc2tpcCB2aXJ0dWFsIElQdjQgYW5k
Cj4gPiA+PiBJUHY2IGRldmljZXMgZHVyaW5nIGNhcmQgZW51bWVyYXRpb24iLCB0aGUgVUVGSSBQ
WEUgZHJpdmVyIGNyZWF0ZXMKPiA+ID4+IGFkZGl0aW9uYWwgVkxBTiBjaGlsZCBkZXZpY2VzIHdo
ZW4gYSBWTEFOIElEIGlzIGNvbmZpZ3VyZWQgb24gYSBuZXR3b3JrCj4gPiA+PiBpbnRlcmZhY2Ug
YXNzb2NpYXRlZCB3aXRoIGEgcGh5c2ljYWwgTklDLiBUaGVzZSB2aXJ0dWFsIFZMQU4gZGV2aWNl
cwo+ID4gPj4gbXVzdCBiZSBza2lwcGVkIGR1cmluZyBjYXJkIGVudW1lcmF0aW9uIHRvIGVuc3Vy
ZSB0aGF0IHRoZSBzdWJzZXF1ZW50Cj4gPiA+PiBTTlAgZXhjbHVzaXZlIG9wZW4gb3BlcmF0aW9u
IHRhcmdldHMgdGhlIGNvcnJlY3QgcGh5c2ljYWwgY2FyZAo+ID4gPj4gaW5zdGFuY2VzLCBvdGhl
cndpc2UgcGFja2V0IHRyYW5zZmVyIHdvdWxkIGZhaWwuCj4gPiA+Pgo+ID4gPj4gRXhhbXBsZSBk
ZXZpY2UgcGF0aCB3aXRoIFZMQU4gbm9kZXM6Cj4gPiA+Pgo+ID4gPj4gL01BQygxMjM0NTY3ODlB
QkMsMHgxKS9WbGFuKDIwKS9JUHY0KDAuMC4wLjAsMHgwLERIQ1AsMC4wLjAuMCwwLjAuMC4wLDAu
MC4wLjApCj4gPiA+Pgo+ID4gPj4gU2lnbmVkLU9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoLi4u
QHN1c2UuY29tPgo+ID4gPgo+ID4gPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2kuLi5Ab3JhY2xlLmNvbT4KPiA+ID4KPiA+ID4gRGFuaWVsCj4gPgo+ID4gSSBzdWJtaXR0ZWQg
YWxtb3N0IHRoZSBzYW1lIHBhdGNoIGluIEF1Z3VzdCB0aGlzIHllYXIsIG1vcmUgdGhhbiBhCj4g
PiBtb250aCBlYXJsaWVyIHRoYW4gTWljaGFlbCBDaGFuZydzIHBhdGNoLiBXaHkgZGlkIHRoZSBj
b21tdW5pdHkKPiA+IGlnbm9yZSBteSBwYXRjaCBhbmQgYWNjZXB0IGhpcyBwYXRjaCBpbnN0ZWFk
Pwo+Cj4gSGkgemhhbmdxaXVtaWFvLAo+Cj4gSSBkb24ndCB0aGluayBpdCB3YXMgaW50ZW50aW9u
YWwuIFRoZXJlIHdlcmUgdGltZXMgbXkgcGF0Y2ggd2FzCj4gb3Zlcmxvb2tlZCBhcyB3ZWxsLiBX
aXRoIHRoZSBtYWlsaW5nIGxpc3QgY29uc3RhbnRseSBmbG9vZGVkIHdpdGggbmV3Cj4gcGF0Y2hl
cyBldmVyeSBkYXksIGl0J3MgcG9zc2libGUgdGhhdCBpdCBzaW1wbHkgZ290IGJ1cmllZCBhbmQg
d2VudAo+IHVubm90aWNlZC4gSW4gc3VjaCBjYXNlcywgcmVzZW5kaW5nIHRoZSBwYXRjaCBtaWdo
dCBoZWxwIHJlbWluZCB0aGUKPiBtYWludGFpbmVyLgo+Cj4gPiBUaGUgcGF0Y2ggSSBzdWJtaXR0
ZWQgaW4gQXVndXN0Ogo+ID4gaHR0cHM6Ly93d3cubWFpbC1hcmNoaXZlLmNvbS9ncnViLWRldmVs
QGdudS5vcmcvbXNnMzg4NjAuaHRtbAo+Cj4gVW5mb3J0dW5hdGVseSBJIG92ZXJsb29rZWQgeW91
cnMgZml4IGluIHRoZSBtYWlsaW5nIGxpc3QgYXMgd2VsbCB3aGVuCj4gdHJ5aW5nIHRvIHNvbHZl
ZCB0aGUgcmVwb3J0ZWQgaXNzdWUgKGFuZCBjb2luY2lkZW50bHkgdGhhdCB3YXMgcmVwb3J0ZWQK
PiBvbiBhIGh1YXdlaSBzeXN0ZW0gdG9vKS4KPgo+IEFueXdheSwgTGV0J3MgcGluZyBEYW5pZWwg
aWYgaGUgY2FuIGhlbHAgdG8gZHJvcCBtaW5lIGFuZCBjb21taXQgeW91cnMuCj4KPiBIaSBEYW5p
ZWwsCj4KPiBDb3VsZCB5b3UgcGxlYXNlIGhlbHAgb24gdGhhdCA/CgpBcyBNaWNoYWVsIHNhaWQs
IGl0IHdhcyBub3QgaW50ZW50aW9uYWwuIFNpbXBseSBJIG1pc3NlZCB5b3VyIHBhdGNoIGluCmFu
IGluZmx1eCBvZiBvdGhlciBwYXRjaGVzLiBTb3JyeSBhYm91dCB0aGF0LiBJZiB5b3UgdGhpbmsg
eW91ciBwYXRjaAppcyBiZXR0ZXIgaW4gb25lIHdheSBvciBhbm90aGVyIGRyb3AgdXMgYSBsaW5l
LgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
