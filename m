Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 47A6FC021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:06:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRyM-00042p-Mk; Tue, 18 Feb 2025 13:05:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRyA-0003C8-3z
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:18 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRy8-0005if-8G
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:17 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMYmv008505
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=/xFwZV3yude0iT+Diy
 1x6LWC5RyLzAaQolicZ7FEAtw=; b=ZRBj5zDl8EdyFQpwasbSTIKIMglq9+lL40
 3ULQknhkMOqnH5kC6y+DIhaOzSGMF+Q6ttUqvI9eEV9U9/ABN+fQU6JDY7e7AZsG
 /2ElWzr6hiy5Fr2BWFrKRXPTrMZsNfZVrkScci2uDmbObaD4gZ9kMPuHVPyW9Gy9
 b5/zDwPP0bkcP01Ut7VKijq1xvf9i8DLYiMjJhZjXu/lsFpduhbMYfBKL5RVs7Wt
 3Fqkt8N1Lrd2RASXUIhLJZ3KPSYASLKGYCWHxtHRHjkOzduaTi9XVY+tAJeoYlny
 k1qnOQwdPSnx51kn7fvJscVPjkM3ac3vJAfPvr/+AvGY/Pz6GFNg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thh0783a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:04 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IH6kM3001995
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:03 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2043.outbound.protection.outlook.com [104.47.55.43])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcfnvp2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MlS3DN558L1J0DPAzrnttT/bm8yqF+Kj6oDuMEyOOM6UtOuhpJimrQ42byZQmelVvOpQVliuApdGJDm2XioN1hxIg416nScHIZz+taZPhJ5sx+3LxiSS81moVeDYHM3e8LTR57i9rcy2MQVHFqBbGEN2w6O/AHOfXfUhk9ydMARDsmgd7Biqwh+yvL059k31IaURiwloy9zHxmQ+2Vm8SUs0b95QiDi44yAV6Mw1RvmtpvIgrKVLAPLwhJIaU1ZRPgZuiHOzR0en9rf0yBGVcP2Zm5wEnEBBY8nfj9CpFwWkE9utDWMYJKtt1P9wkD9YhIpyj/bTcEobORRXJYlsXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/xFwZV3yude0iT+Diy1x6LWC5RyLzAaQolicZ7FEAtw=;
 b=m0ekWjPtPzuLObXQOqtlnd19Q3dUI7LGSYtcDjo++LWYbqRCBVueNEjMyvxo2dfn+6JcmlIyuYo0+DyG0cjaqOcsk4zb/45kdhXW1CD+8Rv4CuGvfLiWZOcTzSPh1o0x0IfmdZfcfIp0nFkwYltGTBLWCyWqDRdS++LmR7u0zS7MD+nkL4CZOU5Ww+6jH83sD7KpS/HFABrxz6MG/tqxtPafC+aF44pyiz1vIqKMAjnV0tUckdCFPMuz4G2lAwZURiVAaLluJ9H5kRjtgwIWcKWuOBQJc29CMFeLsrpUp0vbzBzsJA/tstcE+QrFxpO+8kPAXM2Ip2/pfdj+bUkkrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/xFwZV3yude0iT+Diy1x6LWC5RyLzAaQolicZ7FEAtw=;
 b=wR4Hs1LX/CNm8EbaTcCjYj9Z0L1HhQ+eMTIL+jw6m9aJvfnwmSZmv7ePufPo0kfOImPNypLx2iY7T+hFHRHeaM//6v/xlQe9mwoOf+rnzA477wM0UJWGafNJElDkucALnQePVHdOiN0J//lWd049tVBLOYY7BAlX0B+B9ww02Y8=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CY5PR10MB6094.namprd10.prod.outlook.com (2603:10b6:930:39::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.18; Tue, 18 Feb
 2025 18:05:00 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:05:00 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 66/73] osdep/unix/getroot: Fix potential underflow
Date: Tue, 18 Feb 2025 19:01:12 +0100
Message-Id: <20250218180119.16617-66-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0032.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::21) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CY5PR10MB6094:EE_
X-MS-Office365-Filtering-Correlation-Id: d47f49f1-b816-4aec-e5ca-08dd5046c2b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?64HdmXMx8souSHMjqGl951TwRBVjEQB8xbX4/s1oyqXNPhvGBwvuFrFcFSzL?=
 =?us-ascii?Q?dta9NIcvS7TXZ1wSpx9pWV3yAMSb2Cg43oCSJaBUI60NdSNMVbKgEswqX0V6?=
 =?us-ascii?Q?ALgB4+kwdD0gCk9IsebIT79Ozd8FdNPC2YO3oo2izW+XqezP/hvd9cjY+DKh?=
 =?us-ascii?Q?V63f9kIIe/Hg9eBXStrDhrCGJWubZ95olT2qW9CaP2vB6ZSHB6MGm8ckCo3d?=
 =?us-ascii?Q?GR0PkpsBo1eVEvD2bnCIrO0yVaKwDsl+dSS4BD+menjHC+/rjmYcBQb/HeJd?=
 =?us-ascii?Q?y11CL3aRHtQnNYHT71/otOv4KglxeWXhKulgTmkeuiWI0cYaUjHEhPDef9+g?=
 =?us-ascii?Q?aD1Roir325s8ilhOrmJ5cifdKLqW99QlKikPcgPZ/1ZLNBH+H/zjgVPXxGRW?=
 =?us-ascii?Q?vplcr9sX9zXRfvohCNCmF/drw11Ic0x/zJt0b7ZG+1xnshsvVFk8p7O1l8vG?=
 =?us-ascii?Q?mFXrlRNWGERDNuj3lmT1req19blnnONmNVAEqX2O1sm4Ve00mqZZfPOuW5WK?=
 =?us-ascii?Q?Qkr/xJpMGhSx4SBcEtFVs68eeXwz4zPaTb66az0l4vtrTBmNyiHtu+I+Goe9?=
 =?us-ascii?Q?mW51l9I8BTenOge9Vry0GCTinQeD+gHoU+V4NJoOA6S9Xqb7hK47Lm2STGkI?=
 =?us-ascii?Q?z8uH4mZe7kWrrXSLEPVYnp1RJtzStPclSW1lxSnmAxjr5xeZhwTE/O+hzdx9?=
 =?us-ascii?Q?wewUwszapVtIWo9h7RfemM6MeoWig17idVnOa/TgI1418QekFGs5jY7PAOt0?=
 =?us-ascii?Q?AZjcc6DZI+h/sA71GKYC0wDikVV34tIxlutZPAtZs8EdoRr83xWeSJztVEpy?=
 =?us-ascii?Q?0WtUmtkfScudVf1KDzuCNBKszM88OvUjiAAd8W2dD8ToR2PVg3gau535CAgd?=
 =?us-ascii?Q?Hot84W/1oPSDdvZnPfOSBkHVmD05B1Jj84rBjQyvnRykHCk7dokWJ/EXdXbd?=
 =?us-ascii?Q?QY2UWguzgxlY0EZo1huMzRU9PN3RWIXGqO65TlOC5zcspqFQ6eB39ScjNgCv?=
 =?us-ascii?Q?ipnA8AWgdzkC4sv08SMUMxf75qgphhELYLJ5A6v7GCoyHK38QhuheNe9ws0P?=
 =?us-ascii?Q?W948n3QisVm5Q9ZJWohJIv6FNdZLejuRaHi2v+PR35YZJFIm0gXS8lgUcUfW?=
 =?us-ascii?Q?QO3AxeSXnReAClidXnh/80I8aoZHJbQCAeLm6PDKo7Uh+qIvmUnGjEyvHjUh?=
 =?us-ascii?Q?NoG5qjuY1VO0QDWXzMClx35pCZuJhutSu8gNESJ3+qbslhGBB6lGRT9ouLtV?=
 =?us-ascii?Q?hN7C/lS4CGgp/BYC0mEFfqXIUs/1Az30ffp5E+oEAEQXDZD3yOge64w4zIGW?=
 =?us-ascii?Q?1OgwfpmsrgTBMrm2xyoVNkWSPg5LlsWj3KO7alKFIRwUSYwxAl2dm3ZjfK3/?=
 =?us-ascii?Q?Y2amWma63x2NwyrqbsB2eXRCGrQq?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wa982aLMIXFaLsuR3DMlhq+OaOgN8S+wK42C67WuxKuU1l+Om9uR+u9khs33?=
 =?us-ascii?Q?Sf/t9G3PgfzPdhjGLB4vBI540ISEHmg82VNCus8k21wbmUyYssJXiiplqQKj?=
 =?us-ascii?Q?9q0KbI9LDvFT/D5cFseIqoPJ03/QVTmhIOO1PyAX61734/CutIMP6oehSIUF?=
 =?us-ascii?Q?mM/U1iDix1rk42D1Z+jxwmmmUaIV/VD69dYso//bH3APcdTfL4m+EPMXFCYM?=
 =?us-ascii?Q?j7Rev+K5FYr+Y4P4a+vK4i/4d0b8V+k7v2OZeKgCA3YfJcEpaEmpha6zpgWO?=
 =?us-ascii?Q?XjLKoWT0sWWVYtaf1JRD2usq9fO0vpbN0kPdHSmaBG2KhUUagCpEyFU6LeLu?=
 =?us-ascii?Q?jfKmXpvIg6FpdLubsoet5MllWiPZ8/kqTJW+p98109AsHDjRSl9owMHtV/ur?=
 =?us-ascii?Q?GD2pamf/9Pi9TmrfFmGTmOgYkX2AeiLRNUozx6O9BlJdSLDZIYdQGivwCp3i?=
 =?us-ascii?Q?x2naCoHs/K3UBXDBLgZ86zChc6Jo4gzp/yb6RuiPz1pc3+Fy+MsyJFNOn02T?=
 =?us-ascii?Q?fqOBSfBadSDjW3oM7x4pIqHDx3NRYNR4AN/vPRtdVnoA21fGAbR3MyRlPP67?=
 =?us-ascii?Q?e8PLFjCkAcDHBDJUx/hA7CU+OSKdkiuVm/WfHB3fthAFl8v1H2yHrK0ZYsyy?=
 =?us-ascii?Q?Zcqr6Nsj6SA1oCNx20gBZTSd9vWcH7kJxMWSP243jOOfI/bsW32wogichJkb?=
 =?us-ascii?Q?mZq5llc62llzh4X9e1KthMNuiYPvhQaySML7lxg4vvuL+IY9y1o48kNhd+S1?=
 =?us-ascii?Q?aWbScRqPFBQFeVV1ajhUFDmNMR0ajEyBTvf7windaIH1dnEWvkT5Znc9wW/D?=
 =?us-ascii?Q?pSlYkhiILOLrrdBXsYD+h7/8ad2O9OgojP3cT+9Uo01NgfDi9wb7p2XvpB4J?=
 =?us-ascii?Q?ETIZ28kPPSJ13rt/Zqu8sPjHcri9xR0gyOt/0yjVRiwIDtV3jrWILnfOnhiu?=
 =?us-ascii?Q?+Q01tOL1+dJeXemJOwcZspZ3px0Et/92y5gXmXVVXjvRcu1qy5BGkKoN/rzY?=
 =?us-ascii?Q?nWCjMQow8i46cLfDv7FYic2wLfkFek+bt1XEOm0zHT0DM+lSw0uSbeaVSvNg?=
 =?us-ascii?Q?UL49DVcFUqgtz3fZSmOCZZID8CKCFCwahj6FRW8pK1aKEkSeRL8NkOE4p4kD?=
 =?us-ascii?Q?4KqEeIX69LKjI+qOsfQfs+i1M3xbd32VCZX/Rw6Ey6o0UeBeYY3NeQqe/dp4?=
 =?us-ascii?Q?K4k8Z+fDH8mlNSZML/cYaFZeqwRdTyUBf+sKfPnIDHlk4BDMS1SndYzGn/aM?=
 =?us-ascii?Q?FVFrRT7pDPGQ8Cs1SFB+q0F3M/7syyntOoV2U8yi1llBOdhbIT/9Aw8LOCbm?=
 =?us-ascii?Q?Wx0DGqVCQxT0TdQSXU0Gu9hACeaTBRAJy60bl4WFJWCZJjOD3IUgrnJLBy92?=
 =?us-ascii?Q?igYLylQFdvOw8ltn67lWjzA96HTZf1aUDxBjp63C6knH8mvzvTCuvifhk6/S?=
 =?us-ascii?Q?8batI/G0UMhIvQDqlbKTOnCaa9v/YfdFqjO/r35m4DdkHTXIPXuKGFlJ4Z2D?=
 =?us-ascii?Q?jNeW5Optpszv1eJaPxQt3lqZa//lMe5sDWt8fjrGwgViWxo4biNpdqm3Tn5X?=
 =?us-ascii?Q?Hjc3Cpt2SlajKgxd7u0GOb9JBcZvospuuv+Ft/bjJ2N+/RXgmRd6dniFuFL8?=
 =?us-ascii?Q?Sw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: DAno5vB/IpZJv1JMCP8iyEJ45Cv+nPLzmDxjuBQ75KMaoVti3WyaKZdiWIDmAIMr/dA6lx7yq0oqLI1Caf00laiXKrX5CNbkr7U9j3EJYkzvlgDzttTHHIquSVyeO/8DjIfqbitg+aSKph9piize720HI6KO8G+yLY3uwFqWpKv2LDsWD02nupD357Z4UebF83/h3OvQxmp/dRA+QBQXIaO5wasxT9BmwUpU4EaB4juwT2+R0swykmm1lOd3YvpOtBpPrWfwebv27IN5CP3SwLTrkX6Zj1xXVT9jg5+veELHtRtd8XhYXnpcuKVgwcIOUoLFonrsuNlIFl31xCZid4Oegk/aBHDKiZJBBLGH1ICIhAK/6W2uYVAKChxxh0USaljbzjMoVwzgauLBS9WHjNnKE2YVCc8f5oh9nBq7pnpjSbpiZub0onuoQDE2/+wAP8SiJJpv67Gl2eijQAGLCZ4161q4OVh1CPzbtE8oanwQeLReIn+rOB5iXkKmdQJc6wcsDnSFwhY90K1Fmyh34AUQ3/NGUBuRidhQFLocTgt2HHgrOiua2CSmLzogEebfUfn/BuOQyjAKCiNbkhkcQihc85R1oNy+7NTEhkej5XA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d47f49f1-b816-4aec-e5ca-08dd5046c2b9
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:05:00.2163 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uA35Merowo71qUTCWv6VKX3mWwt422/Z75EwW4W1EsEMGsdY5D5xFNZsldf/ItZ1Hv9CWbYPP74VtwT3WDDj6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6094
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: fWZd6FV9grvN22CgwNZYCbkRyzrJZ-RZ
X-Proofpoint-GUID: fWZd6FV9grvN22CgwNZYCbkRyzrJZ-RZ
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpUaGUgZW50cnlfbGVu
IGlzIGluaXRpYWxpemVkIGluIGdydWJfZmluZF9yb290X2RldmljZXNfZnJvbV9tb3VudGluZm8o
KQp0byAwIGJlZm9yZSB0aGUgd2hpbGUgbG9vcCBpdGVyYXRlcyB0aHJvdWdoIC9wcm9jL3NlbGYv
bW91bnRpbmZvLiBJZiB0aGUKZmlsZSBpcyBlbXB0eSBvciBjb250YWlucyBvbmx5IGludmFsaWQg
ZW50cmllcyBlbnRyeV9sZW4gcmVtYWlucwowIGNhdXNpbmcgZW50cnlfbGVuIC0gMSBpbiB0aGUg
c3Vic2VxdWVudCBmb3IgbG9vcCBpbml0aWFsaXphdGlvbgp0byB1bmRlcmZsb3cuIFRvIHByZXZl
bnQgdGhpcyBhZGQgYSBjaGVjayB0byBlbnN1cmUgZW50cnlfbGVuID4gMCBiZWZvcmUKZW50ZXJp
bmcgdGhlIGZvciBsb29wLgoKRml4ZXM6IENJRCA0NzM4NzcKClNpZ25lZC1vZmYtYnk6IExpZG9u
ZyBDaGVuIDxsaWRvbmcuY2hlbkBvcmFjbGUuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KUmV2aWV3ZWQtYnk6IFJvc3MgUGhpbGlwc29uIDxy
b3NzLnBoaWxpcHNvbkBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9vc2RlcC9saW51eC9nZXRy
b290LmMgfCAzICsrKwogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9vc2RlcC9saW51eC9nZXRyb290LmMgYi9ncnViLWNvcmUvb3NkZXAvbGlu
dXgvZ2V0cm9vdC5jCmluZGV4IDdkZDc3NWQyYS4uNTI3ZDRmMGM1IDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUvb3NkZXAvbGludXgvZ2V0cm9vdC5jCisrKyBiL2dydWItY29yZS9vc2RlcC9saW51eC9n
ZXRyb290LmMKQEAgLTQ4NCw2ICs0ODQsOSBAQCBhZ2FpbjoKIAl9CiAgICAgfQogCisgIGlmICgh
ZW50cnlfbGVuKQorICAgIGdvdG8gb3V0OworCiAgIC8qIE5vdyBzY2FuIHZpc2libGUgbW91bnRz
IGZvciB0aGUgb25lcyB3ZSdyZSBpbnRlcmVzdGVkIGluLiAgKi8KICAgZm9yIChpID0gZW50cnlf
bGVuIC0gMTsgaSA+PSAwOyBpLS0pCiAgICAgewotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
