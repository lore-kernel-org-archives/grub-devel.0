Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B184C04FFE
	for <grub-devel@archiver.kernel.org>; Mon, 20 May 2024 16:54:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s96H3-000485-Dq; Mon, 20 May 2024 12:54:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s96Gy-00047n-9z
 for grub-devel@gnu.org; Mon, 20 May 2024 12:54:04 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s96Gw-0001tX-1a
 for grub-devel@gnu.org; Mon, 20 May 2024 12:54:04 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44KGn2wU003239; Mon, 20 May 2024 16:53:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=yOI8knNycw+te/X2MrIyZ28yp0yvMusRzL/J7wUrw1E=;
 b=BEXZj4xmZfKUtST7TZ5L/znWodMJ4ORP9sfbMIRMcV6YHb2i6RIVjBiYqKYpN3P+M0Q8
 KLN1KP70Hmjgad+J3104jTynMqDtJ+3nQ4kZPNYihNXGl1bCcldaYWVP8B71f2FidKw+
 w4LmswweidrajyVkmts58va1XBZhZR7S231wbhKQAAVx02/EOYt9K9twqVrEYrSonRC8
 M7bpIL28y4bB9tsbQw+ASro32NH3vH+eqe6++4zURGMjJbD3O9XyuXDrHD90gCnPSMqh
 5GY2D479F1i5zlw+/5dBXe0sV11dN+jgJ0s4w6Rpgp0krjzw4h6xrck72VXBDKV0C7h0 JA== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3y6mcdu6hs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 May 2024 16:53:53 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 44KGYF7p036047; Mon, 20 May 2024 16:53:44 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2169.outbound.protection.outlook.com [104.47.57.169])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3y6js6hke2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 May 2024 16:53:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=agAtoCOSYwgzmOAWWtrVcgqj0O0YmXo1qRkDPXo/mvPoUnlGUeZZ2uGjwsnTN7us4ZXzKGqFgn8h5eAdMFcIzzCFifqnqOZApR6zLEZ2S84Nxk4HBndruQyZhNAuGath1PvvpV0wYiI4AnNC0ZxQifK594AYBPCxgC2MvCZItHQefRX6HMkmh6+mt8Gp9IRrqgCSGkKq60fXw7kecw42ldZhWopyJAQtxtHJVvp/0+/uKzqRGr2+8B+E1HT8Vpm7Ni2nPsEewxQnUd8dtGDmWhTkmvF41nEUqxK5khOXHcb/aqA6EWQvIoleatUz5ZUu1SvEL8cDo9Te373UFgb99g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yOI8knNycw+te/X2MrIyZ28yp0yvMusRzL/J7wUrw1E=;
 b=XQNy19ydrvgAnM9rn4lZso9F1cP7HTkkuiRhJq1ER3dlfxmHxHz7my134gKoLMOuLMTChVCCS/Qk2BxCc0ivhJkkqZ98hmgqLbWvMbEVsvQsxdvcSdtu9TC3Wesr844R+J7hrwfa0vB+ssJI2pIlVF04qXPly6O39CLIA6FwwGOQae1CBspy0WTenYKHf8RFTFWOMHehhGCkr4/8CYzzTLV3INQfL6tWRH/fAFEMoBHlJ/EXaWyiqX1Epg/s1AdQ31ayjw0j6k8iuO2JTuVu0P56XDo77TyUMkA/8eI6NlptQHRfuzMKiG/xgcDaeQiKQ7yE1Sv3Fq4mrFd6qVCaHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yOI8knNycw+te/X2MrIyZ28yp0yvMusRzL/J7wUrw1E=;
 b=scrJQC5dk2T3JbifbZMQ8oaFtcy6KpEhoTj+eZoJf+6HgWyfe4ebRselLfzpooLIwk8tv5VGhVreH87ExNpwX/PU2TDEjHjyLqBfVRswI8+VujZ8/SehueK++nDGbYAmiKk7mjiWTtXkEKODjXB9/7XfKyWYArhUsdGdBDyk9nc=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SA2PR10MB4428.namprd10.prod.outlook.com (2603:10b6:806:fa::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7587.35; Mon, 20 May
 2024 16:53:41 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1%6]) with mapi id 15.20.7587.035; Mon, 20 May 2024
 16:53:40 +0000
Date: Mon, 20 May 2024 18:53:34 +0200
To: Gao Xiang <hsiangkao@linux.alibaba.com>
Subject: Re: [PATCH v14 NEW ALT 1/3] safemath: Add ALIGN_UP_OVF() that checks
 for {over,under}flow
Message-ID: <ZkuADi5z+e/MkA8J@tomti.i.net-space.pl>
References: <4f20884b-a0e6-4806-815e-8962b1afa17e@linux.alibaba.com>
 <20240519034824.1232896-1-hsiangkao@linux.alibaba.com>
Content-Disposition: inline
In-Reply-To: <20240519034824.1232896-1-hsiangkao@linux.alibaba.com>
X-ClientProxiedBy: WA2P291CA0026.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::22) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SA2PR10MB4428:EE_
X-MS-Office365-Filtering-Correlation-Id: aec6c7ef-871b-4b8c-1379-08dc78ed667e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|366007|1800799015|376005;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?HQ8+DY5WvTRENsvRBH5PpYFx+iFi1XogY3+C/wOoVRriq4Td2kM/cu8/pXRv?=
 =?us-ascii?Q?tiDpGQ6CAlIwHNlzzqij76DD8cP007Ge2Hju5i8V20PhuMUzFAPRZkj90TaK?=
 =?us-ascii?Q?HzDUmTSZ3bzOvijp7IiUjqFa1Sfsmf0p6DwvSb6dZ8IincPwjUwgs9QAHY21?=
 =?us-ascii?Q?41OWQ36Yw9C6jKzNZhkpr13prx5n+HNWr6IiWpzBJbiyIC5XUhow+vJ1K7DK?=
 =?us-ascii?Q?TLhYnZVnrH8XOvli75tIAGA5P6DrxIgpJi5lBY94NK/dPsPoeNkxmxVEHVUt?=
 =?us-ascii?Q?IxahfUAiPvPfbqa+H/qfrvtng3Qwe1bYLvz6UGhyqzTMh4F+VIwn82iTxf8Q?=
 =?us-ascii?Q?EHeZlAzv9CzXzhC+rRyZNsgbQ3yQ9WPJ2kmBgpTod1eBmuY7UxPGVyBh5Lef?=
 =?us-ascii?Q?qXrHiQLJkbY0wW1bcQAugQ2+buBHrXpldnq702UU9i2SM6eJJA5AfhcUGbLl?=
 =?us-ascii?Q?onqYpzGWNjtl/7wnveQy3PzT3+RcfMJykfWjKinRtpcni6alQNuUDIrBsT7W?=
 =?us-ascii?Q?BlsL/pk7Nu3cQe1IiRgSqwS9/E/rFiHNa1TrGnfdOtyCtyXKO3PPHf5B76E9?=
 =?us-ascii?Q?ZuAz8xviIdAiOJKZs+L8g2SnWvBBg16qb8oHL77rYLblg1teGkMss3sszkAj?=
 =?us-ascii?Q?aaKupoD64887bdnGeWMsO0C5BqQSNRPAo/k7OuoTk5XSU7MavAls6yepWW3m?=
 =?us-ascii?Q?YA1Tfyx1gwsCLwbEZd7JNuU8h44e0jCdJ9Ql5C6uUZpEvD+3W3zihFMoT9W/?=
 =?us-ascii?Q?JgMiHsKwgivAKN64qatm6k9dALznRyt7+p+7foioCqzMS/FAn6JdbVnt9BMR?=
 =?us-ascii?Q?oTR/9usYwLkvSK6jtCaxRLpuak8BkUyUmzvPHAv2v0uXdl6ersR45PaLI7gn?=
 =?us-ascii?Q?mBFSr62/vK9eDGDN5vETsRB7FQfoEf66sNCCnHPCyZQV1gEAY463WkSc1tdm?=
 =?us-ascii?Q?30FhJDbtExlHUmIvu4mxsSptzaZW3bcBdKbFCvhJvj8bvKtq9ugLi+DxsnK/?=
 =?us-ascii?Q?5j7d3D8n/Ir0qpyGYCIRAJL6iRZoIfSTAJUtdKeVGQUVOf8fd4dofGR/krwo?=
 =?us-ascii?Q?z7fZbPD8Hcae2DOLan7NVusBaTKubWcSn+YCdS5r06iyy62RD3HWEw2NTLE3?=
 =?us-ascii?Q?M46w9mqqjcI1tayA/5yub3g8zXsnu3LOW3OUCASxdF6oS8b7pd8I6H72l6Co?=
 =?us-ascii?Q?hVAuSlnLR7G1YwRFvPo7RJA2EDR7y88SnPUSTvOjYP2p/HBkWTHqcyFSZhiw?=
 =?us-ascii?Q?Ay7lUmM1J+mdUqEfg0/XHbRr+1LIpWLae/L48DKCkw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366007)(1800799015)(376005); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LQxW/GE6J72nI6dqQF12PlI3i8kT1qD+sNyVFzbxH32hUODeLmY0AkNq6KDO?=
 =?us-ascii?Q?ABDLrSv3PyUAfkBCjZOwEpxYutcLu5ejhTfzjZP3rxM6nUXkSAa/SpzJmzxv?=
 =?us-ascii?Q?t+N1gMY51Z7BpEu79gFDEmn1GgdZOHs10FYYR7RWwivoLkgcYvnUmQ64BED5?=
 =?us-ascii?Q?zYLkmxRYsoWei2rWhGfD63s1Y8cqiBGgamnJJO/Q3r9xmC8oZmJq/jDhOkMv?=
 =?us-ascii?Q?4Ct/L2pQo9kjI1aIzREOxZf4O+n/jeqai2xZSaqDyWOslsgoVC6eBYzZ49iN?=
 =?us-ascii?Q?hO8ELf0RDh0oAdUA++wmbz1hztZiWogKWKo6dkd0TLOCimh1vUdCMrJ9YiTa?=
 =?us-ascii?Q?LaQJkojjtIU9rxiGW40y9T6zU1csNdP5DVhJNin0gvLkmYrtB+PVd1wS8rWf?=
 =?us-ascii?Q?59U8v679XaFsKU0fsX7GMA7UElKhwmYm/PIGkwGPGvjUAioREqnBCABT/RQD?=
 =?us-ascii?Q?BF7fHq7IkenmqWPmLgRhGCxNkA+n9yA43Ex3tyGC6Ll3chWzLSH8Kvs0mqCA?=
 =?us-ascii?Q?sATv0c1mHYJl//Qu7j4JYzmXWdf6VRnFigysyPcjjyaV739Lie9Izzlj+BaE?=
 =?us-ascii?Q?DcbSGwZFeUFfVDEXdyBJ9IxKUtFGXhuYmcBijwVQMKT1q763vWFVe9heRrbR?=
 =?us-ascii?Q?3nXlAW622PGgP1xFwUug2vrasWNDiHR/ZitSdm6jt5L6jA78192B3G7LIl7D?=
 =?us-ascii?Q?YmpyiGdhbqDbWiFBeQZAPaEmVybhktELLomXrlLtnOtDCHYXj2Sy+a6GM9wI?=
 =?us-ascii?Q?LY/aLI7jCKbU3Fq/wyNPGbJSqZecYrE7KNbR5E1Pp0bxpLo4NEIjtlFD9e8F?=
 =?us-ascii?Q?31d+Yf/ghD6ThJ2t//QMtPA3TdfTUsIqSZOVd80dk0oD5XA8emxrA8V4Ak2f?=
 =?us-ascii?Q?7RCHAW79mns6DW2QBe921Awa3tFEIBXfOFD8hdUOp9JITc7utAc0W5fUBWDG?=
 =?us-ascii?Q?iHZ4MlLIXUERaXX6YLDJGpGeQI9UftJJl/R/AGRXGRVL5rMisZbWTGY9WLSw?=
 =?us-ascii?Q?O4Fdxd7mVlQ82ZM9Fdo7U6UW+hdrWvQm75dOxWrHizpRXzihimfqPyA6Y5E2?=
 =?us-ascii?Q?1FhNrJ32RSH6+bergKoFvyUOVQcfTJbQB3WLJgE25pYBBp/0Db2CZOu/FeyZ?=
 =?us-ascii?Q?NjbRoFD+fF8myh2f676pcwpkLoypOSOzUoNKcChszDpv8/yqtV8g4KhHvLmG?=
 =?us-ascii?Q?APBoVhGluDKEiCl2zV+C8E02i72tes3mHAi5ot5/zw0L6sE9+2OmUhqg3VvK?=
 =?us-ascii?Q?hAsLPAMG0UaxaludCmIw7nskA4pwS/NaYe/QqYlM5jQLbm/2H6DRlrDyL0eZ?=
 =?us-ascii?Q?ulf75gO4ThYQp6nP0kRKaIdOGVfJTsOXU46qvoZOvsXS0QZog+wwqIxkk0UE?=
 =?us-ascii?Q?tCWzAfh7Q+t8M9c2pJyDE2DtRUcuBIgJhZVeYkBXgvXHGWXjIUOIzBqwkREg?=
 =?us-ascii?Q?nv4G74yWoYClukAR+bGKICkmkPlrRcODb24gK/x3RBIjtEsTFUgmdeL1aVDZ?=
 =?us-ascii?Q?WPkNoCvm2vgpWqO+VdumucU0JSHveDEhChrjXU3zNxZtBRJwLIgg6hNQexAQ?=
 =?us-ascii?Q?YcmEY9T+eU6r/dLNROetWex4hTEEXEOEQJvl6NU6?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: lBzw0iql89U0rwXDW27KPLmqovqILFSrMXAXyFF7bdQ4CGe7FvjI8joIELZK5OhE1fVZTf9huhpGDfh7eBdabSoDWDGbKVBbjv7VjV2GXdkhdIDLGeuqwxqIaOe+Yr9i2PGtf+flcFUdKh6vOGpvo3D20rwQzM2E9vdvnPxXrNDuz+QzqOyAecS7Jze87sD+tO64CXlC0YSeXhoZQgA8DUQv7meYQpOU9TQTf+zRMCyTWyX2tifZVmFX1qxqTYVKVzubhTb6yE9qkWcfrtmJ7zApRXbehFhEr39pnCPTi1n/wzGwBb+5IQEBB4mstWczjyhQHpml86gImtScEtSsfumvOHw833U6ko+hdVtm2FhQioKRcxi0AUfOm4hmUgCpulPjeJLNAz6entOCHlkT/8GUpVTc1WWepSqgzuqYYmm7XiDfsRHmEdG+EojFKEbXb6qAn652xJZkAueto3SNDhQcodhemOLmjOmvOgvuaQ8O/8jnxsXQIqswIFLncCqWvSpQAhSrR/E54lJ2mtnLP0MMyj9EZMgcpKmvhc5hu3DFVJcV/YIAJIOR2FvVKdc63A4tEfXwM+8lOIq/ZMaKWlb60CQRlwx8cSE7YucVzzw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aec6c7ef-871b-4b8c-1379-08dc78ed667e
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 May 2024 16:53:40.3040 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F52MPEGT7dLWQQACYq8wESISFTjvZ0gI7RL+xEv70ALgZt03i+FY8i3egOcpuegHLHhCqQ2fGMtmeTDG2o39aA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4428
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.12.28.16
 definitions=2024-05-20_09,2024-05-17_03,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxscore=0 spamscore=0
 mlxlogscore=999 adultscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2405200135
X-Proofpoint-ORIG-GUID: ZOoBoj-FBFIseP-70rHi9A3NKCSxGCKB
X-Proofpoint-GUID: ZOoBoj-FBFIseP-70rHi9A3NKCSxGCKB
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Zhang Boyang <zhangboyang.id@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBNYXkgMTksIDIwMjQgYXQgMTE6NDg6MjRBTSArMDgwMCwgR2FvIFhpYW5nIHdyb3Rl
Ogo+IFRoZSBmb2xsb3dpbmcgRVJPRlMgcGF0Y2ggd2lsbCB1c2UgdGhpcyBoZWxwZXIgdG8gaGFu
ZGxlIG92ZXJmbG93Cj4gQUxJR05fVVAoKSBjYXNlcy4KPgo+IFNpZ25lZC1vZmYtYnk6IEdhbyBY
aWFuZyA8aHNpYW5na2FvQGxpbnV4LmFsaWJhYmEuY29tPgoKSSB0aGluayBWbGFkaW1pciBpcyBy
aWdodC4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29t
PgoKUGxlYXNlIHBvc3QgdjE1IGFuIEkgd2lsbCBtZXJnZSBpdCB0aGlzIHdlZWsuCgpUaGFuayB5
b3UgZm9yIGFkZGluZyBFUk9GUyBzdXBwb3J0IQoKRGFuaWVsCgo+IC0tLQo+IEhpIERhbmllbCwK
Pgo+IEkndmUgYWxzbyBtYWRlIGFub3RoZXIgcGF0Y2ggdG8gY29uZm9ybSBWbGFkaW1pcidzIGFu
ZAo+IEJveWFuZydzIGNvbW1lbnRzIGFzIG11Y2ggYXMgSSBjYW4uCj4KPiBUaGFua3MsCj4gR2Fv
IFhpYW5nCj4KPiAgaW5jbHVkZS9ncnViL3NhZmVtYXRoLmggfCAxNiArKysrKysrKysrKysrKysr
Cj4gIDEgZmlsZSBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvaW5j
bHVkZS9ncnViL3NhZmVtYXRoLmggYi9pbmNsdWRlL2dydWIvc2FmZW1hdGguaAo+IGluZGV4IGZi
ZDliNTkyNS4uYmI4YTViMzljIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5o
Cj4gKysrIGIvaW5jbHVkZS9ncnViL3NhZmVtYXRoLmgKPiBAQCAtMzIsNiArMzIsMjIgQEAKPgo+
ICAjZGVmaW5lIGdydWJfY2FzdChhLCByZXMpCWdydWJfYWRkICgoYSksIDAsIChyZXMpKQo+Cj4g
Ky8qCj4gKyAqIEl0J3MgY2FsbGVyJ3MgcmVzcG9uc2liaWxpdHkgdGhhdCBgYWxpZ25gIHNob3Vs
ZCBub3QgZXF1YWwgdG8gMCBhbmQKPiArICogaXQgbXVzdCBiZSBhIHBvd2VyIG9mIDIuCj4gKyAq
Lwo+ICsjZGVmaW5lIEFMSUdOX1VQX09WRih2LCBhbGlnbiwgcmVzKSAJCQlcCj4gKyh7CQkJCQkJ
CVwKPiArICBib29sIF9fZmFpbGVkOwkJCQkJXAo+ICsgIHR5cGVvZih2KSBfX2EgPSAoKHR5cGVv
Zih2KSkoYWxpZ24pIC0gMSk7CQlcCj4gKwkJCQkJCQlcCj4gKyAgX19mYWlsZWQgPSBncnViX2Fk
ZCAodiwgX19hLCByZXMpOwkJCVwKPiArICBpZiAoX19mYWlsZWQgPT0gZmFsc2UpCQkJCVwKPiAr
ICAgIHsJCQkJCQkJXAo+ICsgICAgICAqKHJlcykgJj0gfl9fYTsJCQkJCVwKPiArICAgIH0JCQkJ
CQkJXAo+ICtfX2ZhaWxlZDt9KQo+ICsKPiAgI2Vsc2UKPiAgI2Vycm9yIGdjYyA1LjEgb3IgbmV3
ZXIgb3IgY2xhbmcgOC4wIG9yIG5ld2VyIGlzIHJlcXVpcmVkCj4gICNlbmRpZgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
