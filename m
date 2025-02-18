Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D766DC021B1
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:06:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxA-0006ot-8g; Tue, 18 Feb 2025 13:04:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRx2-0006Rz-FF
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:08 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRx0-0005Et-In
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:08 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZt7031371
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=BQBDSxjVvyIftHcUBG
 dB+vwdbi5UiR4dBEkylLLfvZE=; b=og2OZLKrdLykCVArGSFhzOs+AooYk1xLCj
 XxYyE1hkLnFvidHAfcaW5RfgbbNMNmrFHqcLLv6ymyX5CqO1KJ3rBBZRJ5oyMXYy
 4ilDKkI7fl82sUqb2iz100jRA4S02numEnqmaEAcy0nIbxFAt+ufKKLD+gK3gEDX
 2hBBq9UEPvk5LqkvwVE35iNe6Xzeb8wC2J/D+eX+L1n02gauGfofRXJn2TkCKCqc
 8jg+ZpjcrkPQ7KUpXSUVbhHHHl77nLffXrTyfabljhEP6YDvw0Y6TcpLkBZ1nMxM
 EzmVFbsvX4NGZu0zLJlo6ghPE7DrYACavX8QPEN9OIoJZGBuO4CQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tqxh6ur0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:54 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHRpXe028484
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:53 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2045.outbound.protection.outlook.com [104.47.70.45])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95xjk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cw5V3yN9YmDx8TAR3tJcu1Dl394TSwaY16KlZYLuguEP1S5WfiTBZVJbCgRYHERT85UQxFJilvTKRU1oS+MzaHr7HqiG3rCWIPIAjuEILwLYBmUXMVPCgbrjFMDYt3zDOnjaiLQgOIfJt2BnmZ4YbnfTLJJCSQg8+rsgu2UTbyD9BPxeoOKqgpE0+/LZz8KRnylJBzYfRlIOgbGCnCvikhsy3ZADF0bHJh/NXJKzWhbjHjFcW6gnkRQttSuGzI+XfbfCs1M3tTQcdmHAXVPOCV48Vxz2XUbx3KKB9wl6Da8rpLS/JUgIscAkoD1Ds4nNo0XCUOwZcUS/fa2YLamIkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BQBDSxjVvyIftHcUBGdB+vwdbi5UiR4dBEkylLLfvZE=;
 b=QqSXXcHoyJZJ6UczF6/08cmlClN2UkhyFqu580m07wK1+BJLx0nWJrTk++2WQXhkb09Zp5nyAQE21MHdS6b0HNVABnGD9Djfni64ZXxeKPYdtXxCPyf3jzZwYXG5O7HktdwlM5o0JhnXU1Tji4G84XVf1kwqrdm6I+MKG1/V5KfqpSG0L9CtFCwrDpoIuPIZpV9ZLefzcUBgf4R6nTvIxRRoxUjFpADWJfxLenL9J3UnoXg2T0ucn7VjEzqZ15E9JBRTgCov1tPk7EI8R1vCexU69n/T8mTRn8jw9R327bEpLweyBzT6Aq8xs7ZWlH8z+SsIiIV8LW0p0aaNdJWLXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BQBDSxjVvyIftHcUBGdB+vwdbi5UiR4dBEkylLLfvZE=;
 b=UwnAwNrCtQVX61N4mDeHIyxlyAsCxEPhLQXoVOrwcGxhrHkzcMWpQhbieZtrsNn1PZ4cPHAGU2nMdocA4Zwz2srK5IW/8ydazZgmnKX2dtpgQC8CXEcdWS3TdxL19S614+ECJWw4h/Is62zQKkuGtT+B/Rz12rk98LnRbpMAkrE=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:51 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:51 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 45/73] commands/minicmd: Block the dump command in
 lockdown mode
Date: Tue, 18 Feb 2025 19:00:51 +0100
Message-Id: <20250218180119.16617-45-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0006.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::14) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ade4dac-78cd-4061-54c9-08dd504699eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?0sY+etReoJyKKgG2oadKGDhcQ7LCnjls0m6fTxgYBbrp8jxZDvzd2Np1z+hh?=
 =?us-ascii?Q?zZog3kAWYAIopfvZmXEumEXGhV9V4Ox/4x7THapIZUoVamiQWDkqGl6zsneE?=
 =?us-ascii?Q?HyFK6Gao64hpfgkBtW8ZQJGhtFedbfE4QWQe+BC9z7xV56pZlaFmOxQ4T821?=
 =?us-ascii?Q?aNJ1zQB+JcQtGTD2SFI7kkLlPBsToYWNlLKTYnrNWf7mDhh7ubSLr8vYXgDu?=
 =?us-ascii?Q?tthZXs+fADHl4zpvdx6L9rkeXIhtnECo5D5XHXjbTY5Ee0U7kW5wCJECNmEj?=
 =?us-ascii?Q?h5HEv9/0OQmp1PEe0+feDEbdBgF5pMMuwzl+Y8oQm2C63HQzaBQQRxvUmt16?=
 =?us-ascii?Q?e9HNLxXjCisSqgUJ/XW9stTAV65dW5yVKdxyRy7TRwtgkRKvpCnqdYwJ9LIM?=
 =?us-ascii?Q?1Eq+BnG1olg8pQv3uDBEZEWunU68rXGUXztToHC2CBkasUYTfGtTzG7y6/jP?=
 =?us-ascii?Q?ElRAgrpfnzUZEJFe5PIH4C7dTdvxxuaaJL2S1kGYVGHpAKEs+BN8S+wa85yy?=
 =?us-ascii?Q?7gXsC1EV6NVeh4/QzcTptD8UVMZCWNbGpQqkL22C3cj8I7XUx48sAFvN3jM6?=
 =?us-ascii?Q?WoyhEWmL4k6RnzDXUR+RtETnn3ngQ93iqK2V53QnkhF2IvefSO324K8eK7GZ?=
 =?us-ascii?Q?EOTuHdUGrroTe5ggz7+KTumsZQ40znJZ5YC40M1a2dklMWRwFokK45N+vU0D?=
 =?us-ascii?Q?BHv32Sox/qFXGOuz2hgizsbAElX/Z7tk/L2dWD7GZVJUUiojUfNIr1q89KHc?=
 =?us-ascii?Q?tdBlANl1ROCzNeLo9EPp3X0R8ury6FV1iZVIQbp7BG0KB9XOH/OJOBiZOOTZ?=
 =?us-ascii?Q?8lfOMWq5sKihM5o0j7j5GodBufelhrrcw4hOF7WoDnEaQNxvVVX9SugsIeSf?=
 =?us-ascii?Q?msad/+hDH/eT0/Wxf9auFWCDePoRPJOfcPvqEJJw47WkItP6gU/ReEuQkSYS?=
 =?us-ascii?Q?BVbyhvV3piy7FEM4I9Xlu3qTtNg58glRPX2/OYMvSKPIMwGYmLVfm33JzPG8?=
 =?us-ascii?Q?vPmIWYU5TAWGpzWQ59lkO61yTZOcnCFKZDAp/q2R95Hd5xdjWEntI/jh27in?=
 =?us-ascii?Q?/vxVk5NngkGN7GC85k57rF8/AXPLOlVhjGd316fkNrzdNIH/aQlqsLrFJadY?=
 =?us-ascii?Q?HfhsH9Yk7cOIMKSjSqYW8ZDmWP2hD8cy0Rtq378BkvSykm3y8v70ysMqkDbL?=
 =?us-ascii?Q?LS6wc+APamB1FwWVLocGj9c7dD5gY9cIc2zIz1yj6v7Sq/upVyN3+sUgDqsx?=
 =?us-ascii?Q?GJziCjuccGf2XmXBZ3TPH4pehJJkLbBuuDOelcf0quBKSdut61AF8UbwkDa6?=
 =?us-ascii?Q?ULFu4DWZFUJYAOwLhMTZieaMCcBS7rUnNu5dp27apUbo/aX1W97TdBYM1P4e?=
 =?us-ascii?Q?e+9nB/vrWpOubXSAEIlnj17S069N?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fyGQ+F/EQ5lQo4iFOztQMyDE0QDo8te849WOsLAw8iJ4/Z0OEIk/ieolY2KX?=
 =?us-ascii?Q?8LFO9o7hHRX9ThmWojLr18MuiVlyAk1vlTG8Dxd64e5qHCnkUoStjcPuU7vO?=
 =?us-ascii?Q?wbXTJya1sekWPS/9zly6lakcLjZi9NKdfCjNYPzD8rkbcnPGDW/4xLAsK2fQ?=
 =?us-ascii?Q?o/dVyX0NWaKMkJ+/OR5DQn5b77emfn3pMKic0P/jKMwjL6z0hwhS+sxeY/gO?=
 =?us-ascii?Q?hEURV1ub8ZxRHrkV4ShLthKjHXrNYQAgTQ8KGjpyFJTtH4a79DZfrFOTzSHb?=
 =?us-ascii?Q?4T57dZDNpw+LENzRt03AoBmM6+44foDztQGnBm2hpF1nPJl6Gn6Fbo1b+1E0?=
 =?us-ascii?Q?hZ1Ng3IKD/lgmOUy6dMHJdayBrMlt79bV8hEpOfKKMR6RWWZokIXRcH4/PFa?=
 =?us-ascii?Q?yKBXiH4BWTrgZIYcJk33o/u38IEHR7tnWCsdb8k0QpYvQZLTdQ+BT4LElJMM?=
 =?us-ascii?Q?G9ZRTRUAw/iDJoWhCrnpmCD/dKNuEVq+RrMyF8V+QrMQsAa71uZGLkuussxy?=
 =?us-ascii?Q?bPX0AOqbG0oz68BmOAZnWe4+u4Gu+pDk3IEv9aMtL6yEJmIfAFGNPoZNw6/D?=
 =?us-ascii?Q?MqbcZpQSNJ/o9yUl4CHjyXL8ix5Q8zHrbjlh04n3yf3yq37qhTcup0FAtH9T?=
 =?us-ascii?Q?Y6Z+dQpumpEcDq9jFuFwK8903Gt/TIfiYkQ34ouaKbMwTie3DN1VKl/FGouY?=
 =?us-ascii?Q?2QJJ3dp8+RdSt6gwNGMeTN9HCDZI2XtgCe/baoHTDXiDJxTnC9ZNumWTE7lM?=
 =?us-ascii?Q?kR8ErptXvCA03280FiZTsxd6V2H+C9UmBJ1FUw9mtS0Z1FTqbBpxCAjBIZ5C?=
 =?us-ascii?Q?GRry30CaH+HNztYYSA1qs0ACMFSohtk4facvIJUv+9tOaqk7JBOWyokb245I?=
 =?us-ascii?Q?2sythuN6P/u/8CYLrla0brWP0rPOxyFVqc7rl31xJjcfYbIUN6qzByz4Jcs9?=
 =?us-ascii?Q?XQVeQQ/JXC8yrv/oHXRWK55P6Ce/II+ZJZ9LqRu8CeupQBLIpjj8qASRuMt+?=
 =?us-ascii?Q?NG50SggaZwmFDFnAfN5Fy6haxQQqHRe623pBPK2qg/1IuI9SC4NcSZPlP4f+?=
 =?us-ascii?Q?PhwGtjvkneOjOnlzUz5E/f0yTlEi36qCAFzOt5f3vtjxuSttLY1OePjBDpNu?=
 =?us-ascii?Q?vDqccz5Ir3+QU4uC9dkv7tDLN8MvzrP0X/f1HmbE3wwQHkx4WJbZGLZsdr+Y?=
 =?us-ascii?Q?R0PQfcylWCzIrw00vzc3BRZEeRJIl6MnHHa3uqJ4sRcynSImt6Cg1m6cJlaB?=
 =?us-ascii?Q?esnJw6Rj9PPsNdMB2FyetJatlaShDyN3VBaQFbFog0CtspEeto0VJHn4AgNi?=
 =?us-ascii?Q?DnjzQtoGvGrHSb/7K4+PmXPeu5SC/eMUkbAkccXx1AemZQdLxRPzRogIp2+8?=
 =?us-ascii?Q?MUOB4TYqx8aGQyq+TVtaPwwxqNXg1jjtMFpsy3kHMS2bBZJmmdXvo8LrYZR9?=
 =?us-ascii?Q?jfAu3pVuNaUCn+CIaeCaH06C5xH8MB5kLYoX+PMIWff0pC1YBgF9RPbGGIRz?=
 =?us-ascii?Q?aDiH1kWEAWOb/Bv7KytyRMD1YzXH/wUB4ChwNrjyLGGbMTA0g3bfziec5UW4?=
 =?us-ascii?Q?K0LnWx6PBXVIxt7S7cumbvMiOOU2y0fVUWB+VcNmkFqFHUycrLBIkbww4oYq?=
 =?us-ascii?Q?3A=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: mlNU5DRGWb91e+hpAJFs89yIcHJLr6z+obxY2aYT2oBuDVsgb9xT1XoagqSa1MCUNJVUiX+NydRPYU6h1eKuLXzq2jFoBLWXnW8Ez4NBOoFuqt24OrbHiXoiIt2h86pfq1IXgeYyIm3l/r0wKfrulcbl2WqxPAzOO9NQ8WSZn+CSs450kTmarSTc17rlc/s9RKIXJvDZdZKqLUZ2Vsw1GkNip1it1IgJjMbepplqrSU+8iaWNQIX9AT+4FzuyxcZy8uC1b/Rxa34sZelEssxNze09bfwKxB7zUVfrnECenthsgbkUlbpZLYDRa9iTD2QPKTvAxrTpaSVDMDe7FnXEAZeiIGvwRpRzYAMpdfOe1scQfj9KsU/yu8bFTGeh0dpMQqI7I6dhuzF2NuHMSJHdxisvkX4jE3EhtxH+sCX466ijZJrjC7iLb+tVIf+roP8uyyvRK0v2HWzcHV27TwUK/Hpc8SM9lWXU+LHeTHzI38jqXAGiq2q0zrum0dOt8jeAHwRUD+U1m/fyi/FHCE/ZmLCUOeFUT4j7JsEMpRw23B2zKyEIIoTtKCvMP1D7PoeSd9Zpzp9fhICVQyTW8NKk2jVn1I33FXWCF1xPGbpwmY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ade4dac-78cd-4061-54c9-08dd504699eb
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:51.7667 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y2PIXO8sBfpYC0UrkErawsW7WAT/FwH4UzUgNKjbF+OR41NK3sz9v/IvUG3jHJovAwKvdwEoen0YJFt1mGEZsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: iAx94xAIdzZWRgg6nnW8Cl_9OgokfncW
X-Proofpoint-GUID: iAx94xAIdzZWRgg6nnW8Cl_9OgokfncW
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGUgZHVtcCBlbmFibGVzIGEgdXNlciB0byByZWFk
IG1lbW9yeSB3aGljaCBzaG91bGQgbm90IGJlIHBvc3NpYmxlCmluIGxvY2tkb3duIG1vZGUuCgpG
aXhlczogQ1ZFLTIwMjUtMTExOAoKUmVwb3J0ZWQtYnk6IEIgSG9ybiA8YkBob3JuLnVrPgpSZXBv
cnRlZC1ieTogSm9uYXRoYW4gQmFyIE9yIDxqb25hdGhhbmJhcm9yQGdtYWlsLmNvbT4KU2lnbmVk
LW9mZi1ieTogQiBIb3JuIDxiQGhvcm4udWs+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRh
bmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9taW5pY21kLmMg
fCA0ICsrLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL21pbmljbWQuYyBiL2dydWItY29yZS9j
b21tYW5kcy9taW5pY21kLmMKaW5kZXggMjg2MjkwODY2Li44YzVlZTNlNjAgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9jb21tYW5kcy9taW5pY21kLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL21p
bmljbWQuYwpAQCAtMjAzLDggKzIwMyw4IEBAIEdSVUJfTU9EX0lOSVQobWluaWNtZCkKICAgICBn
cnViX3JlZ2lzdGVyX2NvbW1hbmQgKCJoZWxwIiwgZ3J1Yl9taW5pX2NtZF9oZWxwLAogCQkJICAg
MCwgTl8oIlNob3cgdGhpcyBtZXNzYWdlLiIpKTsKICAgY21kX2R1bXAgPQotICAgIGdydWJfcmVn
aXN0ZXJfY29tbWFuZCAoImR1bXAiLCBncnViX21pbmlfY21kX2R1bXAsCi0JCQkgICBOXygiQURE
UiBbU0laRV0iKSwgTl8oIlNob3cgbWVtb3J5IGNvbnRlbnRzLiIpKTsKKyAgICBncnViX3JlZ2lz
dGVyX2NvbW1hbmRfbG9ja2Rvd24gKCJkdW1wIiwgZ3J1Yl9taW5pX2NtZF9kdW1wLAorCQkJCSAg
ICBOXygiQUREUiBbU0laRV0iKSwgTl8oIlNob3cgbWVtb3J5IGNvbnRlbnRzLiIpKTsKICAgY21k
X3JtbW9kID0KICAgICBncnViX3JlZ2lzdGVyX2NvbW1hbmQgKCJybW1vZCIsIGdydWJfbWluaV9j
bWRfcm1tb2QsCiAJCQkgICBOXygiTU9EVUxFIiksIE5fKCJSZW1vdmUgYSBtb2R1bGUuIikpOwot
LSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
