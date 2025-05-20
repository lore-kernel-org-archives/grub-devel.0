Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A8436C3ABDD
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 15:53:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHPGf-0002Sx-Mw; Tue, 20 May 2025 11:52:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uHPGU-0002SZ-57
 for grub-devel@gnu.org; Tue, 20 May 2025 11:52:26 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uHPGQ-0003Ff-G7
 for grub-devel@gnu.org; Tue, 20 May 2025 11:52:25 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54KDrc03023664;
 Tue, 20 May 2025 15:52:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=s0KoiOYW5yjWo8l1OP
 12TJQv4segXQhOhhQ9CbmI95w=; b=WQqD88oy4niabwyImvvGaelF8MP9gdVayp
 5lVWn0OZAu0I76HnJsAR+xHm8bAxueVkJnT4hhclCV7pNmgGxfIx6RJ7FPMGi/Js
 uA3Lq3wY/JilFdiTwpwt5ElPMAeMH/g0Nlldl7VUom9XDwFgdxhgcVTnYeGQBjHy
 oXsGArSrssfCuW9Xeq5h/1QDTC8cjlxOTJ0lvP1RwbqrjiSDBm9S8LqQqOE9YJkF
 sdCGaJ6vIayuiHWVF1Ic7f/YuPWinvclTpf2WvNhHz0AngRiur2zKuR0uRORDyAm
 nY9d5oOtP1hQrqLAuMf9AOHOHvbEtTvk3rWjkw4OT5YP0XY+es4g==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46ru11rc4v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 May 2025 15:52:17 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 54KF4wx6017369; Tue, 20 May 2025 15:52:16 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2174.outbound.protection.outlook.com [104.47.59.174])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 46pgw8f1rv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 May 2025 15:52:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MqorsdPojP8WR5BVsjLUkDVRoO1/5WUEzLzIhTEF52r/AF0if8BzsA4AfvhanQ5t4WzFRyjsiXgr/P4xs3qSapzs8CoKxSuEhxXRUjyuOV7kIucAy54jYzMs6rO03rbDCmDRJbMS9ATNbFD/ZYQP/Y6LKxBqZwsP+zQxo5lMZaXrXkmStVEsjpCcQaNmxQej9R0m29EgOT8KYyk6+OFYk8fMyCD456hme867mrioUqzCYE00lmikHJVZ10Edwak1JMS2ZYFI/w3ghyq/WZk9eDS+1EetTNRSvipLf+4g5rnArNudBKudNCyBhtW9OQmsejrdjjGiH+Ugm7OvOUjwhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s0KoiOYW5yjWo8l1OP12TJQv4segXQhOhhQ9CbmI95w=;
 b=EavfcDj2AzRTkxgOwNObomiQmnVSpHAK5Uoo7Oz73VSZmNEzrXKMhKPWhD2riZ0YE+SwLI1zLOqKPgfVt14NOpomlrZlqT1mg9qHhyqAsH5IkmGx1Nlq1HJeLoUHP0zcUOpjqxbp2vm3F/J8bc9synajhlpA+5/0KpkH3axoVnEDBfKq473SdE6XxfYrS6a3nVYDfNQsM1LO1zUUToclXPSuQ78YvahR/lwLSXDht3r1YnnTwqI2ME8s+AE8v+CAC/zzNL8zkWdzUiH91ALpOwKNTrhX4nwaY2oveS/UaY1m84ZYkaMGuXzxM+faC3jjnJXK2+XSzQkRGofi0dw7qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s0KoiOYW5yjWo8l1OP12TJQv4segXQhOhhQ9CbmI95w=;
 b=S+Dsg4PHEMn+aqUwqLDLGvesE2EhN1gWESzNhj5sVq1qRGl7WigoVjd7KW/AzsNOlD3N0JuoXqMo0bFX85rHRWK+i/HbVynUC7/khmz95LgndNOPijUWB9GkmnVeBraCc1GdGNL1tGa+GdjSovz1fTQ63w45hDPkLHqY7aI4vYM=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CY8PR10MB6563.namprd10.prod.outlook.com (2603:10b6:930:59::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8722.28; Tue, 20 May
 2025 15:52:14 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8746.030; Tue, 20 May 2025
 15:52:14 +0000
Date: Tue, 20 May 2025 17:52:08 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2 2/4] fs/ntfs: Correct attribute vs attribute list
 validation
Message-ID: <aCylKDYfx0xJV0xT@tomti.i.net-space.pl>
References: <20250520020318.24602-1-adhamilt@gmail.com>
 <20250520020318.24602-3-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250520020318.24602-3-adhamilt@gmail.com>
X-ClientProxiedBy: FR0P281CA0014.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:15::19) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CY8PR10MB6563:EE_
X-MS-Office365-Filtering-Correlation-Id: c868fd51-c8d0-4102-23dc-08dd97b64a13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?MEBlcxN5cbL9Q4Fx68tYkELHJi5wND4ZLMBzei88kLjRf4CLJ98SUBWesgib?=
 =?us-ascii?Q?Txot/M9f/P0X11RB0vi1Pt/sHDiah8TAO3ljUUUFhjUrbMrCTVC8h3V95ryw?=
 =?us-ascii?Q?yzEGVSQdl/UiKxKrHUyqM5px6sljpRbnslL+47xXZVgH/W1XSWLR2/rKbBr/?=
 =?us-ascii?Q?xPXMzxnpBiJxK00Dh2WTI2vB7rhGyoAILyS1EYiIWzVahnxtscjbZ8+cpM9W?=
 =?us-ascii?Q?YOQ0/akAW48XeFS3m9aTSa3b4ZJX1cDEt6IrugWqmimnO+7Z23ZuBff3zOTN?=
 =?us-ascii?Q?ufrZ6pLSWOO1qlF6o8QhSec7PM6FVSYyR21Xa2sE8GNf7sXUk3A5IZLmDDl7?=
 =?us-ascii?Q?1K6+uAWQWaWp/d5VBr8s+EaE0UuwwTvaRBOdD4cq5wPT8nX/SHtfc+Bz33qj?=
 =?us-ascii?Q?D69nUcFoj7WpY+6Cwn5bDuHoBZy6clbxUxnEQF48zg4vhyTJk4yfmir2NQEN?=
 =?us-ascii?Q?Qc/ipz08E6Zp1L6TBBpw5zhinLL7IxpNjoGAAb9V6ZSKeuB7GIhjE5mpp93z?=
 =?us-ascii?Q?+OKMheT+1uJQyZeN+4b/rL6A9J8fc3PdY6BE20cT8lh/L7unyp4ztvt4sjnp?=
 =?us-ascii?Q?ID/Jwp2MhHb70HLH/yAbXiEsAVcJM8WlEOHPLbqfBW+HX60Vwu9mYUeLGilN?=
 =?us-ascii?Q?PU93/MR8K/Y6CNg+TLhtfvOpJrNtklTcb7oG+R+LwVvSzuofWSn47fXhuPmc?=
 =?us-ascii?Q?ETsLgW2IN7hB+OqlPdPS2mFY3XA3yP6Hv5qqVH3FBefA70/rhn1gQARj+3zo?=
 =?us-ascii?Q?JoFzHdL4GnwV2dl1/cbx1mU/3DHOCrBQhMcVQzEfOy40yDvO6DIb/rHsOebn?=
 =?us-ascii?Q?/4iFLGSbpd5wzDXlsJhlzGB+XGUggJHC+URWcjn6ppjuYDCcnhaZ44oCV1eA?=
 =?us-ascii?Q?JH5pmgG6/HBghhotQxllv/Vs38YrJLTsLd6Achnf3na7aScq8kOGlDbEDK8c?=
 =?us-ascii?Q?Rplw6GS3XmLrttaryaPBVHeWaavUqjdRjKuOXUgQtv7GmLxArNwk8rwrVk/Z?=
 =?us-ascii?Q?563gfetN5irUHOQgX1cdrvUCxtzf3IExGzJj32ELvmDO+cuIWvFDNlYyfJGu?=
 =?us-ascii?Q?M7JicOxS0DYlltuCe9L/ZB0C0qnwjmczO51s4yg2O5dQ4T7s/dWthRfcVDBp?=
 =?us-ascii?Q?kqnUN2mTAEhg89EMf3YcWmkLtmqEYTp9mnDCJ5tWjmcH9fVwLR29M9HE9byh?=
 =?us-ascii?Q?mLKH05w+kLPECOmGK4ubIeyTH5mMg2z0ZjEEzk3UHVgh+uXnfbs6f1uyoehS?=
 =?us-ascii?Q?9dWZAlWAFUjQQYyjYYauX+kHEoxsidVPLWULkxv+EgaiFAwh7fqCFxUz4gy6?=
 =?us-ascii?Q?a7cWdpV85K32YQeCYjFZnndNpic+jv3ixRW9HlU0M+8aVyDqXIwwhY5VOgy9?=
 =?us-ascii?Q?g0rPVfG0sLn04nK0DP8z2oSoAmjd/G3zHVPNggijPhbYicjEdSCzGj7cpeJ4?=
 =?us-ascii?Q?1S0jDePALNs=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3k3wEpWEVbhYL+DBA1f4sOgI5coJaowqRFlg7EcF3+XnwCw/ZVTyYaMhJnYA?=
 =?us-ascii?Q?9R+XKFPrlcyQZPq4IGVe6xBK5OLBU1jfdQJdTTSsjuSsrE2LdgOVRINhu5fH?=
 =?us-ascii?Q?NcK0vvp66Okjf6pfVtvp+BPyKHWGYHmqo1QhQmSBN1MA5K6aykR37ny6JRij?=
 =?us-ascii?Q?d/ChhPAbr3pWRw53TWITDYHmI2Y5slt7xBXcmJG1qTee5dqOMrHN2HFuXqrE?=
 =?us-ascii?Q?zEMPH9aMk9jOhrBrEaKqy0FldHlBH2KfWJ/p9aa6QXe6Vf3/jFTQg11KSI8c?=
 =?us-ascii?Q?ehls2oOqYDnmofd0Njdvhcj+l3lZfCJYNXIboOiP4omWqLMEgsx9BqM7kBzH?=
 =?us-ascii?Q?XPZvEdxCJq8OXEDte6gL6Wl2hF5xsRoPdy7OrjO71Ql4bXUScxp9kE8W5ZR/?=
 =?us-ascii?Q?BdFGX7rFe4+tPvJejlWKjk8hJ6pFRizCtlnYZ15euD6q78hGDMYDlzz0zpRH?=
 =?us-ascii?Q?PoBZ62ovYbcRGTdSwLYXg2jZdxGkIihYwCpd85REmTJ4lsyuR4p0oVLlTkNX?=
 =?us-ascii?Q?zEBZdeQ/eiahSIgzzOL8JIUoaO/DtnW/RLf0rmXFmbKrKeIDLOc2EFqY3FiI?=
 =?us-ascii?Q?FX/yplzAcAmD1n6nOiQI1UzLB1YmB4Drg+rFKD0D5PIEUenZ3eL2YI8rkxsi?=
 =?us-ascii?Q?gp8MWq3UyiHvjrLGuT2JfKnpmA8XIfCZ33drSbsJEQ86udlG69kEozuOJmiv?=
 =?us-ascii?Q?BAK8Z6C9tLnwkK4+RkNy8E0g3V5HWHrnZ9qf+dC7Yn4xbwB6Xcc0xXeNrMGG?=
 =?us-ascii?Q?VgntRmIgpMhdc9YfrefBomCjVv90RGQLRjexCscMFBQafBKAQV/qW+mazGfO?=
 =?us-ascii?Q?MsUHKKQjTM2yl/80ryHCrkEYREtQkoX4VJ0UhWnsB42udT+GdrKQEiN9W+Np?=
 =?us-ascii?Q?lGNy6fK+kDJssX0NA6IuysLVW7s85erRjVKsWesozcvlsm6d9r3ah+7LHO5o?=
 =?us-ascii?Q?r8QMNvrELuM+xJdz1cORdQzgskfXNP35yjPIqt4AmacVI13l2l0rxo2upyB6?=
 =?us-ascii?Q?lp2LZifioLC7kz3OQHPBN2ymbyHY48LVFsFyT7UFTC127/a3yWu4vtXgBYbt?=
 =?us-ascii?Q?0GQW2ERACtAKJ+SO2752tayhhmpvoib3pU8lxgh9T8DqdMVvFhqXxEeLN5+P?=
 =?us-ascii?Q?wllcHmioKUwokkQZGBPp5OHVa7cRHvw+EEyKWVL0lBk2kTD/SDMe3Ffq47xM?=
 =?us-ascii?Q?6g2Ed/+ek7DAF1HrRjz1ulBQ55QHlhW2MyktC3yKxcqbalMdBjX9M5IItQJ0?=
 =?us-ascii?Q?Afe8mo1gApyjjaIMgdpT3cr6XM4BeUnrDZut0/IRGDP1sqeOQz2Jh/ttmQqW?=
 =?us-ascii?Q?nXqsjh2B5DzmtfJCCo7r+D59QkZgyZg3n7JEDXXZz5NPADWCO49jGnp411Z/?=
 =?us-ascii?Q?QK9TSgczxKZ64REv35oNPl+1K8ZEsMDu2dDh0fSrGfAvxHz530EHBMNICU4e?=
 =?us-ascii?Q?4wBad3RoaTisneXHC51ylS8rMP+2C7uHAP0N0isIkrPC8JhwvASqQTAF7smx?=
 =?us-ascii?Q?HKovK+3w1A3vRbvM0G5jqo/2/bb/RtOCJZ99Wd2hutcoBkp0mjyykyPkPoBS?=
 =?us-ascii?Q?lfSupDq/Q3lcMD4uXLc888IKMp9ljPX1Ty+hnDTf?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: j+WEA0wf/8UevqngA3NFNfPCVl3nhofgPX4zgsaDNAICf55/j7EM6ZXVEemYpT8uTZDtLUY1pToQQuVKUY+VT6kRac/cYgJKFdb3ZTVcxS+voyqXlQmEPm6XXWpm2ZAzq1apfvdGCmkMUnJCG0a92MczLRUOBlbzt5QUaxqbZW0qFJv5eASXhz+/wg41DULzOUpRQzBrg4Fjr8cmPFgt2hwTt8DPkV3mmfKVkODDSouNaV30SRrfM0xJKKT0/owt3KJ/elGnDfEoho6QJokd/nrJ7EEiPIh7DjQeAO5XqpMZKK5jh6+IHtjicdrrOvFSL6TZtXensbhnDpzcKXBn7zY5KBF3IotXwWAgEA/u0o141Ot+yC687xlzqd/bKrthuNuCDNh813eeL85L1IPFoOn7ZDV6PgtwYnCyIY5+c1ZBP3yBTBcLmkMEmzejXL11taSRb25aj6P2Lx1r9HSxs6qLtPDx+Kzn41oRDVmJ2Hp47GgaVoNPUazSvO7+rUFTvpscT0dPuybVlWY+bm6YZBMG/3K1n5HAcQ7VbCw/NNBF4nsM/MwQi2eT1Ts7h4wbKABSWKYtVmBfdgPHcvj2jYNChu0rxFgniKGBQV/nOB0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c868fd51-c8d0-4102-23dc-08dd97b64a13
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 May 2025 15:52:14.0079 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ngUx/tDW7sanm3A/yL94zowZnsdICHVWbTgt3joeBvFmk4TGz0H6ZLvdreZz86uImauuPAAiApo0UT0YivRItg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6563
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-20_06,2025-05-20_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 suspectscore=0 spamscore=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505070000
 definitions=main-2505200129
X-Authority-Analysis: v=2.4 cv=RbGQC0tv c=1 sm=1 tr=0 ts=682ca531 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10
 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8 a=MHB1cpy2NIa1tQBFQTEA:9 a=CjuIK1q_8ugA:10
 a=Stt5fjGoHVwA:10 a=0xD3XLiIXoMA:10 cc=ntf awl=host:13188
X-Proofpoint-ORIG-GUID: 1p_XYuy8YtNe-utM_1T9ktKCYefTP4AE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTIwMDEzMCBTYWx0ZWRfX6R7PHg1fzoAT
 K995rY58AZe77tzK/vzxiwsdffrTW47xAd3lodVnI5uwMSywWlu160xuwjdPXkAV9XTM17goIon
 sf8v3ADZmdOisJNa/a9V66qrrkYE7ajQulZmFETRfv9B8YAe7R3NOUOIPFj2+E7gZob68R8h804
 4QsQ6Qzr7Ra9/Z4Sz3j75wk6Ktk+M0LI2q6E1V+30h7TejkCMQcOirASRjlSGM7c1Blatggo+gL
 1AP4VJUnPsReJ8xBqzgEKku6wY549RZ3sHSXo3L9TAu8DeeZpSmLRDanTNNDU48lgZGV45Ldd4F
 pUO5zJyg2r6InlBnVujqygPeLko5Paf489qv+X85w60pD0oFD0kf9KZCGqn+7wKnVpWqpbFUHD0
 Z9aMJeWvnFmFyJiYqYl66F2IWat87wtd0qKUGhibwsAYyDwxFePDh32gZv0jG5TyxD6FlctX
X-Proofpoint-GUID: 1p_XYuy8YtNe-utM_1T9ktKCYefTP4AE
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 phcoder@gmail.com, development@efficientek.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBNYXkgMTksIDIwMjUgYXQgMDk6MDM6MTZQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IENvcnJlY3QgbnRmc190ZXN0IHRlc3QgZmFpbHVyZXMgYXJvdW5kIGF0dGVtcHRp
bmcgdG8gdmFsaWRhdGUgYXR0cmlidXRlCj4gbGlzdCBlbnRyaWVzIGFzIGF0dHJpYnV0ZXMuIFRo
ZSBOVEZTIGNvZGUgdXNlcyBjb21tb24gbG9naWMgaW4gc29tZQo+IHBsYWNlcyB0byBwYXJzZSBi
b3RoIGF0dHJpYnV0ZXMgYW5kIGF0dHJpYnV0ZV9saXN0cyB3aGljaCBjb21wbGljYXRlcwo+IHZh
bGlkYXRpb24uIEF0dHJpYnV0ZSBsaXN0cyBjb250YWluIGRpZmZlcmVudCBoZWFkZXJzIGluY2x1
ZGluZyBhCj4gZGlmZmVyZW50IHNpemUgb2YgdGhlIGxlbmd0aCBmaWVsZCAoMiBieXRlcykgYXQg
b2Zmc2V0IDQgaW5zdGVhZCBvZiB0aGUKPiA0IGJ5dGUgbGVuZ3RoIGZpZWxkIHVzZWQgaW4gYXR0
cmlidXRlcyBhdCBvZmZzZXQgNC4gVGhlcmUgYXJlIG90aGVyCj4gZGlmZmVyZW5jZXMgYXMgd2Vs
bCwgYnV0IGF0dGVtcHRpbmcgdG8gdmFsaWRhdGUgYXR0cmlidXRlIGxpc3QgdHlwZXMKPiB1c2lu
ZyBhdHRyaWJ1dGUgaGVhZGVyIHZhbGlkYXRpb24gd2FzIGNhdXNpbmcgZmFpbHVyZSBvZiB0aGUg
TlRGUyB0ZXN0Cj4gc3VpdGUuIFRoaXMgY2hhbmdlIHJlc3RvcmVzIHNvbWUgb2YgdGhlIHZhbGlk
YXRpb24gbG9naWMgd2hpY2ggbWF5IGJlCj4gc2hhcmVkIGJldHdlZW4gYXR0cmlidXRlcyBhbmQg
YXR0cmlidXRlIGxpc3RzIHRvIGJlIGNsb3NlciB0byB0aGUKPiBvcmlnaW5hbCBsb2dpYyBwcmlv
ciB0byBmaXhlcyBmb3IgcHJldmlvdXMgQ1ZFcy4gQSBmb2xsb3dpbmcgY29tbWl0IHdpbGwKPiBh
ZGRyZXNzIHNvbWUgb2YgdGhlIGltcGxpY2F0aW9ucyBvZiByZW1vdmluZyB0aGlzIHZhbGlkYXRp
b24gbG9naWMgYnkKPiBjb3JyZWN0aW5nIHNvbWUgZnV6emVyIGZhaWx1cmVzIChzb21lIHdoaWNo
IGFyZSBleHBvc2VkIGJ5IHJlbW92aW5nIHRoZQo+IHZhbGlkYXRpb24gaW4gc29tZSBvZiB0aGUg
Y2FzZXMpLgo+Cj4gRml4ZXM6IDA2N2I2ZDIyNSAoZnMvbnRmczogSW1wbGVtZW50IGF0dHJpYnV0
ZSB2ZXJpZmljYXRpb24pCj4KPiBTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFt
aWx0QGdtYWlsLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2ZzL250ZnMuYyB8IDQ1ICsrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwg
MzQgaW5zZXJ0aW9ucygrKSwgMTEgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2ZzL250ZnMuYyBiL2dydWItY29yZS9mcy9udGZzLmMKPiBpbmRleCAzZWI3MDExMWIuLjBk
MDg3YWNkOCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvZnMvbnRmcy5jCj4gKysrIGIvZ3J1Yi1j
b3JlL2ZzL250ZnMuYwo+IEBAIC0yMTksNyArMjE5LDcgQEAgdmFsaWRhdGVfYXR0cmlidXRlIChn
cnViX3VpbnQ4X3QgKmF0dHIsIHZvaWQgKmVuZCkKPgo+ICAvKiBSZXR1cm4gdGhlIG5leHQgYXR0
cmlidXRlIGlmIGl0IGV4aXN0cywgb3RoZXJ3aXNlIHJldHVybiBOVUxMLiAqLwo+ICBzdGF0aWMg
Z3J1Yl91aW50OF90ICoKPiAtbmV4dF9hdHRyaWJ1dGUgKGdydWJfdWludDhfdCAqY3Vycl9hdHRy
aWJ1dGUsIHZvaWQgKmVuZCkKPiArbmV4dF9hdHRyaWJ1dGUgKGdydWJfdWludDhfdCAqY3Vycl9h
dHRyaWJ1dGUsIHZvaWQgKmVuZCwgYm9vbCB2YWxpZGF0ZSkKPiAgewo+ICAgIGdydWJfdWludDhf
dCAqbmV4dCA9IGN1cnJfYXR0cmlidXRlOwo+Cj4gQEAgLTIzMSw3ICsyMzEsNyBAQCBuZXh0X2F0
dHJpYnV0ZSAoZ3J1Yl91aW50OF90ICpjdXJyX2F0dHJpYnV0ZSwgdm9pZCAqZW5kKQo+ICAgICAg
cmV0dXJuIE5VTEw7Cj4KPiAgICBuZXh0ICs9IHUxNmF0IChjdXJyX2F0dHJpYnV0ZSwgNCk7Cj4g
LSAgaWYgKHZhbGlkYXRlX2F0dHJpYnV0ZSAobmV4dCwgZW5kKSA9PSBmYWxzZSkKPiArICBpZiAo
dmFsaWRhdGUgJiYgdmFsaWRhdGVfYXR0cmlidXRlIChuZXh0LCBlbmQpID09IGZhbHNlKQo+ICAg
ICAgcmV0dXJuIE5VTEw7Cj4KPiAgICByZXR1cm4gbmV4dDsKPiBAQCAtMzE2LDEzICszMTYsMTYg
QEAgZmluZF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0
cikKPiAgewo+ICAgIGdydWJfdWludDhfdCAqbWZ0X2VuZDsKPgo+ICsgIC8qIEdSVUJfTlRGU19B
Rl9BTFNUIGluZGljYXRlcyB0aGUgYXR0cmlidXRlIGxpc3QgdHlwZSAqLwo+ICAgIGlmIChhdC0+
ZmxhZ3MgJiBHUlVCX05URlNfQUZfQUxTVCkKPiAgICAgIHsKPiAgICAgIHJldHJ5Ogo+ICAgICAg
ICB3aGlsZSAoYXQtPmF0dHJfbnh0KQo+ICAJewo+ICAJICBhdC0+YXR0cl9jdXIgPSBhdC0+YXR0
cl9ueHQ7Cj4gLQkgIGF0LT5hdHRyX254dCA9IG5leHRfYXR0cmlidXRlIChhdC0+YXR0cl9jdXIs
IGF0LT5hdHRyX2VuZCk7Cj4gKwkgIC8qIEdvIHRvIHRoZSBuZXh0IGF0dHJpYnV0ZSBpbiB0aGUg
bGlzdCBidXQgZG8gbm90IHZhbGlkYXRlICovCj4gKwkgIC8qIGJlY2F1c2UgdGhpcyBpcyB0aGUg
YXR0cmlidXRlIGxpc3QgdHlwZS4gKi8KCk1heSBJIGFzayB5b3UgdG8gc3RpY2sgdG8gdGhlIEdS
VUIgY29kaW5nIHN0eWxlPyBbMV0KCj4gKwkgIGF0LT5hdHRyX254dCA9IG5leHRfYXR0cmlidXRl
IChhdC0+YXR0cl9jdXIsIGF0LT5hdHRyX2VuZCwgZmFsc2UpOwo+ICAJICBpZiAoKCphdC0+YXR0
cl9jdXIgPT0gYXR0cikgfHwgKGF0dHIgPT0gMCkpCj4gIAkgICAgewo+ICAJICAgICAgZ3J1Yl91
aW50OF90ICpuZXdfcG9zLCAqZW5kOwo+IEBAIC0zNzgsNyArMzgxLDkgQEAgZmluZF9hdHRyIChz
dHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikKPiAgCQkgICAgewo+
ICAJCSAgICAgIHJldHVybiBuZXdfcG9zOwo+ICAJCSAgICB9Cj4gLQkJICBuZXdfcG9zID0gbmV4
dF9hdHRyaWJ1dGUgKG5ld19wb3MsIGVuZCk7Cj4gKwkJICAgIC8qIEdvIHRvIHRoZSBuZXh0IGF0
dHJpYnV0ZSBpbiB0aGUgbGlzdCBidXQgZG8gbm90IHZhbGlkYXRlICovCj4gKwkJICAgIC8qIGJl
Y2F1c2UgdGhpcyBpcyB0aGUgYXR0cmlidXRlIGxpc3QgdHlwZS4gKi8KCkRpdHRvLgoKPiArCQkg
ICAgbmV3X3BvcyA9IG5leHRfYXR0cmlidXRlIChuZXdfcG9zLCBlbmQsIGZhbHNlKTsKPiAgCQl9
Cj4gIAkgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsCj4gIAkJCSAgImNhblwndCBm
aW5kIDB4JVggaW4gYXR0cmlidXRlIGxpc3QiLAo+IEBAIC0zOTIsNyArMzk3LDE5IEBAIGZpbmRf
YXR0ciAoc3RydWN0IGdydWJfbnRmc19hdHRyICphdCwgZ3J1Yl91aW50OF90IGF0dHIpCj4gICAg
bWZ0X2VuZCA9IGF0LT5tZnQtPmJ1ZiArIChhdC0+bWZ0LT5kYXRhLT5tZnRfc2l6ZSA8PCBHUlVC
X05URlNfQkxLX1NIUik7Cj4gICAgd2hpbGUgKGF0LT5hdHRyX2N1ciA+PSBhdC0+bWZ0LT5idWYg
JiYgYXQtPmF0dHJfY3VyIDwgbWZ0X2VuZCAmJiAqYXQtPmF0dHJfY3VyICE9IDB4RkYpCj4gICAg
ICB7Cj4gLSAgICAgIGF0LT5hdHRyX254dCA9IG5leHRfYXR0cmlidXRlIChhdC0+YXR0cl9jdXIs
IGF0LT5lbmQpOwo+ICsgICAgICAvKiBXZSBjYW4ndCB1c2UgdmFsaWRhdGVfYXR0cmlidXRlIGhl
cmUgYmVjYXVzZSB0aGlzIGxvZ2ljCj4gKyAgICAgICAqIHNlZW1zIHRvIGJlIHVzZWQgZm9yIGJv
dGggcGFyc2luZyB0aHJvdWdoIGF0dHJpYnV0ZXMKPiArICAgICAgICogYW5kIGF0dHJpYnV0ZSBs
aXN0cy4gKi8KCkRpdHRvLgoKPiArICAgICAgZ3J1Yl91aW50MTZfdCBuc2l6ZSA9IHUxNmF0IChh
dC0+YXR0cl9jdXIsIDQpOwoKUGxlYXNlIGRvIG5vdCBtaXggY29kZSB3aXRoIHZhcmlhYmxlIGRl
ZmluaXRpb25zLiBEZWZpbmUgdmFyaWFibGVzIChhbmQKaW5pdGlhbGl6ZSBpZiBuZWVkZWQpIGF0
IHRoZSBiZWdpbm5pbmcgb2YgYSBmdW5jdGlvbiBvciBhIGdpdmVuIGJsb2NrLgpTZXBhcmF0ZSBk
ZWZpbml0aW9ucyB3aXRoIGNvZGUgd2l0aCBvbmUgZW1wdHkgbGluZS4KCj4gKyAgICAgIGlmIChh
dC0+YXR0cl9jdXIgKyBuc2l6ZSA+PSBhdC0+ZW5kIHx8Cj4gKyAgICAgICAgICBhdC0+YXR0cl9j
dXIgKyBHUlVCX05URlNfQVRUUklCVVRFX0hFQURFUl9TSVpFID49IGF0LT5lbmQpCgppZiAoYXQt
PmF0dHJfY3VyICsgZ3J1Yl9tYXggKEdSVUJfTlRGU19BVFRSSUJVVEVfSEVBREVSX1NJWkUsIG5z
aXplKSA+PSBhdC0+ZW5kKSkKCj4gKyAgICAgIHsKPiArICAgICAgICBhdC0+YXR0cl9ueHQgPSBh
dC0+YXR0cl9jdXI7Cj4gKyAgICAgICAgYnJlYWs7Cj4gKyAgICAgIH0KPiArICAgICAgZWxzZQo+
ICsgICAgICAgIGF0LT5hdHRyX254dCA9IGF0LT5hdHRyX2N1ciArIG5zaXplOwoKSXMgdGhlcmUg
YW55IGNoYW5jZSBmb3Igb3ZlcmZsb3cgaGVyZT8gQW5kIGluIHRoZSAiaWYiIGFib3ZlPwoKPiAg
ICAgICAgaWYgKCphdC0+YXR0cl9jdXIgPT0gR1JVQl9OVEZTX0FUX0FUVFJJQlVURV9MSVNUKQo+
ICAJYXQtPmF0dHJfZW5kID0gYXQtPmF0dHJfY3VyOwo+ICAgICAgICBpZiAoKCphdC0+YXR0cl9j
dXIgPT0gYXR0cikgfHwgKGF0dHIgPT0gMCkpCj4gQEAgLTQzOSwxNCArNDU2LDE4IEBAIGZpbmRf
YXR0ciAoc3RydWN0IGdydWJfbnRmc19hdHRyICphdCwgZ3J1Yl91aW50OF90IGF0dHIpCj4gICAg
ICAgIC8qIEZyb20gdGhpcyBwb2ludCBvbiBwYV9lbmQgaXMgdGhlIGVuZCBvZiB0aGUgYnVmZmVy
ICovCj4gICAgICAgIGF0LT5lbmQgPSBwYV9lbmQ7Cj4KPiAtICAgICAgaWYgKHZhbGlkYXRlX2F0
dHJpYnV0ZSAoYXQtPmF0dHJfbnh0LCBwYV9lbmQpID09IGZhbHNlKQo+IC0JcmV0dXJuIE5VTEw7
Cj4gKyAgICAgIGlmIChhdC0+YXR0cl9lbmQgPj0gcGFfZW5kIHx8IGF0LT5hdHRyX254dCA+PSBw
YV9lbmQpCj4gKyAgICAgICAgcmV0dXJuIE5VTEw7Cj4KPiAgICAgICAgd2hpbGUgKGF0LT5hdHRy
X254dCkKPiAgCXsKPiAgCSAgaWYgKCgqYXQtPmF0dHJfbnh0ID09IGF0dHIpIHx8IChhdHRyID09
IDApKQo+ICAJICAgIGJyZWFrOwo+IC0JICBhdC0+YXR0cl9ueHQgPSBuZXh0X2F0dHJpYnV0ZSAo
YXQtPmF0dHJfbnh0LCBwYV9lbmQpOwo+ICsKPiArCSAgZ3J1Yl91aW50MTZfdCBueHRfb2Zmc2V0
ID0gdTE2YXQgKGF0LT5hdHRyX254dCwgNCk7CgpBZ2FpbiwgcGxlYXNlIG1vdmUgdGhpcyB0byB0
aGUgYmVnaW5uaW5nIG9mIHRoaXMgY29kZSBibG9jay4KCj4gKwkgIGF0LT5hdHRyX254dCArPSBu
eHRfb2Zmc2V0Owo+ICsJICBpZiAobnh0X29mZnNldCA9PSAwIHx8IGF0LT5hdHRyX254dCA+PSAo
cGFfZW5kIC0gNCkpCgpJIHRoaW5rIGF0IGxlYXN0ICIocGFfZW5kIC0gNCkiIGJlZ3MgZm9yIGV4
cGxhbmF0aW9uIGluIHRoZSBjb21tZW50LgoKPiArCSAgICBhdC0+YXR0cl9ueHQgPSBOVUxMOwo+
ICAJfQo+Cj4gICAgICAgIGlmIChhdC0+YXR0cl9ueHQgPj0gYXQtPmF0dHJfZW5kIHx8IGF0LT5h
dHRyX254dCA9PSBOVUxMKQo+IEBAIC00NzEsNyArNDkyLDcgQEAgZmluZF9hdHRyIChzdHJ1Y3Qg
Z3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikKPiAgCQkJCQkJICArIDEpKTsK
PiAgCSAgcGEgPSBhdC0+YXR0cl9ueHQgKyB1MTZhdCAocGEsIDQpOwo+Cj4gLQkgIGlmICh2YWxp
ZGF0ZV9hdHRyaWJ1dGUgKHBhLCBwYV9lbmQpID09IHRydWUpCj4gKwkgIGlmIChwYSA+PSBwYV9l
bmQpCj4gIAkgICAgcGEgPSBOVUxMOwo+Cj4gIAkgIHdoaWxlIChwYSkKPiBAQCAtNDkwLDcgKzUx
MSw5IEBAIGZpbmRfYXR0ciAoc3RydWN0IGdydWJfbnRmc19hdHRyICphdCwgZ3J1Yl91aW50OF90
IGF0dHIpCj4gIAkJICAgdTMyYXQgKHBhLCAweDEwKSAqIChhdC0+bWZ0LT5kYXRhLT5tZnRfc2l6
ZSA8PCBHUlVCX05URlNfQkxLX1NIUiksCj4gIAkJICAgYXQtPm1mdC0+ZGF0YS0+bWZ0X3NpemUg
PDwgR1JVQl9OVEZTX0JMS19TSFIsIDAsIDAsIDApKQo+ICAJCXJldHVybiBOVUxMOwo+IC0JICAg
ICAgcGEgPSBuZXh0X2F0dHJpYnV0ZSAocGEsIHBhX2VuZCk7Cj4gKwkgICAgICBwYSArPSB1MTZh
dChwYSwgNCk7CgpXaGVuIHlvdSBpbnRyb2R1Y2UgbWF0aCBhcmUgeW91IHN1cmUgdGhlcmUgaXMg
bm8gY2hhbmNlIGZvciBvdmVyZmxvdz8KCkFuZCBhIG5pdCwgbWlzc2luZyBzcGFjZSBiZWZvcmUg
IigiLi4uCgpEYW5pZWwKClsxXSBodHRwczovL3d3dy5nbnUub3JnL3NvZnR3YXJlL2dydWIvbWFu
dWFsL2dydWItZGV2L2dydWItZGV2Lmh0bWwjQ29tbWVudHMKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
