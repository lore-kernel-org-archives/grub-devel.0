Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D04DDCCF9F8
	for <grub-devel@archiver.kernel.org>; Fri,  7 Nov 2025 16:38:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHPTU-00063F-5h; Fri, 07 Nov 2025 11:38:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vHPTK-00062s-Qw
 for grub-devel@gnu.org; Fri, 07 Nov 2025 11:37:59 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vHPTH-0003We-8l
 for grub-devel@gnu.org; Fri, 07 Nov 2025 11:37:57 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5A7EvA6n013272;
 Fri, 7 Nov 2025 16:37:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=ZcOqaGoPNdwp1hW5Bj
 95WCkwYwp3nUX4Yj0K7wCJ/ro=; b=KXnE2yNSHlJze7IRWER/0xhtbsCTs3bOy7
 rU+a1HAKzSZL+VgDrFGsplKM31kIs60+t+fURpgOAeTy9s6oPtPJUUWeppRS9X3R
 MEIGcwEjVqX7Vn2n8F2yssC1aJKNfxn31ZrRQRiEjJVGyUh33ue9XhvEVJpXFw26
 3SYe9PAk8sSyWKbGq3u84yBd4Tr3C2tWDzXAdPS2VKOJqdUz215AdymCQ94kPYV/
 mPFGQMLtwbbo689xt/qtww7HAl3WranJmQz5TcXLlTAcRLb78Y73ds3KIdvnJWhB
 d/FsVkG5a2jljEbnU7SWKRw32y7yFg0kw31iqCLyw9hO1XAsCBnw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4a9je8ra58-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 07 Nov 2025 16:37:52 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5A7FNIgM036105; Fri, 7 Nov 2025 16:37:51 GMT
Received: from dm5pr21cu001.outbound.protection.outlook.com
 (mail-centralusazon11011039.outbound.protection.outlook.com [52.101.62.39])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4a58nqtwck-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 07 Nov 2025 16:37:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R1FBZYwlZWr2itihJL6afCP+APq3AIp05TuoN3JOpBSW29oTAng89JfYfkyH722UV5bnK1kC0QVc4nGQu+Z6GktEeKvoL06AWJwXdydI3QAwqP9W6i/gyIjpdJ4l/Wo1ohcuhx8+U1vNLlzpLm4KI+XTgR0g3cjOLXsVq3ClbI2HfHeyozHpgqqLiJX3YR6D2XmyiCoJh5olKHd6SqU5UXKtLJ6WMrf3k00shy/I8dtv0OcKaVtUZzvdBE60bKwXw3IrbNkJgBLUTYQd49+sg0NrnFQY2OizidbcoQVdK1tBBXzcJJ6MY4w5VqmZesLj3a35tQzB3g5Qhq7ix1Q4vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZcOqaGoPNdwp1hW5Bj95WCkwYwp3nUX4Yj0K7wCJ/ro=;
 b=TMpOHyS0s3JcbphFAtas554I26bhoxMPKZ3eOesqemJJSWyt6YtdhAOrZX6SxMSU1S2R0YliwEDsU4pnbtDeA8GbDzY87p2g9btaO5xY/2TlcutQvlS6eOzw9opDXf+U15qRrxM1uGdJFw5powaiWB7h/JcF9FeVi+3yBqHU59Zw0+aGSjC3UmzpyHCNg7qhUK/4CnEzhbbv4yI3TOKQDT5ItU6N/bJPwJNBifAfSnpruMXPta7/PuWZzeOj9OpIJWBtinhM6zuN7wIhxgX8rzJRv7bFQWZkI4wfoSP8ImHrMuQBYDvuQOOoORCw3uWjQITm1RR/4S2od8hiXp9WQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZcOqaGoPNdwp1hW5Bj95WCkwYwp3nUX4Yj0K7wCJ/ro=;
 b=D62V3VOlw1uEhcIwZM3xm/7T8oZ2jPOpzwTRih2JfQEvZ4PR99odVw01G0LeNHThwKxtkColD2HqzaLtgNpWhbdz3UVNU1gsTUOB2lBwUjGAp7xtrm0i8SslriHwMKdSBzYku98onj6haKVISSy/AwD3Px1Tu7cpo6TysUiSEb8=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DM4PR10MB6814.namprd10.prod.outlook.com (2603:10b6:8:10a::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9298.12; Fri, 7 Nov
 2025 16:37:45 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9298.012; Fri, 7 Nov 2025
 16:37:45 +0000
Date: Fri, 7 Nov 2025 17:37:41 +0100
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2] docs: Add Security Hardening Suggestions
Message-ID: <aQ4gVTtKGJA7wM7r@tomti.i.net-space.pl>
References: <20251107035541.581066-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20251107035541.581066-1-adhamilt@gmail.com>
X-ClientProxiedBy: BE1P281CA0163.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:67::8) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DM4PR10MB6814:EE_
X-MS-Office365-Filtering-Correlation-Id: cddc9433-5f3d-42c5-3cd2-08de1e1bfae9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?NnixeHBY7ZbJ2iUtL2HRh0mo6M8Eg/pqDDSeBhp+ZVz5mavyJhfL/k9wQd24?=
 =?us-ascii?Q?JqGjYqcHdEGrSQISBTOcXqr9wO6dlFIDorn6IvA2Sl/oR5z4lPqMhPzyM8r8?=
 =?us-ascii?Q?10mMWws5++L2qJAe5DOIKRJ8lN7oTZZtgUzvRfA3hv2KkL/KswqIGZfKdnuv?=
 =?us-ascii?Q?CVAa7ldqRfWBA45Wt9a04kbL4J2z2UGS02FEKBww6G4SKIUqJs8JS2INkN49?=
 =?us-ascii?Q?Riedq+j39TVJkaQNCq8k1AmSnRVeNr79q99Tu/7RfLX+s2m5hBAN+D4Vl5QR?=
 =?us-ascii?Q?pAQxvll68iFhwJyBFYjUcTLBZ2cs1mtbz8pAy2qratdU8djkAiczfehwisf4?=
 =?us-ascii?Q?MEF6DRJ2QOngXgIKsbZL2yEamJzC/rqz35taderYOm3MN8XjU4Si8P0fPIIZ?=
 =?us-ascii?Q?6FLV2+7DDL2ir+94b6FPYvPYLp66+Dao8oqVGyJDCUBYfanafIoOWywLiwtP?=
 =?us-ascii?Q?zjAMuF5Qw9vQeG8tBkLsLJrFDG+zV9biHb9yjl3k0srPTaIEiWP7MEIoOQe/?=
 =?us-ascii?Q?koLx8ZMLab+CiPvbbME6f8PWKvc4fpBWV69ujh1vwLrkdDnAB5044Fga96IC?=
 =?us-ascii?Q?YWUcCsfIhRsTfxrTv5Fkem5nPpYBYtu+0V/JFrfxBxPbsYPL6XorDeCMGOFM?=
 =?us-ascii?Q?P7NTzHTaiYH9wiTR6OfOs+p6XrHXAbPDz9fN1CY6f0m8IUkQYxJfOCuZr5Rs?=
 =?us-ascii?Q?P2arRLM/gblgVBw+tbzKP4YiLMA4kxGfKSPKKMf/3UXK8qJ9vZudJcp1rI9v?=
 =?us-ascii?Q?xASMCIYXlEsaVK/5qSLwOzYX3WOwBFBKVCaUrLc/cU14NFebv9t3eWgmCtlz?=
 =?us-ascii?Q?3R+ABJdsYDToH9TWR2mNRl1f6Rv3WdKxZZGM+QFCTjJSI9XL5l2361fJ98vo?=
 =?us-ascii?Q?RFXsa/i1LytVr3YuQ/F9g1YA/9q5sz3Nhrr1GC5nZKHrBPglx5RNymb8MP4G?=
 =?us-ascii?Q?noAKim8hEsVmnDeS2scWxhUNI9zWW70AmZ3jNEbnW7+cWvG1jk9EFrGMtYU4?=
 =?us-ascii?Q?JHhd8FTK8kZ2gKtPuPjW3yCZ/NFpaQ7rTrbFMPl1zh/C4TWWjf+N3k1XHK44?=
 =?us-ascii?Q?CFsafQ5Qddk+ihrDTX8rd7YygC3ghK9XTAj8myd/5IgTC2qfOshB8u62SJcx?=
 =?us-ascii?Q?IipCAhgyKcXpZSzW/nJUlNK0hiK9kAoppFRmUea93hG4/BAUrPiFDrtpZZtr?=
 =?us-ascii?Q?n0Rf/wpOpMxB5ucA57pZgeoWcNHk+THqLRvx8ddHEnCmSONLyIp3acP5VLqq?=
 =?us-ascii?Q?uujWzVJK6C0UUPBzUvIhImTeWko3b4cGHwZWQtlD6kzbWDYS6Y2dsx1J+gOy?=
 =?us-ascii?Q?cuy/vDCiE7tefp8wXASKIFHy5VTxQGAUABzAcHYwiciA8LAweqHLmVwVdGIq?=
 =?us-ascii?Q?J8P0c7kxemhoKubM5OIOZwkUR3yzAW4ZqJm/hWeQxJRJoQ6M1ajUzQm0pz+4?=
 =?us-ascii?Q?tS33WMpMCrGTLDunOiIAyONYW1z3HEyg?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kstEgTGUvY9GE7OBsGHnRnV03BUdvjURnI+YMDb+kVRLX0sT8Y4Q4aqExEZp?=
 =?us-ascii?Q?F13ywUUWPXzSYLOfO8XP/7rnGeQNel/ev83EuFpthkwY9OpFQv20P59/Qi6Z?=
 =?us-ascii?Q?142zKwUX1B4POjzTt0MRQUED6GOFWFZ2clWIIzmnlThzTK/Y7H8s/mUjP6G0?=
 =?us-ascii?Q?aSEaHDjHGRhldRmx/vB1uuaWh2Z63Oqllz643s1jcccGGWBdkOblU/sF+n3F?=
 =?us-ascii?Q?+CgOcVJAd79aeovmyfYuG7pC1azUmQtaiPaOGUaK2DNCyyt8nmTSdqPg04LQ?=
 =?us-ascii?Q?L7ERIZ1DhnNimlExtuXzhaR4iCRvGkhuUF1I051iX9NImRYXEjiOa4RXva+D?=
 =?us-ascii?Q?l2brGBMSY23lMoOpaiASos9fIl65c3gUCxXVCnA19j9A08Cd6dCOKxxX3c2s?=
 =?us-ascii?Q?Y9oRTZ9Bw0xxVPqswCUIQdnKQ8DroHkxY4nQO1heleSF0IEaUxdyGCYEHL/8?=
 =?us-ascii?Q?L7dZNNUQwCVC8EZFo7XJBjrCz0t3HIFto+RRKYyRosK/8ebU16/NB1xP3gOo?=
 =?us-ascii?Q?SxX8YPqnzZy9gt/0GsKe89hjYQDgC7FjRus0rDWqqqQL0BDAUuihxI5cdluN?=
 =?us-ascii?Q?+mDVuZO1ld+zazRdS5/i2whEEB7ELnxp3JqSVV1H71zAJsoHZbWIzbBVHB4t?=
 =?us-ascii?Q?+i//GryOaQ4s+v3BzUHPvJX3ifjlFDpejwmth9vNib1TfAQa7rny+v/Usv5x?=
 =?us-ascii?Q?4RH8fFXlKWns2s5m+gzV7hQSWlVQM3ZOP2ry5hq1xvRGFyvt1SMm6bPnTUYm?=
 =?us-ascii?Q?0Hne+zQ0xkMIJpaP18wdPFkSjec++407I5XzyzvPTtDAzzZzDGqTYYH431BQ?=
 =?us-ascii?Q?SQf0WSEVScrhOah+LD7VVoxahhokqYcMFLFsiv+ILp0W1wAjAMepVIhx0RGP?=
 =?us-ascii?Q?XDeAf+TJqiNc2yYamqTBiaww3xMAhpqpw8vvvS2LQka1EKyV66+7EOwSIzFu?=
 =?us-ascii?Q?zaNvkijHey6h+uN5NA/PN/wxfuN7YSHblmJZ/Xa++to6gPt54zKdSwqeLfVK?=
 =?us-ascii?Q?D1Od8S+4/12V69QcsCgvUYf0u5rWGujuj8B9SIuw0UIZA7uIrIsA/3xGX/mq?=
 =?us-ascii?Q?dlQfWPdg5JJb1Qwj5bRFMtPH8vh4MenACZFGETGMatSKLBIHi3XKkAK2l3aS?=
 =?us-ascii?Q?RGbE0zv5U7dD6Dl+z2vCouqx5YITxa+EytmJIeox33odTxYXdF0WLo9IeL0k?=
 =?us-ascii?Q?ivia6rh2Yw69m12ZFBzwk7Cpyuw4pfwwRbVLzbJNSKhYMZhLhwLIm34PKk8Z?=
 =?us-ascii?Q?Q/pvZH/DCyvg4/q3bfcKCsI558WgTEHutkWO+mTL7tyuWkoXO1R9OkPcGwpt?=
 =?us-ascii?Q?dkvdBhIVIQ5ES8GFipBopb3RgAyZbvFXDSME2AEMrI+jhnv81a4uXZV9XA9i?=
 =?us-ascii?Q?Nj+luDVf78mN6XIFnZiOKSNANsaXWakY9wS3OUy1nKs65NBjqRBp/WYnEdKn?=
 =?us-ascii?Q?4oGHo/a5ogjglXgVEgx0/GjowReJcmTHhTXPBKipItIUloeh6N5CxpDt0e5w?=
 =?us-ascii?Q?OlXYGzutKDWPmmjsDFtNSPe5ywL96PvREn/0DoMUfC6pr0fr6R/wXAtStWQF?=
 =?us-ascii?Q?k1iFM6J6tbiXwGYydCmfh5OGAnBUfmhNJua1UTuL?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: mJr0PjixweIy382RcF2PfSD+oGGhE+21b5AEUCy2Y0X0Yz8umS0uJEB5BwGOzXKd49Ipgy4xFGS3R8Hk9MKwOk2qzkY40SkU3OXrmhC0qEfTPK/j8eaG3Ua83gLCMPYC9xp3nsklXIDImfg1Kwlr9DwKHYKidAENjFqr7JdScNyA/uzwKuQrk2Ue4I4BTvnVzY9TJQ/nB8GwKBuML4k1OSFLasj1cKs0eJ1qZ0rpBD9PxhLgNSMCgCvy6VUx1SwUqMpiP8iMZ7nRmiD62Ps2siaqhe+jixwO5roDlvltezBCzNnu1oLBLwPdspvfRJuYMRly0XF+mRMPltxJhHtEwVKeswVWHxPzfOeSbvZAwLiLPiKNVfE+6+hNVpioABelYG7872ZMvJyFe57NQuEg1mQTP6SlY/SmclNv5+3RU75SnYwfbNcNFN4zmEIgQxdRulePK/IlFptKKkH7UB2KUFx5TpIFzgF4u/J9I9u+ga07TBNe6ix5Hp0NvD6XztJpNRwkyVyeLI35Fo1Br8pIq5vmHDNbWViFhoicAKVXOek5hb54Or5GeOcaPQv3OnYGG0mir+OUYTemPyFLkx+QaJnduG58UaEk6J9mH930WYU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cddc9433-5f3d-42c5-3cd2-08de1e1bfae9
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Nov 2025 16:37:45.7084 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N3SoaimqhNYpUJNhHkBwJ+EqCpZR8OWqhc2epULCmyukCwd07eRAGc4ZV/EWXUTs22mEomd56nRHhX8i5MIz+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6814
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-07_04,2025-11-06_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 spamscore=0
 suspectscore=0 mlxscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2511070136
X-Authority-Analysis: v=2.4 cv=VKTQXtPX c=1 sm=1 tr=0 ts=690e2060 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6UeiqGixMTsA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8 a=DlTQAmug68mSubGQSnsA:9 a=CjuIK1q_8ugA:10
 a=VzileCarkCsA:10 a=ZXulRonScM0A:10 cc=ntf awl=host:12101
X-Proofpoint-ORIG-GUID: PVX2FiGtfcsB0JjBppFH7gas-odShgbM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA3MDExOCBTYWx0ZWRfX1SCGfbLiA/n3
 4GKCXzx9tADtXVCgn9g6JKJCpp+e6Zb54npSedYXVlKCVbpgNoR31c6EN6QGPCaEy/GwkbZySmm
 XfL9qPo49jfoI9lVb7n+p/0gSbjaDZSU4X06Z/ud/E1ZCSh1SlNA6jZEY79PvwAydVeEdKdTm+e
 wtAa9tNc/x1UTGrh3kkWEh29eQBM1mGnhKjxjnUQ/29PKokIo2qLZW/i83nozWpRyy+QSJyFmvd
 H8iF90f0DNQXoaT37pvuajOX2yuk/HXIAww/VKRjBXiTLsGhJLz3Ye9i5042LhQgRzALwbM2drv
 n/sJiR1Fic2ssFRveaSlXGO1xF2BCKQvifzxGnIZGhFhXkvm9u5Bzkv4yMMCbOCKMHe7uaHKaGP
 71479w7cBa+KgGGZd+MKbLtrdzzGT4Wre0dOXQUc5SGaGcMdGX4=
X-Proofpoint-GUID: PVX2FiGtfcsB0JjBppFH7gas-odShgbM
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBOb3YgMDYsIDIwMjUgYXQgMDk6NTU6NDFQTSAtMDYwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEFkZCBzb21lIHN1Z2dlc3Rpb25zIHRvIHRoZSBzZWN1cml0eSBzZWN0aW9uIG9u
IG1heGltaXppbmcgdGhlCj4gc2VjdXJpdHkgaGFyZGVuaW5nIG9mIEdSVUIuCj4KPiBTaWduZWQt
b2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KClJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
