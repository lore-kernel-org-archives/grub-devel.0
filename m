Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD35BC282D3
	for <grub-devel@archiver.kernel.org>; Tue,  4 Mar 2025 12:58:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tpRqH-000408-Vl; Tue, 04 Mar 2025 07:57:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tpRqD-0003rd-Ng
 for grub-devel@gnu.org; Tue, 04 Mar 2025 07:57:45 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tpRqA-0002TU-G0
 for grub-devel@gnu.org; Tue, 04 Mar 2025 07:57:45 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 524Caxva013498;
 Tue, 4 Mar 2025 12:57:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=CeUrydCm+fQJnbRGwA
 4GD2V1c7Wdz8oev73bRFtuLRc=; b=DF60UG98vR6bPlqrijfXI7aHSE0ZB7bEPA
 JeDPPOkUCC/kFurHb4QNJ262lkr0fCm/arGDiLKVAc0JGkaZVJS8jZv4v32TPJZV
 zpXQBsr33Vckbw4H1kRT1rDFUE1gN8F3wpSA8ahCfz7vKkEEmREBDaX9CF3Xea+6
 1RsVxhTxw+8ZoKFfiv77CbH8e5+7G5aFjf66PNaw7K9LzOeZGhTyVsjdBp0HTA/5
 Lh+vh3kEIcsog4bBdqFTaBcquuqLCRBPuGFiLTlXf/O2VTj5+6FMe8toOpZezPE+
 Da/AzVCifKOrNkAQjhJLvFK/hVCaii68SBmkEiDks4a4BMWFuH7g==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 453u9qd5bj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 04 Mar 2025 12:57:29 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 524C8Avh019851; Tue, 4 Mar 2025 12:57:29 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2040.outbound.protection.outlook.com [104.47.58.40])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 453rpa4hjf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 04 Mar 2025 12:57:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YTo3YRcqI12e5DzIDSuVZuHm8MPUXvRr9MJXwzavFaxgawQJ1cNMCna0SUNJMw/sH/r89ciiqaKgx7jD/m/OUzv+unKNuwfCVa71cFE8oiaa6V+6oZc/8BwbAx9c4Xz6VVfOabcobO/H4gGtrLcnGa8JiWO4FwDSdUl7686kEzirIjCVjBKgpKytANXM+6EIPNIwZ/dNqIUopzqFF2DiJPXiAU2oPAV3JWQzzAFfv/f++zp00yby6sqdtVmKfK8UPP7g91pr5nexPgpc9AbbIXya6/7hr50OpE0/AGpPKWgrfL6k+aFJ8N9qmUH0uFzUiEkb6f3FI9TyibqVeoIKQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CeUrydCm+fQJnbRGwA4GD2V1c7Wdz8oev73bRFtuLRc=;
 b=Q+arBcYLTC444pitekM19BFUOXYrjGpuVbWvWCHfies4G5lNEnus72sYXZFXfop+U5osT/HImjCekw0G3Q09gcgT+flWMpj+lT8qOCKuJV88jubkCA9gn0FgCKdu7Rgv/fPmsBUBnsV8nIOD0XJYC+k6Hlc00VuwEIOpaY1+2ftviTvB4CE4KWDYbx2tRdQyWipTPaa3Cbagy18tDU58b7upBSmrwk9dQLxPqmGxfSm+zTTkxKUBFEwUhoeM07QS2r1VRrozAPh9Jvl4uhnPt08bHs+etoVGkVjjBdXazJ4K6PcB8KDCXZr40mLQRo0HCVO7zyLM7weemPqIh1W17Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CeUrydCm+fQJnbRGwA4GD2V1c7Wdz8oev73bRFtuLRc=;
 b=pfVd0oiVGUBqsnFfNZg9X6dpkKixH4aAcpmS3faWeGU176MKjkkI+f5MvYvx6W5rsoANTeOENMtnUasVqzUBvikB9FRZNL5XDsFCuo+KC2pW8hM9gOa/NH++ERBjhe93f+GN2ihxAOHpqLvKou4fqlJsvcrRx6PVkm+Bentl9fk=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB4614.namprd10.prod.outlook.com (2603:10b6:510:42::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8511.16; Tue, 4 Mar
 2025 12:57:26 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8489.028; Tue, 4 Mar 2025
 12:57:20 +0000
Date: Tue, 4 Mar 2025 13:57:11 +0100
To: Christian Hesse <list@eworm.de>
Subject: Re: [SECURITY PATCH 00/73] GRUB2 vulnerabilities - 2025/02/18
Message-ID: <Z8b4p0w8nlWE1zPN@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250221110654.29b597c1@leda.eworm.net>
 <Z7yDi8feZKYOQexq@tomti.i.net-space.pl>
 <20250227110344.45e8320b@leda.eworm.net>
 <Z8GysaoIHU1BrYxF@tomti.i.net-space.pl>
 <20250303085545.6a82d9d2@leda.eworm.net>
Content-Disposition: inline
In-Reply-To: <20250303085545.6a82d9d2@leda.eworm.net>
X-ClientProxiedBy: WA0P291CA0017.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::16) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB4614:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a75edb1-c135-4b7a-cc98-08dd5b1c1993
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?s5zpYYgVHb9wurApoT3+zTx4oqWiuPw491pNvbIKHCBTNR9wsGNhc8HJJBlu?=
 =?us-ascii?Q?caDyGAzrOYrflUvWKp6AtiZC2rcSz1Qwgqmxcxthc/FKdgCnhnmZxY8TntgO?=
 =?us-ascii?Q?ex7UfqIK/DwwLo8N9H2nc5PZwVfQMO5Ja6x3SrA9W9yLDCEdRfaqdiA6xhz4?=
 =?us-ascii?Q?AtXxncnPdh4GalUF4uyD209vylj5ALmDcpmKBWmWU+I+Mx+rrfgx0gEzSB9I?=
 =?us-ascii?Q?4hlid3oRgYj3mWFwsPZbzPZPx1tPNv1g2RFPfTJIafoqlUFeDHKybG4YFHjN?=
 =?us-ascii?Q?7XaTIJY3DpcHFypx0Ed5dmxyArZZoe0RWxkpyzHlUeAgXg+Na6SrzLk5kNj9?=
 =?us-ascii?Q?Dt5sTXv3yl4XFw3pdbQBBBGcB/+qdvp31SOap6Cx9O9w0k2BsjL/REI3LX02?=
 =?us-ascii?Q?fOfsd732sqDpdXWQey1cOWdBcNUW+if990b/RvjKz0THiGmlJx5ER9EMmRzk?=
 =?us-ascii?Q?z+vwBQYDVKLB+0MuHb+phWX1K7jh5aPXYY2ehcP0BkVxWsfuswG+9WPNcokx?=
 =?us-ascii?Q?czCaLDX59MgkvQBRz3MApEsAdQQ+W+hU+s+1EVR9N9ovoddQ/ldtENmdc0Z9?=
 =?us-ascii?Q?h6KolH8Bgcemn6DbBjDVnfraxf+oy6VFs/r1GsoPs1OCOOIUQTy3a3rn8ui+?=
 =?us-ascii?Q?CNUXN/GMPnJJ64S58IZ+QNQ8rzwIpWEOEvLg9hneuAK7JuolKBrDSbXAselg?=
 =?us-ascii?Q?0RxQ+GnaM4+IoAF8/MJIIxJOO2xn/eBNLoxsoYcXMqt08eiAiP7n1+GU/vtm?=
 =?us-ascii?Q?9qPzcjGStgIBXF7oDjUfKhzGD5DW9J2Gs6Dx6koBIEVQrAGGVTYouybQGYmI?=
 =?us-ascii?Q?FOMu/B3vOGqMJNjVXt0CfYW8yxikJp+yaZl+7+MAX0nGtS/IomSiQ3CwTUqC?=
 =?us-ascii?Q?OX7i/ye6iVnyFCVspfECqIrA+mOshLgEnmqvoIY+M6Ad2jdn3TcbyqoWKG1m?=
 =?us-ascii?Q?atZ37qO7NOLpc+XRmgmZUXBT27xRtXFLgX/OTaQskZK3GwTWAUpSM1yhxX4y?=
 =?us-ascii?Q?o0fgMuzC3qw9H0wCtyTgSPHPb+XaqtvyF4Q4fyuBcLj15H1Vv5pPfOAfYe3w?=
 =?us-ascii?Q?hcbD6qylppLi3kQRDxvjOd09BSlcdOQnL26NGuOrNMTXLviLgM9Zn7MXjvfC?=
 =?us-ascii?Q?uVkSAyCdPxXQT/I9V1DDlxuSz61AcqsskcaO/PJo14loGg7IgeNe2tf6i4Lt?=
 =?us-ascii?Q?Oio4uWq2D/iJvwKgt6iv8LG8D0FVLsUnL2f/FELClmXMdKAT+YuH/epUOs6z?=
 =?us-ascii?Q?IKyrCEBia1b3flwLVOMYdxVht3zY6BwvZ7+O7vuBFYRLP9nahKMEM3XXGiaU?=
 =?us-ascii?Q?Ndl+c8jOjEj5aT25GDvTNueuXDewchjIOKN512AjgRKGaBlMWVzPhS4tDjjA?=
 =?us-ascii?Q?i719TfYKhij/bdAjz6A78vYJvFGt?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Q+iHbuerqCOxtQuGtfehswljg7Lj5a5FQUHeWqZZ8xrRLHJJk2EtniLqstFy?=
 =?us-ascii?Q?g4jAdRTpuak5JgV6hGcyDXg9xUZ+L8Tdv1QBHIMSUZx19zkUIoCPYhlVffiV?=
 =?us-ascii?Q?yM6+KfcFNcyr3VD4KGaat61VBkormsQGCO3BRtB2z1iGXDDUlAlrVAfv8eps?=
 =?us-ascii?Q?ZimDkv0EuBy0ulFFZi7M8Ka7+PGfisEUvHrQylYxM/ShSo7Maj0ZBlcZpop1?=
 =?us-ascii?Q?DIQ8RCZ3NJDhryus3/mdM9AnW1W4IB4bNMCcW4fWr/EkPvHNSHG4mkCAoLi0?=
 =?us-ascii?Q?/aFqlit2X7vJBVRXwYDebUqrZ7kin0GzXAW+udX+SdzRSQ3Kg5JEZYe26pla?=
 =?us-ascii?Q?6RbU1LO25gpxTvcodzwLCPqpMBCZIIxZ8qoW2ai0NupBPpa511O7MNY4IrOa?=
 =?us-ascii?Q?mVQFRDh5yfqn4fcfeAkwRdH8qwAj8mYqPz4s1gevu0ErhBOy7b/XfRGmT3Qb?=
 =?us-ascii?Q?t9Mmfcegtyeaxv+OwbXDNPl/b9TbJaTMInzc2mQjvqY9GANpS9tqwyfmM+/+?=
 =?us-ascii?Q?mSm3Ise5ouNIBBr5UTqbGJddAaHmbo4qHJAT2bEdbMwp+IN9YtJHIB9dTZt3?=
 =?us-ascii?Q?ejgbIwj/i0p5fZwY1lhBSed4S54Nz4sC8DMmpt4mAXwh4nwlujcizQL99o8Z?=
 =?us-ascii?Q?R2mKnSWB2RMdQevj5GrXFmsJ36vBavcwCKdE/+b00wh0e+ZBP0M62Y7wsHxt?=
 =?us-ascii?Q?OUo2nfrIS4kBB84NDWz5nSq1UY94TeqNk5bdC0FsyeRReZUj5ROGu2XWtG0Z?=
 =?us-ascii?Q?5sJazVfeqO6krqkpVyG9//ZVTDdl0Np4BlR0jGFH2ro76XRrP7mDyHeodFFr?=
 =?us-ascii?Q?JtFUpZBPPBaUp6mbUD6ut2GfkT5FEC8ZQp0+He1sxTheSCFWtwRgZ8JJOP5n?=
 =?us-ascii?Q?QlX5sk8VnHdodsPTEACBedG0B4F1B5fAueJPjNaPr1BLZFrruSkCEoyHLUwW?=
 =?us-ascii?Q?s9P08ind222EvcIOHWWPVfQS/i1JZoQ7LloOOMQ/iiH0DMRS2szHrVCl11wf?=
 =?us-ascii?Q?/IZOxA5QXmDo9XD1DMSXeXuzoO31uM6MATrz0+uaAzpJ+kCunVCihJU97E6O?=
 =?us-ascii?Q?HvI2N1xq0i82T27+zZC1FeSwLNrXwDVCOixe7B3N0fuCLbx3mJSAoGlAS0en?=
 =?us-ascii?Q?DDNgemxOzHQM3yPrvU3a3SNAn+aFY7Smrvxi3LFRFg+1OgQ/uZWzjp3c0/Y6?=
 =?us-ascii?Q?ffHDAdb9iYE5L33cQFqdyyowv9/232IO0YB81TJ0DFhnPJNDPabyxm238ZXK?=
 =?us-ascii?Q?RE8vvF7APMxzp8T/0NuNvI/Pr21bi7fuuBe/mnnC3642DP/Cc5/DMG/5KpuG?=
 =?us-ascii?Q?cG/VuksaMZr8Qb/kGmpvcmG4KZQ8MxZbrgFoKAz4fSNf6Vt0V4R+CKt+jas1?=
 =?us-ascii?Q?/i5isFH90m22PcUohXR+RRs23v3a0E6kvH/LvFTeIbNiLaMSAWP1mYuI+ekw?=
 =?us-ascii?Q?iiNx6T/WCiLvsGPr2P5p6Qlm4dfVplQmAvEbQTe5fZ+SAUWpKtI0IjxROR7G?=
 =?us-ascii?Q?1cEBlVBpBNTpeTuG9+aIVFOArd/AIXNxxTlKGGN4nLo8qjszavuse/mfm+FI?=
 =?us-ascii?Q?loJp4vsb+gvA6ImGMo2B3sTxafAvI7SRtoPW+qke?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 3PpIM/XOzWHuQQQmQL5UlxbGzdUKUgAu8eqSTq0ImeYq7/9lKXDL9kxIHT+CQwHTv7eUCqXUM1Ox1RTpmDlUHqZjTcgnPUJzlSN5mGooi7moTRdiw/eIW2GC0OOKTFXLlTUGkxskmNe1DgzKymhzNZroWQrHYWUDULxUQ+gy3yAFOo3aM5QCEdLSCt+/SqKL2Ou8el/Q6qgFShVe1i9uNF5/PS7ZbW1w3r37tYlhF5hIG/4C5oOrGLHsrMO0SZfjHqAwBMQsDN80voRstY0OIuinOcHGF3gMy/J5dhgYeWknj3dhtiv2YvXvWla644quG67EbjeiXZNwijUiywfVYZrFluBJ7JSvn+xxQwgoVeiRDsiCndlZm2ZStVQjaq4P/hN7lhmo5gL88SmSFQHgfMf8dJjyRVHOUpMFaXEdF4qLZNG4Aurk/f0X1eyn+0KKzPVi7kuKlah2ZnCT4nXYN8MJ1ly5B8q2pT/NI+GWCbBokvqoTgWRYgLWGfu7KPpVtQddAPb95fUoWlLoJ4M5VO5wYdIkLcXwYMZirzdi4K0xxNonOt6GBy3/q9qNa4rB70LrYXxcNCHJSaQPmdRfIMqk/fTyjyPZKyRDc410XnQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a75edb1-c135-4b7a-cc98-08dd5b1c1993
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Mar 2025 12:57:20.6300 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R9ZKKwmNB1W2pYhVbSKrHT7tOQFVVv2uc7Rlw0DIU/TAmfgp7vWzyQ7pTye532YcOql51RlMKeQDcuagTfpARA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4614
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-04_05,2025-03-03_04,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 suspectscore=0 phishscore=0
 adultscore=0 mlxlogscore=820 malwarescore=0 spamscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502100000
 definitions=main-2503040106
X-Proofpoint-ORIG-GUID: wwEELxKihL7KPkkZibV1OGsj3L9yUm0X
X-Proofpoint-GUID: wwEELxKihL7KPkkZibV1OGsj3L9yUm0X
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 alec.r.brown@oracle.com, b@horn.uk, dja@axtens.net, jan.setjeeilers@oracle.com,
 jonathanbaror@gmail.com, lidong.chen@oracle.com, mbenatto@redhat.com,
 mchang@suse.com, nils@langius.de, ross.philipson@oracle.com,
 tpowa@archlinux.org, eworm@archlinux.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBNYXIgMDMsIDIwMjUgYXQgMDg6NTU6NDVBTSArMDEwMCwgQ2hyaXN0aWFuIEhlc3Nl
IHdyb3RlOgo+IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+IG9uIEZyaSwg
MjAyNS8wMi8yOCAxMzo1NzoKPiA+IE9uIFRodSwgRmViIDI3LCAyMDI1IGF0IDExOjAzOjQ0QU0g
KzAxMDAsIENocmlzdGlhbiBIZXNzZSB3cm90ZToKPiA+ID4gRGFuaWVsIEtpcGVyIHZpYSBHcnVi
LWRldmVsIDxncnViLWRldmVsQGdudS5vcmc+IG9uIE1vbiwgMjAyNS8wMi8yNAo+ID4gPiAxNToz
NDoKPiA+ID4gPiA+IFsuLi5dCj4gPiA+ID4gPiBUaGUgY3VycmVudCBzaXR1YXRpb24gaXMganVz
dCBpbnNhbmUuCj4gPiA+ID4KPiA+ID4gPiBJIGNhbiB1bmRlcnN0YW5kIHlvdXIgZnJ1c3RyYXRp
b24gYnV0IEkgYW0gYWZyYWlkIHdlIGFyZSBub3QgYWJsZSB0byBkbwo+ID4gPiA+IG11Y2ggYWJv
dXQgaXQgYXQgdGhpcyBwb2ludC4gU29ycnkuLi4gV2UgaGF2ZSBwcm9ibGVtcyB3aXRoIGZpbmRp
bmcKPiA+ID4gPiBwZW9wbGUgZG9pbmcgc2VjdXJpdHkgcGF0Y2hlcywgZm9yd2FyZCBwb3J0aW5n
LCByZXZpZXdzLCB0ZXN0cywgZXRjLgo+ID4gPiA+IFNvLCBzaW1wbHkgd2UgZG8gbm90IGhhdmUg
cmVzb3VyY2VzIHRvIG1haW50YWluIHBvaW50IHJlbGVhc2VzIGVpdGhlci4KPiA+ID4gPiBUaG91
Z2ggaWYgc29tZWJvZHkgd2FudHMgc3RlcCB1cCBhbmQgbWFrZSBpdCBJIGFtIGhhcHB5IHdpdGgg
dGhhdC4uLgo+ID4gPgo+ID4gPiBXZWxsLCB0aGF0IGlzLi4uIHVuZm9ydHVuYXRlLgo+ID4gPiBC
dXQgSSBjYW4gdW5kZXJzdGFuZCB0aGF0LCBteSB0aW1lIGlzIGxpbWl0ZWQgYXMgd2VsbC4KPiA+
ID4KPiA+ID4gQW55d2F5Li4uIEFueSBjaGFuY2UgZm9yIGJldHRlciBjb21tdW5pY2F0aW9uPyBX
b3VsZCBiZSBuaWNlIHRvIGhhdmUKPiA+ID4gaW5mb3JtYXRpb24gYW5kIGFjY2VzcyB0byB0aGUg
Y2hhbmdlcyBpbiBhZHZhbmNlICh1bmRlciBlbWJhcmdvKS4gVGhhdAo+ID4gPiB3YXkgd2UgY291
bGQgYXQgbGVhc3QgdGVzdCBhbmQgZXZhbHVhdGlvbiB3aXRob3V0IHByZXNzdXJlIGJlZm9yZSBw
dXNoaW5nCj4gPiA+IGFueXRoaW5nLgo+ID4KPiA+IFN1cmUgdGhpbmchIFdobyBpcyBHUlVCIHNl
Y3VyaXR5IGNvbnRhY3QgZm9yIEFyY2g/IENvdWxkIHlvdSBzaGFyZQo+ID4gaGlzL2hlciBQR1Ag
a2V5IGp1c3QgaW4gY2FzZT8KPgo+IFRoZSBwYWNrYWdlIHBhZ2UgWzBdIGxpc3RzIFRvYmlhcyBb
MV0gYW5kIG1lIFsyXSBhcyBtYWludGFpbmVyLiBUaGUgb2ZmaWNpYWwKPiBtYWlsIGFkZHJlc3Nl
cyBhbG9uZ3NpZGUgdGhlIGtleXMgYXJlIGxpbmtlZCBpbiBvdXQgcHJvZmlsZS4gSXMgdGhhdCBm
aW5lIGFuZAo+IHJlYXNvbmFibGUgdHJ1c3R3b3J0aHkgZm9yIHlvdT8KClRoYXQgaXMgT0suIFRo
YW5rIHlvdSEKCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
