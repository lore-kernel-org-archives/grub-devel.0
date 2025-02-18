Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 08964C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:06:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxD-00075y-0U; Tue, 18 Feb 2025 13:04:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwq-0005oX-Rl
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:57 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwp-0005Ay-4m
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:56 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZt3031371
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=CbvNG0KWou9ONU9S9a
 1CwzmzvCJjMnwA0hIBo+UXu3w=; b=Czd8VUbTVE3zNypdVdV0XOltIyi+SoLxEv
 JF3Ww3bz3JX1J+3iSRTIeGt1SkciqTP+QdppoOiR83f5MQ3JCIAUw4n/bwiY/+sW
 R07BNwR50850HWT0BJmOFqgJsf3Vqu4EtSbQyL3RSApdOQWM6mtnncjIXl8jcc0T
 XL9o1eSpPZsui4InkgdRRrGXEFh9f/50MQb2En/5pxTyXLccoopiavAGSuIOiZ01
 RTQZzO+puNse+XFsRlLbPikSeREkoyEh1hQvXpomRHldMfz6ERCJ+hvFu9muhH7y
 2YY++ztjMi1LD0x9yukqQUXEjJMyzlJZjTeNOKLyelcN+S5uHREQ==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tqxh6uqm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:43 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHgKV7024959
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:43 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2045.outbound.protection.outlook.com [104.47.58.45])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cmpw-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KQVWhCbgciB3IqsHO1fUBFCEwhso+RukFa2DlzNn9KBbUb+D8tdJm1EdmYzhNxza7mG+HXqdogT21gVOmsBuZm4rBuybAurlujRl9Kr24DL3LfcFJPC18glXKrYVF/Z78oDBiBUG51Q1pPNquhnOR942LXrOo8TAoS46Y64ZLuxPW3RolvypDmwiE7diAEkZbaRgfrS5p3I0RHa0iuBq+s9iZB97HjgiLopRh2q4rTQVRfQdubhmIZl9hlcjD5b8u0Xn1P6Hub5/YcUUiimiTZrvHZb93LzeDbdKk5M1O5sNNbYxseDomLntlSxYq1C6rxI3kQuz7hc/g2aq1rqIDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CbvNG0KWou9ONU9S9a1CwzmzvCJjMnwA0hIBo+UXu3w=;
 b=aDUxP1P5X75s/tpRx1jt1ai6i5kS0PkRJ2W3fNZrDTR1D+IZI8OO+hCzOqUbjY6lIjE/Lc1pmRbP7Lxvz83QgxVdGD4oPUPLFyo2eI5TCaCtD/dNzX27ERlFenM8g3IndpakGBSjVJxpjGGardljs3kHfWF8glB8qPv9rWB3uVtzHTtcvAyVc/HGCZClNedWNT4QQAmK7DJyHD/n7u60Wx2Tj13/8GH9uoazPG6ix4mIkw2ty7m+xRH8NoBxcrXMl5g1bUtD5Mw0fTHWuNeXfm5Tn/iH32R5O+abJD9jFJpH5/UTQx+fz7KHSlfV1XDO5aAUdCyJRD/TGUXG1S/Wtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CbvNG0KWou9ONU9S9a1CwzmzvCJjMnwA0hIBo+UXu3w=;
 b=t8A4CfOah2PzI1mSACKj588csOFrWvfE/r0PQyVIHElJQQ4EK6bh8sjzAuRDMY0N2VFPsYdxu+HbHt0MrLpt34u9d8jquhLoEeNktabDY10CkvOxxYZ7aumUKl/bgKddc6EKch0skeYYtzpaC5R28Ve39oQCdvKMpyWGl6LnLuQ=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:41 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:41 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 42/73] gettext: Integer overflow leads to heap OOB
 write
Date: Tue, 18 Feb 2025 19:00:48 +0100
Message-Id: <20250218180119.16617-42-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0014.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::22) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: ccf98641-5206-4d01-94d2-08dd504693b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?RNw3tKcGL6LxAEKSk0PW6MwXvU8hq16LgdUvLLWVyiLpN+oiT9uSJY/+EnYm?=
 =?us-ascii?Q?6zj3Tlw62cGdvGpl54DIoYZ4RnsRK5Vk4Sb6zBPbfrRWG0pFUSo/bL3EEYPk?=
 =?us-ascii?Q?N7N3H/yGyyfquxClLXbAl5qyjWxBy1KI6O1obicV6AfzHwx4ZMReBPl9joA8?=
 =?us-ascii?Q?KE+g7SK6V8GWwSpf4rSARmoaIay/yN3UT4AHPVyDWvrNPc5uPJ3qUy1X5hgk?=
 =?us-ascii?Q?0uNG+Wldyv3ftW6U4Z/reFfLsZDVFo70upJDI/+tTbp4O0FTZ6hKHlt20KxZ?=
 =?us-ascii?Q?pXP4CAV8DXnvUTQvj1RcjQPobmBxB2KXa/g7lK0e4WzZHwU+dF/y2V//EJFo?=
 =?us-ascii?Q?ClWiuF0oQ4n0cOEbe+eiKYd7BoYxP5y1h0stYdzZZDfVSH99My6TCMmq28xz?=
 =?us-ascii?Q?odRIdLT8KunO/1sRMXaErrmoJBkIDw8fyjdFXo1Az36Pjlm32ky9qwa4gGi/?=
 =?us-ascii?Q?6MvidMqJoFdyNXN7ebW2VtpbEFeZnStUxvgFAOuKFyHXA/kthSsoxHLtzayn?=
 =?us-ascii?Q?4KXjVd0uB4QyN7tHKGtmb/QCdraH0FxSqNuM9ir+g1+ljPp0Zi2VzvMsx/ci?=
 =?us-ascii?Q?50ZqNZJcUkOeR40KeMHGO9Ah6P4cnp5qT9gILLLu10H3FVoxrubD8vL8ryD6?=
 =?us-ascii?Q?D2U6/rj8jZiLoLg3JESiGXsbBt4X0DgbxxJeErufDr6VoZ0BylQDSxxONmXn?=
 =?us-ascii?Q?nU2pmz5n3NBkkMQ6AYZOFH3Vtjbf0ZDwGM2jB2bKtldaRDSdVudEkADwNroX?=
 =?us-ascii?Q?wOWG9bSy4ZyICo5qWWf6CXxF7WQ86wKSf3xIWBFVmg2zVwahZAbaltOimuix?=
 =?us-ascii?Q?OfLOlTZ0ilil+EbpQSpY7Ld4wl6kWXQh2pASpQu+euAWLCZjscB5HX0yJ/wm?=
 =?us-ascii?Q?I3p8LExtcpSCSYixBP6blNIwXwFHjPLyC5P4ZF6SagraTYsr6udv6FBaeZkz?=
 =?us-ascii?Q?bT9vO1W7k1+YIzbEtcgDyBfo1Vu0rw755eNBTX5Mcv/o3ykNzbqnewfolSxm?=
 =?us-ascii?Q?bjFf2ybKm6z63H2mksKcooP2+U/nKxuZW19YfPIVhM0wptzETScce3jqMueS?=
 =?us-ascii?Q?D/03MbkTUSJg5ahmKNXLSwjtx+xv49qkZMY0362wB5KqrzbNvDNVjxdN5OpN?=
 =?us-ascii?Q?JggaXOectLvvwjZCeI3hSw0pQ6r8fJ9iYRQrymOAJ6TkvArFMi/1At2Tbu83?=
 =?us-ascii?Q?u3JrpC1bqeH1ex6P2uz3y0xkLrhHRjBvJ6gTNg2fVbgXumLl1WmYtavn3SlK?=
 =?us-ascii?Q?FBehd6VeFTzavIxwRCuvh6xS75jC03VhuEmaKkxGH4xIxCeG4LbWPQAzhs9y?=
 =?us-ascii?Q?Yn1lDJBGIF9+Qt/u++nLMI+dTDT0Ombf0mFZ9wMx6ald7mOZBWsKXlv4Me32?=
 =?us-ascii?Q?lvXsMGMRz5ZFI7pYcoGaDAAbHk8C?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6Hw8us9BWSUzdBB0NMBzDihhz5RHnmIarCWtS1xsrs9lIZ6aoniFHFepkNGu?=
 =?us-ascii?Q?e7gsLZc7ukPZmiPeo6tX4876dnZYn22C8DB73WGPO/Yx0c4cKopa0LpnA79r?=
 =?us-ascii?Q?HCwZ9e/ksutmVId85uKk0dJ3+zxxxWoxXGMMJFghnOmpF9IfLXQnunHBCZXK?=
 =?us-ascii?Q?HrTOCyk4+QDbNRmBU5i+gqA5nVh+5VnOi1Qqj/3lRtsWKlLeMfKVP72ABmsb?=
 =?us-ascii?Q?E7H3yB881no8UlSnxwDfZaolpfRhxg9KL2e3ulxqwFRfg6f4HuLy413aZrED?=
 =?us-ascii?Q?YcpB34BdER4OWYQBSJoHdvFfKnYjENH7RfBP+mkUgtSmbinx+gwKCMnC5Bjy?=
 =?us-ascii?Q?psOgIktYCuPMANAMbYP8L1xtziGRwI3qrjNcD2w0rbmejJgiokf7I8uHkVfb?=
 =?us-ascii?Q?GQxsgHmkfmTE40VOAxNNofdMGxv2ET/qMcpa44vgr7uoIJclNaH0GApMARO2?=
 =?us-ascii?Q?nv3tgosok3ak3PK5cAbJBJTGKsRc4GHtaiyAqEY53bsFO/m+CGD9XjQjxZsS?=
 =?us-ascii?Q?wIQ4thopfmSJOBLZexEOt7nrgZdikSh6Kr6BQT30RACvXu9JsDcQ52Lv5zhC?=
 =?us-ascii?Q?zEk/82N3jQW95W+UcglZm72YMGWlvUb1qPt3+fLTtEGuqGq4FXbQnJngVvst?=
 =?us-ascii?Q?CE4+e+DQ/LxhPa690JMqHlB5/wiOwhkT+OA1S7m87IshwoGo2nPiAAIvKgbM?=
 =?us-ascii?Q?248QpKHvjxwdP8inlICIjatqZi1peARea8iW2Uou7qF3DybEpQ45OoIx7/6l?=
 =?us-ascii?Q?Wzf6UE0QYrBgEIyidIfIDAF5+FKQ+7V2dZvZm9HHqjRGmg7++eVx6jCAFtuu?=
 =?us-ascii?Q?eGB3p4WHr9zbcVTcqg/+BBip1GZrNT0AmXSZsjOosZ/AposZTeWFUfzTdHJx?=
 =?us-ascii?Q?txelJhflwMqO+AoabUgJXnPMejO76YXUE0OHWkytKamoR+v18G0MHsmes8S9?=
 =?us-ascii?Q?SGslnIJOYett1BkKeprDHTtLU9p9dIubXTWUON9DDuIKWwGkGziwtOYnpaB8?=
 =?us-ascii?Q?+EsFMP0Y2NaBRWFXX+cmE76jkI3gziG+WGmf45e/nfEoiYPqH2ykh0JG6Pwj?=
 =?us-ascii?Q?66fP7hEy2rcDKhYF/02wlsfrjCpoJQ77sv/0fk6QqTfJ/Y1AhUNeKOmdUbDF?=
 =?us-ascii?Q?ra0mIGHj/lifqH8qDfZQz4sk+DqJ3eY8bcnB5dX8wv3oKJnZCbQgVMzy5qi9?=
 =?us-ascii?Q?ElIAWo3U4ulQ6bXDFkZh+IhDvSGbqNqGCG0buizMJ24pHKcgwu5erNUFr7+7?=
 =?us-ascii?Q?teUeLhk9I1tFTRGX2s9ohrVIZ++OEG/E3286AeJ3Gsmjnwxc5wusD9DBXOxp?=
 =?us-ascii?Q?XQRiX+5atzXitgPjbyj+DN3DWZkxnC9ypWb4V8+HcbCi/zF9Aso28GbcjXWq?=
 =?us-ascii?Q?2Uyd/kIRmW6lj5ZT/JB7pe7XvS8zP/0Cr2yW0k3BAwjA+gaZ7SDgIS5PO1a7?=
 =?us-ascii?Q?2zlO3M41B+e2DFK1ZRAF+ZwThsre++7BNjIh+SQvqf8Cm11xuEOBNmhEbqDY?=
 =?us-ascii?Q?QyxKk25t0SUSKIUU7KgBEk+WgxQTGj8HHdcGp9UIBdL50s6DzgORUaBn5zkP?=
 =?us-ascii?Q?Z9ojbBT5/ONgpnLSnP56/oQbpS2wmOTvUXs+Tz6dNdt7OQRM7Uxn2SAvG/hC?=
 =?us-ascii?Q?6Q=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: YIIkh7UY6jItQ3X0Dwm10g5G2gpzQ9n7CCI48X62VMm3kpqzh6H0W1kGOh09lHoyLDGwjrZ1I+Mh6WG3FsH4EAKhA/UDw38fnGfBs7RL6YJr8P14OWFp6X37EI0uoe6R2VYsv7epsi+YImyXjCxIp6JP5onX1kEDV5pwyqqa7QuJzSMPU8+72YysETSRqXCEHRZdzTDEQlUHI4l2uJ+UE/vXWK7MO5G5fjWLBtk7RAQT+rrJMr1u3lHTI9tjgMZgFBXAHvl4OijM7MmsehVpZiOv6d5d9ikurYnO2nvYEDHhbXFttmG8WkcDxcgXWmIdbV5X3qQAFypx8FjjiOc12vcq6pNP5EvVtX5yPqRLLQlJ9d6CjHIQTeYrUurCP5KDccH7jIrDnGezR1ECPRt6t4NmnRkbkZoBJJCfqyx8n46X011RFiromLOF+rc0OtDoV0Uu1gHhrYpT0qoXQ9cnwp28yzuaDA+PAFZpIkiEdPm8+odjzJqqgUbsqDK87qj90g0BhFWVRBH/NEv8xgqI0XndiND3NgCT/peKgnwItrWrJAq0mfEHzMD4Vy5srCS/dXYH2MFDCZz/xrDfLZKGKU8EEfqMLF/1RU71PeTmgJk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ccf98641-5206-4d01-94d2-08dd504693b9
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:41.3542 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZsYLsCFesUMu5yNleiZ6U19D+p9o9r8YGVWtrPh8vsCIYNDfDByMBlUY8wMs5GN962reskGs4tFYYw76X8W6fw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 mlxlogscore=999 phishscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: nJAnNjTF-l8F2_p3Ek0rmHBhNPsAs8fG
X-Proofpoint-GUID: nJAnNjTF-l8F2_p3Ek0rmHBhNPsAs8fG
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpUaGUgc2l6ZSBjYWxj
dWxhdGlvbiBvZiB0aGUgdHJhbnNsYXRpb24gYnVmZmVyIGluCmdydWJfZ2V0dGV4dF9nZXRzdHJf
ZnJvbV9wb3NpdGlvbigpIG1heSBvdmVyZmxvdwp0byAwIGxlYWRpbmcgdG8gaGVhcCBPT0Igd3Jp
dGUuIFRoaXMgcGF0Y2ggZml4ZXMKdGhlIGlzc3VlIGJ5IHVzaW5nIGdydWJfYWRkKCkgYW5kIGNo
ZWNraW5nIGZvcgphbiBvdmVyZmxvdy4KCkZpeGVzOiBDVkUtMjAyNC00NTc3NwoKUmVwb3J0ZWQt
Ynk6IE5pbHMgTGFuZ2l1cyA8bmlsc0BsYW5naXVzLmRlPgpTaWduZWQtb2ZmLWJ5OiBMaWRvbmcg
Q2hlbiA8bGlkb25nLmNoZW5Ab3JhY2xlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8
ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+ClJldmlld2VkLWJ5OiBBbGVjIEJyb3duIDxhbGVjLnIu
YnJvd25Ab3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZ2V0dGV4dC9nZXR0ZXh0LmMgfCA3ICsr
KysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvZ2V0dGV4dC9nZXR0ZXh0LmMgYi9ncnViLWNvcmUvZ2V0dGV4
dC9nZXR0ZXh0LmMKaW5kZXggNjNiYjFhYjczLi45ZmZjNzM0MjggMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9nZXR0ZXh0L2dldHRleHQuYworKysgYi9ncnViLWNvcmUvZ2V0dGV4dC9nZXR0ZXh0LmMK
QEAgLTI2LDYgKzI2LDcgQEAKICNpbmNsdWRlIDxncnViL2ZpbGUuaD4KICNpbmNsdWRlIDxncnVi
L2tlcm5lbC5oPgogI2luY2x1ZGUgPGdydWIvaTE4bi5oPgorI2luY2x1ZGUgPGdydWIvc2FmZW1h
dGguaD4KIAogR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOwogCkBAIC05OSw2ICsxMDAsNyBA
QCBncnViX2dldHRleHRfZ2V0c3RyX2Zyb21fcG9zaXRpb24gKHN0cnVjdCBncnViX2dldHRleHRf
Y29udGV4dCAqY3R4LAogICBjaGFyICp0cmFuc2xhdGlvbjsKICAgc3RydWN0IHN0cmluZ19kZXNj
cmlwdG9yIGRlc2M7CiAgIGdydWJfZXJyX3QgZXJyOworICBncnViX3NpemVfdCBhbGxvY19zejsK
IAogICBpbnRlcm5hbF9wb3NpdGlvbiA9IChvZmYgKyBwb3NpdGlvbiAqIHNpemVvZiAoZGVzYykp
OwogCkBAIC0xMDksNyArMTExLDEwIEBAIGdydWJfZ2V0dGV4dF9nZXRzdHJfZnJvbV9wb3NpdGlv
biAoc3RydWN0IGdydWJfZ2V0dGV4dF9jb250ZXh0ICpjdHgsCiAgIGxlbmd0aCA9IGdydWJfY3B1
X3RvX2xlMzIgKGRlc2MubGVuZ3RoKTsKICAgb2Zmc2V0ID0gZ3J1Yl9jcHVfdG9fbGUzMiAoZGVz
Yy5vZmZzZXQpOwogCi0gIHRyYW5zbGF0aW9uID0gZ3J1Yl9tYWxsb2MgKGxlbmd0aCArIDEpOwor
ICBpZiAoZ3J1Yl9hZGQgKGxlbmd0aCwgMSwgJmFsbG9jX3N6KSkKKyAgICByZXR1cm4gTlVMTDsK
KworICB0cmFuc2xhdGlvbiA9IGdydWJfbWFsbG9jIChhbGxvY19zeik7CiAgIGlmICghdHJhbnNs
YXRpb24pCiAgICAgcmV0dXJuIE5VTEw7CiAKLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
