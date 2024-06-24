Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09694C2BD09
	for <grub-devel@archiver.kernel.org>; Mon, 24 Jun 2024 15:34:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sLlhH-0007FR-WF; Mon, 24 Jun 2024 11:33:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sLlhF-0007F3-NU
 for grub-devel@gnu.org; Mon, 24 Jun 2024 11:33:33 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sLlhC-000114-Ts
 for grub-devel@gnu.org; Mon, 24 Jun 2024 11:33:33 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45OEtRDh001437
 for <grub-devel@gnu.org>; Mon, 24 Jun 2024 15:33:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:subject:message-id:content-type:mime-version; s=
 corp-2023-11-20; bh=tNd78kz3TyHVY1tU3fUnftn6Mssa+0PNOcT4b7CM8QE=; b=
 l2oi+5NLxbegeyu5gwNHaUMLUOpF7ckaijrG8+sk/VslBkcUuBMH1UlF5d5Ad2hb
 3PdUQbZQOG7we2+LtEbOOcbq7M8xGGa/5Mq+VXvxYY6yg64PoTwUOk/JGz9Wjnbl
 fAgdg3ZKkJ93ULQO3pHdAMRndzzk1rgN/ydPLE9sdC7ifv8My1SJOPdIhjwRIYG0
 ZSG1n2MEi1bBwpsTT2NDVm6+3WbcfAK/C9oEoy52Ww98ksPuH5nO+9+L3c27RgBo
 e0ofC8B4kpjt9kQkcSGgSRBQyKagnZJxZ6N+DADKXVLFFTC8VmcK0xrFPCU2X37+
 RLLmWit0cgyKWVO/5jb1+w==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ywpg92wm7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 24 Jun 2024 15:33:27 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45OF2ga6021591
 for <grub-devel@gnu.org>; Mon, 24 Jun 2024 15:33:25 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2169.outbound.protection.outlook.com [104.47.59.169])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3yxys30x3f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 24 Jun 2024 15:33:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jpcGzYFQPyVzTaYJlg2v53ajBmZdgH2FN2AyWSVIDoyLFphp3oT7AEIftDRYrO7vZDRPRFxn3yUuQHiuytq4T1wMHyOK57r7p9v3bb8eXS4C4Zozoo5yzVDfUg0P6epm5Txyryfzc5sbYrW99fdZERQEVbQb2yKjGLsP2F/un1Fyg06CUpjLprPL1AkosrNzXBspeJ/XS+dsSksPu6aEIn6DKvNncvoO8y6jInSSf8tiomUsTO+SLFK9KwSLxB99qkuzEspRycE0af6BHnPrSkL/VMhShcJe97qiaZ2Za1KPM+xFvhvmdLcYpK5a7NBuymqidePDeHXV85YuoVSZmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tNd78kz3TyHVY1tU3fUnftn6Mssa+0PNOcT4b7CM8QE=;
 b=L0nfDBQOTcqc+IwrE5GP9yVNzauU5TgILv+Uqa4PtkODtchdXllwrm2K9PswxboLy7uPmSaelfsap/84rBXZXpbvxiXNt9fG3m5LNdCILUnxQpYcT5HLsZ8odBrdG/SQ/4Gfm/ws97CrGTDImxNlhDKpPuOzNC2OOI3vcYcJrqldLK/HMEDzuArY/2LPwrh+55Oi7CtL9G4gPoLo/aNmMV7MhBm/en3SdlMaTft5pW+NfN1QH9NEww5ZM6za3/yNWD6ivXkz/bj30DfErriT2Pv1xz2F35gCwwghTTHXl/zH6VwTIU9Sj5aY+ynGws4KY4CL4OknjjgAeKw5+2xDhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tNd78kz3TyHVY1tU3fUnftn6Mssa+0PNOcT4b7CM8QE=;
 b=sso4pYpqOvXJ+/SwupxAPlag/N8ZMaPXIOj+njQcWUukGpp9yYwBaJMrfVd9T0qQkfolyWpKtOL0Id5BnfDGDkLpB/cULoKmc3kFhm/slRpQVfvnjHzmhBBJwfZVaiqd5FZnj00AvF/MJZhapuluxzk4E6ChVw34U6HDzVzO2qs=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by PH7PR10MB6082.namprd10.prod.outlook.com (2603:10b6:510:1fa::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7698.29; Mon, 24 Jun
 2024 15:33:12 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7698.025; Mon, 24 Jun 2024
 15:33:12 +0000
Date: Mon, 24 Jun 2024 17:33:04 +0200
To: grub-devel@gnu.org
Subject: [ANNOUNCEMENT] Linux Plumbers Conference - Systems Boot and Security
 Microconference
Message-ID: <ZnmRsBcE2C7O4Xmc@tomti.i.net-space.pl>
Content-Disposition: inline
X-ClientProxiedBy: WA2P291CA0011.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::23) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|PH7PR10MB6082:EE_
X-MS-Office365-Filtering-Correlation-Id: b17451e7-a88d-4a97-011f-08dc9462f518
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|376011|366013|1800799021;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?orkl2x0haLBMUWx2cV/XCb64pNxazpPc7JSYHqTDjUkU3+4vB/0NaIujk3wp?=
 =?us-ascii?Q?q+PL9dOg5WkbgJ62/IELHv6fVMJurOIR+fMT4CN6F6GxcmYki4vr4OrHlnc9?=
 =?us-ascii?Q?JYTFEAz7jhTI9RptlP6qjJ/QZmZbJDLrsuvQzGUQgNKk/uW0QiZvOI8jNoyk?=
 =?us-ascii?Q?7vy49suKYgClNlPKsvriyeage1h9l4zHfi20AGuvO4q8oP+YBqfwFQ4ogMoD?=
 =?us-ascii?Q?q8aLrQfUvHK6tvgyRBISMX996RBOEESZMDqjEGMYb+hZ3YcmVwvBbBOoF3oc?=
 =?us-ascii?Q?2rnWmmkhh0RpxeXowv/GBNKGmdx14JoeaA8en9vnWvjIhsczBch5bIKcXAqH?=
 =?us-ascii?Q?12K5rSwnBxna5dld+hzbunveOODQXl0JS2Ie+2r94yLvMwZU8tHVFwzn/SRU?=
 =?us-ascii?Q?fxRPiA7h15eNby/yzd5fvgBSltFbqU7zt0s2JmSQxSVoX5oimYuPWsoSIeQ8?=
 =?us-ascii?Q?BfeIPFqECBCBjWRHoYDGN9P5HHkp6aBoO8PV8ygpbAk+8xMZHvnYBaSECYJQ?=
 =?us-ascii?Q?a0tScgyuq8R8tHohWKMP68optRNYR1sam9i10HRQG1nKDCg/Fpv1m5F3ZABT?=
 =?us-ascii?Q?JLL1upj9Mq4eFQpTDoo35WHW5Z/Y5h3K/SGx5ap2g1eUH108c+rioNn5licX?=
 =?us-ascii?Q?eH5wTgS3IN1mM9WXuUipdoVtPC2ts7RBqRwOKqgXEFZ++Leggh5VptR09Bwi?=
 =?us-ascii?Q?00h+Xh8D1ghAbB0ja/cgyNVsawsY9YPBp5M8tIJhlGgTAcWLNOJObaAO1f1X?=
 =?us-ascii?Q?EGi1vIRdVgqjcWqFs1gtjhTJGUIxziK+j6YALcg9G7H/aMRw18OJFWWZqixR?=
 =?us-ascii?Q?laJEzqxHs9bi+hRe3oHTZkZzrGpXkHWuKAK0JpB3rfzPngBL3f2vxVc4lBOv?=
 =?us-ascii?Q?+3ICoETHRgaeWv83Z3hJo6h6QxnxUP+Sb6o1qj+OC4Q6ktwNoU3adprF9wOB?=
 =?us-ascii?Q?EMsmZHupY3BbFmE1AwG2Yo2ajoPIr7mJ745DPKZ6qe5T0ilzUwrfqxjPmIS/?=
 =?us-ascii?Q?wznCEY9pm8boeaXBUCZl495JAyp7mOmcjKdHpUAoQnawPS1uAFB2vcZGq+9O?=
 =?us-ascii?Q?m0yNcXsbCJlTVvhXe2Rrb7APvELdWjaAlLTDbN+as0de6pMJd85Id/1WfWx+?=
 =?us-ascii?Q?bbc4FRwi4NdvqbVinkPhADbzXdtIgoVhcXYQEAAlqapUHNnipbEnX6XC5Wxj?=
 =?us-ascii?Q?A8QWvFeoThs2V/2wn0AvdawuUizSLVbN2Zzydm4M+SFFmnMMDognz97g3oYo?=
 =?us-ascii?Q?8uOa9olLn7Y8N0VErx/4?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(376011)(366013)(1800799021); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2B51h7LF84yxR5xcQcIs7ij99bNCLoSwTlULPjfyaGCCoskyNNm+TNKCdUWV?=
 =?us-ascii?Q?gTQ/wH5vRA9WMz/UTNDhz6cc80+eTsLyg+KxRr9j6l2yNb04L6WPWjryVPYR?=
 =?us-ascii?Q?I6Xo4ccKpUnOLxs9zuGJzFrj5seMBAQqfuqPaaQlT9ka04Tdg/AHnQMEiuDP?=
 =?us-ascii?Q?bvavcNUG0e0hi+58eHQg/0qp33RwkL4FLp+Ie0XYwFXOz7fV1zJF1p45LpZt?=
 =?us-ascii?Q?3t8YMiVbuiVfF++ZLgcWvNysvfJ37wMVN+9zF9kzBXMLTrjQrEADKIwy3bTU?=
 =?us-ascii?Q?T6tDkORpTwtw6dSiFpBTZK95gDHt0G17a5/jk++wkj3FRI97cxtz4aAi7oPD?=
 =?us-ascii?Q?pXPZWN8W3+EnHJ2sflgI7JGdy7/OgF6UJmF9QdsN+fTQsFl5BcNNDrnhlQb2?=
 =?us-ascii?Q?0/95SfznJU8IZT1QtmWmizywlTrOBUqEdhOPtulZSDG6tDs1CpNTCmAg+La4?=
 =?us-ascii?Q?OQIK3lO6/m76t9gwl2GEfCdPgGGbFn/LPjW8wlZFquUKeH70M9pZ0/fCLE4T?=
 =?us-ascii?Q?VW+zKYOjhqLvFiQ6A5fT88UBpbDq7XAymDqUIsmbOi2kZynzvKGpjbuYAiDs?=
 =?us-ascii?Q?1fuI41bQMy0lbk7sLt+XohLOTyCRRk0gfr3EYSjesWwf3gz1FWJrbr5ONWqJ?=
 =?us-ascii?Q?AtgMQa9KRCg2+4ptuW+/M9eRl/DLZ4dQ0lb8kwy37/GdG+D+iqkB+TR4u7kz?=
 =?us-ascii?Q?xAnbIKjB8CsE9cIsdvhw2nuypOjw/yqJZNFBdGgKXXshwwH0QNcpoeoN3xjR?=
 =?us-ascii?Q?lSAosWfpUP6qwmzjhI5e39RvuOoxULMeiSuHqjzC7FblTV+0kjc3x3/oZKfv?=
 =?us-ascii?Q?GEcuPdOv0wef4iBFfIrRnCvlrzYA9B9MSDI8HK9UjmUCE8Y9kPIpgMFeOuJ4?=
 =?us-ascii?Q?mpaCUTjJ/oJj+n6PlPDOSse3aZhGbLjk0dbhvjSzb4GJr6lgGd6WZWBu3N+3?=
 =?us-ascii?Q?JZd3MQXwzKt1UewVsLXZbh+M70Vj+ydH+we29nXanMAYKoZ214vKXfnbeixr?=
 =?us-ascii?Q?WV4wsnRv/T/l4GTWv8M6Py09UErUQ6fAfHnQ2mk8HARqrDFDsKsX/q0j7De0?=
 =?us-ascii?Q?1AErPxZPQS+IGj7hGBYmJhpWyd/AcRg1j0qily5jx8OpsfL/9kuh8i2m6byp?=
 =?us-ascii?Q?njCkFDUipJLeR0UY+a/Z1wK5hisPVPlQcAKo4DAuBqMr6HsQzWoXk/Pq5BZ3?=
 =?us-ascii?Q?9Tlwf4AsKNni6yCDXtnLDQNuGWGisiOODwLGHQPgrR2TOd3v3VkNITClT1MS?=
 =?us-ascii?Q?pu8pRjpeGHus+s2qC7i28Mc2lYtZLcCrhZRKeUVH+WyiHDY07kt1CeYhRIi6?=
 =?us-ascii?Q?V1+R3DAIkFEhx2ozNRTwKrIKCYaVAEnpV06iEpqUGtdyWvfBMgDse19G9LgO?=
 =?us-ascii?Q?hY4P/3iNzWGBZOdywopZI8XIMsgSY8z6wRR+c78p3n2D7Jc5hRLgnvEAK48m?=
 =?us-ascii?Q?Rs1i0tc1zMr97cQ5QUWuH5TnaJWFAlj5Hm3u5dSQumANsnJBnEV2vbo8Ob/W?=
 =?us-ascii?Q?rJHzJHoEvnUDB9vLj6mHF0SCIqyJo6ypMy8UFJqTQ6wYuUQVFoOQY1s9Zf2F?=
 =?us-ascii?Q?jgi9Onb+NYr5eVmGuKgE0IzhmjVXRciirv+zXt6/?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: BUYIxh+eiEqQ1WGnjbriQRdrOKRpNTrl5Q5wQ+W3QqKtocJlF+oGMlejzq4J7p7pmW9bvO/vMS+qEfTkx1+EpJ5oZuUy1lBPyb+otem1a1Mo/qzEK6f0XVMFvO1Fcg0l9SKZuqm/z6e3faV/mx/1kNn7WuaP/yMMui5KRNBQ5lG61eN7ftRHAhuaeVW8EDHcrbpD9YvCciM2LYalkHImBatKeKygCPwO2W1P9GjQg6KotA8dEjacQdwQsPD2xsGb0auMW9dcZY0R2FdlqikrEBrN3z2oVxreKoQtk4WMfYNmUsCKdhhjUJkm3ybX6yrr5enoWhudVg+SxUkkJy3ieTSRooGAraqp/7qrn23TnvQuncVIvjAXmFmSUxqMf/TNrd3oygX+oCWks+fnpINitroeBJSIrtIhVOZZJl6IPP8wqc56mwUO6hnBKgTELT9F1XAMdm/WJDEp3Q6T2kRQonz5yPlNWVyz578+Ei2wugegOXbFv4NYO2Rh2wF/OtV3HswvuZZC4LJj3TCNaNFI8cKdgdVi+c432a4IZI7DzBytp2jfLviyLHIYJKMpFRn/QzW+MGMMZWFQe8e45ts90uXFvC9lJd3kyUmwbC51hi0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b17451e7-a88d-4a97-011f-08dc9462f518
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Jun 2024 15:33:12.1313 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bF6w9NxsE0tZl8vUagoxJFK+Oee7yd0uZezmBB9u6gaaxM0nzDXybM/Y8DjEyWfnpq0kHa/0BDrIrc784LZksg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6082
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-24_12,2024-06-24_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 suspectscore=0
 bulkscore=0 phishscore=0 spamscore=0 malwarescore=0 mlxlogscore=699
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2406180000
 definitions=main-2406240125
X-Proofpoint-ORIG-GUID: orWE4_i7dAQ4HfqnMEINQfNo2wHE3h5-
X-Proofpoint-GUID: orWE4_i7dAQ4HfqnMEINQfNo2wHE3h5-
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

SGkgYWxsLAoKSSBoYXZlIGdyZWF0IHBsZWFzdXJlIG9mIGluZm9ybWluZyB5b3UgdGhhdCB0aGUg
Y2FsbCBmb3IgcHJvcG9zYWxzIGlzIG9wZW4gZm9yClN5c3RlbXMgQm9vdCBhbmQgU2VjdXJpdHkg
TWljcm9jb25mZXJlbmNlIFsxXSB3aGljaCBpcyBhIHBhcnQgb2YgTGludXggUGx1bWJlcnMKQ29u
ZmVyZW5jZSBbMl0uIFRoZSBjb25mZXJlbmNlIHdpbGwgYmUgaGVsZCBpbiBWaWVubmEsIEF1c3Ry
aWEgYmV0d2VlbiAxOHRoIGFuZAoyMHRoIG9mIFNlcHRlbWJlci4KCklmIHlvdSB3YW50IHRvIGRp
c2N1c3Mgd2l0aCB1cyB5b3VyIHByb2plY3QsIGlkZWEsIGV0Yy4gcGxlYXNlIHBvc3QgeW91cgpw
cm9wb3NhbCBhdCBDZlAgcGFnZSBbM10gYW5kIGRvIG5vdCBmb3JnZXQgdG8gc2V0IFRyYWNrIHRv
ICJTeXN0ZW1zIEJvb3QgYW5kClNlY3VyaXR5IE1DIi4gVGhlIENmUCBjbG9zZXMgb24gSnVseSAx
NHRoLgoKSWYgeW91IGhhdmUgYW55IHF1ZXN0aW9ucywgcGxlYXNlIGRyb3AgbWUgYSBsaW5lLgoK
RGFuaWVsCgpbMV0gaHR0cHM6Ly9scGMuZXZlbnRzL2V2ZW50LzE4L2NvbnRyaWJ1dGlvbnMvMTY3
Ni8KWzJdIGh0dHBzOi8vbHBjLmV2ZW50cy8KWzNdIGh0dHBzOi8vbHBjLmV2ZW50cy9ldmVudC8x
OC9hYnN0cmFjdHMvCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
