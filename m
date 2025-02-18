Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B5B57C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxf-0000zk-9E; Tue, 18 Feb 2025 13:04:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxZ-0000XL-SS
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:42 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxX-0005Uk-Ex
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:41 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZcv023809
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=tCIMLMzgijKzlML80g
 o/ihmUEVSSco4glcMIqG5ZDSY=; b=IHLI5UINny3LRrVRGrMbD+xQik68nwa1fo
 +zGtoqx3lLEUc1UwafO0yr5HfaV3EOaijKf9aitH99SKZis+gjaW2mUAd0wdaFCg
 x5webfFru+kEUp1UpHg+GAgO49/yBGUgQNzz2sXqbccYL0fOU2LF2wUFF62B1z6B
 /TGmHBzWQTy9cfKrzYfo+YqerbegPtKViNgFOv9bo4cL60/bSJK5qpKchzyFOf1c
 EsiElQ0p64IYN5btIrt+gFmkMtKZMvxEhNGLDQWd+jcBHoy2MiyCUV/PG3EzNZab
 k+PPunnAIy+Yc4nFMdPtBZqGK888vK9oLLcL/F0QL2sQoykGFhkg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thbcf5nv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:38 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHZOou004196
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:37 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2041.outbound.protection.outlook.com [104.47.66.41])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcfnuy0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z2DHydG3VOQmCnadr5eS+dkQ5KHMsiM+jKRmQ+zLxjB0KmwFFh7O5odyRspQHSOjr62/Y6xTYBTAVsH9rrdpWrJCeoouD248HmrD4OzP/oAXRudGSblAXjfnrUeeob5EMzOfEcicBhMAoV6BvojUqRZkaBXgeZ/CojiFnQfHBluRer2ODjYmNUZFSnLXLTj4s/TYnDLjgmn26QMg3ChDVeYyPPaIc7FZtINM5AKQ92Vy43aqS1XZN7L/OV1JK5VlwK9OTHxRlirph873ERCmS2Bw6ABQp7GaPYeWag4UQojC1eWzvsR27fkeAew7nnx52EIMHR7ouH4a+IBYYWYL+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tCIMLMzgijKzlML80go/ihmUEVSSco4glcMIqG5ZDSY=;
 b=h+Ybqydoi2cKC5Eag1qKp2ryD89tWIv9tiPuh60ym0eFjiEYW3zytkjHpd9EJVmKIvUhkA619qpDbgwdMTCvoS3Mc5g0HhHwIKrJRNExWzVuwRUeYyM0SqbjETW4t0FIT5qVOBoGuf5YyWvFAKMAhZtS1ULXlBQTLv9U3ZJzVGHBVMFxqCAat/9XxP445tge7ll4SPozByv8bFppckPwuqFEahZNZCtVcP80/X9W4wEo0iWMUTVC3quAz9BSskAKnHvpjWQ+aOAPiiZZbrxz2I8F/BLUUki+OY5mEn6ji5CanW985DXx91TuaVGQLPURyK1vr6D/PfqnS8yp+5vQeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tCIMLMzgijKzlML80go/ihmUEVSSco4glcMIqG5ZDSY=;
 b=KiUh2co/B0lJy5VeDbB231d8Avg7Y8SCd+/CaZvkj4fEOIPfZWOgIQ2yktbI73jUa4Qp7EKKRM5IKjMR2i0rsBRqHKDC3/rm78+2yUAfSzjviyHCdQCJnVIuiP/VhZ+JvXFdMoqUtC0PYvCd+t6FkJDVnXFt38sReRXxigjD/pE=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:34 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:34 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 58/73] fs/zfs: Prevent overflows when allocating
 memory for arrays
Date: Tue, 18 Feb 2025 19:01:04 +0100
Message-Id: <20250218180119.16617-58-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0043.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::28) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: bbd2bf1f-4a4a-4780-9521-08dd5046b38c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?o7twJe42T0XKpUpNocNtb2ZZyBtFT2j4dxScHzAF4Bd9YPgby7Up3zG3KWV2?=
 =?us-ascii?Q?Jm/lCzEGSuAmDc73qhlTakya9Fqj2HnPIWj/QxufrgAx0UNLE8r+R8FgBu+Q?=
 =?us-ascii?Q?EstEkXy+2yU0hM4V017CvXdhZl6utBBKELzZcS8m22U0X1514HTigekw5+ZD?=
 =?us-ascii?Q?A3HOh7MGAuBQFP75rU29+aY/ics2xz3dUNxzJBexhNmeRB5kdWA1KkV50+Kv?=
 =?us-ascii?Q?hKiCzcZDzsxlDNVwUZTTPKEQcy4EErL31rEeuCDWLPs+oGt6+HJJ3fO7iA5e?=
 =?us-ascii?Q?299iQvvfXVWpDT4Elz1Q49UjYJ355rZQmap1/+2pWzw0k3X08rP49vqlESa1?=
 =?us-ascii?Q?JPdldP9wRH2C4zvb8C0oZ1hfWGMM+NpCRI+a6vmaPy6D2PMT2qvxOwUgt3xw?=
 =?us-ascii?Q?fcmneLzZ1+gPcGswab5GUp7WlZOIFqfPBTPuS2TE+viOWrB8WUb5O+V6vI3F?=
 =?us-ascii?Q?kYoJChcwcWfy2hwET1K8DL7RQAjkAvryM+RQlUQnfWSXQEGStOfiN745lgWv?=
 =?us-ascii?Q?fluUuQa1GsdUF1NUrmZSpyFWUxThK+qNYS8ISEQDeGX1S8im4PoqZaz3URlP?=
 =?us-ascii?Q?sxN06gw8pePn+9QCwNxyCISjlhB7+o/rlr4balV1aLStLl+SXC1NC3HxVkfa?=
 =?us-ascii?Q?3HQuX0EQ7L2+mAC2vwZPm3bfqasSUjjSlIV8Ct35wlwZzZOqB9WlfuilFEvq?=
 =?us-ascii?Q?dB5JUnXU2roYRrtTs8rIKAvo1H7awYqwK/Ww9QEFSZHtJLOY+Y80l3/7Y3JG?=
 =?us-ascii?Q?0bOXv56xbJ8OXbynV9RzEQ//20poVOwx6mir00y0iUC/WyaCMszyqAMd9AMx?=
 =?us-ascii?Q?F7hEiUK8XASZUmX7jieXvlowD8qVj9OYYipJSEaao2/+pMQOr9s6vv2C8kna?=
 =?us-ascii?Q?KqJIpFS/vaC4U4x7MdenuAjKRkwFM/P4H2Ka0fjP5bPl6FdMOGf25PLJ6Y4w?=
 =?us-ascii?Q?78kReERy44sanKbAUjYWW47XC/e3MZ0iJ7fmlWOOCzqhvXNXmNVlb9XJD8Fn?=
 =?us-ascii?Q?T4IrD2XCssiiwVGZfjGfq/3uJuNZusyZXfKT39g+f/TlptEiBfPnjnNw+S/t?=
 =?us-ascii?Q?LKWdM4TkKBjQBlY3euPbLLzANxw5gSqFdCbgFDGyeVv8WTpa3Kiu4sKeThlu?=
 =?us-ascii?Q?2Btouco1fzHofSI1fZQNMe6692MEoI6EejXhBoRpCX3xuRoOIvJkBVMZfPFd?=
 =?us-ascii?Q?oAZVHlgOa2SzZdXaaFkHUg1Z+RBD0rcv5wE/lG9uXB2lmhQ5tOYRsSGc4/dn?=
 =?us-ascii?Q?Wg8jdpSRZI9oTvAujGi0JrarfR0wQicFXYlnlcR5DqdX2iISdwz3GZHg3sHN?=
 =?us-ascii?Q?l+7UZ+2ZkL7YR3lbYcpJ+IlqiTXAOHkiCW0H5Hucl+UQ9R+m0lTu6vMwK7XM?=
 =?us-ascii?Q?K7pOahzyy9xtZXajH04pQk7cL+6P?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vWXMRV/3ShdUCkhcpzKQJCcejGPf6/TSbXupBliut/VIvFWBMCqWtge7YYFw?=
 =?us-ascii?Q?rnocNIDxwJzN49Vcg0s9sIZuDEgGVd52KxdYSrNPsUWPdIafcOuRzLHxPW7s?=
 =?us-ascii?Q?dSRIDO+ZKAez6TuimbFWrRkhl09+2K19PnPlGq4F1TpvVunU3/aMTjwHQlvs?=
 =?us-ascii?Q?tsUOeM/oyDG+pLt321tSZ/A1SnzLdHzt+UYDYw8N47YVDgZtA8GEB9t8jhpw?=
 =?us-ascii?Q?/feEfcOn+1teNwCjSde+sl4KQI2h83/27gyFPGR8nyTD3ZVs6QlOwdwNDUkl?=
 =?us-ascii?Q?MUa54B99NCs94sY71qT2Er3XDa2ehYE7j17NddXna7d1OOgHAIRo1iTTkpOw?=
 =?us-ascii?Q?cakLnU3VfRbBocsHx6SSCzcb3NDyWFbVjCrIumdeh7jwkWrXDL0pBXIH4BKh?=
 =?us-ascii?Q?Reg+stb0235+lf05BUyFhFzfLSbOmOC/ynH+pJbWNSO6t1c/XzqyNBgXIoas?=
 =?us-ascii?Q?61I9K3X4w+PIhYsPuydhe5ak9qhdBFDMrCxQ8oylGDwkptv1cf+hvtO1XID/?=
 =?us-ascii?Q?RPy6wlDfkfZGHG0iBHRd73r7ppudYPuDbs6SNLSAsIqio90LhTJEsBG2o/ZL?=
 =?us-ascii?Q?iYw9z9eE+y0+23Ef5Ev3D5YH5//LTvYMh8eB6p+5X63o948x1K1ucytm8DlQ?=
 =?us-ascii?Q?6Bbh+oxuS1W5C1yFJLkgUciyapFZiOOJD7YnCRDezrN60yoAwPjmp8EB0u5a?=
 =?us-ascii?Q?MxPCobvPxumkbXSyusMbU56sJeeh2NLrAY4u8Q5P5g3/yYyjVBURaetEqiSo?=
 =?us-ascii?Q?ZAXfA3+FSh/ATDKXmu4Vme3ieUialahBfHXF4QHHwsYzsjHEgjJ8HJjFpBKW?=
 =?us-ascii?Q?ZA41urPypdz5RBQneFuhAcNza3OwM5P+jQHDoIgbtnXVdQfHBCBpXidHlyH+?=
 =?us-ascii?Q?BL/Ye0Hh6as3en/8gFMY/CrEx0RU/Kxpb/PbGjqwW64/4EHM1tIN9M4zaoiu?=
 =?us-ascii?Q?xOxQLTmnlzZSBxxPgOODikhsFdd6E9pasq48V5gj0D0RwBloxWA95uHogxmR?=
 =?us-ascii?Q?DR6FxBsPoze4dnDHVWZAciEWTNuHSqOD/l8w62Evmf96RoTyRwb75CyviLUF?=
 =?us-ascii?Q?kyBQVAE3ZPAZ8SXTmqfdi+o7ovtAtmpUxBCqvKXHOX2vzNvuZC6WXh9ikNkS?=
 =?us-ascii?Q?h4HDRQnDX8AvhnQgrUp5qoyhCfPzoMRd8yUnzF9zNuVmlLFUHcNxznEnD7vs?=
 =?us-ascii?Q?i7FclLiBYtDUnyCDelw+9AzXbTy06H5hwcXavf4qTNJky2m+jrSVnZT4lWcB?=
 =?us-ascii?Q?jDMqPVn72CUjHVpMoF1zZFl27AOdQOVB5wi3wLyvmquY5m2mVE1LiOouyJ9x?=
 =?us-ascii?Q?J41gihS3rngF07lH/zs7szkIcC/6TX/mjrt524S8UB7ufuEkvT+EtWIjeJ9J?=
 =?us-ascii?Q?6RdWcGoQEzbBF6KtDxN6MPTmvtNo9rolzvphUCYIPrlXRH0VBklHIQc7eZGR?=
 =?us-ascii?Q?7Jwgn7k1/bFK2XHQHsKwd0WrQMid39OMxjkCHximq+gPBnOnPSP6F9E8B860?=
 =?us-ascii?Q?x/qQocafhHCLpaRO4KovMbezXN7uljblA/3uUf9goDJVeh/xXX/U0mrmRzRO?=
 =?us-ascii?Q?UkB8kKoy549SJ+qCRZ7k9I5FNK1//2m6n38kZpJWER5eeYAzIsVdLarZ1Fnm?=
 =?us-ascii?Q?cQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: nvVhLEm8/qirTSel0PPlQaKvznWD3PFcfgEJKL6x6pnyHUKAj4EMIcZoGGQ0IBDBNMmP6zMXGAAEEok/e+MvkxxwBXBR4pqNJFUlm6YYfQ8g3zbtHj+jNyxHeJURHkqClsfCjSk9YkgaS+z4iNesH7OtMqRrlh4J/sEHnLYVAPoaUGwSqjOvrgHrEousFTcwSI55+pjIafe50Pxdy1Ri88RGexjrsouaUxdN9HrO9DEFqRGG6DhxH1pOK53c6gIFQvQxAaipsVYPOp2vZooCloSLbmqjASxxr1FSCSN0hRglBcCZkk1vgd5rVfVYy3vf/94GYcgBxQ/ZA/qH0FKWx/fwQD+tLVzWC1pX2vnf8dOUvVyX71ApHpuvdXiB1M0DiZbksLfw9POUaawnJwiTlk3d9N0yPknd1E9UlGtuChad+LSVpDDD75JBt1RakM/tDcM3qtJeDlfdp8X7SlFF3neaCuKN39NFL+mRZOipXlaMCUhZN8MPACBRZbsCOQFFS1ahVuv+mi8nXsJZsC1H6h06GLx1CgHsGQIcvk20e7ykM6+6+c1AtBu8wC0N1FC/rMpW5SL+EJpNn0+gm8CT0qTLDYxxt/BDjWhzJLmdw5U=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bbd2bf1f-4a4a-4780-9521-08dd5046b38c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:34.7540 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Dff/zkV9XaWaibIm/K3patjmmlh1q9tag4rr+O3DVR/3JVpWssWmKvkdZW1ixXmW3D7bd4WuOXyJn3pOqhgqVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: MqTVMo-N7f_uUszaM25dShMvQdQ7hAGY
X-Proofpoint-ORIG-GUID: MqTVMo-N7f_uUszaM25dShMvQdQ7hAGY
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpVc2UgZ3J1Yl9jYWxs
b2MoKSB3aGVuIGFsbG9jYXRpbmcgbWVtb3J5IGZvciBhcnJheXMgdG8gZW5zdXJlIHByb3Blcgpv
dmVyZmxvdyBjaGVja3MgYXJlIGluIHBsYWNlLgoKU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4g
PGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9mcy96ZnMvemZzLmMgfCA4ICsrKyst
LS0tCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9mcy96ZnMvemZzLmMgYi9ncnViLWNvcmUvZnMvemZzL3pmcy5j
CmluZGV4IGM3N2FiN2FkMy4uNDc0MTIyZWQyIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvemZz
L3pmcy5jCisrKyBiL2dydWItY29yZS9mcy96ZnMvemZzLmMKQEAgLTc2Myw4ICs3NjMsOCBAQCBm
aWxsX3ZkZXZfaW5mb19yZWFsIChzdHJ1Y3QgZ3J1Yl96ZnNfZGF0YSAqZGF0YSwKIAl7CiAJICBm
aWxsLT5uX2NoaWxkcmVuID0gbmVsbTsKIAotCSAgZmlsbC0+Y2hpbGRyZW4gPSBncnViX3phbGxv
YyAoZmlsbC0+bl9jaGlsZHJlbgotCQkJCQkqIHNpemVvZiAoZmlsbC0+Y2hpbGRyZW5bMF0pKTsK
KwkgIGZpbGwtPmNoaWxkcmVuID0gZ3J1Yl9jYWxsb2MgKGZpbGwtPm5fY2hpbGRyZW4sCisJCQkJ
CXNpemVvZiAoZmlsbC0+Y2hpbGRyZW5bMF0pKTsKIAl9CiAKICAgICAgIGZvciAoaSA9IDA7IGkg
PCBuZWxtOyBpKyspCkBAIC0zNzUyLDggKzM3NTIsOCBAQCB6ZnNfbW91bnQgKGdydWJfZGV2aWNl
X3QgZGV2KQogI2VuZGlmCiAKICAgZGF0YS0+bl9kZXZpY2VzX2FsbG9jYXRlZCA9IDE2OwotICBk
YXRhLT5kZXZpY2VzX2F0dGFjaGVkID0gZ3J1Yl9tYWxsb2MgKHNpemVvZiAoZGF0YS0+ZGV2aWNl
c19hdHRhY2hlZFswXSkKLQkJCQkJKiBkYXRhLT5uX2RldmljZXNfYWxsb2NhdGVkKTsKKyAgZGF0
YS0+ZGV2aWNlc19hdHRhY2hlZCA9IGdydWJfY2FsbG9jIChkYXRhLT5uX2RldmljZXNfYWxsb2Nh
dGVkLAorCQkJCQlzaXplb2YgKGRhdGEtPmRldmljZXNfYXR0YWNoZWRbMF0pKTsKICAgZGF0YS0+
bl9kZXZpY2VzX2F0dGFjaGVkID0gMDsKICAgZXJyID0gc2Nhbl9kaXNrIChkZXYsIGRhdGEsIDEs
ICZpbnNlcnRlZCk7CiAgIGlmIChlcnIpCi0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
