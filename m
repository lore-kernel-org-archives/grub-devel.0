Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B203FC021AF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRv9-0000FX-L1; Tue, 18 Feb 2025 13:02:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRv5-0008Vp-5H
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:07 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRv3-0004tr-3w
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:06 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMcY2014033
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=W99+xIJEo6RHQjKUFt
 KNTI/S3t3LpKH/p85AYzs+/EA=; b=AgPvE780nFVuIuvCmPDbNysKUbYjESx0pa
 laTAdyO7TdJEY2WNP5TTV0rXiqtzjgFzHq6TchBcP7SPGHujgPOaLTKWRrYgC9Jk
 ayY9wp3VGSy0eYKEgRpsBDZAhPUDx166Dab/WX3g9T/8kH76Nu7skH9yCJzi/wum
 ywpsWqIAuFSbNh/ZpvMbnpeaGvvg2xsAV1M7y5Khm7NPC0oKHzXCuyW25SQxlF3J
 968aBAd5Wg9KTfmyOxS3ktER1nU1ik8yBf9gq4MJI1UCm8/QoGeRwh8psulY3ZJ+
 wCZZVeGzK65wZHggYfTBbcW5cFQxWMrCMma4yeuLTr/dSDKUjBBA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thuaf5nq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:03 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHrQHh038762
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:02 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2049.outbound.protection.outlook.com [104.47.55.49])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcanfxd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A9rAW3f6q3bCtQQnYvBM8lFSuZt6BkeKT8cqiuQdtzEwqeOSgn1mg1c10C5WUFpBpBOuMf+gMk699yTLmTdwJnNZ8VLbtNGDKK1+lJuKX/5O4Qo2SDyH9hNUdr+c3pVALx0Q2LtrV4jy6fMSohVqXP+Yh9Dk9s01VHLtCt1YbZb9MNmLOemSyrXdNMOBUggJIh1Y74Q/V4stqSbdi7S2Iqf7+KVWrY3PC+X4Iwt938l2q1g0blzZLw7AF5Rav+kYhMWmYEqM3AjHBTcdpQFpk1l3TE98mPSzKaxMsPYfJGcakuXXc2r0IwAv2Iniz2OSIkCHhVS9O6xGsr2uuF990Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W99+xIJEo6RHQjKUFtKNTI/S3t3LpKH/p85AYzs+/EA=;
 b=sJ6TsUQzXGslJDlg6yBoddmfqlLVRIG2bWK3fjoaSnOxsWMyQArQ67cy7oUKddd14+c5UUoQHXG54gTsh3J4UFmWkR0aHHGX8keBIg0zbBhNxHUoeqJzWkkFdfzXhNVGqzv+/T8Nfn2jlEcFCrdbG4K7RXg4sYUGKLFCnqv7vZyNsQImCnPsbg5tEE4RjXvdOILGKeuWQv+KV/ChhmHEeHKcksKkRxoCL32Nt0Y+VXENQak2Zmj6KNqGh1wPrZZcvTOjUFlnBm070tSOSMUIEVNunLQIJKWHroERzyCCzKxeKM+xTR1xy4jk1BQHs9mScKX97elyzhCduzgmxLdVSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W99+xIJEo6RHQjKUFtKNTI/S3t3LpKH/p85AYzs+/EA=;
 b=PCap18EKqxQkboRpR6edcUm6nATYNVXvWA5qrTVGS9wrP2AOxmgmKwrvcZrvCNbALC0MJoJQXxsPa27la0+ZNcO6WAk2nBp4Q9ITGIbETqrWWEK8Ys2zURoUYMw+NC1rfIhHAs0e9bfVsOq9syzZQlTAsgLRyRbcfnvOD9QDk00=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:01:58 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:01:58 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 11/73] fs/jfs: Fix OOB read caused by invalid dir
 slot index
Date: Tue, 18 Feb 2025 19:00:17 +0100
Message-Id: <20250218180119.16617-11-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0016.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::27) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: dc944308-c02c-4697-a148-08dd5046567d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0; ARA:13230040|1800799024|366016|376014|13003099007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?toLnSWzzrfcAYfLBd52i/yzTd/RKvaam/tSiVmTVJZM0X+zI5tsRFt/4Uex+?=
 =?us-ascii?Q?6PcKd2sxK4dtASqy3LT8GZ9qgO0N5vMqJOrlnVxQ3WLew87sldZl0uf+5G3N?=
 =?us-ascii?Q?1kFMfoo/+86wjEoIZ+NvIKVniHuZAh7MTN9IEkpoiFYGQdSilghSSSd4hi1S?=
 =?us-ascii?Q?Rb9fu23BYbFSuC+aUOA7kqGrjd3MvySMJhYCvLIvhoSM8026vziJFl8Yf4f/?=
 =?us-ascii?Q?QznRCUUM01a9zFzjzdFIEv3X26Y2WECaGe6lciCXUMAyhUOSSkzG3Wc1DkmQ?=
 =?us-ascii?Q?glidbtIxic649BzGaeFhpzBW1m/86rnuXHv1gVV60GM7pWhcFGuMv3rq1tMZ?=
 =?us-ascii?Q?DtSbYC3RvbF75OQCjuiI/nimV6Meo63I85PlVrv/oNJPwCzNcdE3ToRg/ib2?=
 =?us-ascii?Q?KjQBq+4nYgtwZKfuAAdzxIz87jNrS9g31rIcDrSmXdwvYB+aGYTW3/Aqkig6?=
 =?us-ascii?Q?k/5lwp7Zt4tTafcw2qfuTr7nh4NwbF9nPCJVQD8+SAe1vzqdEUptKFstHyPZ?=
 =?us-ascii?Q?0nkPOYILVq0S+mG6IozMK4VlWsqvQyCdREnYrBSQTCYoZLCnaMKalsAiQLSD?=
 =?us-ascii?Q?pNXbIRoO0MZpHv5zJFtULdH9TtuvjMvSuE5EltFKb96dHSnipSGf+ZZ8OS+g?=
 =?us-ascii?Q?8I00o9tciSOSS6o7quWyloKWpQyURuQz/9VirjvYTXfhiEe9f0abKGNraemg?=
 =?us-ascii?Q?3UQJN4UPeIq9bbRThL+6udpUI1XD2uGpxen2vlt870kiJT2m0UYV0U91sunN?=
 =?us-ascii?Q?nfE/swZY+UYJjd7W1FQwniMHSVoTkFqdeVw6+ny5kq3ePNw7T3PnAaejYZdB?=
 =?us-ascii?Q?zuJG71M8Jm+LVdgYKh5//GQt8OuJfgm6A/1+glJFacuyjCmmB4q5NywAWB8A?=
 =?us-ascii?Q?EoUbj96k2g8GaU9XmsXcKbN4tRfqWUxXH4S646R/xXqU0u0AOFzIvYpI2nAo?=
 =?us-ascii?Q?zZ/m2HWtycjknqmemgKC26lGtRj0Ib6fM+hPPVkhMAxUzA6RMLRO4PcZCSTq?=
 =?us-ascii?Q?0DUD4QIDXroFfkea9zuEPB7vMnXo04oT85ND6z8sV/wWk0sUDHSUCChVSkx5?=
 =?us-ascii?Q?EVmYQYNK7zIptYAxTtSF43LNSRITkSMdEsDWtYzpq+FwkFZKThBTTBxMIn58?=
 =?us-ascii?Q?8b8S2xd9bhbug0Y1LVfBwX9K4CBB/h/H3luJisNU7X9AzDyw2U6HgfVvkiva?=
 =?us-ascii?Q?wJrk5dPqBGfrFhm2MONTBpOuZvlVlANAr9sUu2NxozqfHEYi6UcgOxUgmI7e?=
 =?us-ascii?Q?yLN45yzqqZFyYfRrBkyLtTUtQ4e1sDq2t73LmGogIyz7tjaYzJZjTxGRsqlS?=
 =?us-ascii?Q?pKyoSOhDjE0k3xySQXHwT5m6Fo+rpQZx8sxJYftC5ZZTAQ=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(13003099007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vjFEdYrlvPcPsGgTQmYJGq/dVKL98cQ0vW4UjWXSO71BQ4X+TiQnLKHgKja6?=
 =?us-ascii?Q?JWsSfnYto3SnLXXIC/rGgrgIa6OMuHHntWcuP9yk//+DFkZDdm+lrTNDCEHM?=
 =?us-ascii?Q?EDQHoHIeNp4vjXTQ0T2HaNjNys3JgKsUQArvmSXnaVR++fDNALKR6ZP/DS0e?=
 =?us-ascii?Q?jkue3cZdIWysGbhjozqKURnWy6VWACGXgq4A9ITRMxxwXycqYQX+7dGv3byd?=
 =?us-ascii?Q?b/XO54vzILeXvEt98gnHVoDRtTvngjSrNKEkjjqw+N1soGH5SPk+FiLR20KR?=
 =?us-ascii?Q?AJEVU8AruZczzCngjFMl57yBZcMqsxsNljqaDFjDoohU5RZUuVylpJiUqMPh?=
 =?us-ascii?Q?aRqc/dZ5ulpjGVbNLGMx5oQYcAboRSpjVzj8y93DOQYerI+bKSDNkocA3FCs?=
 =?us-ascii?Q?rt9ORYrFwXioplYnMAS0mlpCNBuhraf5cWtEsG5/DoiIUqZqZvKWtzymglDo?=
 =?us-ascii?Q?RzY2uaHksj5aspssXIl182hio12xoTH+xLQXrWUDjXWomcc5DiuCo+HQ0AxN?=
 =?us-ascii?Q?U9eccjkXRTpliWy2MFnf+BLHobZ6Ch2rK75DAGlg2ZAZom3ZRjIdJwy6yj5S?=
 =?us-ascii?Q?9Ajx8ZtrHLYZ4pNG2TKRaZVJ95iK/zXfRr/TV1cjjBXo96t9b3BCKgisCEkb?=
 =?us-ascii?Q?9xHVWJ3biB4rkPKBSsymE5GKatB2NkeMM6vTKJuItLvXLz+4kxfQi+R0AyQ1?=
 =?us-ascii?Q?j6plh+5O4OJKUlWvopXZG1KItBXgY+U9nItoQ1Iu1t3ln5vPf5bYpcKOjX3M?=
 =?us-ascii?Q?I5FIPJSzigLxe6ng/IKC9KTuxWgUpQXHRCb4uRBIYVNptKnHaZ2GBKAH08f5?=
 =?us-ascii?Q?irBl+ItEQpDkubTU9ANw1yvseQ9ugEn5vzH+ttoFKtQBpr4NrHkxEYpcH+NY?=
 =?us-ascii?Q?AZOh+oSrPs/95UZ4NldqN4euxXo0WHkncLOuu5YHLqso2uIpkCUqvL4dPpJE?=
 =?us-ascii?Q?qbHlTqjTY8P0+sx6AH+vHwvR6fHejw36Pogi1lxDM5+0bytCZvfqSbuxeEw0?=
 =?us-ascii?Q?h3zZ3SNPYd5xfsIXpLthH4o3z4d3CQh4oZTE6we5En0YHoNaFGr6N0UhJzP0?=
 =?us-ascii?Q?kYrqHd2cKP22Reji/SiDy5dLcR8zJhxVi7Ru6b6TplBdWkM701sZ2eehXkr4?=
 =?us-ascii?Q?L0bCYn1LcJz4w1C2+9WeHxqqh0hlTitN+A4YYJ6zXFrShSc0P4GJFionNbr0?=
 =?us-ascii?Q?t/nwCcENiKqTmZ9o6I/pBdQsqlnAMEEszRHwpBWglcNZxBlkK/DlqUCsct5S?=
 =?us-ascii?Q?+if4SbwpZpHkM9whKYBT2HoNK3GIc3c4Nh5TOt1qmuB7gIWqTpGK1ssmFEyX?=
 =?us-ascii?Q?j8jRoOdXXdjXQCBK4DFMyAp505nOHGZv1eI1eORTCrmwuonP4fvA+JFdcKm7?=
 =?us-ascii?Q?qM6xA8LO6FUHEEYY183CVLMy6Bbi6BHFTayaH5AekQ3Bl1H7QQpB/iM70psD?=
 =?us-ascii?Q?dnGDNfNahYOt8parjk0B91j5Puh6F/8SkE33jAbzVLs6kugFAJFRvnrRFWcg?=
 =?us-ascii?Q?aP0cjjO8+naovfLG+c+D5zQfSgRVG2ZhBeTK4zuewfMsUPRyH9mJuzCBVhTR?=
 =?us-ascii?Q?6J7p7zUi9FM6/nluC7Qg1fQQdmmAjk5LKSUWxwYWBUEYKMCjWqeNhS+xwAiV?=
 =?us-ascii?Q?dg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: rDO7sWLrl/pEZn1mQYJxs+nVihob2faPcXmKg+hhstQoYL15fYjggS0WBg9JGF/JgLfi7Apj2pULwNfIvueiD4/7OSoqXx6Qgqgx+DK1OX3ziuQVCboPIKedDl7uVf2f0oJJcK0NgV63Bh34tJMu3+arzGm0XZjbZdgxd2pPBW16YTKID62FRY5K41Ag7w+nJgyMi55qc1vlIfn/87l2vVscut/9kU1Jis/BfeDKQfRkDb3efVPUqrpHcwCfshdXELeWnc/GhwJac80rElAiiAvnutG+IxDvpRv9/lRwsWIxcs4BCYqK7kaovHDrH1pTYfLUSKiGjJdJUjKBw78V25VeVbh2S2ACTeq4lG5JHwsk1Tntd8U3xPT6qinXoZQbGQjxMgGD7eKNkLIQkdgVxlvoOQKyf8q4nI4jtWGBsSR2IyY+Txk8NP/04Vakn1qWNIWvU5YNpBzO7Jng0DRlfJIjs4H2ue4c3KylGagfEv7Ebjd4UR4+Hihobm+OsIuBQxjL3tdqoLYJYJT+iTGF9J6vJ833ntvqiHFpfmRkn+hr+mX4BPNgmIicx8XuxvQml1oTQm+v3MxT2roXRQvAZEtbwefVszA2LkgNVZJoQHE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc944308-c02c-4697-a148-08dd5046567d
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:01:58.6236 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4dZDD8d93CSUhTou8XRQAjRPw9KQDo81ITt4Dw9/2LmFGHuWUbyRPww561qj6clqbKqp+jJogtoprBiWQrjNcA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: J1jxPzUcWtrTLSVr7jVx3Vkaw305xl5i
X-Proofpoint-ORIG-GUID: J1jxPzUcWtrTLSVr7jVx3Vkaw305xl5i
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpXaGlsZSBmdXp6IHRl
c3RpbmcgSkZTIHdpdGggQVNBTiBlbmFibGVkIGFuIE9PQiByZWFkIHdhcyBkZXRlY3RlZCBpbgpn
cnViX2pmc19vcGVuZGlyKCkuIFRoZSBpc3N1ZSBvY2N1cnJlZCBkdWUgdG8gYW4gaW52YWxpZCBk
aXJlY3Rvcnkgc2xvdAppbmRleCBpbiB0aGUgZmlyc3QgZW50cnkgb2YgdGhlIHNvcnRlZCBkaXJl
Y3Rvcnkgc2xvdCBhcnJheSBpbiB0aGUgaW5vZGUKZGlyZWN0b3J5IGhlYWRlci4gVGhlIGZpeCBl
bnN1cmVzIHRoZSBzbG90IGluZGV4IGlzIHZhbGlkYXRlZCBiZWZvcmUKYWNjZXNzaW5nIGl0LiBH
aXZlbiB0aGF0IGFuIGludGVybmFsIG9yIGEgbGVhZiBub2RlIGluIGEgZGlyZWN0b3J5IEIrCnRy
ZWUgaXMgYSA0IEtpQiBpbiBzaXplIGFuZCBlYWNoIGRpcmVjdG9yeSBzbG90IGlzIGFsd2F5cyAz
MiBieXRlcywgdGhlCm1heCBudW1iZXIgb2Ygc2xvdHMgaW4gYSBub2RlIGlzIDEyOC4gVGhlIHZh
bGlkYXRpb24gZW5zdXJlcyB0aGF0IHRoZQpzbG90IGluZGV4IGRvZXNuJ3QgZXhjZWVkIHRoaXMg
bGltaXQuCgpbMV0gaHR0cHM6Ly9qZnMuc291cmNlZm9yZ2UubmV0L3Byb2plY3QvcHViL2pmc2xh
eW91dC5wZGYKCiAgSkZTIHdpbGwgYWxsb2NhdGUgNEsgb2YgZGlzayBzcGFjZSBmb3IgYW4gaW50
ZXJuYWwgbm9kZSBvZiB0aGUgQisgdHJlZS4KICBBbiBpbnRlcm5hbCBub2RlIGxvb2tzIHRoZSBz
YW1lIGFzIGEgbGVhZiBub2RlLgogICAgICAgICAgLSBwYWdlIDEwCgogIEZpeGVkIG51bWJlciBv
ZiBEaXJlY3RvcnkgU2xvdHMgZGVwZW5kaW5nIG9uIHRoZSBzaXplIG9mIHRoZSBub2RlLiBUaGVz
ZSBhcmUKICB0aGUgc2xvdHMgdG8gYmUgdXNlZCBmb3Igc3RvcmluZyB0aGUgZGlyZWN0b3J5IHNs
b3QgYXJyYXkgYW5kIHRoZSBkaXJlY3RvcnkKICBlbnRyaWVzIG9yIHJvdXRlciBlbnRyaWVzLiBB
IGRpcmVjdG9yeSBzbG90IGlzIGFsd2F5cyAzMiBieXRlcy4KICAuLi4KICBBIERpcmVjdG9yeSBT
bG90IEFycmF5IHdoaWNoIGlzIGEgc29ydGVkIGFycmF5IG9mIGluZGljZXMgdG8gdGhlIGRpcmVj
dG9yeQogIHNsb3RzIHRoYXQgYXJlIGN1cnJlbnRseSBpbiB1c2UuCiAgLi4uCiAgQW4gaW50ZXJu
YWwgb3IgYSBsZWFmIG5vZGUgaW4gdGhlIGRpcmVjdG9yeSBCKyB0cmVlIGlzIGEgNEsgcGFnZS4K
ICAgICAgICAgIC0gcGFnZSAyNQoKU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5j
aGVuQG9yYWNsZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBv
cmFjbGUuY29tPgpSZXZpZXdlZC1ieTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5j
b20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL2pmcy5jIHwgOSArKysrKysrKysKIDEgZmlsZSBjaGFuZ2Vk
LCA5IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvamZzLmMgYi9ncnVi
LWNvcmUvZnMvamZzLmMKaW5kZXggZTJmZTI4NTBjLi43YTY4ZmNiZTMgMTAwNjQ0Ci0tLSBhL2dy
dWItY29yZS9mcy9qZnMuYworKysgYi9ncnViLWNvcmUvZnMvamZzLmMKQEAgLTQ2LDYgKzQ2LDcg
QEAgR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOwogICogaHR0cHM6Ly9qZnMuc291cmNlZm9y
Z2UubmV0L3Byb2plY3QvcHViL2pmc2xheW91dC5wZGYKICAqLwogI2RlZmluZSBHUlVCX0pGU19J
Tk9ERV9JTkxJTkVfRU5UUklFUwk4CisjZGVmaW5lIEdSVUJfSkZTX0RJUl9NQVhfU0xPVFMJCTEy
OAogCiBzdHJ1Y3QgZ3J1Yl9qZnNfc2Jsb2NrCiB7CkBAIC00ODEsNiArNDgyLDE0IEBAIGdydWJf
amZzX29wZW5kaXIgKHN0cnVjdCBncnViX2pmc19kYXRhICpkYXRhLCBzdHJ1Y3QgZ3J1Yl9qZnNf
aW5vZGUgKmlub2RlKQogICAgICAgcmV0dXJuIDA7CiAgICAgfQogCisgIGlmIChpbm9kZS0+ZGly
LmhlYWRlci5zb3J0ZWRbMF0gPj0gR1JVQl9KRlNfRElSX01BWF9TTE9UUykKKyAgICB7CisgICAg
ICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsIE5fKCJpbnZhbGlkIGRpcmVjdG9yeSBzbG90
IGluZGV4IikpOworICAgICAgZ3J1Yl9mcmVlIChkaXJvLT5kaXJwYWdlKTsKKyAgICAgIGdydWJf
ZnJlZSAoZGlybyk7CisgICAgICByZXR1cm4gMDsKKyAgICB9CisKICAgYmxrID0gZ3J1Yl9sZV90
b19jcHUzMiAoZGVbaW5vZGUtPmRpci5oZWFkZXIuc29ydGVkWzBdXS5leC5ibGsyKTsKICAgYmxr
IDw8PSAoZ3J1Yl9sZV90b19jcHUxNiAoZGF0YS0+c2Jsb2NrLmxvZzJfYmxrc3opIC0gR1JVQl9E
SVNLX1NFQ1RPUl9CSVRTKTsKIAotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
