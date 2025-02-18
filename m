Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E687C021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRyC-0003L6-UT; Tue, 18 Feb 2025 13:05:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxw-0002b9-Ee
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:05 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxt-0005XO-Uh
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:04 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMYWQ013975
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=8qvsFap1pbujCtVeoM
 TUKuyOKzVy5S+TQFfeJAM0XL4=; b=nokL4k93suTD54o5f2T0WoKXGXZjKagofB
 LQ06UkRzesPN5oC83ohJ4tfCWMreIqHg5jtwXGm39Uq4pj7X6zLwvx43f+UKbq1+
 tmE/NSCrAKKhc8l8gEUoRovzgnQrMFZBNjfyecO9p7iN4nG9M65z7uAETx7buqtj
 IB2E+UhG6sGv1J668vcqSICCOP+HN+DgNs8976Pr8XjNOuYQwVgYHuWgCELFFFo3
 WnZylh+VVITW0m+feel9I8FtKwwSz70pCyULMtKS7U9TVN5m5INGg1DTwfrR6Ruc
 /AXNnsVKkRf7XnjC6F0iOhYCaRQO5noVMd+YskmuqzwUsqf2No5A==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thuaf5vf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:50 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IH1HUE004253
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:48 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2047.outbound.protection.outlook.com [104.47.66.47])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcfnv7w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jtqdmFbwTJJn97g/Jyb8+43FckwDy1ln2I53S3ShfheXOD8fIgoxb/+4m/htolH/d/GWAyiMxCP5zRakbOZ7p8R3D3RdLgZF1kRhx38rX0muthP49YakWAJnN99Ig/VYWBejmP1bB++61IA0SbbWqgkH6Jbo5J/y39Tbzcako6KO+cACCb790vGnUfXEIFrNna2UnJh7ipbo/YqrMJi2tWZ6gO/0PVVdroNdkcpniqf05fxcZ5ayR5Ka0QUzukYz039mlKszyIjRHSTrF1l6RsUNml2lXuACmUEQwYgMO0hSPIZV6muSZlWK3KLYFIjUvE8zCQhijRnqGwm4NTVyvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8qvsFap1pbujCtVeoMTUKuyOKzVy5S+TQFfeJAM0XL4=;
 b=uXd11jIurKfMICY/KBm+jOM4w2VZ2kC1IsZtxnNLtq70Dwnks0Yo3YWHJyt5m2NIafbcBlGEKnXiTjdzQcf0ueur/DWV0D/wd9II9GH1BxYW14OUQFNrp+BcXQsmoiX9yzJBS6qX/TRh7nLGUVsnvq/NseOe6W3ds6Qzdpr42AR3pXDDs2kEIi6XP0rDMPBuzV+RvXUOupW7aSN6sgycn5CWvFW5SKd9T/e+BXBIigcQVoVxj/SnwCzUE4djS/bEd92khGWgksBtye/koCTWWMj+pp+MRimRRjAVzzSY9x24fa6oPsnTwvPCn9XYzkM2xihtCjOhLLSc1ei7dqsCug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8qvsFap1pbujCtVeoMTUKuyOKzVy5S+TQFfeJAM0XL4=;
 b=qd2PRELk/PTXHM/thqNY6Wg93QJOJKo5gGa3dnVw+Hl6WRpqJQOugB/XAo7nTIIi2fxS36jQDTftojZjaLwGVqbaTD2SefbJ5ug0BuwB17sPJN3hOhKTuBc4zVM+hkOeMJpLVbXsP4NztlV8PQ3OZVJ5rfuRAgvjTBNNnsYNmCU=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:45 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:44 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 61/73] net: Use safe math macros to prevent overflows
Date: Tue, 18 Feb 2025 19:01:07 +0100
Message-Id: <20250218180119.16617-61-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0027.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::18) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: cdb12bda-228b-481c-7918-08dd5046b945
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?2D3M+ZLTjfFrqeeY8ISUjCl6+D/gTcmuLwvxwdWUD4pljfqyRS4IMC56y/Ox?=
 =?us-ascii?Q?6MqH3N68KVC5qe9zh1LZyO5HGGuMmpQHkmq4x+kRuI/PFpqVERj1GuchxguG?=
 =?us-ascii?Q?hjkl7IXgGkqWqXATUkl5KxSkJFomSNdtLt8KvzwhvfHvwgekcWrAiIFtNQ0B?=
 =?us-ascii?Q?hJVegE6NhnX1hYZdjsY1l1SzIh33K3irI/uK6Wz3AoDC9pJK0YKOJMzWyUay?=
 =?us-ascii?Q?xzDVTqF5KQd4R/j2YB0lzpzRqx8czTD3Z98lnpEu8GxMtqE2gHTY3B05SjEh?=
 =?us-ascii?Q?nHy5yq9jR4YE/z+YsTVaSGRnI7J86T/nX4VcCS0V0aUcm/0S7QVJepDVVx+r?=
 =?us-ascii?Q?MxTyld3b3wOYXswTrQqp4jEETRxd4uVpmV9Z9VvqqXHKu+7lKw5REKMGVblE?=
 =?us-ascii?Q?/dagVy5RA4uzZhUaVkE9CBLLstKHFk9loV0xVg7CbpYe8ctU3FT8jOG4B1Li?=
 =?us-ascii?Q?r8W/QiVrDxGTyCWvSAc7q2Xi8yolCTs8OpG3FrzhRHlAbXOZmSA4asclb0iQ?=
 =?us-ascii?Q?jDK20JoW5N6hdSQUpxPYq9Hz1N1UmhF7tsay/gu1+BhpwAdrYgj4xs/9IK9k?=
 =?us-ascii?Q?/6Fui9QaVPzApIOGUAbpYWhlYNGf0whyFZ2hzNSWiViSasl7d+njT3FfsTKb?=
 =?us-ascii?Q?ONbJ1Tvi4tcOJy+C05fymB4qTUuMIrAbkGOPSxGN2+7To7V2JpMnqbywa5Cr?=
 =?us-ascii?Q?VcD/7N1G4BkpaKNmYwcjTGeOKLaIiBbSFt0df8Z2k8/V5aQqNxfzx8GZ9jFy?=
 =?us-ascii?Q?AOsTiNq33yYKWSXXv53dYTSjmv3URGX2Ju+jI99PourC0fTuulgj5bMGTsNB?=
 =?us-ascii?Q?4IXbPucm9+Kq2IIPzmDlrVEW9SZu9gZegsIe8l6PaZ96nNi7VtwApQze7D7i?=
 =?us-ascii?Q?eTMXvC2NuccOlrEzVZGbbrerBA/TVzzg2MTJ+Sf9u2g4hj898Q7oXQkXrExt?=
 =?us-ascii?Q?A/tBr7wlET2DMDwW1KdCBxStWaz6QOxVhUc27s0YYExoZ70APjKTKyfnJcJt?=
 =?us-ascii?Q?gTiChILsijwzEjjupaPgp2EXNP6ExDDxZdQVIWh31SCqX3/wo9/3WQo4dfBC?=
 =?us-ascii?Q?lIthIdEsj7zCXhZ3a8uqdH1I/oBgbwxNtCV5yZs/z6k5Cvbsg9TUrI7SGju6?=
 =?us-ascii?Q?ibmp5hLcBlTXQs+ZNLXkBWre6HV4PLre7VcvCahxQXmFpvf/B7GqYkKryas2?=
 =?us-ascii?Q?EdwseKzg5Gwo5Rc3npMg39vKeJnUZj8/M0WxCXdbOH+oqL1TxnrACVWKQHvc?=
 =?us-ascii?Q?Um98oA2ylKXjmI2daGeRY0+6IanK/WUmWVdbPjXohIET4VNzjI5NBluEsWwE?=
 =?us-ascii?Q?0VyL2VmusnPhXC8OsXX4RX78wTRaRsUoh2SBPJWpeYAHe8IebXDFzoxYmzup?=
 =?us-ascii?Q?66+O5mbEW6tjzKEViAFqL3V9f3jx?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?E+n6jCst91wMS4d/xMdEQY133fkCNB+rl27l75hnJbBkHCYFLcjhqT7jW0v/?=
 =?us-ascii?Q?W/ZXnVJGitE656lJIkF719ewPqcWb3yet+sn9yNXXkildo0zaYPMtcLFC7F/?=
 =?us-ascii?Q?bof53L11wRSYheohQhwzZmyx0exXZCCE3bjvTZZCRjRQaH+fcYUKexI/enJm?=
 =?us-ascii?Q?xqD0igHsFVSgmr/Pnj9NReV8eBHpsAG1txB6HN19D5x2P+URocGZd56nqPea?=
 =?us-ascii?Q?dZqHlG5RS4M2f4O1U7VTf5BODEl+e49Yx5NANFnqTTewHaWjp/9qd7NhhGXB?=
 =?us-ascii?Q?CBjsC0aNSTQAWxfdwYbsSydBRgrNr+vJrrXou2WPEv+5Fz2SHMYOLdqrbhc+?=
 =?us-ascii?Q?wyHKsj9ZFrb32VCImB8z2u9vUN4F3V/Ywl1PdvEsEg936gkpq8+dCvssfhLr?=
 =?us-ascii?Q?/CjI4eVWADNMmDJDB5dYXzsIzVGXf10Vf7cXcggTrK8RQwIE+XaUgGAszXEU?=
 =?us-ascii?Q?HKLMd6c6kDSZNO5MNw32O9Swz3HjDMhMgf6gAabQ8bFuJfsPIvW9KJw8fy4q?=
 =?us-ascii?Q?zMHMUCA/j/Gp2CnMXcgx8grN15/RJEqjTa//sdTioIe6arn1VO0bMcc8hhWc?=
 =?us-ascii?Q?zvFbbzOMg4A0WkOFjpZVhT2qb8gZkYP9O3lfqu6V2a9zhSEvIhgYMdfLLexU?=
 =?us-ascii?Q?9fjhtUTI2lhTCC3zw5iDtc3AUdBITlFJqanUfsyWzgV5PDUzI0ogw+2/OTma?=
 =?us-ascii?Q?guGnF3T6eKFj2GENQY2mQ9jdVOoIOIdHcgJZkY8DkUR/P+gATzyhVCsy3hzv?=
 =?us-ascii?Q?170pDzpvCP/9crFhMUE61+3zn9eXT67VryjlSewWE0Q06zWk+s4d6uG7XVGb?=
 =?us-ascii?Q?dqfqklF72Vd/41EyDdl72ITZdf9/f7Ky3sTuAB9Na5+XNXqElj48fZe5NcYT?=
 =?us-ascii?Q?PbMwSsa4l84UKW0pFkH9XVQFxGiUHNcA7jtWbtPKZnkeVsNG4DqlyD/qiwvu?=
 =?us-ascii?Q?tFSiXHpm9O6E5Etk92EZX6fTmivvM0G8vQMzzE53RFey5/4JTrHweGRHCr2i?=
 =?us-ascii?Q?HIxuH99YseUUc5Et+3iFpnOEE/BOoZ3VPCIHQJCZ9bZkJKxSbvkHUCMof+E0?=
 =?us-ascii?Q?NGQv16r9Zf/jMBc6SLNXmA2Gkl1JZFN4YWNetYp9hkKCBN1EUxQs7s3YqIde?=
 =?us-ascii?Q?J921hhi97fn5MMZ3ah5ZQG89BzLp31W00oXZQuB7Qll/8hUudWNTSWYCpR8K?=
 =?us-ascii?Q?dToIpQUa3WfAsmfJjJiHaigAOAUcP3q70KPrjygjti1dwQ5xGHwdg8yeiyVW?=
 =?us-ascii?Q?1g38FvMTSmSJl1cNbAbn3fnoWxAppPWNCRWg5D7vfRqnLhjVzZd4470pmjY6?=
 =?us-ascii?Q?LFOqGG0yVgi02MV7Q6y5MugzQLeTleJdljZ6j1NMA4jfIxWrIwNGdiU8zeGe?=
 =?us-ascii?Q?+e1GviwwCi6wthxZPxV5b5ZJXBLwWuYjQ/22eAotro07olBGVCqYAihnPm+v?=
 =?us-ascii?Q?96HTBljiTkYzu+5lXgD4M1Bw/4XQ0/CIDjKLh9PFMfHSVZ3om185SXdHtvkc?=
 =?us-ascii?Q?DZTz1vQzyUewl/nF0Cow8clsw6HXdZrV3GQkD1Sv5vu8U88OOtkci218wuF9?=
 =?us-ascii?Q?F3VcEA/H6DV+3lf0pHzf5+QujijhFbVgR6Nhx6PpU1NFuzf7QeuE2qSC60ja?=
 =?us-ascii?Q?7Q=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: CqnezE3UeKv+d+DlRTMFNWB7iPPwOS4xY7jjMoLcaH3J2rpvEn4SX945eEvrG1HJhEh67Q8f6vW51nwgeJxOlPnlLoGscJw2R3KcncARL9br4de8LTn9bBCTay6wZSd29vyCx9E4eg8yBb9GWJqZW0iJev7K9ym1BQk4jVFVl3Tr1p4+XYvDk7x2+7HL+jazf9waG+IHO9GukQPZ6O9pTYuSHpmzOCImqtQaCYK0sWeTsFbpMVuIy6t0dYbJ907JNu4o8hADFG8t+kHPsTF+sC9NlEpUACnkDB1iyZgMWZxwReOXhSkbZuWStZwPsOPogwThvLOKm+Xa8XODXgmtsmHWyZ6Q0v4M0/yHQa6JytrAJJeojdKGUsNavHlNBrL/1La7aLCfsUi6ihjHI+IjNZ9XQ8A+wI9Bn0ZJrqN77lnIo2zWx7mKMHAsZfzHvzSqZAve3wydXREem2vzkNM0+ybmgk6k1GCXXJdsrvpFDGrO5mztMAo+ovMaWusc2uV4NQbM4JmGqWOR+2ilopw7eeH5/fehr67ycl+apq+ckPbi8sAPPBg/TxUAq1L/H+PHsIe5NT6V24oAcK6LcvF+nRBHcuKrwrlYGkz344LipCc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cdb12bda-228b-481c-7918-08dd5046b945
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:44.3534 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qu1h+9Anr/VTRjJH7DZ7/KHfIlSbxZ0c/gs+NEda1ZR+fYwAExtkKQ+QWasApIzjBI1iCPCqE7rkyrKoLoxE1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: UPGPIGucTb7hgF5aQHj3VctDRKjd77SD
X-Proofpoint-ORIG-GUID: UPGPIGucTb7hgF5aQHj3VctDRKjd77SD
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpSZXBsYWNlIGRpcmVj
dCBhcml0aG1ldGljIG9wZXJhdGlvbnMgd2l0aCBtYWNyb3MgZnJvbSBpbmNsdWRlL2dydWIvc2Fm
ZW1hdGguaAp0byBwcmV2ZW50IHBvdGVudGlhbCBvdmVyZmxvdyBpc3N1ZXMgd2hlbiBjYWxjdWxh
dGluZyB0aGUgbWVtb3J5IHNpemVzLgoKU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9u
Zy5jaGVuQG9yYWNsZS5jb20+ClNpZ25lZC1vZmYtYnk6IEFsZWMgQnJvd24gPGFsZWMuci5icm93
bkBvcmFjbGUuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3Jh
Y2xlLmNvbT4KLS0tCiBncnViLWNvcmUvbmV0L2Jvb3RwLmMgICAgICAgICAgICAgICAgICB8IDE2
ICsrKysrKysrKysrLS0KIGdydWItY29yZS9uZXQvZG5zLmMgICAgICAgICAgICAgICAgICAgIHwg
IDkgKysrKysrLQogZ3J1Yi1jb3JlL25ldC9kcml2ZXJzL2llZWUxMjc1L29mbmV0LmMgfCAyMCAr
KysrKysrKysrKysrKy0tCiBncnViLWNvcmUvbmV0L25ldC5jICAgICAgICAgICAgICAgICAgICB8
IDQzICsrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0KIDQgZmlsZXMgY2hhbmdlZCwg
NzUgaW5zZXJ0aW9ucygrKSwgMTMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L25ldC9ib290cC5jIGIvZ3J1Yi1jb3JlL25ldC9ib290cC5jCmluZGV4IGFiZTQ1ZWY3Yi4uMmY0
NWEzY2MyIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbmV0L2Jvb3RwLmMKKysrIGIvZ3J1Yi1jb3Jl
L25ldC9ib290cC5jCkBAIC0yNCw2ICsyNCw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9uZXQvbmV0YnVm
Zi5oPgogI2luY2x1ZGUgPGdydWIvbmV0L3VkcC5oPgogI2luY2x1ZGUgPGdydWIvZGF0ZXRpbWUu
aD4KKyNpbmNsdWRlIDxncnViL3NhZmVtYXRoLmg+CiAKIHN0cnVjdCBncnViX2RoY3BfZGlzY292
ZXJfb3B0aW9ucwogewpAQCAtNjg2LDYgKzY4Nyw3IEBAIGdydWJfY21kX2RoY3BvcHQgKHN0cnVj
dCBncnViX2NvbW1hbmQgKmNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAgIHVuc2lnbmVk
IG51bTsKICAgY29uc3QgZ3J1Yl91aW50OF90ICpwdHI7CiAgIGdydWJfdWludDhfdCB0YWdsZW5n
dGg7CisgIGdydWJfdWludDhfdCBsZW47CiAKICAgaWYgKGFyZ2MgPCA0KQogICAgIHJldHVybiBn
cnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsCkBAIC03MjcsNyArNzI5LDEyIEBAIGdy
dWJfY21kX2RoY3BvcHQgKHN0cnVjdCBncnViX2NvbW1hbmQgKmNtZCBfX2F0dHJpYnV0ZV9fICgo
dW51c2VkKSksCiAgIGlmIChncnViX3N0cmNtcCAoYXJnc1szXSwgInN0cmluZyIpID09IDApCiAg
ICAgewogICAgICAgZ3J1Yl9lcnJfdCBlcnIgPSBHUlVCX0VSUl9OT05FOwotICAgICAgY2hhciAq
dmFsID0gZ3J1Yl9tYWxsb2MgKHRhZ2xlbmd0aCArIDEpOworICAgICAgY2hhciAqdmFsOworCisg
ICAgICBpZiAoZ3J1Yl9hZGQgKHRhZ2xlbmd0aCwgMSwgJmxlbikpCisJcmV0dXJuIGdydWJfZXJy
b3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgTl8oInRhZyBsZW5ndGggb3ZlcmZsb3ciKSk7CisK
KyAgICAgIHZhbCA9IGdydWJfbWFsbG9jIChsZW4pOwogICAgICAgaWYgKCF2YWwpCiAJcmV0dXJu
IGdydWJfZXJybm87CiAgICAgICBncnViX21lbWNweSAodmFsLCBwdHIsIHRhZ2xlbmd0aCk7CkBA
IC03NjAsNyArNzY3LDEyIEBAIGdydWJfY21kX2RoY3BvcHQgKHN0cnVjdCBncnViX2NvbW1hbmQg
KmNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAgIGlmIChncnViX3N0cmNtcCAoYXJnc1sz
XSwgImhleCIpID09IDApCiAgICAgewogICAgICAgZ3J1Yl9lcnJfdCBlcnIgPSBHUlVCX0VSUl9O
T05FOwotICAgICAgY2hhciAqdmFsID0gZ3J1Yl9tYWxsb2MgKDIgKiB0YWdsZW5ndGggKyAxKTsK
KyAgICAgIGNoYXIgKnZhbDsKKworICAgICAgaWYgKGdydWJfbXVsICh0YWdsZW5ndGgsIDIsICZs
ZW4pIHx8IGdydWJfYWRkIChsZW4sIDEsICZsZW4pKQorCXJldHVybiBncnViX2Vycm9yIChHUlVC
X0VSUl9PVVRfT0ZfUkFOR0UsIE5fKCJ0YWcgbGVuZ3RoIG92ZXJmbG93IikpOworCisgICAgICB2
YWwgPSBncnViX21hbGxvYyAobGVuKTsKICAgICAgIGludCBpOwogICAgICAgaWYgKCF2YWwpCiAJ
cmV0dXJuIGdydWJfZXJybm87CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbmV0L2Rucy5jIGIvZ3J1
Yi1jb3JlL25ldC9kbnMuYwppbmRleCBmY2MwOWFhNjUuLjM5YjBjNDZjZiAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL25ldC9kbnMuYworKysgYi9ncnViLWNvcmUvbmV0L2Rucy5jCkBAIC0yMjQsMTAg
KzIyNCwxNyBAQCBnZXRfbmFtZSAoY29uc3QgZ3J1Yl91aW50OF90ICpuYW1lX2F0LCBjb25zdCBn
cnViX3VpbnQ4X3QgKmhlYWQsCiB7CiAgIGludCBsZW5ndGg7CiAgIGNoYXIgKnJldDsKKyAgaW50
IGxlbjsKIAogICBpZiAoIWNoZWNrX25hbWVfcmVhbCAobmFtZV9hdCwgaGVhZCwgdGFpbCwgTlVM
TCwgJmxlbmd0aCwgTlVMTCkpCiAgICAgcmV0dXJuIE5VTEw7Ci0gIHJldCA9IGdydWJfbWFsbG9j
IChsZW5ndGggKyAxKTsKKworICBpZiAoZ3J1Yl9hZGQgKGxlbmd0aCwgMSwgJmxlbikpCisgICAg
eworICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCBOXygibmFtZSBsZW5n
dGggb3ZlcmZsb3ciKSk7CisgICAgICByZXR1cm4gTlVMTDsKKyAgICB9CisgIHJldCA9IGdydWJf
bWFsbG9jIChsZW4pOwogICBpZiAoIXJldCkKICAgICByZXR1cm4gTlVMTDsKICAgaWYgKCFjaGVj
a19uYW1lX3JlYWwgKG5hbWVfYXQsIGhlYWQsIHRhaWwsIE5VTEwsIE5VTEwsIHJldCkpCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvbmV0L2RyaXZlcnMvaWVlZTEyNzUvb2ZuZXQuYyBiL2dydWItY29y
ZS9uZXQvZHJpdmVycy9pZWVlMTI3NS9vZm5ldC5jCmluZGV4IDNiZjQ4YjNmMC4uM2UxYjkwOTRl
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbmV0L2RyaXZlcnMvaWVlZTEyNzUvb2ZuZXQuYworKysg
Yi9ncnViLWNvcmUvbmV0L2RyaXZlcnMvaWVlZTEyNzUvb2ZuZXQuYwpAQCAtMjIsNiArMjIsNyBA
QAogI2luY2x1ZGUgPGdydWIvbmV0Lmg+CiAjaW5jbHVkZSA8Z3J1Yi90aW1lLmg+CiAjaW5jbHVk
ZSA8Z3J1Yi9pMThuLmg+CisjaW5jbHVkZSA8Z3J1Yi9zYWZlbWF0aC5oPgogCiBHUlVCX01PRF9M
SUNFTlNFICgiR1BMdjMrIik7CiAKQEAgLTM4Nyw2ICszODgsNyBAQCBzZWFyY2hfbmV0X2Rldmlj
ZXMgKHN0cnVjdCBncnViX2llZWUxMjc1X2RldmFsaWFzICphbGlhcykKICAgZ3J1Yl91aW50OF90
ICpwcHJvcDsKICAgY2hhciAqc2hvcnRuYW1lOwogICBjaGFyIG5lZWRfc3VmZml4ID0gMTsKKyAg
Z3J1Yl9zaXplX3Qgc3o7CiAKICAgaWYgKGdydWJfc3RyY21wIChhbGlhcy0+dHlwZSwgIm5ldHdv
cmsiKSAhPSAwKQogICAgIHJldHVybiAwOwpAQCAtNDQ0LDkgKzQ0NiwyMyBAQCBzZWFyY2hfbmV0
X2RldmljZXMgKHN0cnVjdCBncnViX2llZWUxMjc1X2RldmFsaWFzICphbGlhcykKICAgfQogCiAg
IGlmIChuZWVkX3N1ZmZpeCkKLSAgICBvZmRhdGEtPnBhdGggPSBncnViX21hbGxvYyAoZ3J1Yl9z
dHJsZW4gKGFsaWFzLT5wYXRoKSArIHNpemVvZiAoU1VGRklYKSk7CisgICAgeworICAgICAgaWYg
KGdydWJfYWRkIChncnViX3N0cmxlbiAoYWxpYXMtPnBhdGgpLCBzaXplb2YgKFNVRkZJWCksICZz
eikpCisJeworCSAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCBOXygib3ZlcmZs
b3cgZGV0ZWN0ZWQgd2hpbGUgb2JhdGluaW5nIHNpemUgb2Ygb2ZkYXRhIHBhdGgiKSk7CisJICBn
cnViX3ByaW50X2Vycm9yICgpOworCSAgcmV0dXJuIDA7CisJfQorICAgIH0KICAgZWxzZQotICAg
IG9mZGF0YS0+cGF0aCA9IGdydWJfbWFsbG9jIChncnViX3N0cmxlbiAoYWxpYXMtPnBhdGgpICsg
MSk7CisgICAgeworICAgICAgaWYgKGdydWJfYWRkIChncnViX3N0cmxlbiAoYWxpYXMtPnBhdGgp
LCAxLCAmc3opKQorCXsKKwkgIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgTl8o
Im92ZXJmbG93IGRldGVjdGVkIHdoaWxlIG9iYXRpbmluZyBzaXplIG9mIG9mZGF0YSBwYXRoIikp
OworCSAgZ3J1Yl9wcmludF9lcnJvciAoKTsKKwkgIHJldHVybiAwOworCX0KKyAgICB9CiAgIGlm
ICghb2ZkYXRhLT5wYXRoKQogICAgIHsKICAgICAgIGdydWJfcHJpbnRfZXJyb3IgKCk7CmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvbmV0L25ldC5jIGIvZ3J1Yi1jb3JlL25ldC9uZXQuYwppbmRleCA5
OTM5ZmY2MDEuLjNjYTdlMDc5NiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL25ldC9uZXQuYworKysg
Yi9ncnViLWNvcmUvbmV0L25ldC5jCkBAIC0zMiw2ICszMiw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9s
b2FkZXIuaD4KICNpbmNsdWRlIDxncnViL2J1ZmlvLmg+CiAjaW5jbHVkZSA8Z3J1Yi9rZXJuZWwu
aD4KKyNpbmNsdWRlIDxncnViL3NhZmVtYXRoLmg+CiAKIEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2
MysiKTsKIApAQCAtMjA2LDYgKzIwNyw3IEBAIGdydWJfbmV0X2lwdjZfZ2V0X3NsYWFjIChzdHJ1
Y3QgZ3J1Yl9uZXRfY2FyZCAqY2FyZCwKIHsKICAgc3RydWN0IGdydWJfbmV0X3NsYWFjX21hY19s
aXN0ICpzbGFhYzsKICAgY2hhciAqcHRyOworICBncnViX3NpemVfdCBzejsKIAogICBmb3IgKHNs
YWFjID0gY2FyZC0+c2xhYWNfbGlzdDsgc2xhYWM7IHNsYWFjID0gc2xhYWMtPm5leHQpCiAgICAg
aWYgKGdydWJfbmV0X2h3YWRkcl9jbXAgKCZzbGFhYy0+YWRkcmVzcywgaHdhZGRyKSA9PSAwKQpA
QCAtMjE1LDkgKzIxNywxNiBAQCBncnViX25ldF9pcHY2X2dldF9zbGFhYyAoc3RydWN0IGdydWJf
bmV0X2NhcmQgKmNhcmQsCiAgIGlmICghc2xhYWMpCiAgICAgcmV0dXJuIE5VTEw7CiAKLSAgc2xh
YWMtPm5hbWUgPSBncnViX21hbGxvYyAoZ3J1Yl9zdHJsZW4gKGNhcmQtPm5hbWUpCi0JCQkgICAg
ICsgR1JVQl9ORVRfTUFYX1NUUl9IV0FERFJfTEVOCi0JCQkgICAgICsgc2l6ZW9mICgiOnNsYWFj
IikpOworICBpZiAoZ3J1Yl9hZGQgKGdydWJfc3RybGVuIChjYXJkLT5uYW1lKSwKKyAgICAgIChH
UlVCX05FVF9NQVhfU1RSX0hXQUREUl9MRU4gKyBzaXplb2YgKCI6c2xhYWMiKSksICZzeikpCisg
ICAgeworICAgICAgZ3J1Yl9mcmVlIChzbGFhYyk7CisgICAgICBncnViX2Vycm9yIChHUlVCX0VS
Ul9PVVRfT0ZfUkFOR0UsCisJCSAgIm92ZXJmbG93IGRldGVjdGVkIHdoaWxlIG9idGFpbmluZyBz
aXplIG9mIHNsYWFjIG5hbWUiKTsKKyAgICAgIHJldHVybiBOVUxMOworICAgIH0KKworICBzbGFh
Yy0+bmFtZSA9IGdydWJfbWFsbG9jIChzeik7CiAgIHB0ciA9IGdydWJfc3RwY3B5IChzbGFhYy0+
bmFtZSwgY2FyZC0+bmFtZSk7CiAgIGlmIChncnViX25ldF9od2FkZHJfY21wICgmY2FyZC0+ZGVm
YXVsdF9hZGRyZXNzLCBod2FkZHIpICE9IDApCiAgICAgewpAQCAtMjg4LDYgKzI5Nyw3IEBAIGdy
dWJfbmV0X2lwdjZfZ2V0X2xpbmtfbG9jYWwgKHN0cnVjdCBncnViX25ldF9jYXJkICpjYXJkLAog
ICBjaGFyICpuYW1lOwogICBjaGFyICpwdHI7CiAgIGdydWJfbmV0X25ldHdvcmtfbGV2ZWxfYWRk
cmVzc190IGFkZHI7CisgIGdydWJfc2l6ZV90IHN6OwogCiAgIGFkZHIudHlwZSA9IEdSVUJfTkVU
X05FVFdPUktfTEVWRUxfUFJPVE9DT0xfSVBWNjsKICAgYWRkci5pcHY2WzBdID0gZ3J1Yl9jcHVf
dG9fYmU2NF9jb21waWxlX3RpbWUgKDB4ZmU4MFVMTCA8PCA0OCk7CkBAIC0zMDIsOSArMzEyLDE0
IEBAIGdydWJfbmV0X2lwdjZfZ2V0X2xpbmtfbG9jYWwgKHN0cnVjdCBncnViX25ldF9jYXJkICpj
YXJkLAogICAgICAgcmV0dXJuIGluZjsKICAgfQogCi0gIG5hbWUgPSBncnViX21hbGxvYyAoZ3J1
Yl9zdHJsZW4gKGNhcmQtPm5hbWUpCi0JCSAgICAgICsgR1JVQl9ORVRfTUFYX1NUUl9IV0FERFJf
TEVOCi0JCSAgICAgICsgc2l6ZW9mICgiOmxpbmsiKSk7CisgIGlmIChncnViX2FkZCAoZ3J1Yl9z
dHJsZW4gKGNhcmQtPm5hbWUpLAorICAgICAgKEdSVUJfTkVUX01BWF9TVFJfSFdBRERSX0xFTiAr
IHNpemVvZiAoIjpsaW5rIikpLCAmc3opKQorICAgIHsKKyAgICAgIGdydWJfZXJyb3IgKEdSVUJf
RVJSX09VVF9PRl9SQU5HRSwKKwkJICAib3ZlcmZsb3cgZGV0ZWN0ZWQgd2hpbGUgb2J0YWluaW5n
IHNpemUgb2YgbGluayBuYW1lIik7CisgICAgICByZXR1cm4gTlVMTDsKKyAgICB9CisgIG5hbWUg
PSBncnViX21hbGxvYyAoc3opOwogICBpZiAoIW5hbWUpCiAgICAgcmV0dXJuIE5VTEw7CiAKQEAg
LTE0MzQsOSArMTQ0OSwxNSBAQCBncnViX25ldF9vcGVuX3JlYWwgKGNvbnN0IGNoYXIgKm5hbWUp
CiAJICBpZiAoZ3J1Yl9zdHJjaHIgKHBvcnRfc3RhcnQgKyAxLCAnOicpKQogCSAgICB7CiAJICAg
ICAgaW50IGlwbGVuID0gZ3J1Yl9zdHJsZW4gKHNlcnZlcik7CisJICAgICAgZ3J1Yl9zaXplX3Qg
c3o7CiAKIAkgICAgICAvKiBCcmFja2V0IGJhcmUgSVB2NiBhZGRyLiAqLwotCSAgICAgIGhvc3Qg
PSBncnViX21hbGxvYyAoaXBsZW4gKyAzKTsKKwkgICAgICBpZiAoZ3J1Yl9hZGQgKGlwbGVuLCAz
LCAmc3opKQorCQl7CisJCSAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCBOXygi
b3ZlcmZsb3cgZGV0ZWN0ZWQgd2hpbGUgb2J0YWluaW5nIGxlbmd0aCBvZiBob3N0IikpOworCQkg
IHJldHVybiBOVUxMOworCQl9CisJICAgICAgaG9zdCA9IGdydWJfbWFsbG9jIChzeik7CiAJICAg
ICAgaWYgKCFob3N0KQogICAgICAgICAgICAgICAgIHJldHVybiBOVUxMOwogCkBAIC0xNjkxLDYg
KzE3MTIsNyBAQCBncnViX2Vudl9zZXRfbmV0X3Byb3BlcnR5IChjb25zdCBjaGFyICppbnRlcm5h
bWUsIGNvbnN0IGNoYXIgKnN1ZmZpeCwKIHsKICAgY2hhciAqdmFybmFtZSwgKnZhcnZhbHVlOwog
ICBjaGFyICpwdHI7CisgIGdydWJfc2l6ZV90IHN6OwogCiAgIHZhcm5hbWUgPSBncnViX3hhc3By
aW50ZiAoIm5ldF8lc18lcyIsIGludGVybmFtZSwgc3VmZml4KTsKICAgaWYgKCF2YXJuYW1lKQpA
QCAtMTY5OCw3ICsxNzIwLDEyIEBAIGdydWJfZW52X3NldF9uZXRfcHJvcGVydHkgKGNvbnN0IGNo
YXIgKmludGVybmFtZSwgY29uc3QgY2hhciAqc3VmZml4LAogICBmb3IgKHB0ciA9IHZhcm5hbWU7
ICpwdHI7IHB0cisrKQogICAgIGlmICgqcHRyID09ICc6JykKICAgICAgICpwdHIgPSAnXyc7Ci0g
IHZhcnZhbHVlID0gZ3J1Yl9tYWxsb2MgKGxlbiArIDEpOworICBpZiAoZ3J1Yl9hZGQgKGxlbiwg
MSwgJnN6KSkKKyAgICB7CisgICAgICBncnViX2ZyZWUgKHZhcm5hbWUpOworICAgICAgcmV0dXJu
IGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgIm92ZXJmbG93IGRldGVjdGVkIHdo
aWxlIG9idGFpbmluZyB0aGUgc2l6ZSBvZiBhbiBlbnYgdmFyaWFibGUiKTsKKyAgICB9CisgIHZh
cnZhbHVlID0gZ3J1Yl9tYWxsb2MgKHN6KTsKICAgaWYgKCF2YXJ2YWx1ZSkKICAgICB7CiAgICAg
ICBncnViX2ZyZWUgKHZhcm5hbWUpOwotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
