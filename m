Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 19B6DC27C79
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 15:12:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJE28-0003ii-3X; Mon, 17 Jun 2024 11:12:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJE25-0003i5-0K
 for grub-devel@gnu.org; Mon, 17 Jun 2024 11:12:34 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJE1y-0004Bb-4i
 for grub-devel@gnu.org; Mon, 17 Jun 2024 11:12:32 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45HEBPSA016015;
 Mon, 17 Jun 2024 15:12:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=bHpdWCvisx8MBHG
 iBrOvXmaYR+/In1h1FubMhkg4pCk=; b=HUqWAtDR/efxQAxYHswRz8FpRgmMtV9
 j5fGjx8K7fBT+NT/OS+YMIRtE8zodyTo9y3k1j2n7w8FZ3jnxmIPTyuKtPzP1KCb
 HMyb9UQDGgF3evcN5XG0uNU7FlknlgPIPLybdackgc8qobTH+8uFsHmmz0EFE0qq
 LuQZ5K+rTDUIdeCrjBQfXxVeBiiv8l5pdK1NqWEitbgP6rtl9JOF7h5HhdFgpyBh
 8XDE3YZtDC4Ix+len4JlOhFVwN7jJp4EWCeNj6/b119OmP2t47ZZYhNvWx2XTAJz
 fPsvMs9wk+dQw8w8SxST1fNl7gtPOli0SEs5f85g08bPA3+aGqSQX0Q==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ys3gsjv1p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 15:12:21 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45HF6BvF007020; Mon, 17 Jun 2024 15:12:20 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2041.outbound.protection.outlook.com [104.47.73.41])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3ytp8d451a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 15:12:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ViEwSy+6SmwA+q0SKGgICd+TPwwgvN2VAXQAqYTnZagpTIZKQtRhixY51lrA4w8nRzxjlwJUNS4LV8klHAJv+FIFGwfxBxCwcHDZ2xhU0KHwHbMt61z1MrllChrtMFyg1tywKOeiRdnVWBugleZ2Lr0WV8uLgQrhfUB6LigtaM3NBM5lnMLtLoiAReyPANF6ALS7H47YaifgyZeD4b3gdnafRsbZHkJiraYAXZfxZFJJvOOE+7yVUvzlRDTxDgOp3Ai86ry/pUXoOz6TUYkN0MdhGJw1Ol4zlRt7tGBbFnoy6wx8wCftYQ09+nE7pqE5pj+Qzxij8lKNzPGjSSxFBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bHpdWCvisx8MBHGiBrOvXmaYR+/In1h1FubMhkg4pCk=;
 b=BWxcDpm+2ugel9ftavkBQsKk7NnkH54x0+S6a4XLidnf+O3TWi3v5AUhId3QlX+a0A+qN1S7P2PEpae6g9dL+qYKZ2+xqSQLUsF8E/G8sjgj6TSPEa4zsHp0zT5t0uii18P2VTyWBVgxso65rGWF16nwNOyKkotx8DsuiBkJQoHiLexmKWnvumrMfQ6y7NUmEul6fCr5W8Rse0wJ37IUmgyW61gdf8WBg1TW4MeEwLGiB9dXbt7kkzB5BbUCwrwV6c449sXwm1q+TkCO0MG7y0J9IEwYnlzEMXqjk6gdn6Z00imDGXioDQTv+iDiC+p67Ots852yyYSbAIDhLttFvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bHpdWCvisx8MBHGiBrOvXmaYR+/In1h1FubMhkg4pCk=;
 b=cmNVw4Gt4/5F9xWyWN43VHAiGCFfMgZodcFERsYHCmUvfmZrRzB6uJVZeaAFVZSKrF6/+Tsbv1az2c259uQ2KxQ//7pPmjeRq3pdWoC08WOVrkRQBvRDk+g2gzYEqnxuHlhGP1h3jaRD1abJtc2DMYetf56WgpuVLrXRR7vQXbM=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by BN0PR10MB5109.namprd10.prod.outlook.com (2603:10b6:408:124::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7677.29; Mon, 17 Jun
 2024 15:12:18 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7677.030; Mon, 17 Jun 2024
 15:12:18 +0000
Date: Mon, 17 Jun 2024 17:12:12 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v17 04/20] libtasn1: changes for grub compatibility
Message-ID: <ZnBSTMHyviMHoRef@tomti.i.net-space.pl>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-5-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20240614064553.21614-5-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0048.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::10) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|BN0PR10MB5109:EE_
X-MS-Office365-Filtering-Correlation-Id: 54baf073-febb-4202-4c3b-08dc8edfe0f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|7416011|376011|1800799021|366013;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?oh/skPNHgWYreQ/IzuJsVd503fK+5MDnwWRbQMPeul6FRUbyXriM8hnSd0gj?=
 =?us-ascii?Q?/RuwqzwPhVjKdIhWfH0a8AB3Hj/zcbJV0yv2kpvbEKrc5UlT0TEyD7aaUVHA?=
 =?us-ascii?Q?xBWuKx/JQH6Bi75CR3F1ThYH8wGx/lVt7EFLbNNvXR36hfyGu5cqMvAwVUCX?=
 =?us-ascii?Q?UY0ZVVJMNM5REroqoTu7DnBlNwYSqS5yB3XEL8cS+tfEUBnwW2rLAi8Q3PLB?=
 =?us-ascii?Q?Zx2vriulwEXUNV9ONhLl5sjrP3fYP5ErelldlNkEg8cpWbK5VFdm9UrzNJJz?=
 =?us-ascii?Q?lesZ68D5qDVQSSzZoF7ICPjD6V2Oxzu+UB2MHCkZiT7+Ex410P6W709b90P6?=
 =?us-ascii?Q?tt2lYtzgUO+39VIDjxRla5W1wuxcGW9I/z076+mujc0ovV6URAbFlx8hscLz?=
 =?us-ascii?Q?KOO1mn4lW6x9RED5ZOhGhvmC4kyEDfE1uiXJq1z8/rLD7qjGfOl/pAl9XkIX?=
 =?us-ascii?Q?u2yt8MBPMJqNYk6Vg08e9FC7j9F47wdKYCrJ2MjvdD2TpjajLWaBywscN0uL?=
 =?us-ascii?Q?XY1Ms0ligH7xaMbJVfz578t8wg7JCw+i/fXqmeeBhdGDU/oik/LFZvum4uDb?=
 =?us-ascii?Q?YO8u4jdJZo305olCbT1/jK7gpr7KrHGCj8mcbDKnArbEKOs8G+TnOrHzXAn3?=
 =?us-ascii?Q?2PWy97NZZDu5xMiznxQ8nr6F1PDaUYC9yO5yWgPMYKK4Mr666zrNAOoPjOUp?=
 =?us-ascii?Q?pxBAV/qmARx3EicmQwiht+H5SNlJdPQSnY21Nzmxgyuwhp/4o58X8ChaJ3jA?=
 =?us-ascii?Q?C6T1kG7JYrU1d6xcgIv9co2h++c90uMQllXkaq1XqkNAIFuxqpUx07Xm2cHx?=
 =?us-ascii?Q?vGvES5tujsu1KlHItPnlgcz+xkv75+11DdqxYibX1uLM7iYRkxXco88pTP83?=
 =?us-ascii?Q?IaUVRusrU0MsFw53/yTLK91iFD3v25+luuQ/sLkQdDqDRI0zfdqVRg76na5B?=
 =?us-ascii?Q?PqFG4mFzLt6LyRtI0wDT0ILNiFlFeKxBBGnikN0I9lSKvNZ2FwqFM++1z3YB?=
 =?us-ascii?Q?YeeI1Mianf+arniL8YcmkQFVCKLw2WlrTphZL3zeJHos/ddq4LVrsXtajs0N?=
 =?us-ascii?Q?wtPvYyJn/MflSc89DvuftqQs8qJ3cSKW4juhUfy7mSbHUCxq3NSu4c6nhOcw?=
 =?us-ascii?Q?g6lWNTzHgmjMxvATuKhxkbSdGvwAI6x5/Mwm2DF16aGzkpOdBdEqVj7gSqb4?=
 =?us-ascii?Q?Ht8GjwqMnLVqC/ycNY2jAHmI6aSeMKFuHMNRMnFYlU59GruWfB6zdGqIG5c+?=
 =?us-ascii?Q?oUPmf80wNK0z17AXvcs+2KJNPoszIU/4wSGXBG2wO+IcpD4P94q9NnMalPSs?=
 =?us-ascii?Q?0wSksYeXkwIPqHG6x6GjhLyV?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(7416011)(376011)(1800799021)(366013); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?l1PAG6OdTJcyCk2d4y0bcfBPnYtlYh1a1OADU3lXNq63In6GcKE9LeywbqsA?=
 =?us-ascii?Q?92W5JGhecTYTEJVg+2Wul4WjQCAOnIA5WPl+dimJhey0rB4WzBnprzDF0vxg?=
 =?us-ascii?Q?QFiwYBTRN9Q7C1oOEN+Alccb8EaCDe+qi3k0O9vXPHXoesBM856iDoMe/7WN?=
 =?us-ascii?Q?xayHZYtOS6YSbVCx1tgWWkxx9tdDivI7T2ZCTs6Fwfqi3N3acjNQ8aLGAfw9?=
 =?us-ascii?Q?tF0p9PAiuvAtf5F4fvWgbWAe26aQEs4e+nT+9NCfvfgcBtUYhQuNV8vW5WPZ?=
 =?us-ascii?Q?4kiUCjaN6FKsQSm8ardF2eiNqwWmlmGJoQvw5M00TOS2HQ9MM+j2+kITYDZJ?=
 =?us-ascii?Q?bHX1VlGpI6pU8R0LQwV5Kgbmeg9iHGQOaGh3/lPjm34FidnlR7hx2O2XnDdH?=
 =?us-ascii?Q?mCl8F6cDcGwooDN840u9VnQkr9L+oC54RjIS/RmeOoL7xraw40yC+EhH8KxN?=
 =?us-ascii?Q?jITNCmzc04dRlbPiF9GlADWiHHnYfT2QquwnB3//bDARWlowiqpH3NCESgEm?=
 =?us-ascii?Q?EHlR5c9Rc3Vkh2oE/DgCiwdhgqJfiokqRBvxJuqrLfjbqYA4k+c4fG8LNPf/?=
 =?us-ascii?Q?TGW339ALUV53UgKUwPSFlXilCoMEMLcbl/zEPqhrgFGR5hXy6Vorr+7lwP5s?=
 =?us-ascii?Q?LCfYepZEfioWN0Cv+lizqkSkRIvxU3jX/q3mHkayq0g7GJpJka/CRcHPcpQH?=
 =?us-ascii?Q?MeHRc8GswvFUUb4Zmg5FU+CHuBKxycu+5nF9QeNA36jQLBJ8vDAnQdrCo5Jy?=
 =?us-ascii?Q?sKJPHHw62tOh1NI1psBGlARmyBP1Xga7ut7eATbxuheA7zsThQYexIYBK6/e?=
 =?us-ascii?Q?Ib+ljByNul459zT1Sm9iBpeQV9MtIAJesLqHfbDbneZZdFRvvEs2amePvKGK?=
 =?us-ascii?Q?zM1fdqgXt4J4u0JtSdDLyQdkDV/73+cPcom7jA/rkI9qXAm9edVdsVRka/sB?=
 =?us-ascii?Q?l8iYI031wyNyqooyOFSDi9VuJLjyoTwN29mo8GyCj2uxBSBeksQxcsVsYXtx?=
 =?us-ascii?Q?sZekgaHV/lC6pz+YR20C95EsKi5nDM4bBclXj4XA2TqFddcroafAeA8hS1fC?=
 =?us-ascii?Q?XgeJLVwGfrYEgacqrly2/NnXg/9glF5tMUaA8V9yrxPlrRc8cuyVIgCeb+qM?=
 =?us-ascii?Q?GPMDCe1vyb9pQukawR4kflL6p2OX9s/ojkm5vylz8bMbX33hSZZGdVjcg/Y1?=
 =?us-ascii?Q?YIQsKA0UH1DsglmCku15f7KQ1c32hSzD9aG4aJCmOA5kPbPdyXbJGsKAFW8B?=
 =?us-ascii?Q?IwuhhrxR6ppF6+YQiF+P1sgm+4B/64D8G/qU6t8HhNtcUZt4oS77P+gGI4hd?=
 =?us-ascii?Q?SXWOJV+Ejrkejcy3hfjQEf3xfGFJY8v14VE3Jr1EaMfFfB8gUBvrLop7i/mX?=
 =?us-ascii?Q?q4moBxt6GEeEgCQbxqaivVDbyvNG2qxzOofcp41AVV+EjXVxVU9B2QaVyYtl?=
 =?us-ascii?Q?S6kjkwxi7zdXZHfDzMTv56Nj7I8k95Zrde/bRA43kPo5wmF2bO3Y1fSLzFBI?=
 =?us-ascii?Q?koohAI5cyiSVCPd53CXmvZDDzsvlLvp9B622eJZ3LaB4WtXDFKqW68joN1Vm?=
 =?us-ascii?Q?XxUjsXmUClD46rtoCWWV6cGVe//kI+HGfMJmlNlW?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: D47lXzRvCO2ZdmraZs2DHIUjSE/7ICQZaJV8XJx2hRqDPbTzbk+d2IG+nnsGC7UyzjqOavV1u9oYXN2oOdtor8V8UR/qmLQ7Jm/zZL5ng2tRSUnfzsFh6NnaI7w5yjimZG1XLoLx6Ij3cZ0MOK9J1pCFYEVYCwsX1EwMoM7xse1pRAxCYaaKzt4oCswlcHp9M6STukYMUfFo1SydxpLdNvRYCRUCrhscomy3ZjrznkHoDltqJ2BDnF0syPhiMcLwbgufEin5uuWwWReIlrTtcy+ghtkl6aqEi44oF3GR/0phuMxvWQ2Sa9SnIpnB8qstkZ4AYKVoh2Sf7EC/3/a2AzUtIjy8QUr1CqMr6B6SCerupvOFO/hS8G/q9P+Hk5qGtMC09TvMpG5EUMfVLyu05nGghN4Rcw9WRjDdzYeguyhuNRvF2iwCfOcwvn5Gi0clOtPvEgp2VHENS/0U2in3H3UFwOwAI+qgaB14sFX967h+2+CmPtcrx7Rz737+qnJj5Swwrm1Oy9P6Jt/C4X7Gcrf6kQQvKc3v//crz8PQrOZo8eb6pZ1nVFUj5XOtnyi+mB3FjLonmI7dQBU8sWn4Cq/PCX88addrkrqHjqq92l0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54baf073-febb-4202-4c3b-08dc8edfe0f4
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Jun 2024 15:12:18.4029 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TWDujchuJ5e/hnviwbYhILBAuDv2O0cpoVSHCB1LgiuyBFXwrIkdzJF/MUM81ySaH54kOPjxtuYlzXtmDdM+zA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5109
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-17_13,2024-06-17_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0
 malwarescore=0 mlxlogscore=642 phishscore=0 bulkscore=0 adultscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2406170116
X-Proofpoint-ORIG-GUID: WSSEmdVqvA7uyZqQ2K56tC4JnfiQXEjn
X-Proofpoint-GUID: WSSEmdVqvA7uyZqQ2K56tC4JnfiQXEjn
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDI6NDU6MzdQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gQmFzZWQgb24gdGhlIHBhdGNoIGZyb20gIkRhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0
PiIKPgo+IERvIGEgZmV3IHRoaW5ncyB0byBtYWtlIGxpYnRhc24xIGNvbXBpbGUgYXMgcGFydCBv
ZiBncnViOgo+Cj4gIC0gcmVtb3ZlIF9hc24xX3N0cmNhdCBhbmQgcmVwbGFjZSBzdHJjYXQgd2l0
aCB0aGUgYm91bmQtY2hlY2tlZAo+ICAgIF9hc24xX3N0cl9jYXQgZXhjZXB0IHRoZSBvbmUgaW5z
aWRlIF9hc24xX3N0cl9jYXQuIFRoYXQgc3RyY2F0IGlzCj4gICAgcmVwbGFjZWQgd2l0aCBzdHJj
cHkuCj4KPiAgLSBhZGp1c3QgaGVhZGVyIHBhdGhzIGluIGxpYnRhc24xLmgKPgo+ICAtIHJlcGxh
Y2UgYSA2NCBiaXQgZGl2aXNpb24gd2l0aCBhIGNhbGwgdG8gZ3J1Yl9kaXZtb2Q2NCwgcHJldmVu
dGluZwo+ICAgIGNyZWF0aW9uIG9mIF9fdWRpdmRpMyBjYWxscyBvbiAzMiBiaXQgcGxhdGZvcm1z
LgoKVGhpcyBwYXRjaCBzaG91bGQgYmUgc3BsaXQgaW50byB0aHJlZSBzZXBhcmF0ZSBwYXRjaGVz
LgoKSSB0aGluayB0aGlzIGFuZCBvdGhlciBsaWJ0YXNuMSBmaXhlcyBzaG91bGQgaGF2ZQoiU2ln
bmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+IiBoZXJlLgoKPiBTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
