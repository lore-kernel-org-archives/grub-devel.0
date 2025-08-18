Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AEF99CA0EE4
	for <grub-devel@archiver.kernel.org>; Mon, 18 Aug 2025 14:53:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uo1Ec-0000OP-5p; Mon, 18 Aug 2025 10:53:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uo1Ea-0000OE-A5
 for grub-devel@gnu.org; Mon, 18 Aug 2025 10:53:16 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uo1EY-0007nM-Cs
 for grub-devel@gnu.org; Mon, 18 Aug 2025 10:53:16 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57IEliXi007498;
 Mon, 18 Aug 2025 14:52:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=dup8kmQA/npHRJI9nd
 Hdetd9Q4O01fnzyk+IQu5/s1k=; b=b0+dXnbcABc5Xzip3MbobiHOEbl6gLQoF5
 6mEd88BKdV34fu87VuFdBPKLpVehTSG7X2c1Ac/h1eKAgyzWVr8JIaIKaDZZ1EBu
 +dtCe1duJ1FNYajWiAW8j1PxemBJgyIYEIJeqVLrwG3DqtyN3CAtoJJilMoWDNTN
 tFhib7lL0GR7YqHX8U7YpvwWyrz6zZx6HqUvW1WWek8kOczQzwKvy/dmIHCUkUCE
 1jlKajt6QKQdS3lZDk59gmaFt1kEjmhKFem5OMe0u604Wif55rZn19BtVAAf5EHi
 tg0wlR1Sc88GkSu2VCfc2BcYz9jmoI+ZVTrxb8+LCdsX4EMpR75w==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48jgs5ka5p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 18 Aug 2025 14:52:54 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57IDLtfw036829; Mon, 18 Aug 2025 14:52:53 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12on2066.outbound.protection.outlook.com [40.107.237.66])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 48jge9km6x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 18 Aug 2025 14:52:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BhPmB0Au39Nfw4JeL1AZwRKEhKox1BPV14p1Zi0LNvW9etos2Bz7hKn1fBLkJamGB9cwD/WzGWGHrhSYZkU3EyVPLpnSE1PzGUm2LSiRj1CeLoGwCEfSzuKE5IjT2D7pH2+UdDdTY79QuxEgC4XHxQ0JVPUcO26dyunCEU0nGZU4/5yB0uEkmCmmdznlVRYF29I6PT9DhNav4BGUCdT3r2X0gvVZi72PKEGGdZqBWWcziAsyS1hRCljdSNVnmk1o6SBRFtJar9xdQJZ7WQ6XP8mD9TaXc6RsBXp7VVJxntJy2/qeufq12iq/uQCjl35m3f7hZFjZdaROtQIsqbvyEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dup8kmQA/npHRJI9ndHdetd9Q4O01fnzyk+IQu5/s1k=;
 b=oJE6Q+dCeRBMX6PDcVVsY9W2BOooZgg7hVA+K1F91Li4z12U2SVSbRybHIo6aXsdK0CQvxIWEWqOH4QZEIQkYvi89e4g1K8koykYvyJ6OLEeeXofcY/Jq8OTUjtEbu6QpAd36n1/BK+xl7WIhxzoPfUJaw5VBiKK7mgFtYSo2n1/IswYp2jMbIN7ZbO7IDeaHXnlKSJejqEKGr6f6/YeGlkDOvAjdT21IIMpziF2vCAfZTqdql++m4nabeQ3eXXUB62VYdnOHY2ZylvUvrCRSeFz209RLIO3TbGRcVoM0gY2WGqSMMrtWO1wGMz9ACI/FZCDwl1QJEEkgk81LddwcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dup8kmQA/npHRJI9ndHdetd9Q4O01fnzyk+IQu5/s1k=;
 b=oPtMR5+L/RyOpJiYIBrmFPtkL/fMFPYTug9RCiLdz796v+eHUWnYuDFZMw5bCqLCHdZR5NZ6ASjyU+phbzllzJ0oU+V5b+KPQsqr3GWN3gbK+fL2m7Ricy5Zk98Gnp4RzdNSWbwVpduyTHLcEJw1Z8pI9GYr4aKGtB+NlI8D5PM=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by PH0PR10MB6434.namprd10.prod.outlook.com (2603:10b6:510:21c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9031.24; Mon, 18 Aug
 2025 14:52:50 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Mon, 18 Aug 2025
 14:52:50 +0000
Date: Mon, 18 Aug 2025 16:52:44 +0200
To: Alec Brown <alec.r.brown@oracle.com>
Subject: Re: [PATCH v6 0/5] Add commands to load BLS and UKI files
Message-ID: <aKM+PCavN+fhTiTw@tomti.i.net-space.pl>
References: <20250812034536.1785163-1-alec.r.brown@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250812034536.1785163-1-alec.r.brown@oracle.com>
X-ClientProxiedBy: WA1P291CA0002.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::26) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|PH0PR10MB6434:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c6e5f15-6120-4053-b576-08ddde66e6d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?deItPCwpPg1g4xDLjzeszjm28aZfQ5Sr7wT4KXFXoLFEKpNRDrCo+nQkBvU2?=
 =?us-ascii?Q?t6XFowdZHQZ0k70mg86M509YMgr/7aTdtC/a1ND9i+p42DaITuiRHbPT3afZ?=
 =?us-ascii?Q?TCIo42i2DQmbgEVgKSGWkz3Q9Bgm2w+zG2N+1YFcwJR7DtnUlPk09t1UuKso?=
 =?us-ascii?Q?+IWHDpAuujQisRpHKsYha4P4LT/hAnWYmLeEIGMJeDTj4SDR+Ds1gHNJn5EJ?=
 =?us-ascii?Q?tSD7i9QuD4gcKA+kyA1FRHfDJIS71X2yFlxWB+1Fc8Hl0LCCjXaGSq6Fipn3?=
 =?us-ascii?Q?8thYdrcSXWc/OB5jrJ2QWHIc+wxsaDSBzDW/iT+vZ2U4kGR5Osd5i6vlnANL?=
 =?us-ascii?Q?sPMAnE8BDI9iveS3IFpG5KM3eFGA1LbKt8scskGD2mB4GNzwa9M55wrbttcN?=
 =?us-ascii?Q?pVxkIp0I/Sd4B5NalXyBssdvPcJruITzokFMVBKkdpnoLf0ik42d0c4PI19W?=
 =?us-ascii?Q?DJXuIrxbhLvP0fxQWsQHDhcTWzM8eUpm4h5RZN15H0JKEXIdflI99Z8ishlQ?=
 =?us-ascii?Q?AcnhsyMviW48YDo+mlithM6BScyFbyWP4q2dA2bsCgcnMbySXmqy71leSigA?=
 =?us-ascii?Q?C9ErmhhtN02ArRuIhCrAsCX7hd5BQE3bNj6cCzM6vwuWiPk/meilmWFep2ez?=
 =?us-ascii?Q?lMfFYKLz0NscdrEsFH5I3cy2E7l5HS/uMaxCiyxqgGEV0Q1RnRBrJWcAO3qW?=
 =?us-ascii?Q?nsWVr0RBAW4NmG3V9GHXUJg7KbXP4ox9y8ri8Sh454oxQ0lsPj/nidARYRaF?=
 =?us-ascii?Q?87EnLNsrvcIVdYnv/woi0XMWD3zCctkIcDXCZeMQLuuHem6LRhDEOK2zYnEL?=
 =?us-ascii?Q?YnL9SpSZSBehpBB0jaVsIr9N1OI03CUWonQiVKUgfSxW3R8qcJrnM0Cg3YwW?=
 =?us-ascii?Q?Y8BcvQmlWc6NS/VXk+AY01/0inKCdtCQGBMbxfSIShSdYYCnA7Rfg5HPs9to?=
 =?us-ascii?Q?dtwXJiTF68SoErPc/AHHXR4gF4zIIyootveyoG59StR4JhHa20dMfunCWvw4?=
 =?us-ascii?Q?7OJSDttifj6H2QNDs4q3FPorOp9/bMLd+Q1pIqnJHcKNK9nqJ+EmpbZAhLQY?=
 =?us-ascii?Q?H78/mgR/utZ9fTZ3t+bF9v1bmGjPtbZL4TSkch/KKSx6wfIsswSBeE8glBDF?=
 =?us-ascii?Q?nqANVMUjIOI0Ib4CXMp5nQKO6VtLf/TrqMqa/KU6kEaF3lGJGapVWBwwvJe9?=
 =?us-ascii?Q?hUYF4UbQ1qPIuBW7a89Qq5d23TxlLyuNR5sgrODHOpPWLrnmvtorFWh5Rjfa?=
 =?us-ascii?Q?0RRQL6xL2ot+mgmbOs6JlJOvahDMN8ubkkMb5A3Cwo9BwWhrlVn3chKANHA5?=
 =?us-ascii?Q?bQWSCEfT9Mfjx7P6cCEjq+XDMx5Btbd4GFkE0ZoaqRruIj3ZH72l1Z0/54ds?=
 =?us-ascii?Q?JUHZvunLvp3XpSGz1lU7G4IQOfB53REcuVRKbeT9zEXG63Ch6OT7jM0fJ7j/?=
 =?us-ascii?Q?Yu7/fVRiCz4=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Nyjj3cB5Ec0Tj53uRxSvrA/MMXCQPuGYqRGczuQS3MDZgQS9JH2ss7cdfIag?=
 =?us-ascii?Q?fSNt8G14GQ6Qhc4MvZgEvf/jnkXr0714ET+GZS0il93/K2P2sx5G9wVNlHxs?=
 =?us-ascii?Q?iAvj2p9EX1Mb0kpltzrFyhpO836ZwRdtHNRxAxmgahPLgAOTiog3rXoe0ktE?=
 =?us-ascii?Q?F7e5pyo9N5+JixJp6d+dMk38lSMnSx9+Tjbf+9UkLueLNLCsa0dgbyGEb7c9?=
 =?us-ascii?Q?Q5vCzReli1Lr3/V9oe4tPn0qjFfjtfAE67cFFDi8TeYIPjMzHWyo2CWmFOYi?=
 =?us-ascii?Q?sEDZWwJpMwxJn8L1NolnVvAcUEIw7uNLM0N6MjNvOJmH4jTFAHaCjS5ZineU?=
 =?us-ascii?Q?z6scZP3OBPrvZUrc8WOdfcpdCGAQzI5ULSmNJZTuwFkfgv/R35nOo5X2obPo?=
 =?us-ascii?Q?YXRVjLzanKUrM+77AvmFElmgAAfHXd7XpVLdkO/NhkATn9Uv6RGC1/3zE2UX?=
 =?us-ascii?Q?dGm8Jr5hFKUHXXn5zOXExFAb7lez3GE9bmZwtTd+VedEaA/alA0TGUm1ZKG0?=
 =?us-ascii?Q?D238pdhb1kbCO4FnaCJYfPf8eglmkuBrH+T8oDzWa7s4ftxcvPRm9Pri0ugP?=
 =?us-ascii?Q?wYdO4wqlP8GjwYdzQke2lLbWphq2H6ppqMhgJR7iFsjwWse3dfeAaU3L3fIv?=
 =?us-ascii?Q?eFyOAUhhLpdt2Ijnp9lU8whdnuFJ1vCGBvdJlgW/AZ76r9kMUGvZx2u7RBNB?=
 =?us-ascii?Q?M8kxh2kUx/2PCVTH9Y7lk7MKJiLeaXZzW8Iw12tRAKuhFSa1UXtGD1WbsJRA?=
 =?us-ascii?Q?GCuF4F16LWgPDgamMhRb2O1z91ul725yJi7DzD3kIS4XnT80ZfkVByClfNYm?=
 =?us-ascii?Q?WdxpAz5l+nWNqV7sosKGZwQGHvM3MkSnRaWZqz0z7vlY2mxt425+45RUD8TN?=
 =?us-ascii?Q?S+pt4hL72zs058XKDubnwUCX484vOfHKmOK35atuyY7wAtm5Dc6YrVQb/1Nu?=
 =?us-ascii?Q?NESa6QvYL6AfuzLUaF4lIpo2ECEYpbIsb4iOa3elZ5B6Y90cQg1xe9oa6G97?=
 =?us-ascii?Q?oz6KjLD0D4xbAY5gL5Z/mp+RthMNV5DN6FqMuJUemIXlHdWz6PTcGXUcsxol?=
 =?us-ascii?Q?jO5pJ2H+H2X0CcvbIf/bRIB6VGbLoVsg0KTEiTCJKASxaLcc0sh+vLoMHs2U?=
 =?us-ascii?Q?6YtbnZgYlOAFj9d8VenzO0Hp7WiA/oCSZoB3mCREaoGIplT0jer6FksNZce3?=
 =?us-ascii?Q?l3+9gfDEoeAX9Y+9XJicNO/HApqHQDHUe/oLYQ4xzcPEx5tphJyN40RB+rLC?=
 =?us-ascii?Q?rDuTxNCbYKW3bR4gbsuepLsLRqBuueElInhg5NmH7rhLnVPCzT+6/tYB2KTw?=
 =?us-ascii?Q?nC332eC94i/4e/e3ZezfYzb2fMTviEvEeZ8HdMvj6K7iPhdRX0AU7dyXehRk?=
 =?us-ascii?Q?1SlMCSnkRXqcOebFdRXhhxs6cXec39ZfbxCLIfoXafh1EUVJDLlT/tyLj+53?=
 =?us-ascii?Q?fkzFBs09jxLuhOR2DvY/jfw7FCrSPgkeRX5v2HfahRssQg8U1H/y0xljAB2/?=
 =?us-ascii?Q?Mtjm8bB1NkUWEqpLqmKhLCeVed6eMtY/BetY9Az/9IHEmvLj8DZ14SdTiZZK?=
 =?us-ascii?Q?Aivy8oGUa+nQ6+Kswycty4DcJmmBoKTWy2Yqs+fz?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: wFeOJp+zZGxVaYBJE1eGLBJ2ruQ5V9PdCmPebJHub1MjQxz6Y0S7Pdu4Y+bsiCyIP6FfrhI5R/yRv3iXMfo2mqBWxIG3eMScz2XOxJBqq21R7m5CmItEr+4FpdmAI5DOZcVVipDVpcYQCq+WWSupkTzRBLeFHZhwbXkjxJvLRXBrWJ1SCUJEtT0g+fkfjebNjEw9vcZ+z8DPt0Gbp92Ya5cmFrQxIfXj5pk10t4cPyb8U8CHv7EWiALlRxL0uswvHZ3GX0JH5uYg6DPcTPLnnTYKCZmXw2zfoixzOayT8EC5WXJTXXK/1x+z6+vZNNzr+cd8weB+XQHqtR7tdZUjyXDokKwi2AGmKhBjEdgSNHnzPvJGQMTMv4PZkS5LLOiiQqzSj7W8FOyTfnCHzCTTAO3eferWI4L5AL2cVUWbPlqCmo7DBcj+nLID4khlnzobtkDq11qlHKt4/k5oeuoRdTOm7YnU3Dd0vHZ1aflIRVdjT/SPByIy93kVu0dk6/JKhpkTnnEItU0mgHQni3z3heF42WsTjCGiG9NpBS8zW7cKZ7cAm93z8309vHADO37d3N0u6DECr9Q0pFmzhtNP1SCa7qdZDfTSyITZuHdC7SQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c6e5f15-6120-4053-b576-08ddde66e6d5
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Aug 2025 14:52:49.9776 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yZIk9dzoXIRiG7+ULzBUuni7EXib7LaXcT1DLweEWmRvZLXAeleIk5Nch8jT7idWGHn4CMw6FOvimDDMyl1KUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB6434
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-18_05,2025-08-14_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 suspectscore=0
 adultscore=0 bulkscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2507300000
 definitions=main-2508180140
X-Authority-Analysis: v=2.4 cv=DLiP4zNb c=1 sm=1 tr=0 ts=68a33e46 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=GFzliBtgm5WrQs35JYkA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODE4MDE0MCBTYWx0ZWRfX4W4PXlRvuT50
 g4JC8EEL3v/Fmm2wfkDR9vcJvPgufuP7mBKbP1JRhVyXhkgQwyZ6usEoJWu6Ha3u4KR7RIx2zcZ
 W8WQIBU04Hup+99/cM7xRC/4bBbSaQh9cz7BrsIt+KmR4TvZrepqEElCKbzQN7NXXB+JyCr1dtR
 XmOZcmkC342hjpXjLdOChsRYq5rRD0VPAL5iDiJ9cxHOhsEeLSqcuxA6YVUeOI3/5ALmKcZqsiD
 bcpw7ePIuuwt8kgdZjyU7Fe5/OghFGq7KHBqIN5l5SDEvQqWputCFnj0LzqdbDmcKwib6weE+sH
 BwwvHTWmBABcIJA4/4FfH0YK2RcjXP0imZUGBfgI2/YykEd5aEc/7Vk1WNXVxOifK39cBemaieG
 AbLeD/sqMY4dAxI3QueHpHdzV0uigmNHmNJrn04tp56tPxgASnRsP0Gz1uOpyda2CE/1g1Bi
X-Proofpoint-ORIG-GUID: D_QlQUp7jsDGRvHU9qwfZoRSqKRLstTn
X-Proofpoint-GUID: D_QlQUp7jsDGRvHU9qwfZoRSqKRLstTn
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 christopher.obbard@linaro.org, jan.setjeeilers@oracle.com,
 mate.kukri@canonical.com, pjones@redhat.com, lsandova@redhat.com,
 mlewando@redhat.com, ross.philipson@oracle.com, 93sam@debian.org,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBBdWcgMTIsIDIwMjUgYXQgMDM6NDU6MzFBTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiB2NjoKPiAtIERvY3VtZW50ZWQgYmxzdWtpX3NhdmVfZGVmYXVsdCBlbnZpcm9ubWVudGFs
IHZhcmlhYmxlLgo+IC0gQ29tbWVudGVkIG9uIGFydGlmaWNpYWwgbGltaXRzLgo+IC0gQWRkZWQg
YWRkaXRpb25hbCBpZmRlZnMgZm9yIHRoZSBFRkkgcGxhdGZvcm1zLgo+IC0gRml4ZWQgdmFyaW91
cyBuaXRzLgo+Cj4gVGhpcyBwYXRjaCBzZXQgaXMgaW50cm9kdWNpbmcgQm9vdExvYWRlclNwZWMg
c3VwcG9ydCB0byB1cHN0cmVhbSBHUlVCIGZyb20KPiBGZWRvcmEgR1JVQi4gSSd2ZSBhbHNvIGFk
ZGVkIGEgdWtpIGNvbW1hbmQgdG8gbG9hZCBVbmlmaWVkIEtlcm5lbCBJbWFnZXMgc2luY2UKPiBp
dCBzaGFyZXMgc2ltaWxhciBjb2RlIHRvIGxvYWRpbmcgQkxTIGNvbmZpZyBmaWxlcy4KPgo+IEFs
ZWMgQnJvd24KPgo+IEFsZWMgQnJvd24gKDMpOgo+ICAgICAgIGtlcm4vbWlzYzogSW1wbGVtZW50
IGdydWJfc3RydG9rKCkKPiAgICAgICB1dGlsL21pc2MuYzogQ2hhbmdlIG9mZnNldCB0eXBlIGZv
ciBncnViX3V0aWxfd3JpdGVfaW1hZ2VfYXQoKQo+ICAgICAgIGJsc3VraTogQWRkIHVraSBjb21t
YW5kIHRvIGxvYWQgVW5pZmllZCBLZXJuZWwgSW1hZ2UgZW50cmllcwo+Cj4gUGV0ZXIgSm9uZXMg
KDEpOgo+ICAgICAgIGJsc3VraTogQWRkIGJsc2NmZyBjb21tYW5kIHRvIHBhcnNlIEJvb3QgTG9h
ZGVyIFNwZWNpZmljYXRpb24gc25pcHBldHMKPgo+IFJvYmJpZSBIYXJ3b29kICgxKToKPiAgICAg
ICBibHN1a2k6IENoZWNrIGZvciBtb3VudGVkIC9ib290IGluIGVtdQoKRm9yIGFsbCBwYXRjaGVz
IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPi4uLgoK
QWxlYywgUm9iYmllIGFuZCBQZXRlciwgdGhhbmsgeW91IGZvciBkb2luZyB0aGlzIHdvcmshCgpE
YW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
