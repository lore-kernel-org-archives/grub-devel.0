Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D190EC3ABCA
	for <grub-devel@archiver.kernel.org>; Thu,  8 May 2025 17:03:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uD4eU-00023b-Ro; Thu, 08 May 2025 13:03:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uD4e4-0001bQ-CQ
 for grub-devel@gnu.org; Thu, 08 May 2025 13:02:54 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uD4dy-0004Fq-U6
 for grub-devel@gnu.org; Thu, 08 May 2025 13:02:49 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 548GbLtH031901;
 Thu, 8 May 2025 17:02:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=/b2PhWllhK+gfUPR7J
 5HZdGYJLhOwWohP0OrUHaIhNc=; b=dC9MZp78vTHKwVOKqounv1Rqr73w+yg/5z
 0mOei11pdeoAfcoJiL1Pmk8YAAWL4c3uU5zLSMb92KwnM4rftEpGemOgAgPK3NkP
 gJ3DoOaSlyZvSw1HMbqNofsG464amzGnYcZWitJCypB6WFVDjiRJqMY5LNKgrPNj
 w6Za2eOkkos+bArXMezH+kpl6QnM/12Es+XA6QzdSVJp55m4Z/O2BFNNVapQwyqT
 bnt55tGubTD+OjQWomRudCe5HhiGQ78T5dgApOcclXZDCpETAjbVnd19VoA4Ix7v
 rCmvl56T0JEWXjVbH7Rq9HYxE9IY3XXWjTcLm5g9ncW1AVcD4u9g==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46h09p024r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 08 May 2025 17:02:43 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 548H15qO036131; Thu, 8 May 2025 17:02:42 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazlp17012050.outbound.protection.outlook.com
 [40.93.20.50])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 46d9kcpdaj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 08 May 2025 17:02:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HGxx1qEiNI5M+rgNvIDXKQihFXnJoiCfPpoIu28xznW0+m2yWcZuB3gJktgQW2mw6CQbsO5pzN/pBJBFATmv6P8YOoFgSdJ4ggj3xGv8sUCI0nEHinwxdgQRa0APvGZZevoD4Cabpf1OtU1IkYrCuFt0cIqvOcib96zDKIr2I+coRq2D0gswiiRsITed8QnAe5IN9L4qsKQ7J8so0lzTlSvgZB2oJShBy71zS7x0EcSxy6o5yFJD/N6I700oqyA0gFzIy6cnxhbsuX9liEpfYc8G89g7G4VH/Ld3ekPomllqAfmlCIS8fhoqrv/wNHVegQPwHand6gp7b4m/BxCWyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/b2PhWllhK+gfUPR7J5HZdGYJLhOwWohP0OrUHaIhNc=;
 b=vd7b0j2yZoXuXO0xYKxncBPcQ9eJl5zwmrpMQyJKLUA3ePiSD1iOAi+YZhfcRg5+0T7vr2TvJGRS5z01PoyO9Mt6QCzVsgRWxnyAushgcOTGe+QlucTrcstq1loCmjvW1n7Cs4bZu/mTXA7oxYmSHBqtUonpHQEYL/4oabDJlxbSBsjvrrezi9B+prRMpD5hPTCNhxFQuEa9hsBzfjhWT4pKGxLCj7nRpChbvjMBDUgN9E/JB0gKb8UvfZcvVrYYAB9DilJJghrE6l7wn3FoQSpEARxF8qoHsA/fnRNzs30zLzAuwlPq1iUQ4c406P1zKxoAlsXbMPAzVjUqq3tlSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/b2PhWllhK+gfUPR7J5HZdGYJLhOwWohP0OrUHaIhNc=;
 b=AwvBf1KL6w1vZKznouRv6XvfBPWA3StBgBizDpzmOHkSjqItrK6N5fMidodSAcYn6NmJQLJpqVbJp69Xyifb5S/f7qRNYCfbad2cd3dtsFEAlyzt4W8rhmzEZni/8TtDmkQPQ72SGPtQKw1HOFSvWOvPvwWcYFsu1GRD4hYckJA=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA6PR10MB8160.namprd10.prod.outlook.com (2603:10b6:806:43f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8722.21; Thu, 8 May
 2025 17:02:39 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8722.018; Thu, 8 May 2025
 17:02:39 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 5/8] docs: Document available crypto disks checks
Date: Thu,  8 May 2025 19:02:11 +0200
Message-Id: <20250508170214.26577-6-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20250508170214.26577-1-daniel.kiper@oracle.com>
References: <20250508170214.26577-1-daniel.kiper@oracle.com>
X-ClientProxiedBy: FR3P281CA0111.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a3::14) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA6PR10MB8160:EE_
X-MS-Office365-Filtering-Correlation-Id: 32c523b6-c4ad-4e91-923c-08dd8e522366
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?ZhRPIIgayqsOTDeUhVawb+2Wcp6kT+fX3O6B9y60pn+kBF8KN4z4R53H4F3J?=
 =?us-ascii?Q?U4QBvqvT18OVlNPDEycVI9U5hl8WrEluU7CPLt6tUotiuThnB+hKGGeT80zv?=
 =?us-ascii?Q?+0Enlpyus5T/PIhgyBTZzeSHMVxLa/j2jV04kuPwF/fE90qzfUXnfI1jZ0ju?=
 =?us-ascii?Q?SeshiHN0HjumRHxscmpZEJ1d7LlM/Lgqj3JCuyt54XrcEbMuqzQp11Kpy/5i?=
 =?us-ascii?Q?vYbu8dW68hsH0Qonm4WhbOr+V/5/UejwrYeI3A7w4bXEVCD9yQFgUPxP++Fm?=
 =?us-ascii?Q?HMqJLc+8jTV5UB/oLtiqshrPWj6mZUzldeMOISyrM127Q/b53CCotbyw3lbo?=
 =?us-ascii?Q?ka1YnP51k+k9rZgnx/Xxw1Y9K4ylvlmwErjoDROwsBtUhMMzqDAxDI1BlBhT?=
 =?us-ascii?Q?2mppvSbxBxaqdU6NPQ3DPG/Rg6wmUpPzDJtwkDnFWOYEs+ySEs1W8fgqksI1?=
 =?us-ascii?Q?8gukjNtpPm9Q8zG5fxd2M5XPHpaDJSLLIh75/MbYlXfMiP5bdN4hdBqHxBZB?=
 =?us-ascii?Q?rfzK37z0UAp2FxxzIofO2NZ3WiK2kl2Tm/TTEjTnIJqfrUUUtmrIad/xX/l1?=
 =?us-ascii?Q?4Xfq3YSpERHrztzNgsNq43ZA2O2cYMtmKu/Xd7ClF3fUfwYZraf5pt0hSB1/?=
 =?us-ascii?Q?fD1m4N+Ce/mhLOhs25gVinKSW7eyIwlDlKz8t0sX78BrZ0BoXpI7BkaiXXd6?=
 =?us-ascii?Q?hLkLMeoVS6UMwPj6sj3RufjWdFpIG2Wvk2sJzdQPOWHrQzGL5CvOSbk2/RU9?=
 =?us-ascii?Q?De7KFu30W542BTc/Vmzf4oHyg7LnIv38DeDngDAJERE6m5chJT+JAbsD6YF6?=
 =?us-ascii?Q?djVTTCEtEhwxWwMGosC9odXTqQtoQyb1fNDNjgQVZOjb2A/0MMBD+TCRDlBU?=
 =?us-ascii?Q?nTUY4EaYwiMVAW79k1iVG690fWJ+oeEHKzzaxeijtrz7s3SHXfo5Gf2MpTWt?=
 =?us-ascii?Q?VdL9za2tF9K4N5S89T5ve5CB1QYd2MB7Ll3RUKK2gRIsMC/C+KiTuZwg4AQI?=
 =?us-ascii?Q?xng39ImQiQqkma2i9SRvOOMbSYrxvDirkdX0eoJsTOewu7oFXtDO/B/ltQQZ?=
 =?us-ascii?Q?hoRVsfHdwv/sLzq+U65UgAz8qSsX/yP/WIBwlcMmVcJEJd5XSo5JhOPrx+lk?=
 =?us-ascii?Q?Fl4tuAluqusHx1aHqv+s0hpbGUJIAHH/CX77PSsElKt8p7bZJRJ+j6XZhX21?=
 =?us-ascii?Q?KBNuXj1kPD406WxUja62Aw3d5jyELYIGPPV2/L/uKKzKucD1CItJuCf6/mEV?=
 =?us-ascii?Q?/N7DsBiZUs//3jaokpJ2XlFqecfLWDGbqGzFhIhgrBVaDNN+OOf3CVE3hXnl?=
 =?us-ascii?Q?qXDXY76lE3Yzw40k/9ucWJkVL1ZEPg0BaWoLDlhMSfELfFMfw++tSDmACxB+?=
 =?us-ascii?Q?wa5wX2SpPJay+VFuZATDPO0Edbfx/xq7c2obf6m1lu3A0bmvZkbm9rMar9Gx?=
 =?us-ascii?Q?3Ysro2X/1vQ=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?iMHm6HVWl4Ho1JMXGVAbDaH25HLPiTH1VXkZzJJrFOu5Xp/+ry0HYDzF9Hh6?=
 =?us-ascii?Q?a5ZoDnOaX0hgPlJ9IM49um6lE/b+aYF1yqiREg09Bg5H8Mv4ZJaMZzqL6hw5?=
 =?us-ascii?Q?EChQE/fqmGW6gOMVc2REhxtGOQZtbdbCN3evwyQURoX0eFD/TVJ6unKhh/Go?=
 =?us-ascii?Q?4YX+RLNmkuHa8PGJ8H3ZZoDx4XqjbyXb+T4FiGqK3TFMLYfF+j+W9KB+j/UE?=
 =?us-ascii?Q?vxp92jT5nxLbUktSIAu4IPsR52jrJVZXnDiiHwqugo22likXf1EHLzkKS9Gz?=
 =?us-ascii?Q?K0PNoApi1rSjDxzQUp9XpvjSTttcExC2dEOKW9QcT3Q6UmlWd0+fKRVHsex9?=
 =?us-ascii?Q?KszMhPGMciRCUPyJjNDQI24bqFcMFX7uNrK79EXj8c1SMpA0EI++jz3FJp3F?=
 =?us-ascii?Q?3s3FBMvyRRGswbz2mxWUaDSaW2pWz2B5P73FYl5buK/piuP4Hq0EP8N7iao6?=
 =?us-ascii?Q?nNRprFYy8hUycmss8iUCLVqPhtDZK8+2fpRkb5UkzzD/wQvPb6myluBClTK4?=
 =?us-ascii?Q?7fkxXEyBTfAsBhxrXh5XaSXOcMlri1FH5/KEDzxe1P/JtiN3ccJX79h9wttE?=
 =?us-ascii?Q?2/w8CfBozCMoZIq3WBdQ+gU3nL1dEg/i5MwWaCedsJViS+Mi3q/EW3H6kJLe?=
 =?us-ascii?Q?AL3yDo+gpaNhK8x5VDJ6IPku7bVgLPnyGPgSnmFwExwmEnzad5bSoON9jUPe?=
 =?us-ascii?Q?1ce78EEzrQH69FuEj2ZJ67JeXifI48t0lvosk4EzioU1n5Me1MWuHn5rC5IO?=
 =?us-ascii?Q?olnkkHQ2a18A8GbTlyfSaPP+Llw+CmiMPIVZuS1b8wFxEBw2oWFhiBCyIqan?=
 =?us-ascii?Q?rwou4iTYMuBiMQb6eTKfO2NbnxHW8YRI6gw5k5tC9zdRelh8opqFqqCgQiRL?=
 =?us-ascii?Q?o9rV0CIrEzE3uDmJ8grSOcX9WtAyx8QRvrAf9ArCfdHpILyeqsNtveP3HVWd?=
 =?us-ascii?Q?h8B4mp165iEdGCftVU4N0VKhsfpIYw2UX8LNdKTjduMexbomcXp6kiiHVyJ8?=
 =?us-ascii?Q?tCmAV1D5FAtWuHkNo1zSOs8A3RR8ZGM+w75aCncYx7GmnuX8OGVBxvfSdRcK?=
 =?us-ascii?Q?9rmETYysGrPXG2G1Eht0X55LvqB5Y66PY7FkKuK95fouKSNWB93iLjcFwyjq?=
 =?us-ascii?Q?K81De4Rcl4xI11vlEcZOcjIOCP2eZ2XFG0uzxGFNcQxBKYZDQdEVyH9Gd+SZ?=
 =?us-ascii?Q?6Cj9lomcRfh/nfu2S8DE2i81do5SXW8fhMQ2kQVWHqokz/4DrOWUWODSBU4j?=
 =?us-ascii?Q?h7kHFpL1d+ZVf+sHEkRolKGJ+q9JghpCMTwgtRFZDphvtUL39kCpl1FW4Tax?=
 =?us-ascii?Q?zVvpXE3LhQcMuw/iYJ99Tku0iMDpeNDPrxS1N6dIi8WcbTl1fuyZwPaXuM1m?=
 =?us-ascii?Q?hTm/9Bhz+5KWm8cZKuLirmO4Rc2bhkfI4rhDJbBtzLuXfOAZbUIaNzDz99Fr?=
 =?us-ascii?Q?pplV6ovqaK16FGXcVZAbaVkBegDbJPT8ZM2W5NbVFpLlRR0cd0vRp7kuIPT/?=
 =?us-ascii?Q?7OqTip/DmQe+PiyhT8+MkFwEkbS+/EHpbMfDYgZE6ibTKnWg5imShpzjNCaB?=
 =?us-ascii?Q?GhnThvZbPB/w19PYIf7KpIHJTl3Yi2Sss5wzFaW8?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: F6Qe8qGGimbGo2zjewN3mmfvlDhi3/F6n/Fh5FO7IdxAAzBLEPFMhoPvQprHNnZmE0TRDbG8ATYl0utugENWQ/CUBGpET9Pf5y5S1KMJRKVhSyg01QAmOQbkvuZdFCiJSF4MvTNMnd5CsjnYpRLMZsNpeBBemmF+O4B6AGVoQwxoSHW8r2WGbLoTDlZgcHMtZw4jI7OLtWv1FqH5le03ZQfx8CHVAtFfKJNhq1HXYiSqnRSzSMEaJBRD98PrxvosRCqoA/0xEvOA0EEZGyPcjEQPUg/1zXd11ou0j1jTKHVPFg857UWokMqQojmdq8hDb1uph4OVe34oMOz7BwtTNJ8tYIRGeTbCe2+8ZAKZT8o/66iCYOz1QxaLCbrNcBm2jmhJcAkZNB6lYuRVY2skhX0pRp+fe0Mk8h6idZGsLTA38Gb9OOSs4FEZzQZCKq9XPI+OB1Y7tA2qF2R9Z8zR0PRbNfAFimojd9Ss1fkBuYHVfKdqBrtutlJ9DTaL5jjxt+bUIxQ+HjLnygAcvl33pZI+6/bibTC90CGNS3mL0AI4VVbkPjoqcr1XWIcYntJ4pfwZv/wQpfMugLYdF4f4+P8nYItz1vqsFH75zuUwhuY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32c523b6-c4ad-4e91-923c-08dd8e522366
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 May 2025 17:02:38.9810 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bzm8neJzADB4hwF+iEAiayxhzUGjOVdeOLiA8GaN8vzP2ZlEnaQtqPp6amvbLvTHOEW3usR18POO532EgPKwqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR10MB8160
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-08_05,2025-05-08_02,2025-02-21_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 mlxlogscore=999
 suspectscore=0 adultscore=0 phishscore=0 mlxscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2504070000
 definitions=main-2505080149
X-Authority-Analysis: v=2.4 cv=Zu/tK87G c=1 sm=1 tr=0 ts=681ce3b3 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10
 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8
 a=AVr0AT_0HZbAh6YiPBsA:9
X-Proofpoint-GUID: fSkzIpOero2uBceXFniKOg_UgWcY3hfp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTA4MDE0OSBTYWx0ZWRfX0Tf1rDHr3/1t
 7lrxxjGl1x/hqgPGhR4oHqt94R17BZXv8RkaCBsnWvDsMYb6/7kR2VCENR/hxljC16qEtV98rUM
 C5Qu0Mwv4tFnyCUeSPjlC+i/xaPr9rni4o298NpCAG35Zqp7znW8xmAEIp1oP8Jq3+caMk753GJ
 5nmPmGPeMFkL4hMNugUFIVAaR+u+iAFS+MqNnnqJmODUNnY6oq43qBeD3/W/KQUYQLAn0KceL1I
 Vas0oG6BKxwjTykdOmjcWmxLTAvfxz9kREMKb9jYtlmSoIEvywkl4tpoAYUrrAvLHqrWIMhHnAx
 uRbg9rirGeHNdQsrcv591/He1bT8vXw0S7MctOeq19zxyoUao9iIhmFNrNExd5SQVT7T6enaEZx
 VGL9DQGwImUtZH44YOSI2hcQXfyIPO2O6yBdjP3mxmqyt/gHZyzFYlTThykxIORVCYvDH0uX
X-Proofpoint-ORIG-GUID: fSkzIpOero2uBceXFniKOg_UgWcY3hfp
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, dfirblog@gmail.com,
 eworm@archlinux.org, glin@suse.com, mbenatto@redhat.com, mchang@suse.com,
 meissner@suse.com, tpowa@archlinux.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwuY29tPgoKRG9jdW1lbnQgdGhlIC0t
Y3J5cHRvZGlzay1vbmx5IGFyZ3VtZW50LiBBbHNvLCBkb2N1bWVudCB0aGUKImNyeXB0b2NoZWNr
IiBjb21tYW5kIGludm9rZWQgd2hlbiB0aGF0IGFyZ3VtZW50IGlzIHByb2Nlc3NlZC4KClNpZ25l
ZC1vZmYtYnk6IE1heGltIFN1aGFub3YgPGRmaXJibG9nQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6
IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRl
eGkgfCAyNCArKysrKysrKysrKysrKysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAyMyBpbnNl
cnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9k
b2NzL2dydWIudGV4aQppbmRleCAyYjNkNTM2ZDMuLjQ4NDM4YzJiNiAxMDA2NDQKLS0tIGEvZG9j
cy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTQ0NzUsNiArNDQ3NSw4IEBAIFRo
aXMgbW9kdWxlIHByb3ZpZGVzIGxpYnJhcnkgc3VwcG9ydCBmb3Igd3JpdGluZyB0byBhIHN0b3Jh
Z2UgZGlzay4KIEBub2RlIGRpc2tmaWx0ZXJfbW9kdWxlCiBAc2VjdGlvbiBkaXNrZmlsdGVyCiBU
aGlzIG1vZHVsZSBwcm92aWRlcyBsaWJyYXJ5IHN1cHBvcnQgZm9yIHJlYWRpbmcgYSBkaXNrIFJB
SUQgYXJyYXkuCitJdCBhbHNvIHByb3ZpZGVzIHN1cHBvcnQgZm9yIHRoZSBjb21tYW5kIEBjb21t
YW5ke2NyeXB0b2NoZWNrfS4KK0B4cmVme2NyeXB0b2NoZWNrfSBmb3IgbW9yZSBpbmZvcm1hdGlv
bi4KIAogQG5vZGUgZGl2X21vZHVsZQogQHNlY3Rpb24gZGl2CkBAIC02NDI3LDYgKzY0MjksNyBA
QCB5b3UgZm9yZ2V0IGEgY29tbWFuZCwgeW91IGNhbiBydW4gdGhlIGNvbW1hbmQgQGNvbW1hbmR7
aGVscH0KICogY29uZmlnZmlsZTo6ICAgICAgICAgICAgICAgICAgTG9hZCBhIGNvbmZpZ3VyYXRp
b24gZmlsZQogKiBjcHVpZDo6ICAgICAgICAgICAgICAgICAgICAgICBDaGVjayBmb3IgQ1BVIGZl
YXR1cmVzCiAqIGNyYzo6ICAgICAgICAgICAgICAgICAgICAgICAgIENvbXB1dGUgb3IgY2hlY2sg
Q1JDMzIgY2hlY2tzdW1zCisqIGNyeXB0b2NoZWNrOjogICAgICAgICAgICAgICAgIENoZWNrIGlm
IGEgZGV2aWNlIGlzIGVuY3J5cHRlZAogKiBjcnlwdG9tb3VudDo6ICAgICAgICAgICAgICAgICBN
b3VudCBhIGNyeXB0byBkZXZpY2UKICogY3V0bWVtOjogICAgICAgICAgICAgICAgICAgICAgUmVt
b3ZlIG1lbW9yeSByZWdpb25zCiAqIGRhdGU6OiAgICAgICAgICAgICAgICAgICAgICAgIERpc3Bs
YXkgb3Igc2V0IGN1cnJlbnQgZGF0ZSBhbmQgdGltZQpAQCAtNjczNyw2ICs2NzQwLDE2IEBAIEFs
aWFzIGZvciBAY29kZXtoYXNoc3VtIC0taGFzaCBjcmMzMiBhcmcgQGRvdHN7fX0uIFNlZSBjb21t
YW5kIEBjb21tYW5ke2hhc2hzdW19CiAoQHB4cmVme2hhc2hzdW19KSBmb3IgZnVsbCBkZXNjcmlw
dGlvbi4KIEBlbmQgZGVmZm4KIAorQG5vZGUgY3J5cHRvY2hlY2sKK0BzdWJzZWN0aW9uIGNyeXB0
b2NoZWNrCisKK0BkZWZmbiBDb21tYW5kIGNyeXB0b2NoZWNrIGRldmljZQorQ2hlY2sgaWYgYSBn
aXZlbiBkaXNrZmlsdGVyIGRldmljZSBpcyBiYWNrZWQgYnkgZW5jcnlwdGVkIGRldmljZXMKKyhA
cHhyZWZ7Y3J5cHRvbW91bnR9IGZvciBhZGRpdGlvbmFsIGluZm9ybWF0aW9uKS4KKworVGhlIGNv
bW1hbmQgZXhhbWluZXMgYWxsIGJhY2tpbmcgZGV2aWNlcywgcGh5c2ljYWwgdm9sdW1lcywgb2Yg
YSBzcGVjaWZpZWQKK2xvZ2ljYWwgdm9sdW1lLCBsaWtlIExWTTIsIGFuZCBmYWlscyB3aGVuIGF0
IGxlYXN0IG9uZSBvZiB0aGVtIGlzIHVuZW5jcnlwdGVkLgorQGVuZCBkZWZmbgogCiBAbm9kZSBj
cnlwdG9tb3VudAogQHN1YnNlY3Rpb24gY3J5cHRvbW91bnQKQEAgLTc2NjYsNyArNzY3OSw4IEBA
IHVuYm9vdGFibGUuIEB4cmVme1VzaW5nIGRpZ2l0YWwgc2lnbmF0dXJlc30sIGZvciBtb3JlIGlu
Zm9ybWF0aW9uLgogCiBAZGVmZm4gQ29tbWFuZCBzZWFyY2ggQAogIFtAb3B0aW9uey0tZmlsZX18
QG9wdGlvbnstLWxhYmVsfXxAb3B0aW9uey0tZnMtdXVpZH1dIEAKLSBbQG9wdGlvbnstLXNldH0g
W3Zhcl1dIFtAb3B0aW9uey0tbm8tZmxvcHB5fXxAb3B0aW9uey0tZWZpZGlzay1vbmx5fV0gbmFt
ZQorIFtAb3B0aW9uey0tc2V0fSBbdmFyXV0gW0BvcHRpb257LS1uby1mbG9wcHl9fEBvcHRpb257
LS1lZmlkaXNrLW9ubHl9fEBvcHRpb257LS1jcnlwdG9kaXNrLW9ubHl9XSBACisgbmFtZQogU2Vh
cmNoIGRldmljZXMgYnkgZmlsZSAoQG9wdGlvbnstZn0sIEBvcHRpb257LS1maWxlfSksIGZpbGVz
eXN0ZW0gbGFiZWwKIChAb3B0aW9uey1sfSwgQG9wdGlvbnstLWxhYmVsfSksIG9yIGZpbGVzeXN0
ZW0gVVVJRCAoQG9wdGlvbnstdX0sCiBAb3B0aW9uey0tZnMtdXVpZH0pLgpAQCAtNzY4MSw2ICs3
Njk1LDE0IEBAIGRldmljZXMsIHdoaWNoIGNhbiBiZSBzbG93LgogVGhlIChAb3B0aW9uey0tZWZp
ZGlzay1vbmx5fSkgb3B0aW9uIHByZXZlbnRzIHNlYXJjaGluZyBhbnkgb3RoZXIgZGV2aWNlcyB0
aGVuCiBFRkkgZGlza3MuIFRoaXMgaXMgdHlwaWNhbGx5IHVzZWQgd2hlbiBjaGFpbmxvYWRpbmcg
dG8gbG9jYWwgRUZJIHBhcnRpdGlvbi4KIAorVGhlIChAb3B0aW9uey0tY3J5cHRvZGlzay1vbmx5
fSkgb3B0aW9uIHByZXZlbnRzIHNlYXJjaGluZyBhbnkgZGV2aWNlcyBvdGhlcgordGhhbiBlbmNy
eXB0ZWQgZGlza3MuIFRoaXMgaXMgdHlwaWNhbGx5IHVzZWQgd2hlbiBib290aW5nIGZyb20gYW4g
ZW5jcnlwdGVkCitmaWxlIHN5c3RlbSB0byBlbnN1cmUgdGhhdCBubyBjb2RlIGdldHMgZXhlY3V0
ZWQgZnJvbSBhbiB1bmVuY3J5cHRlZCBkZXZpY2UKK2hhdmluZyB0aGUgc2FtZSBmaWxlc3lzdGVt
IFVVSUQgb3IgbGFiZWwuCisKK1RoaXMgb3B0aW9uIGltcGxpY2l0bHkgaW52b2tlcyB0aGUgY29t
bWFuZCBAY29tbWFuZHtjcnlwdG9jaGVja30sIGlmIGl0IGlzCithdmFpbGFibGUgKEBweHJlZntj
cnlwdG9jaGVja30gZm9yIGFkZGl0aW9uYWwgaW5mb3JtYXRpb24pLgorCiBUaGUgQHNhbXB7c2Vh
cmNoLmZpbGV9LCBAc2FtcHtzZWFyY2guZnNfbGFiZWx9LCBhbmQgQHNhbXB7c2VhcmNoLmZzX3V1
aWR9CiBjb21tYW5kcyBhcmUgYWxpYXNlcyBmb3IgQHNhbXB7c2VhcmNoIC0tZmlsZX0sIEBzYW1w
e3NlYXJjaCAtLWxhYmVsfSwgYW5kCiBAc2FtcHtzZWFyY2ggLS1mcy11dWlkfSByZXNwZWN0aXZl
bHkuCi0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
