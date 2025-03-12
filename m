Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98024C28B28
	for <grub-devel@archiver.kernel.org>; Wed, 12 Mar 2025 18:59:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsRI9-0004t3-V5; Wed, 12 Mar 2025 14:58:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tsRI8-0004ss-0t
 for grub-devel@gnu.org; Wed, 12 Mar 2025 14:58:56 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tsRI3-0006qO-ER
 for grub-devel@gnu.org; Wed, 12 Mar 2025 14:58:55 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52CIto1Y031166;
 Wed, 12 Mar 2025 18:58:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=fkDMGrJGxklmuqUzxP
 cY9qhF49mNLHLhmR7OqMbnsEQ=; b=kdfJLU/oF2Kois/plRaePAv0mYqZUpIvxs
 unX5C+hqALqUZb1jYuymvUqMwctmEwaws2ndraTIzwPKY8f21fw6CjRqahuBeAxE
 UPQIW+GUx2Px+QZobMnTGl82QwqMbzFGfTOCeq8SEb+/HVqFhRzFrJ4T0OW/3DCQ
 11HzKDq0tGwoZbEyTus7pT0UgdN7Kr7ySe+qRO+xB9SMlb0wy3pMe6HOZtZkEst7
 nHAiyQCBYug06XQWonKm+ML8X35UQ3Bk3kAbWhjSa9OIqmgVf0OvecGY/Z0YKd7d
 r9c7Zcmb+wc9nEhgR0FFmzmU/IkwUwHhWnCuyUePedDB+8OtSasg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45au4dtjcs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 12 Mar 2025 18:58:46 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52CIiwj9022266; Wed, 12 Mar 2025 18:58:46 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2174.outbound.protection.outlook.com [104.47.57.174])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45atmvnaqx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 12 Mar 2025 18:58:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LhDc7kEWQtYE+/jbN9gQEIBqJq7qWEe5D7JXsVrVYOtkv7Pz8VG/Db+aXiu8AM3X0XGwhfLpEDT6bq5sekZOsPVhVm1c2IR8uTpu02bRIjcxsYryPpFS734LnbU1fUmJrh8we+2RtFBLeDy3qfCq41Keo/4wxbDuqFbF4c6vGQN7CkmL2bokjzudPeptasVXxdxEsIPKHKGWMwGinlzHn+TxlB6bXqMBUzpRgg5Ltyz2vfsPEYiKWtMd5QuFKIRO6P8fpuViP4qVoFMXXLQH8X0e4UOJLHF4jJJU9XnhwhPTa4NkOeZro8umUItngGKueXtAqYH0azljdd8LPJafkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fkDMGrJGxklmuqUzxPcY9qhF49mNLHLhmR7OqMbnsEQ=;
 b=Rc9kUHiWu8H7lhgyw9+CnRlrgZnf4BpH55Z1/rE8UY/Paqb3+q2QlSI7KXcvKoA6kFyLC4MWrvBZ52Jpq5bgblW7VFIwQzl15EOhgcKQUDZ/y1kJmABhF9bjZedElyqyTRHIf3/Ariazb/iV6687jrEZ2DWEyIIxrylUn+OdbGxz2J3fNeuq/5DN9OWSGFQvv7U2Tfv1Iw4Y5KAMMOeL65+8bnCA8F5SuuaRHM/wn8uAVCl9wVwXjmg6qhTetUACbyFVUXTa0FUH/VCAfs/EHXuHuSRbZXweH1wRFdsyTLO3ifxva6MwWOOdkZxjksSia9WbCQUZWGNTVpDIXCAR8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fkDMGrJGxklmuqUzxPcY9qhF49mNLHLhmR7OqMbnsEQ=;
 b=b5FwME26KlskIpvN89u2XZ9mmYMG57J3BcRYwBzzoyy1O04QDFnbCC0srX4mqL/RN18dQPQViwFtSl9bglalq6pMAB5rrC68iWxT01jGKb5ln0ocy87geoZvitDzHebVo+sdXrudTxuMnV6mobASFEU4D71h4mGWoJgidhsnqp8=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CO6PR10MB5652.namprd10.prod.outlook.com (2603:10b6:303:135::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8511.27; Wed, 12 Mar
 2025 18:58:17 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%4]) with mapi id 15.20.8511.026; Wed, 12 Mar 2025
 18:58:16 +0000
Date: Wed, 12 Mar 2025 19:58:10 +0100
To: Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH v3] powerpc: increase MIN RMA size for CAS negotiation
Message-ID: <Z9HZQopQq6SkXJcY@tomti.i.net-space.pl>
References: <20250312163615.46382-1-avnish@linux.ibm.com>
Content-Disposition: inline
In-Reply-To: <20250312163615.46382-1-avnish@linux.ibm.com>
X-ClientProxiedBy: FR0P281CA0201.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ad::10) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CO6PR10MB5652:EE_
X-MS-Office365-Filtering-Correlation-Id: 918f8597-e8a6-4ae4-67fb-08dd6197d8f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?e4HKaRI5PKUS2Zyx9nfEw+l9GSg99ccNXbn9y1t+1OJmSDPuVZ32+aNz2NFh?=
 =?us-ascii?Q?YV07TnltlttWS79fLzyz1Gn9t9FJ73l+bKS5CmEma61wqX6hJBXaa+ZS87PS?=
 =?us-ascii?Q?QzESGUSIK+/awWuquCVnIER4FNXgFdi4hg0XbbDUP4vulrWvIg4t6lT0P+gH?=
 =?us-ascii?Q?vsbWS29Oz3qwLJdTIaKJGP6r+1/eDWQR+2bFfuQ4q/VuKhsBrcQRGonOqdOE?=
 =?us-ascii?Q?XRYHEvFDQl+BF94RXKRyrz0KJ+F7zg1IP5Iw/DLtMJaGqCCZRPQJ0NLkQfTE?=
 =?us-ascii?Q?Zl/IsoNFsqXJO94jfGo/j9GyqL/GRQIdr0GRTd5wywwv8zgH5+b8lYyGUddO?=
 =?us-ascii?Q?gyUkUgcfUil06PgrzW5TJc8QXMpdxMWUHCfE3+KyF1jucY9+WEl//JD1RekN?=
 =?us-ascii?Q?asbtW6yZisIt4bSrJZqb9KU/EvLAosj846u+0Q0Y7/LRe4qwZ5CvJDC0Pegg?=
 =?us-ascii?Q?TJga0/5vUhvQKCy6nLAKkfIrJYNL5rVWO4ihA6LqkoFd59hWbg7bqq/FI5fl?=
 =?us-ascii?Q?73wf/9JGWZ58QEnStH30wV2DMRAv+AMjg6zDfftPO70V7fJRPMkqXLuosN1Y?=
 =?us-ascii?Q?pAufJnemCCxA84qAhtP4s4d87Yl3pKayU9uR1Fod+XcBdKQ5ZSxIuZ/B+APK?=
 =?us-ascii?Q?DSOoGPsQQKN5gvt5XreUvfRRi4glB1TRs4/S68qG2wQzWZJr3AUhC6E/Rbmd?=
 =?us-ascii?Q?So80EE5nIDWcSbj+hA/9ojHSYzWIVBXNhnaN7SZVUq3AIeLKD1qGksXE1mm+?=
 =?us-ascii?Q?L7Q3iVMxK6hV75d1spd54sbnIQDPV5yus2UFkN1UfuMr8l9Qu/uQRPYGSr0B?=
 =?us-ascii?Q?cvHlQC/X2HrBonk6g9tVoB4lu23/TuO7/RbyX3UlrveSzYlasvtyoO+7gHMk?=
 =?us-ascii?Q?USwQkR7DCo+l12YHbfRM36k3Q0CdCDVaNISOuc5tdJ2ttvCZ/l0F6FhvM/Xx?=
 =?us-ascii?Q?ZSMeQOBxCGYusA6DbHaVyI2ywPVvG4UzTOLM44bfbL2ln7pCOLmiimTNgrDU?=
 =?us-ascii?Q?6lTmS9dL4wXWPCubimEsBK1imbO54+z5PXfRZ6MO/GJfgKiX2hqYXbQp48yt?=
 =?us-ascii?Q?OXEumZvQ3VVNBrturM7GdjUVW4RuC8SFXQ6bEaDwL5bX2ODfJBN/CIFMt+mp?=
 =?us-ascii?Q?6YocVFfKdQpLZa6nXYkXjEOwN/LFSUr2zPAejo5YoO6YWQEEu9l9bUID8x4e?=
 =?us-ascii?Q?WXudA30/cqrCNUbNruBaU0JEXBJOWiutTY9GBYPy1UAvgaDfWd663u3GOiwa?=
 =?us-ascii?Q?nfUuOuxzCFzx8qI6wzNIa0/wHroCcsuC4P4xiT8NPuyy3xLqPex1GVe8o0rL?=
 =?us-ascii?Q?cr93DKmdfk5bXGMQK23vikQgOwWN4EqSMeicVLE7+68VRA=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?p/JFj53Hj5pUCaRKvO4gr0y+pD8gUTOS99sHX3D8HtVZh1WknUmavl127ZIu?=
 =?us-ascii?Q?6fCI8ZO9hoollFy48fQlO/cQsj+e0At0EdZyVgdf8gPJuDH/GBn4Hfr+gww1?=
 =?us-ascii?Q?ZtXYrqjnvikYNMRsDRFeXPhjFH6YSVfEqG/DUzVcZSmXqWfLzHjGtFXTPadX?=
 =?us-ascii?Q?hNn2+zxNtLfjNzDTcXoj8N9KH/LnZqe+24m4Xk42ndYtEQrCDpoL/JQ9zTjC?=
 =?us-ascii?Q?zVDTK/IKBsmYLw4GmXYzuU6iaxYzvhy8HAHprJb58pm8Bg/23UuBFRuGo1HU?=
 =?us-ascii?Q?qY2tWeuB8fRAQ/t4Zfs2lSwTVLSPGq1YMPLiiQLQXvehWRdiRLHj7Xpn6kbe?=
 =?us-ascii?Q?FUXlrOCMdiaR9ahnLUC2HsjkWR6AWkYkd8Om17uGLQqt6kLBpxwH5ROVkOu7?=
 =?us-ascii?Q?GYl98mBVxaogfTZoOmytXebBnI2gcpxb1+cVBRLLiStS40gFyIZnbZ1mKS1S?=
 =?us-ascii?Q?Zi2tBO28g9hpQFroGJJtMSs3B2V0my4GJrGUGEUhj0bUIDMLu5SxYnllctcK?=
 =?us-ascii?Q?zd8s+FNMqoVw6mBwi9PFa4+Q4G4ADxqfnBFwPzzF8S/GeRpBLTzT9Fhg66We?=
 =?us-ascii?Q?VTkvsW1mQERVrpjPjRdWWZn31tdSwR/CanTUpSa0/QwFqPi8MITxSZDd3/hS?=
 =?us-ascii?Q?DwaKuT5+NiH8utRhZ/eNwz/tJA1Z4XFV0uhL3hEUU1J5yDjumKqgzBLq/6Sl?=
 =?us-ascii?Q?s3kMXpRCq7oQbpbqvqkEzf41E+YG/xx6YDkpir++HG3Fav4iNDzTNaXd8rpB?=
 =?us-ascii?Q?4MGUSWacucjfdZuuV5o5o9c+hMYcDq0B4gYsA8X6AbhUig6Xakv8GvmcZ8TY?=
 =?us-ascii?Q?fvEk+FwHzx3LbC4xaavP1DKDnHWiZ3i+xyKRhuisp5r5P845HShq0f2lrI/D?=
 =?us-ascii?Q?ahPti7Ti4L8M/QlMhoMlDelP2uYSuXMdMQ+eakmhdUafUNQPcZkz78eu3Jvg?=
 =?us-ascii?Q?XtMY//bcS+l+/tfWOe68YSPob0yFiM/6ftMk1eCeBiWG2SKj64GAue7y0EwW?=
 =?us-ascii?Q?0Ic00vXryMn8CTFDYcNPpd6B7LHINOLdQshb+I0BzYywpVMvNO6w/q3hg2FY?=
 =?us-ascii?Q?7LzEmXEFNpAj9Rj8wEFWljpVUO0x1mFVfGoyFK17KKHXi1zspGOkqINdZ4Nu?=
 =?us-ascii?Q?wBf8vPdG66tSLCDFqdmNzkm6FTJNqklHHSFUrtgCDGQZETbFSvBq4FMQToCv?=
 =?us-ascii?Q?jMjKxxxLAXDmqJAiCbWGnd54toTl6VEduxNN88njo+/ErfLmv6r/ptyhSHOY?=
 =?us-ascii?Q?g0H4ft2FC8TpLq/+wcV/oP/WLiJqt8+C954xH1e/jyblNveEaXoR7ScyeL0t?=
 =?us-ascii?Q?s+6qraxZBRfvvDNejKGkcLmz0GXWHZVEjIFV2d1qWzyMCNzCqT/f2ieT8dpa?=
 =?us-ascii?Q?K/mfOhlEC7esvUZtUv2AbwDpazsUotDeYfChiUxwNSHDOfx4gNJAtBt3cIvt?=
 =?us-ascii?Q?egQ0Uj6zjVqnPoac1H/wCSCHhmwFHCS0pMibaXuz0etyE8v8mHx1PjUD3Kvu?=
 =?us-ascii?Q?VCj32q4eMC6Z/Gx36tmGFCUGN+HeluxdBkNTuS/woDPeRuzx+lZN+91DOrw6?=
 =?us-ascii?Q?i/GVEFwOgKdIyDQ5dptbu8atZqiLLiQx1IZ7zGPJ?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 8v8vrp3eiU/bsupfnUNIgDM4cn5+XcuLrHVYyeMNdm6pBsJL2iHAAQju32xPYH1Pk7+GanvV8zinBvAUutDImkNKI5DNmacVt/k9sPm7ce38SdTRM3rqFGJvw6zB7rJwWoaIAaqsq1u+tr9LtmK0a0jEOn4TdlE6P5OBTX3Hp0N3pYSVc7Q7bRnNu+cSg38EVg1NRA9X2bMzGT7rxO2hZIyg86maWCGNcNj7C7+eNBW2kCBphfmNtNjDi9uV43wkklKlJQ9f03xYi9mRsWeR9fqpWC5lcHcEVdaUBrANwj012D2xCXpuUrPlO/qy6rXM0tY3YbgJptZSD9t86H1ga+0YCS5s8+DtqY5PbMmCLifPQvP3Oce11IiRialD1OsIvATVEULts0Vb1e+O1ZCy9ZchTqHiRmKyriJ1QiikAJXB+6S3lGM/KsBZjZaFZ2y9bBAFGJrt//5qFy1Vxc1Cnj4+OR1OX37mTD2vOHmPQM08USbz03rjjlUSL2pGNJTGjcWPdZ/cGVBVb4vLlOLOZuU77JkcYjQBrIUiI5ulLM42gmngIW2mkki6pTrESLzMC4BrcBnTR6qK5E+lJftAkDtzrPDcfiDW+cauhDqrgeo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 918f8597-e8a6-4ae4-67fb-08dd6197d8f4
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Mar 2025 18:58:16.6509 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jBd0Un8HsNN17dT3+3WqikEparPilB/kVZK+Ls1DmzRxjltBo75c64Lx+jN1oISmi6pQpZkjGSoS4R/HkXRqiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5652
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-12_06,2025-03-11_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0 mlxscore=0
 spamscore=0 mlxlogscore=999 bulkscore=0 adultscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503120133
X-Proofpoint-GUID: KjLHg2ZRoll6VaUURe9PvutdX2BeiKW_
X-Proofpoint-ORIG-GUID: KjLHg2ZRoll6VaUURe9PvutdX2BeiKW_
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 brking@linux.ibm.com, meghanaprakash@in.ibm.com, mamatha4@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBNYXIgMTIsIDIwMjUgYXQgMTA6MDY6MTVQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gQ2hhbmdlIFJNQSBzaXplIGZyb20gNTEyIE1CIHRvIDc2OCBNQiB3aGljaCB3aWxs
IHJlc3VsdAo+IGluIG1vcmUgbWVtb3J5IGF0IGJvb3QgdGltZSBmb3IgUG93ZXJQQy4gV2hlbiB2
VFBNLCBTZWN1cmUgQm9vdCBvcgo+IEZBRHVtcCBhcmUgZW5hYmxlZCBvbiBQb3dlclBDLCB0aGUg
NTEyIE1CIFJNQSBtZW1vcnkgaXMgbm90IHN1ZmZpY2llbnQgZm9yCj4gYm9vdGluZy4gV2l0aCB0
aGlzIDUxMiBNQiBSTUEsIEdSVUIyIHJ1bnMgb3V0IG9mIG1lbW9yeSBhbmQgZmFpbHMgdG8KPiBi
b290IHRoZSBtYWNoaW5lLiBTb21ldGltZXMgZXZlbiB1c2FnZSBvZiBDRFJPTSByZXF1aXJlcyBt
b3JlIG1lbW9yeQo+IGZvciBpbnN0YWxsYXRpb24gYW5kIGFsb25nIHdpdGggdGhlIG9wdGlvbnMg
bWVudGlvbmVkIGFib3ZlIGV4aGF1c3RzCj4gdGhlIGJvb3QgbWVtb3J5IHdoaWNoIHJlc3VsdHMg
aW4gYm9vdCBmYWlsdXJlcy4gSW5jcmVhc2luZyB0aGUgUk1BIHNpemUKPiB3aWxsIHJlc29sdmVz
IG11bHRpcGxlIG91dCBvZiBtZW1vcnkgaXNzdWVzIG9ic2VydmVkIGluIFBvd2VyUEMuCj4KPiBG
YWlsdXJlIGRldGFpbHMgKEdSVUIyIGRlYnVncyk6Cj4KPiAgIGtlcm4vaWVlZTEyNzUvaW5pdC5j
OjU1MDogbW0gcmVxdWVzdGVkIHJlZ2lvbiBvZiBzaXplIDg1MTMwMDAsIGZsYWdzIDEKPiAgIGtl
cm4vaWVlZTEyNzUvaW5pdC5jOjU2MzogQ2Fubm90IHNhdGlzZnkgYWxsb2NhdGlvbiBhbmQgcmV0
YWluIG1pbmltdW0gcnVudGltZSBzcGFjZQo+ICAga2Vybi9pZWVlMTI3NS9pbml0LmM6NTUwOiBt
bSByZXF1ZXN0ZWQgcmVnaW9uIG9mIHNpemUgODUxMzAwMCwgZmxhZ3MgMAo+ICAga2Vybi9pZWVl
MTI3NS9pbml0LmM6NTYzOiBDYW5ub3Qgc2F0aXNmeSBhbGxvY2F0aW9uIGFuZCByZXRhaW4gbWlu
aW11bSBydW50aW1lIHNwYWNlCj4gICBrZXJuL2ZpbGUuYzoyMTU6IENsb3NpbmcgYC9wcGMvcHBj
NjQvaW5pdHJkLmltZycgLi4uCj4gICBrZXJuL2Rpc2suYzoyOTc6IENsb3NpbmcgYGllZWUxMjc1
Ly92ZGV2aWNlL3Ytc2NzaUAzMDAwMDA2Ny9kaXNrQDgzMDAwMDAwMDAwMDAwMDAnLi4uCj4gICBr
ZXJuL2Rpc2suYzozMTE6IENsb3NpbmcgYGllZWUxMjc1Ly92ZGV2aWNlL3Ytc2NzaUAzMDAwMDA2
Ny9kaXNrQDgzMDAwMDAwMDAwMDAwMDAnIHN1Y2NlZWRlZC4KPiAgIGtlcm4vZmlsZS5jOjIyNTog
Q2xvc2luZyBgL3BwYy9wcGM2NC9pbml0cmQuaW1nJyBmYWlsZWQgd2l0aCAzLgo+ICAga2Vybi9m
aWxlLmM6MTQ4OiBPcGVuaW5nIGAvcHBjL3BwYzY0L2luaXRyZC5pbWcnIHN1Y2NlZWRlZC4KPiAg
IGVycm9yOiAuLi8uLi9ncnViLWNvcmUva2Vybi9tbS5jOjU1MjpvdXQgb2YgbWVtb3J5Lgo+Cj4g
U2lnbmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+IC0t
LQo+ICBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgfCA0NCArKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgNDAgaW5zZXJ0
aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9p
ZWVlMTI3NS9pbml0LmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKPiBpbmRleCBk
ZmJkMGI4Li5hYTNjOTMyIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2lu
aXQuYwo+ICsrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+IEBAIC04NTIsNyAr
ODUyLDcgQEAgZ3J1Yl9pZWVlMTI3NV9pYm1fY2FzICh2b2lkKQoKVGhlIGZ1bmN0aW9uIGlzIHBy
ZWNlZGVkIGJ5IGEgY29tbWVudCB3aGljaCBpcyBub3QgY29ycmVjdCBhZnRlciB0aGlzIHBhdGNo
LgoKPiAgICAgIC52ZWMxID0gMHg4MCwgLyogaWdub3JlICovCj4gICAgICAudmVjMl9zaXplID0g
MSArIHNpemVvZiAoc3RydWN0IG9wdGlvbl92ZWN0b3IyKSAtIDIsCj4gICAgICAudmVjMiA9IHsK
PiAtICAgICAgMCwgMCwgLTEsIC0xLCAtMSwgLTEsIC0xLCA1MTIsIC0xLCAwLCA0OAo+ICsgICAg
ICAwLCAwLCAtMSwgLTEsIC0xLCAtMSwgLTEsIDc2OCwgLTEsIDAsIDQ4Cj4gICAgICB9LAo+ICAg
ICAgLnZlYzNfc2l6ZSA9IDIgLSAxLAo+ICAgICAgLnZlYzMgPSAweDAwZTAsIC8qIGFzayBmb3Ig
RlAgKyBWTVggKyBERlAgYnV0IGRvbid0IGhhbHQgaWYgdW5zYXRpc2ZpZWQgKi8KPiBAQCAtODg5
LDYgKzg4OSwxMCBAQCBncnViX2NsYWltX2hlYXAgKHZvaWQpCj4gIHsKPiAgICBncnViX2Vycl90
IGVycjsKPiAgICBncnViX3VpbnQzMl90IHRvdGFsID0gSEVBUF9NQVhfU0laRTsKPiArI2lmIGRl
ZmluZWQoX19wb3dlcnBjX18pCj4gKyAgZ3J1Yl91aW50MzJfdCBpYm1fY2Ffc3VwcG9ydF9yZWJv
b3QgPSAwOwo+ICsgIGdydWJfc3NpemVfdCBhY3R1YWw7Cj4gKyNlbmRpZgo+Cj4gICAgZXJyID0g
Z3J1Yl9pZWVlMTI3NV90b3RhbF9tZW0gKCZybW9fdG9wKTsKPgo+IEBAIC05MDEsMTEgKzkwNSw0
MyBAQCBncnViX2NsYWltX2hlYXAgKHZvaWQpCj4gICAgICBncnViX21tX2FkZF9yZWdpb25fZm4g
PSBncnViX2llZWUxMjc1X21tX2FkZF9yZWdpb247Cj4KPiAgI2lmIGRlZmluZWQoX19wb3dlcnBj
X18pCj4gKyAgLyogQ2hlY2sgaWYgaXQncyBhIENBUyByZWJvb3Qgd2l0aCBiZWxvdyBwcm9wZXJ0
eS4gSWYgc28sIHdlIHdpbGwgc2tpcCBDQVMgY2FsbCAqLwo+ICsgIGlmIChncnViX2llZWUxMjc1
X2dldF9pbnRlZ2VyX3Byb3BlcnR5IChncnViX2llZWUxMjc1X2Nob3NlbiwKPiArICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgImlibSxjbGllbnQtYXJjaGl0ZWN0dXJl
LXN1cHBvcnQtcmVib290IiwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgJmlibV9jYV9zdXBwb3J0X3JlYm9vdCwKPiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgc2l6ZW9mIChpYm1fY2Ffc3VwcG9ydF9yZWJvb3QpLAo+ICsgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAmYWN0dWFsKSA+PSAwKQo+ICsg
ICAgZ3J1Yl9kcHJpbnRmICgiaWVlZTEyNzUiLCAiaWJtLGNsaWVudC1hcmNoaXRlY3R1cmUtc3Vw
cG9ydC1yZWJvb3Q6ICV1XG4iLAoKRXZlbiBpZiAiJXUiIGlzIGNvcnJlY3QgcGxlYXNlIHVzZSBQ
Ukl1R1JVQl9VSU5UMzJfVCBpbnN0ZWFkLgoKPiArICAgICAgICAgICAgICAgICAgaWJtX2NhX3N1
cHBvcnRfcmVib290KTsKPiArCj4gICAgaWYgKGdydWJfaWVlZTEyNzVfdGVzdF9mbGFnIChHUlVC
X0lFRUUxMjc1X0ZMQUdfQ0FOX1RSWV9DQVNfRk9SX01PUkVfTUVNT1JZKSkKPiAgICAgIHsKPiAt
ICAgICAgLyogaWYgd2UgaGF2ZSBhbiBlcnJvciwgZG9uJ3QgY2FsbCBDQVMsIGp1c3QgaG9wZSBm
b3IgdGhlIGJlc3QgKi8KPiAtICAgICAgaWYgKGVyciA9PSBHUlVCX0VSUl9OT05FICYmIHJtb190
b3AgPCAoNTEyICogMTAyNCAqIDEwMjQpKQo+IC0JZ3J1Yl9pZWVlMTI3NV9pYm1fY2FzICgpOwo+
ICsgICAgICAvKgo+ICsgICAgICAgKiBJZiB3ZSBoYXZlIGFuIGVycm9yLCBkb24ndCBjYWxsIENB
Uy4gSnVzdCBob3BlIGZvciB0aGUgYmVzdC4KPiArICAgICAgICogQWxvbmcgd2l0aCB0aGUgYWJv
dmUsIGlmIHRoZSBybW9fdG9wIGlzIDUxMiBNQiBvciBhYm92ZS4gV2UKPiArICAgICAgICogd2ls
bCBza2lwIHRoZSBDQVMgY2FsbC4gSG93ZXZlciwgaWYgd2UgY2FsbCBDQVMsIHRoZSBybW9fdG9w
Cj4gKyAgICAgICAqIHdpbGwgYmUgc2V0IHRvIDc2OCBNQiB2aWEgQ0FTIFZlY3RvcjIuIEJ1dCB3
ZSBuZWVkIHRvIGNhbGwKPiArICAgICAgICogQ0FTIHdpdGggInJtb190b3AgPCA1MTIgTUIiIHRv
IGF2b2lkIHRoZSBpc3N1ZSBvbiB0aGUgb2xkZXIKPiArICAgICAgICogTGludXgga2VybmVsLCB3
aGljaCBzdGlsbCB1c2VzIHJtb190b3AgYXMgNTEyIE1CLiBJZiB3ZSBjYWxsCj4gKyAgICAgICAq
IENBUyB3aXRoIGEgY29uZGl0aW9uICJybW9fdG9wIDwgNzY4IE1CIiwgaXQgd2lsbCByZXN1bHQg
aW4gYW4KPiArICAgICAgICogaXNzdWUgZHVlIHRvIHRoZSBJQk0gQ0FTIHJlYm9vdCBmZWF0dXJl
IGFuZCB3ZSB3b24ndCBiZSBhYmxlCj4gKyAgICAgICAqIHRvIGJvb3QgdGhlIG5ld2VyIGtlcm5l
bC4gV2hlbmV2ZXIgYSByZWJvb3QgaXMgZGV0ZWN0ZWQgYXMKPiArICAgICAgICogdGhlIENBUyBy
ZWJvb3QgYnkgR1JVQi4gSXQgd2lsbCBib290IHRoZSBtYWNoaW5lIHdpdGggdGhlCj4gKyAgICAg
ICAqIGxhc3QgYm9vdGVkIGtlcm5lbCBieSByZWFkaW5nIHRoZSB2YXJpYWJsZSAiYm9vdC1sYXN0
LWxhYmVsIgo+ICsgICAgICAgKiB3aGljaCBoYXMgdGhlIGluZm8gcmVsYXRlZCB0byB0aGUgbGFz
dCBib290IGFuZCBpdCdzIHNwZWNpZmljCj4gKyAgICAgICAqIHRvIElCTSBQb3dlclBDLiBEdWUg
dG8gdGhpcywgdGhlIG1hY2hpbmUgd2lsbCBib290IHdpdGggdGhlCj4gKyAgICAgICAqIGxhc3Qg
Ym9vdGVkIGtlcm5lbCB3aGljaCBoYXMgcm1vX3RvcCBhcyA1MTIgTUIuIEFsc28sIGlmIHRoZQo+
ICsgICAgICAgKiByZWJvb3QgaXMgZGV0ZWN0ZWQgYXMgYSBDQVMgcmVib290LCB0aGUgR1JVQiB3
aWxsIHNraXAgdGhlIENBUwo+ICsgICAgICAgKiBjYWxsLiBBcyB0aGUgQ0FTIGhhcyBhbHJlYWR5
IGJlZW4gY2FsbGVkIGVhcmxpZXIsIHNvIGl0IGlzCj4gKyAgICAgICAqIG5vdCByZXF1aXJlZCB0
byBjYWxsIENBUyBldmVuIGlmIHRoZSBvdGhlciBjb25kaXRpb25zIGFyZSBtZXQuCj4gKyAgICAg
ICAqIFRoaXMgY29uZGl0aW9uIHdpbGwgcHJldmVudCBhIHNjZW5hcmlvIHdoZXJlIHRoZSBtYWNo
aW5lIHdpbGwKPiArICAgICAgICoga2VlcCBkb2luZyB0aGUgQ0FTIGNhbGxzIGFuZCBjaGFuZ2Ug
TUlOX1JNQSBmcm9tIDUxMiB0byA3NjggdG8KPiArICAgICAgICogNTEyIHRvIDc2OCBhbmQgc28g
b24gb2xkZXIga2VybmVscy4gV2l0aG91dCB0aGlzIGNoZWNrLCB0aGUKCkl0IGlzIG5vdCBlbnRp
cmVseSBjbGVhciB3aGF0IGNoYW5nZXMgTUlOX1JNQSBiYWNrIGZyb20gNzY4IHRvIDUxMi4KSSB0
aGluayBpdCBzaG91bGQgYmUgZXhwbGFpbmVkL2NsYXJpZmllZC4KCj4gKyAgICAgICAqIG1hY2hp
bmUgd2lsbCBzdHVjayBpbiB0aGlzIG1lbnRpb25lZCBzdGFnZSBmb3JldmVyLgo+ICsgICAgICAg
KiBJQk0gUEFQUiA6IGh0dHBzOi8vb3BlbnBvd2VyLmZvdW5kYXRpb24vc3BlY2lmaWNhdGlvbnMv
bGludXhvbnBvd2VyLwoKVGhhbmsgeW91IGZvciBhZGRpbmcgdGhlIGxpbmsgdG8gdGhlIHNwZWMu
CgpOb3cgdGhlIGNvbW1pdCBtZXNzYWdlIGFuZCBjb21tZW50IGxvb2tzIG11Y2ggYmV0dGVyLgoK
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
