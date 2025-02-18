Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 80DD0C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRux-00087m-Ts; Tue, 18 Feb 2025 13:02:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRuu-0007wi-2V
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:56 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRus-0004sO-Eb
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:55 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMYmM008505
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=KotDPgA2prUHjjsjPR
 vmVy4E6RcSdqH4MigP5878BOA=; b=ArFuR6uABh+CuwsATJDQ9wG1d8ALViM82p
 ZICFTn4pF1KyrJE0xKGi0Pp9Mt/aOshvj5zk0O367ptNZxYQvb9NBpw4R8ZD23Lu
 lRAgFgRWYn3hO+8hUBvYWIKcXMg3Lx4wEYg5Qra7/H6tKhTn2tuqeSD4NwQD9DWX
 RTF9HQhaJbbFDdq7Fr/p2X5UO6pa77sUjqceX6RUZaddoiWxeJXmBgjKPqKcMhi0
 +l+qsP71xPex+QMtIl8C3cJZEPn9NWisk1hesuNQ+EM71yEGmynBsMi68pHbdgx8
 mhmWAelK53yPLrjNX+ZvzXrNllqc3PITDkPx9HLqY3YtzcCe80gg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thh077th-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:52 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGiR5R002133
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:51 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2044.outbound.protection.outlook.com [104.47.55.44])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcfnqty-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M1r9b9LdEnczXbQeDHjl/AoaYiUrA+oazN8Q6hrkO/tEmUcR2EF11BtZuGxuzBxTB+CD1sv1WAH9W915U9ALjLABgTuSjJYNiYQjoTOETXHfichlVfPAFCpLVObUYAEWAqhf2y87WFpMmnh4M1Q5DeafWNVEcNF08Emap03EMOgrDwG2p8UBV7fVHwoP7FEOOvTNv+5Mj++GdoC2EQ0j5TkUH326oq/2+U1LOgUjk14MupKCNc6NOHInYBqr3ucIQRcHrDBQrbA7M1UgX/byQ+RtqTF/A7mvsMamulgFODxqEn5JlPPUVPrk4do1ZU2X7r+YloRctkK+7p80uoS7Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KotDPgA2prUHjjsjPRvmVy4E6RcSdqH4MigP5878BOA=;
 b=dwPPpccg0bi5pvvuk3ShkWE5U1JOK/gtA6wc4IYvcJKo/KIdkI8ER2r/6aMx8heA0YR4iTu2uQoyTxliWvXIoSH3PclimMfYwKP04hj9RtMyVzDsiwnGMCdVTwxBxJCPI23ixGYkQzanRgkUhs3O3Ne4cP4Zp+3RA8eqRJbMaLpDM6/FUkaALpCQK/TiLU/m+ztcTVGG3wx5XtqDuzddFqrZAbkat06qEDir2fRuctcd85NutooGxC9vKuhaFgHJbaKxBHR6XMYodya3i0WhTUPcoHHrHgLSc8XGxF2FArvSoa3jNVXtX5kOuaGueLIhzkOyuAffFJ1oTMpAFj230Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KotDPgA2prUHjjsjPRvmVy4E6RcSdqH4MigP5878BOA=;
 b=zKcXi0aW3/steoCJ5Im0on1LoOYGYmrLY9orN0sMvfQfRgMcjsicMKeXz4x5+QgP+8KvC2qbMm22KJymxitvCe4r1JrkoYe7JbPN8cPEae39KJIvaETuqaBzYx/rsRsZgYFQZJIfQrUQhGV26oS78R3FxvcByuVY01pqtA1fdrQ=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:01:48 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:01:48 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 08/73] fs/iso9660: Set a grub_errno if mount fails
Date: Tue, 18 Feb 2025 19:00:14 +0100
Message-Id: <20250218180119.16617-8-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0010.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::10) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c4c7268-3943-49cd-34bb-08dd50465063
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?mDYMYKKRJaOKTAAN4DZkutFObMB0sDj7V0htsC5EmV4Wn3y12eleRNsJGKid?=
 =?us-ascii?Q?l/8S1WzXqqR7ohHM7pt93Yoo1q2dSWc6dFa79OcaC7C3kJ+tygqzmsr8QTRU?=
 =?us-ascii?Q?3OBvDyx4Qpz+j4OIgKcTq4SMXzC6KSg/bp1lzqa/NILrZ1jZpGoy9NXZLCJs?=
 =?us-ascii?Q?5DzTD+gOCmEy3stRb8hX9jXUE+jJQeSRanNUdXVGxCaePkxsYEe7ECPT8tpi?=
 =?us-ascii?Q?JhdAvu165VDIMo2ts/S4OiHP+pDg6IrjrIhtzkBSaFImRPoW1ipT5ZzEjNCC?=
 =?us-ascii?Q?275dhx54cpYbhaSMGzL8tEsuceSVmBCoQlepPOgXAHDFDR2gcvF8bPv62zLL?=
 =?us-ascii?Q?tWv3grT0haO145YO3Ca80gr8csMZEMbUBua7ceSy7yi8foSGfuLdvBUQTXY9?=
 =?us-ascii?Q?/j1I8SXvoOjdSXWNdrVykFXNjAdsvjSkVTSRCDLBiTotbrmhfGqpbfzTAiWH?=
 =?us-ascii?Q?Fui+A4UXWivn4JrqxqJHU2GfZ6/i7mJxXTHhqeEoGmIrElJ1zLnnQAwR+gDF?=
 =?us-ascii?Q?vVyDygIA6fPKVCIo00Uzw/SJSvvRh0Q+W9WzToRV22Hcu+X3Ek0kj/TcYPom?=
 =?us-ascii?Q?69s8IUbaBNU7rAyTmyi7SK9EgMPdrr84wx9pMJK665mNlAlU3pUDHRN2UN0X?=
 =?us-ascii?Q?vMEy1SJt3wtTsRDpkhFg0rSm/8KZSBoGXVPQiJgrZDZwlN+v5z+WTcnSWaf6?=
 =?us-ascii?Q?A7xXZzF7JBoiqRK+qIwzfgp6Rpi2zsYrJWpTkafGp9rkdwXxXxE7NgMfXQ69?=
 =?us-ascii?Q?yvJ0lZfueytyz6dmjLVbnU4vmkjFofdNOADntUgfstUABOIsGWbzr4gWWHMf?=
 =?us-ascii?Q?vmjuyVV2RSYObnc4HeL4KFfT8V+kBT5nxfMIZLhT4zUvgxFAk1qOZMppGFg6?=
 =?us-ascii?Q?seYI3Bkc1q1kbrOnHpNLWh0mVIIK6m30fnmmd3y0jExTZKfZnPp4YKk56dgl?=
 =?us-ascii?Q?oNs6Uqvlt7AUZy0Bn01AHqmfUb8h/ietVjSBvJwZfucD1BJ8lGnfJqeyFL1t?=
 =?us-ascii?Q?zbQqK2ktIF/w3q3j/fIX9pp60fUBB3/NIoCMXvLxURBAdxQhwZoQUVSaNzLz?=
 =?us-ascii?Q?8ubHPpp8yb7XtpRGmBCol7nYWRiS1/xikJHuJKPofUN09OLVVPW7o1ST265H?=
 =?us-ascii?Q?C3+n9YmNkNLkjYylZZohTD5P0TCMWuvefQJp8DguqJuTCaQdRoorGQkBcHVC?=
 =?us-ascii?Q?LiNKzYobTRmmEkYh04u51plDuAOvC9h8+8vdSV1uWS/NV3WtzjnGFZ3a3XDn?=
 =?us-ascii?Q?GTnQrdU3fvga5dac5fBuwp7b82V5+YKkmdHysr95oI9EWVg59gmaQ9R14RBy?=
 =?us-ascii?Q?/t814kcwOFtgGv1xJRzup4OS6dQbnnirjwnIGUsJVWsLVC8nyfrBMPpnwL06?=
 =?us-ascii?Q?aigIDrMcbkABWy9vJFr1pMQJxdt6?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?V0qxS6Vv7OPd9YA4xsIQjYn0PEJJv1IrjecEdQv1i80nfRJp06f+YiRtDVVO?=
 =?us-ascii?Q?U6yE5+jbmd5wO9q0VUhGIQzPnXZ8BRghymZiV2Eb9kTUase64XiaWQuHrbgD?=
 =?us-ascii?Q?KqLwuAW2F5woMz6SVkWSapCFvOh4CSBZ1PntFTYbxiWGJTO5tzScGj/UYXZm?=
 =?us-ascii?Q?GCpyDtaQF9+8WIxlfrIAXGH0L0HJk+tlgv9CG3tzjr3oeSfxGt/EoNQOZEtk?=
 =?us-ascii?Q?VYmtJRGfg6eFaNboCUChCWhS+wSsbPC2ebmTF12B5E9hV733MJTck4SM+043?=
 =?us-ascii?Q?Hm2jv4Gi4MNr9rOJXi8NVt1IQl3ixf50Fa6fc9rNBVpzQ719w9zRCiyAKuOl?=
 =?us-ascii?Q?10XxFiw9sDmN8syXlvEFX017je3CUiO6LdHm+nOGaxZ7aQvOnwoLfLOmeOAn?=
 =?us-ascii?Q?2vGlW6AxZFQrI4kldQtEf7O6i9HsSYFWaxsUkTeUQwx5jlzhE7nKYBmYt3eA?=
 =?us-ascii?Q?uHd/28QBSl55UTV8/WXa5UsbslJ6SXZAYOy/MfKaZDi1R6MmtNoXBd9/6BQT?=
 =?us-ascii?Q?k19v9nC1EAf3qaK5JUWDuvzjkVeeMm2ZpEFv3IwogkWi9EWQpy+irHTePBvS?=
 =?us-ascii?Q?zz9bxWwwQEv8fcHG+Karqzryy4bl3LxqHvSLDxlcqMNx+L8FkaO5xflwo7R4?=
 =?us-ascii?Q?3st9sCVKilZmfUJCIiDLXMTroAtyoGARa8VfINnMLq8cJbwxTBqDV4tAJaBW?=
 =?us-ascii?Q?4ktueVNJQrjQ0TxoS+rXlUwvIkcmg+GE1BnNRc/rVUctH49aYNb/1YtjhrqT?=
 =?us-ascii?Q?wz4SeI8Yd05NpiMuuabNd3ffNRVI7XNm/gfp/zSGfihVuBMeTYJlDE327xRl?=
 =?us-ascii?Q?70LilGJUZDO726/vfBrhVkqaw/T3J2j0+JsDKu1MZzKRIf2MUxYobY2TnXtC?=
 =?us-ascii?Q?VCcVkbgyeZj81sVWhaOMMUiX5okQ4yRgfnRnPXcLKqKfxpX8IIFDVF2Ky/z0?=
 =?us-ascii?Q?YzBfq+Wx/61yWf+BAmVILBHQwGxx9afsg9IpnP4DL/HiiSQd2Rggb/22KJJW?=
 =?us-ascii?Q?gwzhGYN1jjnPa+9OdMW6UgL/E9Lq3EqmkDg7Y76sE78umJz1mhvVy0ZGhpZ1?=
 =?us-ascii?Q?FMFwIHW9SsBW72Z0Rk6iehQMNEn0ntPq+pgsY37LzeuqW6c2WG3M+h1BxtMQ?=
 =?us-ascii?Q?juhmPpUVyj9DtXMVHh/+3grQlb0twh7YFGcAaUHb8JtrwiYtF5j24MyQdPCI?=
 =?us-ascii?Q?m5X4NCO22jOWDISyPf3w2LB/E2bQDqcGyK1dUF3ikp4HSCzqvwuhyQbYFEtd?=
 =?us-ascii?Q?JYGw0aOp2Xe7/QgpuHONRTY2TGIqcleQaZs8xyuJ6j9STRafbPWBiQGGo/AY?=
 =?us-ascii?Q?BUJTZyJrDR0YVQ4AKOAE/YRhIIljkcvU9f+oLpUtlNxLftysvsyxl7OfRYvy?=
 =?us-ascii?Q?vvqAyIYC6LCHbLs6JaIBqvhgX4+kPEaXCO1Zbet4RIJaUj2iAqyeXu0dZZ42?=
 =?us-ascii?Q?g3mO/xH3RAhVUqEc3Mk4YNReOBJ8LSFC++DptmsYDN97ALFinIuf5mmEUEQV?=
 =?us-ascii?Q?E7FR0STww5rI6HRaZiVDEgrp9hVI89Lg8iHsiA7NID4JwxAIjA+pXHFnpSzf?=
 =?us-ascii?Q?TbBI45mhdvxrC3ZRAS5Q71gFHJWAh17dPe4Xo/9wLhgR6HVDN8lG+6HaiiT6?=
 =?us-ascii?Q?ng=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: U2uBqhjD1GSnHPswRahu+HIwH63zuaM9uatEEINc+u+j7q0tYZMAecSvJySAQDRL57jMX0Wt2mH7wV2gqnIvn7N3ql4F9jQp1y3zNAyfgBF8yA+G7xRgn9gTBjiIrxtwX/ZLNdoAY8A8yHP49cvOqeVWQ0NEflyM90ZOfnYk2zn3xDbBf8qzZFTSYyI+/LcWN7Z90ECY4Z4fVL1NCn6AFQRJp+GLjTk/e6jNuPWtM2XfUF2mL+WDkUxYlh2eaNKwT6i9JGn/gOuzq0Gn4QYrm6wO+O/ShTLX4mqoEZ8kbjHtrbnSEfLC+mVZ+ZlbvfR9Cvgh6Jtj3oc10EuIRMpTVARdXbOvAbIhq1ewvw6cvcUpZYDqcDNftyKZG0ow1AT51fzdcoy98sKN1GnhDVNHBkLVv8dFp0+z2zMCNsMJg/TcNvpMb/wyDV7LOtbnZTpGzKv+5jq//S/d40XOfvOk62/NLee3REOoaN61bmNvotF/jZJPRUQ3BhkiwStZGH0yfsvzzrTNUlecmR5v08md9P8qUaZFqsVvWlA2OyAeJYEs8eGg+/PYisJr5cBfgWgoJ81UesO2R5+iqARTsFlaa8wDksnf3OWAyDyct8kP4lM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c4c7268-3943-49cd-34bb-08dd50465063
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:01:48.3951 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WCBGoWPLpCvUtbN1ozICgJosCeGN/Xn1Cx67PXMLSOOADp6kppRiOoXCJEEy7XDI9U+SJE/CcOoiLeGwFk9SDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: hpaBqZNat53zj6RNlYW9sckfuXVVM12W
X-Proofpoint-GUID: hpaBqZNat53zj6RNlYW9sckfuXVVM12W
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpJdCB3YXMgcG9zc2libGUgZm9yIGEgZ3J1Yl9lcnJu
byB0byBub3QgYmUgc2V0IGlmIG1vdW50IG9mIGFuIElTTyA5NjYwCmZpbGVzeXN0ZW0gZmFpbGVk
IHdoZW4gc2V0X3JvY2tyaWRnZSgpIHJldHVybmVkIDAuCgpUaGlzIGlzbid0IGtub3duIHRvIGJl
IGV4cGxvaXRhYmxlIGFzIHRoZSBvdGhlciBmaWxlc3lzdGVtcyBkdWUgdG8KZmlsZXN5c3RlbSBo
ZWxwZXIgY2hlY2tpbmcgdGhlIHJlcXVlc3RlZCBmaWxlIHR5cGUuIFRob3VnaCBmaXhpbmcKYXMg
YSBwcmVjYXV0aW9uLgoKUmVwb3J0ZWQtYnk6IEIgSG9ybiA8YkBob3JuLnVrPgpTaWduZWQtb2Zm
LWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL2lzbzk2NjAuYyB8IDMgKysrCiAx
IGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Zz
L2lzbzk2NjAuYyBiL2dydWItY29yZS9mcy9pc285NjYwLmMKaW5kZXggOGMzNDhiNTlhLi44ZDQ4
MGU2MDIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9pc285NjYwLmMKKysrIGIvZ3J1Yi1jb3Jl
L2ZzL2lzbzk2NjAuYwpAQCAtNTUxLDYgKzU1MSw5IEBAIGdydWJfaXNvOTY2MF9tb3VudCAoZ3J1
Yl9kaXNrX3QgZGlzaykKICAgcmV0dXJuIGRhdGE7CiAKICBmYWlsOgorICBpZiAoZ3J1Yl9lcnJu
byA9PSBHUlVCX0VSUl9OT05FKQorICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgIm5v
dCBhIElTTzk2NjAgZmlsZXN5c3RlbSIpOworCiAgIGdydWJfZnJlZSAoZGF0YSk7CiAgIHJldHVy
biAwOwogfQotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
