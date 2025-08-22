Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7B48BCA0EED
	for <grub-devel@archiver.kernel.org>; Fri, 22 Aug 2025 14:21:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upSdM-0002Cr-4Q; Fri, 22 Aug 2025 10:20:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1upSdJ-0002Br-Bd
 for grub-devel@gnu.org; Fri, 22 Aug 2025 10:20:45 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1upSdD-0008Qj-Fj
 for grub-devel@gnu.org; Fri, 22 Aug 2025 10:20:44 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57MEH0oU016728
 for <grub-devel@gnu.org>; Fri, 22 Aug 2025 14:20:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:message-id:mime-version:subject:to; s=
 corp-2025-04-25; bh=HLlhRzco5cmhyATNNzJ139xnk0DHeJ5s10ea7g8t3B8=; b=
 Kh95vYgINabWXbtY/il0jtUjfiZn9+adbYUpNADBIYZ4OIqEf3kdL27+w8xorHsI
 h+v+NimImNyOV/4wykBcuJgIeZvdrTZjuXm9Fiq9SpQzpNnjX2mV8it3C4yimU2z
 Byw5DI7x5WSm6lz6nKFZuuiuU/s8tpMxEMbbPGvrHxXqKMjvXOR/639gI7LsL3uB
 MqQjak3HqYVu6biLwENlCKcTRydUQzW5411oX+50eLUtAd7laJmAtUcMhWJJsCfB
 7VuI/+gdxStkELXU1rE36glsOI026HtQ3lme/p8YsngpYb7e3X8FKHTcQzErW/zm
 vybLCYFsHn19jtNXxyvE7w==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48n0trwws7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 22 Aug 2025 14:20:19 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57MCxxhd026888
 for <grub-devel@gnu.org>; Fri, 22 Aug 2025 14:20:18 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12on2071.outbound.protection.outlook.com [40.107.244.71])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 48n3syvpe4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 22 Aug 2025 14:20:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k12LG0i/2vuj8nebuQCFeY1IKEibDGBvcK/bBs3HIZfgrLK030p3GJ+VGCnWGYm+adBVV1VM7ndO5LygPOTMCAADKPtiRxBhdua1gcp228IliiKefM3bIzfD4GCOIzYEv8AM83g3hetDQxE4N9zZ+kWLedec/A2wLBIw9SH1tkVYtpgZV//Kd9bEaJMqOZ4dVlSIebTtr2ASDmk6e4iXD/PzRDRsK6H6Khfc9uL3Z1Y51bFX3IHTKTr9AWfy/6lHzYClAD+tF7O+xre//29t5tgYzfsyiT/TiRkGdUJxfWRMX+1TLE90Lq8VL9iVXBum+FsXATabJCBH65aWyQFvQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HLlhRzco5cmhyATNNzJ139xnk0DHeJ5s10ea7g8t3B8=;
 b=FdKfCKOWz5HoBVWEWJeEhJ2GvYRrqSX6KLri7NtOckM5PWKjqIObV9Aj/8wlqnnJKn5EwyOATMQyxoaAHVaTPuIUFi0O8xUmbc78QP5Znhy9XbQx00c5azGHxLRs+30Cd90oyQ0Sp7jhajDy10DkkbyNTAUMpfhR+UGe6qSsQDvozovsCjw1kyHi8et9rfTnodwm9eQL6soe3iNhTikwlULgIrbdPNk6HCogyBWDJzfmN2acLwuOn6yj8fg87WQiOO2a/8YvRWmHJ0+2fabse0Kz0o4YLpDvPOnYnTdJZHigmwNrxB/CET8Zq3qbpTpGs0a1M7lOtodKmHxpOX2M3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HLlhRzco5cmhyATNNzJ139xnk0DHeJ5s10ea7g8t3B8=;
 b=imO/IYkKU3lq0Vo53vvvjCWuV6pu+DBYDf9VbG0nwLu+QkNS1WoFIFhdkDdCkRnbBfwgLfSKrmm9Xwo5MOZVjljI/z253FkibSGuRoQtsHEG9nC2ICbpGlG3S3GqEckFd8mDXYSNjhwsoflK1VIS7eoQj4O8K45iO344fqV3mVY=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by MW4PR10MB6348.namprd10.prod.outlook.com (2603:10b6:303:1ea::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9052.13; Fri, 22 Aug
 2025 14:20:16 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Fri, 22 Aug 2025
 14:20:16 +0000
Date: Fri, 22 Aug 2025 16:20:12 +0200
To: grub-devel@gnu.org
Subject: GRUB 2.14 release
Message-ID: <aKh8nBqM6go+xNKo@tomti.i.net-space.pl>
Content-Disposition: inline
X-ClientProxiedBy: WA0P291CA0003.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d0:1::6)
 To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|MW4PR10MB6348:EE_
X-MS-Office365-Filtering-Correlation-Id: 063b3409-e029-42e9-67e3-08dde18703ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?ZWVbJSSE2HtsaVWUTmJEksT4YQOHR4VJzZEHWXeqE2kxDAOyWIVNMDIpNk0d?=
 =?us-ascii?Q?UuQUNNQyRZkLFVPmucJXJZolxS/UWdvKOWxNU43WX0yz47tcK1A7jyzStk6s?=
 =?us-ascii?Q?63Lkwj9DT7Ecx+siionNpBQ7h2OXb9A+mYVOeib8/HDHvyg5TBQTnaRsVivn?=
 =?us-ascii?Q?IOXieNga7456J63XRv1D72/2GXnMxLivPT00IER8/WibtSNHvASMarBh7Mw9?=
 =?us-ascii?Q?llkgyFBRG1VTasivrq1YzgB8QhgJnPcyk0Wi5SR8ILN8rMpQ+uoKcq0KXJXE?=
 =?us-ascii?Q?tZgeQsHKqxKBoadnM2HgE+eb333jnm3fzVXh9zg7zVx1l1xQdoHVkRN/muN3?=
 =?us-ascii?Q?UcsVeniChuWcDfKj4gm98Aa9JvTIEENkL/5daCAowr77wG1xYld6m807xfnZ?=
 =?us-ascii?Q?JHASw4uQG3rcfJ+PuN77kVfvOoWydNfP/0DS+zi5zJ0WqPinHjAqKpD0mfzy?=
 =?us-ascii?Q?WbSvaNPLfIS4dJMMmdEWHOUcz1TMkJsRE7VOCO5ZgmyOzXx+/e5BkNU5fX5M?=
 =?us-ascii?Q?t8umjG1wYHyEswIql+WfSITnV4QYxfD0lQDUyBS49qKziSiKXmOJMSnB3gyD?=
 =?us-ascii?Q?rTFtZnGinNLYqFQw+P0mjACapNBavquV+6+jXIwBgeYuMn3nzdkHFEuQ1kdE?=
 =?us-ascii?Q?2yHDg6x3QJ+mfsx1TU4E2xDZwrvDyO1tc5OkHtL1Wedki0qltH5Q9xbAcjrn?=
 =?us-ascii?Q?SssgxGGi1XoelQCsVZZXKKfbGcOZc9M/yvOlIONVxe8M4ZnGt0g0sfgSxrUf?=
 =?us-ascii?Q?L1K2tStrAHAqad971cX/EcOHapYPKd/RV/L+5vzFnD8yZwCDOuP0BfWcuYGJ?=
 =?us-ascii?Q?blBqakLUcLmgCPCOfKfjmm7C0I0k003WDPpqKRx6UfcO63UIGwAKrANboqlL?=
 =?us-ascii?Q?6h4WJ7JUCm2g94TmSCVWKvvuaqbs5EJ2iLK0NQP7301qhAh8MW91xmQhLHBK?=
 =?us-ascii?Q?XbXM8CW2twLQ4zMegEZvripodLL+P/Q2W2raiRVde3NQKm3FTMNq6Zykjqfc?=
 =?us-ascii?Q?9AcUVTxmRXwgqNNb5mZAusSwABVG6aJYUZaU00Tlitk/WEf+OKD12rZFeltt?=
 =?us-ascii?Q?6XyQjcNz47STK9KpOlHBSeKXXjYtd3je3mWBoZRjsYsrp8CR91dOQJLsSY7u?=
 =?us-ascii?Q?ZYle85mrIyja1reeLRnsvFeK3tB6/binGi4wnfnRmwIY/UFVqzkTZXUBpFc4?=
 =?us-ascii?Q?/baAD77fH45Pbnc8EmgN3yAVno3zEoM//kniCMSgbUXvEGDyCM7SXHEJ1Uae?=
 =?us-ascii?Q?rbtZQhyuTngUXDwL5DbleUWEeV55iGq6j8A9Mfkgfy6ydQjUi96EFAIM+nr2?=
 =?us-ascii?Q?2M9RyvV8SsO9shVX070j3k8HoCJR/Xfl7xZdUYgQGF6nTrD3z8qZj9KiFFHN?=
 =?us-ascii?Q?73LT0+FkA0xt4I7T8tljb56cm1B/r/+gKpwnYO5qzMPqpOqZGJIbnL1u9MBC?=
 =?us-ascii?Q?+Z+/Zl2yWz0=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?u4Vb+AnTTViI3+aQhm54EcS09hlIRF5u+c8RvTeeOwycPX8iJpzXsetUyncl?=
 =?us-ascii?Q?p/MX1vH2wDDl9fFIRISmeR/syvApCyXsTwvZZMf5csIhrn1DOSgYiUKWBKGk?=
 =?us-ascii?Q?isNPuGx2vFb3SEHvpD2ogROQZWrGua68r+A7xzDlUgszz8ix/6DAGTfFxFoF?=
 =?us-ascii?Q?ilIe+22zpE1WBHqXE9AXhTjlEmhLNQ9QyhnKBVRTDX1P8m7WGD6M/7ftgvMY?=
 =?us-ascii?Q?SAOpYLnOuj9bHe0nUNRP0uyLEginD85CJFpQdyGd5V8S2kyjr0woVwcRX1Mi?=
 =?us-ascii?Q?gJDHPz/2+HH/7QOEzYXywkEpTTJgzYez3grC5ZRnshfyj5i8870oB3DYWNaZ?=
 =?us-ascii?Q?uNSPnnuZ5hFfUh3TWGrIItOGat2pSPFXsgc0cdNvF6YpH73rwx7vLnpLwNYo?=
 =?us-ascii?Q?jvP4ObxegXLVUjPnvKEw5QuUsb3AoOMdQ01eCXffAOUegA/RuqsqvMBW6PHK?=
 =?us-ascii?Q?Bny8aw2HnWKGFOUf5wwo+oWU1SBSTLYvF03r5DaUp5y/OR5ana8cjZ5f+sPo?=
 =?us-ascii?Q?smzGDD3oMlVSBaOiJxbHlsB5uLpXwU/r7Hg3/CEUpO1d9l66NHaIeAAw8SS4?=
 =?us-ascii?Q?qWO+HjRpQoj5jqSGTyLGLtaFSc5ZGLoXT6j8gYW3s16LofHcb74TeIW+JPdF?=
 =?us-ascii?Q?CjZ0pMeEItq1vEAUdh5w8hkQPr5jNhfN0AzYkwGRaxWWJudTFCv2RkRhlcqL?=
 =?us-ascii?Q?SkEEY0JUjc8YsZqc+e42P/aSV0wvG5/sqESlZ++OmrLiejinyjvdKDbyaGAT?=
 =?us-ascii?Q?8JZXk2yoiO8gtBaJwBC1DqsTsXDupKy9ZsbSVUEJ+KBiNqXorPZzZyDsXQo4?=
 =?us-ascii?Q?LZ/27zUz2w3Cc+uu7+pw/7jkxrvk2YDj0hATqSBX8ZXFSfLHu7/eqgXp3UWg?=
 =?us-ascii?Q?eZWB00OUx92/X60Ja8kP/vFA1ypSiqisS1N99fZEqK7sqmYhtl2hF/9aD3PP?=
 =?us-ascii?Q?8mTXmtuQ6pOdRuu2HxDlZipstFeiM2EKdny8e7dIS5XUJxdbolDlNsO8E7wB?=
 =?us-ascii?Q?IstRWKmcJ3Utsbsko0PMQjXi4Q3DO701gOK4ZrDqZ3WatyXvG9EiFgfvNi/b?=
 =?us-ascii?Q?O5b8qvo+GgiiR4MnqTLQvlJ9Lailfh+P98RRnuNgsbFTT2OMEPs8efqa2wvM?=
 =?us-ascii?Q?KYVzbGBbKo7+Mo/oZbx0sD/deq7ppL/XMay1lcZ+IkYI39BpwQzhjGi7jv3s?=
 =?us-ascii?Q?DLXKQK8nln/f4Eyo/P4KGw+5dRIEzuHUVM2h9Bf7kDbHe0eKKMvurRNKS4p3?=
 =?us-ascii?Q?0auEZcHWbVFMYv/fcvwWT1JG2b7c4IkXRWjNq+GUBRMAHSDwsRoAg5NgW5i8?=
 =?us-ascii?Q?VIHmtGKrrl1dV0H0JjTMeGeH6vUC9sKIskkO5ZuepT/CB8ut/+atFNB3XNIu?=
 =?us-ascii?Q?aTXY6ptQjxFauUqBVFfJ3p0mDMAPzPpcEqMeoaQfLp91ZszuvVPh+OY+6E7o?=
 =?us-ascii?Q?OtcvtoE61AiyzkF8VNT/CUFA9rbCM67tG2QfAinHsJlUQsKj/eWQLpRAB9R/?=
 =?us-ascii?Q?k251gDSZuHWAzZzC/mShD62Z8T8fUPUtgvFpnLdeIjK5a2fZmvvZUyx/rSWS?=
 =?us-ascii?Q?Vk3/aRh+OeoCEKwdj2s2FdVPaT0X5AJsWbhHvhYO?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: DKqg8aSwGoKQd0h7qun+5V0rIeKQ3rVP7N4qhDX3QFlfju2kB9XSSDxO2HaiOk81RP15IO0cP4j6QOk/Twwmx+jLnhyZjcyeiBa37peXU/CNnXtFXgIawg5nkWxmYnh3veWnKpYCQLF2hCPC769/dV8/fbkkbSYtwLKxFxhNRQvgFtm9ZxKVIzPP1P4RE7c9KbAWP0hPPj7G2RvsQFg5ipTAjOkIjz+AbJTEnChtFnROrtv9ZIBdqS3t1/oDEScGcS6WcKy/HlUrcxAQuB0owRIhx7oRZQwGl8HUaQOYQCMy8EvmcFhtoXLCdfHgJ/j51xtKYFh1aGXOSOaCE+WAU9M3aQLyW6E2xis0hrsJq8e3l2BFkteZfVUsNb4m6G7cFb6oNrh4kNQu8HkLPnmQwR8AVqz9TfYqXM/JjzKTB/Hbl4xCiudPQ1HfkJz5CENY6sduEI6idR5AubFqCd4v8K4YiZC6U9fMwytcx/qL4bs2aRb0/Q0ONll+4cmiCIq/cdVZW7XpOttWweOTaFO+KjeKlkYsowDXxwEifCuacRBJP8wGl5hDKAXD4uKUz8oEPBRy/krVlWhhBjUqTNbmnBvU6veZFreA0vu/SraPSZU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 063b3409-e029-42e9-67e3-08dde18703ef
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2025 14:20:16.0630 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NTtQ07hCNMWr5wLvx5zO94MeHTq5EiQMxDEjqrd9SJ/skAFECC5Za0+/PKBYPk2iro7WYAhi0Wy2dSGTXbsyyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6348
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-22_04,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 suspectscore=0
 spamscore=0 phishscore=0 mlxlogscore=777 bulkscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2508110000
 definitions=main-2508220128
X-Proofpoint-ORIG-GUID: 6tim5PaSFBuBmEDm_bNx7ioDo5P-ZKR4
X-Proofpoint-GUID: 6tim5PaSFBuBmEDm_bNx7ioDo5P-ZKR4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODE5MDE5NyBTYWx0ZWRfX5AFH5VIKdRrK
 APsdqjJZHnbbvbJbF2C79FBKJL7mlk5ueXrZR8AiVwg9Y3LHQLRwBDlv8B3dkQL/ZF9iQVWGuyn
 /jCnTLP31DI8p5Tm1riPJmsZTHMWj+2VGM+dOgXQhjF3rHc1SPWkWIcvc9ovmoDLOfci7xqr8Kn
 PsXMRiJp4Uxk9jNjjPB871FQWv7a/I/MriOdPqLXwCoffIMvKrWKw+4KPJARVPKr9RlDAbRRfA/
 eleuCXcaPaLnWG+OpPE33hmKoBrHADDBp3z32jdb46o8+FzFOpdR67kKGm/c1DMZW0vB6TAytT7
 rfOTyp30+U4nLGlozophFaBFHVbgxYz+sPlS5YWZiNDV7nxxr0BEJmZ2erMwFGCjqlbjwnMpz7m
 FxNOtFKb99OhylN6JFtM9RcJYnUpeQ==
X-Authority-Analysis: v=2.4 cv=Qp4HHVyd c=1 sm=1 tr=0 ts=68a87ca3 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=B77zwLGbFKPGooV6oGkA:9
 a=CjuIK1q_8ugA:10 a=HhbK4dLum7pmb74im6QT:22
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpJdCBpcyB0aW1lIHRvIHN0YXJ0IHBsYW5uaW5nIDIuMTQgcmVsZWFzZS4gU2FkbHkgb25j
ZSBhZ2FpbiB3ZSBhcmUgYmVoaW5kIHRoZQpzY2hlZHVsZSBtb3N0bHkgZHVlIHRvIGxhY2sgb2Yg
cmVzb3VyY2VzLiBJIGRvIG5vdCBsaWtlIGl0IGJ1dCBpdCBpcyB3aGF0IGl0CmlzLiBJIGFtIHdv
cmtpbmcgb24gaW1wcm92aW5nIHNpdHVhdGlvbiBidXQgaXQgZ29lcyBzbG93LiBUaG91Z2ggdGhl
cmUgaXMKYSBjaGFuY2UgZm9yIHNvbWUgaW1wcm92ZW1lbnRzIGFmdGVyIDIuMTQgcmVsZWFzZS4u
LgoKQW55d2F5LCBhdCB0aGlzIHBvaW50IEkgd2FudCB0byBzdG9wIGdldHRpbmcgbWFqb3IgZmVh
dHVyZXMgZXhjZXB0IG9uZXMgd2hpY2gKYXJlIGN1cnJlbnRseSB1bmRlciByZXZpZXcsIGUuZy4g
QXBwZW5kZWQgU2lnbmF0dXJlIFNlY3VyZSBCb290IFN1cHBvcnQgZm9yClBvd2VyUEMuIFRob3Vn
aCBJIGFtIHN0aWxsIGhhcHB5IHRvIGdldCBtaW5vciBmaXhlcyBhbmQgY2xlYW51cHMuCgpBdCB0
aGlzIHBvaW50IEkgYW0gYWltaW5nIGF0IGZvbGxvd2luZyBkYXRlczoKICAtIGNvZGUgZnJlZXpl
IGFuZCByYzEgY3V0OiAzcmQgb2YgT2N0b2JlciAyMDI1LAogIC0gR1JVQiAyLjE0IHJlbGVhc2U6
IDd0aCBvZiBOb3ZlbWJlciAyMDI1LgoKU28sIHBsZWFzZSBzdGFydCB0ZXN0aW5nLCByZXBvcnRp
bmcgaXNzdWVzIGFuZCBmaXhpbmcgdGhlbS4KCkkgYW0gY29uc2lkZXJpbmcgdG8gbm90IGJsb2Nr
IG1lcmdlcyBmb3IgdGVzdHMgYW5kIGRvY3VtZW50YXRpb24gZHVyaW5nCmNvZGUgZnJlZXplLgoK
SWYgeW91IGhhdmUgYW55IGNvbW1lbnRzIG9uIHRoYXQgcGxhbiBwbGVhc2UgZHJvcCBtZSBhIGxp
bmUuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
