Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3FF3C54E90
	for <grub-devel@archiver.kernel.org>; Thu, 22 May 2025 16:52:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uI99J-0000pK-Ib; Thu, 22 May 2025 12:52:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uI99D-0000p0-7J
 for grub-devel@gnu.org; Thu, 22 May 2025 12:51:59 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uI99A-0006fP-5d
 for grub-devel@gnu.org; Thu, 22 May 2025 12:51:58 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54MFtlKF020536;
 Thu, 22 May 2025 16:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=EGLwRaOxzeuAtWgk2L
 1tvyMfMOGYPyV1U/pcHUyDI3A=; b=iXtJ0erupMkYu4SOb4zny1iBBscBOJu/cp
 GVUZTrS/q4Wl6sKCZi11iZYp0r0DPn/k+BNJGCgmTF8rmFiqWDcSJ9cX2m8yivkZ
 +lqC9/gFCWooIjvdZudCz3l0wQ/tajNya7oWjJwEBvPcuzB3OvXV6zaTq9xVwhOF
 i+OMVIz+p4O/DilhDhiXjUrmNRqOQFkt831CwUtsv60QxIDwakqAsWhzePiXvyF6
 8+LbJlNgfdnrcv8pm4GjLfVl82pNOjl6qzVmo066mjhfTNXYV/NWiTFyQGZ5vpZn
 is8ub9oxPxLq/qUZEJgI6sqp1i9LcaqFOjAMikbVuc8cNBy2BTkQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46t5ws8fxc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 22 May 2025 16:51:50 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 54MGFSlM033595; Thu, 22 May 2025 16:46:43 GMT
Received: from sj2pr03cu001.outbound.protection.outlook.com
 (mail-westusazon11012000.outbound.protection.outlook.com [52.101.43.0])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 46rwepwmjm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 22 May 2025 16:46:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g83joVJ67jEIzSqqBtSstIyapcGYgfbP7Ga25N24QFq4ROEnRMS+8kNCcO5KbFl4w9VC6difwR6AEYkUiOANm8pRUxNbr5057KcRkdw+NKv16m9erE3j5HMnrYUT8xXaO9wXky7IZn0rm7yPMIibNjQwYb/03K/XdqQSgiJy6iHhRjtqJ8/8pW+xmYQWZ/NLcyjQLh7yMy3vZVc0EHrv9JZrqQtNeSrf/ljwxDCyG1HXOIK50kq6MRE1WU33uAuxw82F8BErSeEL5BJzlB2HCWlhSWD4gNMfkIy2vUxWM+9YSHNg84hf5/MlUwAeewV6qXwghue5x3V+NwsSB65clQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EGLwRaOxzeuAtWgk2L1tvyMfMOGYPyV1U/pcHUyDI3A=;
 b=Y6maN9Wj2XkLJsgecWpNax0EfRJJfOXLy5aliAe5L+4C+D+VJUMdifuB2FLUqsgCC2IYnKH0HGPMwLTWqEc8QDH3wtP/sA5LlYA00Wg8d77v/oQodpU0lEanUpII2nAD7kinwBCNZhYbQLZ1Pq2RXWUD2+JdGrz8EgTJx7Uz67nVIDOGROSQbi6FKDk2I/0moQNcMQyQNClKP5JFCDFKgyVMbmmySLUUJCVZ7c85rZtlQN38erwoRN40n0lua80K8LXZc3FgBxJoJUOpyudcia6Qsko3DPvR4usS+TG9bm8Ve3qJKKHjiRH/6fSC9j3yT3pAKGis8ipHKHve7HnrKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EGLwRaOxzeuAtWgk2L1tvyMfMOGYPyV1U/pcHUyDI3A=;
 b=J3S/lkwUfVEuLEU3ucwDrFl7m8S/AeZvgcWOZW0j5/w42xZgJLowkisOSysvqVMDAR6Pv06LPBgOt1jLGntZXSdv8xsWso2mLOvlXtRzb9T0Kexznvxgm22VQ9iEYlnZR0v1Gx0+etBLTXThcwiFY1Kz2Yde6Dk9HO8s8WEUG4M=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by PH7PR10MB7783.namprd10.prod.outlook.com (2603:10b6:510:2ff::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8746.35; Thu, 22 May
 2025 16:46:40 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8746.030; Thu, 22 May 2025
 16:46:40 +0000
Date: Thu, 22 May 2025 18:46:12 +0200
To: khaalid cali <khaliidcaliy@gmail.com>
Subject: Re: [PATCH 0/2] commands/efi: Fix sevral memory leaks
Message-ID: <aC9U1Kf2wjbGtMbm@tomti.i.net-space.pl>
References: <20250520174027.1219-1-khaliidcaliy@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250520174027.1219-1-khaliidcaliy@gmail.com>
X-ClientProxiedBy: FR4P281CA0045.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::14) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|PH7PR10MB7783:EE_
X-MS-Office365-Filtering-Correlation-Id: fd4db942-8a04-4815-1004-08dd995039fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?i+SjnHsyUzgf+6lRxH/ojfqCADML1fsRx2rYKLh9rDd+8PtM5rj4+OQWK8ot?=
 =?us-ascii?Q?bIT++R4Kdc/w3ipmy2RoqZ+lwLFBWbzt/wet6OgSvk5F82K4RuQQfMzkUTNE?=
 =?us-ascii?Q?fYYbt1d0pvPOUcOAIG5S8uF3rQuVi60FJ+fzZF6Q/DmWRzyFMjJkjUKYVy2A?=
 =?us-ascii?Q?oj7/qW0ed8tASkaW4CTl4tJXk62njsx7qbLXbDxzQVuOVHz/82KLrHwoPLRC?=
 =?us-ascii?Q?p+gZ+ZgwMp39SZFHTKacdg1IYfSbxpmeTZxmXV18trp/e6yku7zu9fS3HEsX?=
 =?us-ascii?Q?XhaoCEAsaOwyEwupqRrB8blxXqKPzpIIArAZNQ+/Zd/FVaBI1MBtm/X0avgZ?=
 =?us-ascii?Q?ot17/gIeOyufB1ULEd7dhA14+UiS6P2u9RDspS4jZMplChbqnXTJhHOxKbww?=
 =?us-ascii?Q?38020pE/mW9WcZgB/s4QUEsZQnVLRNlX5JXyqDsR2lj6LCwyq5qRQuOYCcZA?=
 =?us-ascii?Q?KA05vhapOQG6R8EeEcm6MZ40PDny+0ZW4BAfcuG3JAzAzDJRYuSYRMNC3Mri?=
 =?us-ascii?Q?E3396JbuBYYx0ZLA8xfYEont29zp3jwBqBEKY8pHhqxHcaeVVRAcJvdX+4Pa?=
 =?us-ascii?Q?Ai+APOmBz/PCkqDNDfUDKCDSIiJjBdB79oITATfCL3DEGv/MILzApWc/6xBm?=
 =?us-ascii?Q?B0jzUgDaHZ6oPMCcfDM07fb4kQSMV9z23oYf5VhwCUZwFC0kBbr3fM54grA5?=
 =?us-ascii?Q?9lqKVOhKwRWXwRWBjIZYm+2OWZ102ihtaRDHD9rEdN2XRsu4UCIOvJMSttCY?=
 =?us-ascii?Q?PDcfJN0Yr62JMQ0KMknvC1TrzWzTgTn7IxQZE/fuiweTa+KYTzfrKzRkDbkX?=
 =?us-ascii?Q?UpDtYq6xQQvMtjaCOVB03YZa7+fktgFgtxGLjnf+ueVXnkFqTBJ5UPxsKfC0?=
 =?us-ascii?Q?7CDmP+f49QbtGqAgLeLUwOpUY6MRpbKUve6lczjYr5M2MIxSm+oTkmaHt2q3?=
 =?us-ascii?Q?pGk20PQmYvOMopfvPg+lDcWwTKEnUKkIKULskBb9ZACd/9uS6/UDU1s0ltPP?=
 =?us-ascii?Q?jwVJJbwJ829dCCrpsK3dOSCRFld5XwiQG0SsdUcoKKZth+dEKzNwmLbqas+/?=
 =?us-ascii?Q?gdq5VxmVSNTA2MoV5HglkXPzdGNd/lxEguLUrD+p51LwrU2RfokQ/M6zz+VK?=
 =?us-ascii?Q?KXtB3NPK3z6P/9bauVWqVufTRcki2hAfOm9ZoHA5CGE7QWrATyAWerKQSJ0Y?=
 =?us-ascii?Q?xBiKUJYtWjxFUQla/V2fkPmCkJtxbympNYkApWfz2DR23RjmEX+JfI22Q8jp?=
 =?us-ascii?Q?PVF2g2z02fQyC8cYCYSenayQuFpmgg2VZJ3S4qFxAPZ+lBX8hy3GbeazjUO2?=
 =?us-ascii?Q?Zd7PJLE0+Py9WnZL/qBX1HQGriSfj6xCzSkjkdMxkkPWuZ8sh+H3Z/Yq8J26?=
 =?us-ascii?Q?a4/shBMOEXkG3muKSXoJZ3ACsH1pgQpFLjp2jggLcRGFDH9xYaw9vrJLiPH3?=
 =?us-ascii?Q?WoJx5vdae04=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4i+5JtqhzTTqsymMF9aVoSmdfKVpw8sqg1rgnzmw0bV1Rxsi8OL6q4pyQoFX?=
 =?us-ascii?Q?jx6M+SB8eOtlaEOm3+9EFxAkPAPC9uPKzADg6+TLo+LGg3726vAsTgLoYuI1?=
 =?us-ascii?Q?MQgVFhzySzB0rCZQ4OnnZQ9dQgs7rRsKBswRjCP/rfCsh5Jd55uXOMK+OTAc?=
 =?us-ascii?Q?VFl9f8DrnDXm5Je15Fv3u3SclLEVN+7Mi/0Rhl1UA5K0HH4boOBaUSgQ5aDu?=
 =?us-ascii?Q?Jl9XljnZsLYcMCPo4btMkDJqf5dGe1Lf1E5fZks5dVoR4tBBoWW+dQhj0aYz?=
 =?us-ascii?Q?enY6GyV+aDdvFGxxZN9x2dEcWkkWoEbe+UMTlWX/bc5u7Joz7zKoT64w3L7+?=
 =?us-ascii?Q?xGul6rGHbFUDTIy3t54qcnSGLRNGX0MU9GtR8fqP4Y1X9pLKfG6XSM6WU8Lc?=
 =?us-ascii?Q?4QtehUXqhIoc12rveAJBA4hyiiHOC6APCJ/BJ+9KNF8ADbnIy33sXoZpKfK+?=
 =?us-ascii?Q?xJmbIV35JjuseUEFsk4MRWm9TK849aGar5MHOXImxNtWAil8jLnv1m88cV4/?=
 =?us-ascii?Q?d9C/kPcRndLKtrtcmX7jKl2adtMnb7Vo0Hx/KLMO8mH2wG/yOX1Sjz9Qr1Ap?=
 =?us-ascii?Q?X7T4q8ZlPNxI7h9H3pLInNBJdSsLTxFkKtyZqTFkpN1LwD6OSazWkystlQu7?=
 =?us-ascii?Q?5p8LSMezBwZmpCr7tLBKqG7NA0FZApn2PKA82W38fLZACdvmoOwa+227msVw?=
 =?us-ascii?Q?XvROhGFW9UmCyf9xneBFQJUTUDetxMyTlRxxsQ0aqia8fkgL+K5faWl0YKv3?=
 =?us-ascii?Q?Wn8uHQwpEOYecI6qGUTD5/BtHN0Vml5ra8fkt+U9O7/qOGubHzWXLZpj7nD3?=
 =?us-ascii?Q?JgSWOFpDkyyrmxV3sIRPuLxGhOejA+EPe/aEvPxArXyxUgspzBBw5F93084V?=
 =?us-ascii?Q?KuqlIW/vkEo0eaaMpX/zFQN+9DmLMRjmNStmSwKSWvfhPYHKU4CXvt8vLpRT?=
 =?us-ascii?Q?483uWoGorllJL5R9kKhA5U4715SVXFgdFxU7heY88gLlh7bDp1giLNLoZTlS?=
 =?us-ascii?Q?ypt9/zVv/pluCE+UVcl907e4hKxI5fLDzxc0fO+Y1TsZABNSydGUhw77FFeg?=
 =?us-ascii?Q?vRVuShEpxAUqwnXhEvCiMzte8AZE5KmoqNwiqsAHIFS8w+lzcqtsr/9mevAd?=
 =?us-ascii?Q?Tb8SNOGchvTFrteTzEH0l7nvwQ3eiVvMTUMdNOZxECQR4o7WROTFNpYWmpZ1?=
 =?us-ascii?Q?l3RjmNXefwtP4cR1zzdkgAOWMyeT53y1JZU4qz3MNKMUBYoyLAxV1G9Oidiu?=
 =?us-ascii?Q?zlOwv/jGLOVe1OzGiyAtKbh0sEfCR6vy3YEPyOtF98sRJe0ou+jKNQlIPZ6J?=
 =?us-ascii?Q?EYyB6iIDT+FWDlz4bDUY+B3KDqxQsTNtXdreHoZSLvGH0DHRD2nwf/LW5SMU?=
 =?us-ascii?Q?0+LXVIrBX8aDv7tUY+GMiMw4x93sRk58369Yqkf/8OyjGU4yyDAETO4kxXX2?=
 =?us-ascii?Q?P2yNZj/59P68pHFzrEvTNEnTahSiQTQnQMSYs2M0I/2DZ3vIhdgIXxzQYpF7?=
 =?us-ascii?Q?RF2WKrREyuNhXG90yb48mxl837lOIKCi3qhy8tpYVTTvuhih919mXCpNEsRL?=
 =?us-ascii?Q?ShvZt5NsAMMxHltJ/dMsggr5492CiQJHQjHN+JgK?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: F/w35zldvqd9QfUe+cGhEy7D6AcQci8vcZlsC8pTEotxWEn3VmXYEh7T6kiH9I5DLtRvkUO8hCWFtvvgfzax8fG+4Ne+oQ8Ai9miIpD754jJoonntXKmNRmeVVW6IdSPYjnbKkPBMohsOfzWSuowXZOZX1kkenwMszvjS6r2qj87YE8dwvEB7bQemQLUimTg0W1uwAnQKk1LXULp2SyKxH3+RLgvYVYKG0AV69YKuDzv4FiNMwnkDDR4sh6ILDX8ueqGXy4+vldxPnVLz0uPNGAN9s47vAbb+U8hZLSum0ANnvZ+oXEPSLIFTs8D0BoF+b3yWnPYS/UvfLG/KAJsm6s0bIB86KZJAPAKjJMaD7n+GEHsYjv75GiFd/6sKUisWm5lVzql+5y6N/yp+DNfjbWQNLMV3DIFuKPwgj4mWsabRgblJChtLqs3wD0f9Cg+tA0ZheKxQjDkKZPCrpXX+HQu0JPBHGOMtGGjj1VSPbdOb3SshezL96P/+OySsH9py5bPy8CtX0XQZMk7ag8R4ROkA26GEGYn9W0hX4XB2G8mKa8hYqeKPozZNaX0X3nrjZHtcdYmysThOESz0CUAAAvnEQt0A5j111NzOijRvfI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd4db942-8a04-4815-1004-08dd995039fd
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 May 2025 16:46:40.7793 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: npOx5SGFPIIjS1gaKK57fBYNels+8iChtSEfkyH/3gTXekObMfkjOAbOz19KfW81aP+/nHoc/Av2vTH3BJCN+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB7783
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-22_08,2025-05-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=999
 malwarescore=0 suspectscore=0 phishscore=0 spamscore=0 adultscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2505220170
X-Authority-Analysis: v=2.4 cv=M99NKzws c=1 sm=1 tr=0 ts=682f5626 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10
 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8 a=RWRFOg_Kd0FKlj_qKywA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: l9StCn4Xba5OTlA0LJ5iKqeBTK4lrLni
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTIyMDE3MiBTYWx0ZWRfX1OvJE/kH3ZMT
 /yWyIJWnLUfeQsf6NQdWBNjDifFv4V9Iv+lAwoydP+etx0dlT4MItGW0/Yzb/siMBMs88ifPP//
 622BJGALknA2Ya5/V6PRduTsNAyRLNT4tptS9GrayYubKKgSzh10Y/lpRl5uAlOIxSp7O+KinGg
 kJph4n5w8Gg0R6BY1l5uRAmiFBKHPoO+PnzaIxe7nVjLM8RosoHAWjePg4sruGiLRUdDr3CzLKN
 fS2H11UzDcFW2MIC4upMbJyqant16Yc/Ebgb00B0TOrDgZdtt+izMPWLy0AJOoC9IprO4/5VyrK
 vNRkDNRqoinqNleZj+FOSe5OZtowG+v/6n/oYkmWHEEROtOVDomuom3UJX2Vx73fIkQ2bO6Sw7Q
 eF4JVSXWwbQMCg4/pog6SjuOyCA0LaRX3qMw6MEuawzo7b6bsbuamnMP/7vvommc0eNdR+ZQ
X-Proofpoint-GUID: l9StCn4Xba5OTlA0LJ5iKqeBTK4lrLni
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBNYXkgMjAsIDIwMjUgYXQgMDU6NDA6MTdQTSArMDAwMCwga2hhYWxpZCBjYWxpIHdy
b3RlOgo+ICJoYW5kbGVzIiB0aGF0ICJncnViX2VmaV9sb2NhdGVfaGFuZGxlcyIgd2FzIGFsbG9j
YXRlZCB3aXRoICJncnViX21hbGxvYyIgd2Fzbid0IGJlaW5nIGZyZWVkLgoKVGhlICJoYW5kbGVz
IiBhbGxvY2F0ZWQgYnkgZ3J1Yl9lZmlfbG9jYXRlX2hhbmRsZSgpIGNhbGwgYXJlIG5vdAphbHdh
eXMgZnJlZWQuIEFkZCBtaXNzaW5nIGdydWJfZnJlZSgpIGNhbGxzLgoKPiBTaWduZWQtb2ZmLWJ5
OiBLaGFsaWQgQWxpIDxraGFsaWlkY2FsaXlAZ21haWwuY29tPgo+IFJldmlld2VkLWJ5OiBEYW5p
ZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvY29t
bWFuZHMvZWZpL2xzZWZpLmMgfCAxICsKPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYyAg
IHwgMiArKwoKVGhpcyBwYXRjaCBpcyBub3QgY29tcGxldGUuIEF0IGxlYXN0IG9uZSBncnViX2Zy
ZWUoKSBjYWxsIGlzIG1pc3NpbmcgaW4KZ3J1Yi1jb3JlL3ZpZGVvL2VmaV9nb3AuYzpjaGVja19w
cm90b2NvbCgpLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
