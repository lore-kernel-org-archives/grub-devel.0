Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mZwOg-0000Cx-3y
	for mharc-grub-devel@gnu.org; Mon, 11 Oct 2021 10:35:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46056)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mZwOc-00009Z-LL
 for grub-devel@gnu.org; Mon, 11 Oct 2021 10:35:18 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:39232)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mZwOa-0000cY-VC
 for grub-devel@gnu.org; Mon, 11 Oct 2021 10:35:18 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19BET8wj012889; 
 Mon, 11 Oct 2021 14:35:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=inyoxyRDxYQ0TXTHiV85nu+G67elytKvM3V9cVBqojE=;
 b=Furr2UgkFUtqLYwc6cf2uH9rrK8VxkQLu8b5iXz+A3tvs0xY3L/2c6XpegLZcWNDmmiy
 kYT0DQzUAXJ4w2bwXS8+jT07lX+uxkw1/zKnxQloDF9hm1FhdivVchWUc/oQSpJ4CxGm
 Cgbd3qzqjINmxqUgRMcsERG/XorKFKEPfW1RzWG3CSjVjV+0kIUsGWBbY3yANpWZ7ibS
 WHyn+afZ8urlyoyHAkaBW5ga95wNOCbXbYFl7HukmAk5PlFWm2VByjJkfcHtoRQInkao
 9NkcvHRUF3CydTtyP5Frnm1a5Ke3rGPSPg3KIEBxLePa/5tY28c2W06Cmp+RQb1mkBnx rg== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bmq2vg157-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Oct 2021 14:35:14 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19BEQSlA026681;
 Mon, 11 Oct 2021 14:35:14 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2109.outbound.protection.outlook.com [104.47.58.109])
 by aserp3030.oracle.com with ESMTP id 3bkyxq0kkx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Oct 2021 14:35:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=I+7vc+IJisB/k5qx93bA9keeB7m7jsq02aW/ddgbRZxq0mQbwT3cJikHrkLBuMC+Jqw8HlMHz5sJ7UrLlXhFRl3709FWPInlfSoviHFIHH1wfFrruYDdJeI/4UuQ3paAlss/PV+w8eI7Jmms4GyhvTCm4K/WKnuPqkZdwfrLhNQ+tfTScOyYv4hwpTKU9t/XxVUU9xbHAXnyeiwAtRq85G5up7f2Fu+IQHicTOIDzAYC+le/bT8GhphpFbQtR8X/+tvBwo4FmQfpTqM8PVrJdX4Ks/w3wZYJd571cNdE+IjBeVzE1HMevyhutXIUR8ptlPbGkLvMFay6Ynceh9CGig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=inyoxyRDxYQ0TXTHiV85nu+G67elytKvM3V9cVBqojE=;
 b=d15U6pw4OjoXrmUlyrhZ1cQtnsWqUZ6uljv2nMIllkwV8N46jefclnbNIPTXgo35Dk7UdQYXulw6S+ov8CBVqH97XYDHEEHBA6VOE8HArcLyjsgaPXQWP87kN+YSw+e/RSNN1vfeA4rMe2Crd60Rs0JS8u8iPLj/uz2O5In7CcKy0aEWwUwlhXzBGfzO5wqm7Rwt5iGoLDKzEfuvRc9rIHO4NjsoEa1AsogaPqo0W7M6XpNrfwsdslkLktoidVKdq0RxEoY4EL2OS0YF29Jv5V/E205aEVTaVfdZJ/MTjTHnzIy/z5aimPApo7zPV1zUiJXQ/AFX01YiB/OQw2HCNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=inyoxyRDxYQ0TXTHiV85nu+G67elytKvM3V9cVBqojE=;
 b=EgeaQErLI6ow3zRlUU2F+LRvWAywQ3R0/9FcQRK2vrNJVqS4fEPXK1Nj8PxPHVtFboTDdjzHZQei3dgb1pjqbn8VZWuuE+JPqu8sP5jN2G1kejX44t7HaFP07lGgT6Nc9aSBBYo9KRe4am2FxVkgL19BvKV5MWfFVtFnRh860DY=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by CO6PR10MB5442.namprd10.prod.outlook.com (2603:10b6:303:138::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4587.25; Mon, 11 Oct
 2021 14:35:03 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4587.026; Mon, 11 Oct 2021
 14:35:03 +0000
Date: Mon, 11 Oct 2021 16:34:55 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 4/4] tests: Exit with skipped exit code when test not
 performed
Message-ID: <20211011143455.drblyas7eh2sc5wg@tomti.i.net-space.pl>
References: <20211007203327.159098-1-development@efficientek.com>
 <20211007203327.159098-5-development@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211007203327.159098-5-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AS8PR04CA0037.eurprd04.prod.outlook.com
 (2603:10a6:20b:312::12) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8PR04CA0037.eurprd04.prod.outlook.com (2603:10a6:20b:312::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4587.18 via Frontend
 Transport; Mon, 11 Oct 2021 14:35:02 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d89f3944-d74f-4ac1-0cc2-08d98cc45035
X-MS-TrafficTypeDiagnostic: CO6PR10MB5442:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <CO6PR10MB5442FCA2D889E168C1CE2F28E3B59@CO6PR10MB5442.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4714;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: sNZXWD37VxEF+VbmR2yxdjA3updoNu0oFa8kj2wF5nmZuVxsja6+Wdzu7T7Q3DDT4Iet381Ew/5TteKy290mDjqs2WnJSBTT6pxwp0YzRN2E7QNk4DGkeHYZBxoprvF6klU6OYUiW1w1Ol7/uINC7FjDr4xYNeUkgXpor+WZMx/iAtfWI++IApah7twdRU3LdB7ez94AJy2yjR1OHQXCdw59Nz3cEouDAQzAGB3o9RVZ3B5FyHd2SKInqmdlEHCwyBnuLNhAV6u6PJ42dInRVHYsYsJtHxWjd54F0NZoyhPfMsvigxtf9z4F10sLE965hHiYagGMuhuEdt6r6K9oHhNdhGGv5c9uGDaJDUA1u/i8LisMeTrKOq5flN6506xi1Zd0B9zoFXbacxF1VEPQx75udc3sv28HyWS69o+3JU8vdvmRxqCToNBsJIBBKoT1e+nH2zXBZ9Ud6n9iRXCBqizUJuE5hEiVhTlhMuVwN3gmlptSRSITiMW5/y7aFVBMgyOjCx4k2jAWhIbZP3D/8Xb84xwrbI1JwPowtl9Heu0XMvlC1BNXDNe7b9jfTW19nvnBFoKsxT9pMFTeBGWqAjaCRCb0s39RRsLQnOvophlQwXIeesSoR2/DCJLbUQsRPjYdE6fhjvd8HPEY+iSeozaMpi80cZJYDmLqbinh/ohQVsMQDjTz1MC1lPcAuZ4M3CRUuNhKY+P54ACeplfF8g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(9686003)(956004)(38100700002)(316002)(6916009)(55016002)(2906002)(38350700002)(5660300002)(66946007)(8676002)(1076003)(6506007)(86362001)(6666004)(186003)(7696005)(52116002)(8936002)(508600001)(66556008)(66476007)(26005)(4326008)(4744005)(44832011);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NqchFvtACb9sYVSDSHMWzSRA1dIYEG4f9X0eXEY/xYv1v4IhZ4Vp4AnybkDp?=
 =?us-ascii?Q?8SoTppBk5ERIbZTYdRrhbXndryyYYIMdDup9+FK2pc319xQFMRZLTkPwTYUX?=
 =?us-ascii?Q?PNxCGeukFoeazd6fSBKi7rWURwgv8azAVskaX+wifyryUlbz7sngHxIFW79i?=
 =?us-ascii?Q?6LvJSCPONwL+eBGuZQ1UJ16Lj4v0dfnd9oV3xF0U5a/twgLKAxXVNaVdAscb?=
 =?us-ascii?Q?+tx8k7eri9K2+Jdp7D8Ww2b5qmPE7RLypiPsL1Bk/mfBA6fFOJZG9zEchfbf?=
 =?us-ascii?Q?gz4pcSv71elbQ59vR48zewEY7DmqFEbVMbtwW2j1UL5cQVpZ+cLYAREacLp+?=
 =?us-ascii?Q?wnLqWwQb9o1v4eF6l4aTrR/0iAr7gleBUIj7CX/gZ3AgQWYJ+BvP4Ol4nzvp?=
 =?us-ascii?Q?BfS5tEKlGjuBJhoiIB0XuJqWnsWEIWLADiKBhPgBP7jKzbyYVHBZhNdXPAcl?=
 =?us-ascii?Q?toE4InCvcpV8cFwz4NaAVjgAPD+o0fjKo0/J5/NgvCqTJAU9oGQhipQ+eFXI?=
 =?us-ascii?Q?C6ROk5hMNZvB3KH7jXhadwqIm6Fx2SNV5lMxiCpgti8O0kt0J74e6p3Xmd3j?=
 =?us-ascii?Q?F/ObSFGbFJ8mQlSzvZ/W45vA3y1OZISwIaPVgO9gPfGVwx+T+AOu2ELddo6R?=
 =?us-ascii?Q?hxfxwb6WsTxhUIB7A0GDWqEgkReDYKtliJmbXLgHNMzdqMVqtEnngBVLHhs/?=
 =?us-ascii?Q?vHxVmo8VZWC8Z0vzyNdr6k1q3LYXEPRWxrbbOgwagBPrlMOMnY9FCyOR7Rts?=
 =?us-ascii?Q?zpUUR/l/Skb2e0kbjQXtJBs/uKez5yfveJCW4V0oYgcO5jxD7q2+Lz2fRQS3?=
 =?us-ascii?Q?ZFKKz+acwPSahdW6MBZDQaXBzKHgR5uTgo400AQp/WiLstKFs5ogVEvfdIQI?=
 =?us-ascii?Q?SXw6VswsjYv3Ex+3SRVspEXo3uC4l5XIC4DGXe05ul02Ovg17+op+do65xEw?=
 =?us-ascii?Q?UhPI3WPE2UHoV6tfthiwQLdOJ+0lR66qyZddXHuSwQIWPa1pT7Ng8vmJ/TaK?=
 =?us-ascii?Q?dYUdunkHN5xmPYl8mS52aT9ztpBKQQfSuRJpXNLZkBSuAwcLXUJ04B+LNvSz?=
 =?us-ascii?Q?Xt7ck6YwIUExio4KkJ1W5vWySePSzMhcr/K3g+HNDhgkcPRjWtCv1UZT/J6i?=
 =?us-ascii?Q?B+4wt+v3/RcqxxwTsOyIr1Ye0Ma7ixfLYS3+x0EOG5U5RNiPJ3QrprI7Jb70?=
 =?us-ascii?Q?nGqNJsB1J6K9Tn9oR/nyhmm3CYpt9aFcQjS8VUK95J7yvr1DzRrQKgWHn77x?=
 =?us-ascii?Q?JvBfevIyPxapeVAXem6HRqEGO8SA4h7Guhsm4DMh6TKeE+eyhUlW09WsV9cs?=
 =?us-ascii?Q?tYhNIi09sXhL4Bs5egZnGBtt?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d89f3944-d74f-4ac1-0cc2-08d98cc45035
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Oct 2021 14:35:03.7843 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ERtAIWG3p1GIPYTVcBif7gnWXc2/DIZ+9ouZYhThG+PGRSD/hKExjwrt99I6mvuJDTRv9Q20ST7QA3dCT+X89w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5442
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10134
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 suspectscore=0
 mlxlogscore=999 mlxscore=0 bulkscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2109230001
 definitions=main-2110110084
X-Proofpoint-GUID: 8mDsaXcj8Isq9BdOsGSHY_Oxb1Bowx4u
X-Proofpoint-ORIG-GUID: 8mDsaXcj8Isq9BdOsGSHY_Oxb1Bowx4u
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_BL=0.001,
 RCVD_IN_MSPIKE_L3=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 11 Oct 2021 14:35:18 -0000

On Thu, Oct 07, 2021 at 03:33:27PM -0500, Glenn Washburn wrote:
> These tests were not performed and therefore did not pass, nor fail. This
> fixes misleading test exit code where, for instance, the pseries_test will
> pass on i386-pc, which is not a pseries architecture.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

