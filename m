Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pPoON-0003nB-42
	for mharc-grub-devel@gnu.org; Wed, 08 Feb 2023 12:37:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1pPoOL-0003n2-MH
 for grub-devel@gnu.org; Wed, 08 Feb 2023 12:37:57 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1pPoOI-0003Ll-Ma
 for grub-devel@gnu.org; Wed, 08 Feb 2023 12:37:57 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 318H4K7c003120 for <grub-devel@gnu.org>; Wed, 8 Feb 2023 17:37:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=sZtiPLy3U0etzgo+8oCq9w/gy3DIuWhZ0xA1Ga3MjV8=;
 b=kyyFVlVDtVsy6lY5OQLunN9DRDzti9s5utp9Fmg8BIGRTKYK8k2huyj1gX42kTqo8qPZ
 GL31UmXi4Jf2m4VJOpir42RquSYmPyLZJFwJrLle/i8TVWsqklv4LSUkxSeZrVoaCxEs
 74zXsA/Gx1p3SbL/3H8mzYJLhJ1pLykXbupdHJwGDys6nme9L2jZMxn5KyknmtoorMd2
 NlgEL3UvETVSyEuRIF4EKmeTROwmlvIXosJHv115wDraZCxKOTNMIUVco/nbz4r6/9XU
 2rt66EvrKvpxDHafAQywXvkxQL/xTnfryGLbAvTKNzhP+UazmxcKuCMcq7nwR+kvMcJB uQ== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3nhf8a8suw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 08 Feb 2023 17:37:51 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 318GSXrk030832
 for <grub-devel@gnu.org>; Wed, 8 Feb 2023 17:37:50 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2040.outbound.protection.outlook.com [104.47.73.40])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3njrbc1knx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 08 Feb 2023 17:37:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=dvaw9QYeMEnY8o/+bVaeA8rZMU9jYHP9/cgPc5rJELb1Pnroq7l5hm0mxqglLlc1i551wqhfEZ8LjxOt6bWSrToZY+cg7koAU4i3oqdqdZctrUdoYEg+t0611048otIsx+nd3pdfFOgFhLPfRQhUZfAz1rQVAV3ALlpaurXEmv/hLsij2n78Zzw/XMh5Z94sWPxgzyaOIG3TQwJADCfN4Jw641GHn4kmlrgvx02oe6GsKTZxMTcsZt6VXMq2RxYF1ajGblroH64Hd4R5D8hA9Zj2H8PQR7eMK92x4ff1b1gveCaPBpkuxuiDOL1MRoNzHWQZWoubkjTaXqiEJ7Y3gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sZtiPLy3U0etzgo+8oCq9w/gy3DIuWhZ0xA1Ga3MjV8=;
 b=SZ0Y7ekK1NrtkbJtyComZxeQQdTZMY0LvWEbNPZj/uy+CyZkQSFmherTq7oWFONym7PJLt09LWkGWiAu6bberDbE1/eOkg66CULXb8vZLsk9E/4YTKi9/RBjmNldjWsf7XusB9h0nl4ZUA3ig+Hh5GMC6aEY3ziPyyspeD1JAnS1Cky/NpjA+zoVs568XMUr2h96hVsWGGqhbdytXXYjo96aS2Koj6yGRKqYNNTIFprbHjEecLCf9hAB7sCEYCL1FOCUEpFxUppiMc7EuKvunZuGru7vliJQkf9yuxAKdS3PW+jY0kcVCZKxGffzooMg87L7VwLxzx5mq5lSwJe5jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sZtiPLy3U0etzgo+8oCq9w/gy3DIuWhZ0xA1Ga3MjV8=;
 b=S+pk5UTV+Lym600HNMmQy4fXa1erTokRkdNRdCbPFKVCMuAZbTi8NM2fZ8pXRJJQuygi5LrMOvN9/aXqQBRyu9gHcg+Bs++/vSENEcjcpJNzPSXiHlpmroBRWeXweMRYdYhSmGx/JZS3Vl3/Wa/YxNTW4Q5HXokabqePCy1MGhg=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by MN0PR10MB5960.namprd10.prod.outlook.com (2603:10b6:208:3cc::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6086.16; Wed, 8 Feb
 2023 17:37:48 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::e9e1:fbf6:6e3c:fcff]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::e9e1:fbf6:6e3c:fcff%9]) with mapi id 15.20.6086.018; Wed, 8 Feb 2023
 17:37:48 +0000
Date: Wed, 8 Feb 2023 18:37:41 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] net/bootp: Fix unchecked return value
Message-ID: <Y+Pd5cLmPdYxKN63@tomti.i.net-space.pl>
References: <1675462694-25379-1-git-send-email-alec.r.brown@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1675462694-25379-1-git-send-email-alec.r.brown@oracle.com>
X-ClientProxiedBy: BE1P281CA0263.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:86::12) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|MN0PR10MB5960:EE_
X-MS-Office365-Filtering-Correlation-Id: 923009f7-f54e-4e56-70f9-08db09fb316d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: /EDpik2eEJAopuL6KoowdPL2UHO0tGfYYFGbLPULWK+eoEpbLiZ5xRVoXcr7zt9Mca/3L8HCM8V7O3VIgA+YUvAV083Wnk92xwzBmQtoYQLoTpI1Y2/aE7VaWdLBCN3KNBUuK67RUGU1u4MGEt6oVDLALVxAbmAmjDlEBSsOwIEH5gWPKaQgKIWG7VORQkkP1CrP70pNDG3Aa+CSNEnijoHTuBzSvJlpOQ2NYe3ksqGcjrps8gAK2ylMYM65uZN0wZekgTZ7+7uBmGKxRJyI8pdFpCtt1oMjQiko8z87Xw0pEzF+hnR1JD+fl79uRTi6adotJrSvmrp1wi/hnPxswtSjGLYw35lg/fHSkNuPnFb22pg5uKSjNqLqQdXH11R/e5NQvkzSOrmVId/jrVm3Aor5ooLPXZpPH537snqCVqSOpTKrImeqL6g6SPMzZWPtNcpB2YIZys/RBkD2af6DnewKjlU2BXtillWolR/sirbZcu1/D4ANwCF/4v5TmyO43/HNonuYnZeCojNP08T8UQlC/pSWCe/f4FkhekBULE0Arg6lWOG32Dj6AGPqDx9VuAxMKEZ9axS4id0B7l0u9puxGAoynslLvCmyzatcVcDxzirUdtdx6zeudV7snpxuXO9cgvo+m1koWD5PSNzOB4KHWrooP5x/76XfRaczXqBspT5ZtCl8Z5WiIHWPV+in
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(346002)(376002)(136003)(39860400002)(366004)(396003)(451199018)(44832011)(4744005)(26005)(6512007)(9686003)(186003)(38100700002)(6666004)(66946007)(66476007)(66556008)(8936002)(41300700001)(5660300002)(4326008)(8676002)(6862004)(6506007)(6486002)(86362001)(6636002)(316002)(478600001)(2906002)(67856001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7j6VDTqgnd4hxR5hYDZ/Gy1z7VvquLI/Uy8/MqKVYHrlnBp2a5ncJC6YbFVP?=
 =?us-ascii?Q?lejzB+bpu1SAtTazdZcdHUZVIzGCaJrZBw9sRhbobSoap1z4TFXgSU5JOB46?=
 =?us-ascii?Q?vAwhwjIAUB4+r3g3CJg30CTiespcIV1YiT1GGT4kUX1qzsJQMQV76kGqk2Jz?=
 =?us-ascii?Q?ubNknbvwJetYV1oYCFk1CA3CtK1ZT1WCRmRcCtoAVHNoZGmJzM3RwAhZKIHW?=
 =?us-ascii?Q?mXUUswl0arOW9OAwASiAt8syW6m3g3CA6g9YNKc5P2WlyVMK12C1ivFvRncU?=
 =?us-ascii?Q?0KzWuCq8qJ617B7tfVoLemJeeSLxw23Bf37panmhOlcqL31WoRVU0ZAHjyJT?=
 =?us-ascii?Q?EC40hachFxA9cq95vRBw8tCnYUfQDpbhk+erv5a/cjOH6Yat6WAt0LTcwA2k?=
 =?us-ascii?Q?9OHRcBH9mQTPiG6V+RRbC8/08B08AsVBX/uWp3QwkimKDJFnv+iNTBUzOcuf?=
 =?us-ascii?Q?FlYawz4LzXYY8TFic7LC2OIMuaPBvGBz6a6i8iBgsjqw71wSjip3p93fUVj1?=
 =?us-ascii?Q?77KucCr8e0yv2+CD8cbvUKL+pzwPsWDGc8jf4fpIKvhqUqLaAf2uVyXcbR/y?=
 =?us-ascii?Q?dDWWKBIwY1+d2sL1dRXFbij6v619WPFI0m01HnwEMP1XX1/S1xEdo2nPfZty?=
 =?us-ascii?Q?1+RoGvKxY5HXpM2XJ4Ef93j+jHHb8fCAGfpGL9nFEOJMXLGdLd0ApYHvWBhX?=
 =?us-ascii?Q?ImSAjAIKL46nXRidzA8MDh+Y3ok3lx23dLncTMvouTp3Wvr1rB4YixqcHeZ6?=
 =?us-ascii?Q?kNMXNM/jFz6SoQtgpnwiQUeZnaZCd9NcTTsI+tt9rLwS10B+Nr1WsmzulBjB?=
 =?us-ascii?Q?iy6d90i7GAiQZiKFcoFN3feLzfovBYxpZIccTAsBkeHL+4Bj+xFPYj4F0pUp?=
 =?us-ascii?Q?Z+0JEsZV+wUeJ/BfA5lgWhCQY2g747pQAc0/Eq2PCIk5EklSG8Sm9zr6mxNy?=
 =?us-ascii?Q?0QT1ksqDEQPDP4fAOIXFKszoMv6OvZOFy9ke/OvQ/GtXAg9mhGrihx3NSqJS?=
 =?us-ascii?Q?lJ2CVT+/12a04JH/XVZMz3DvBduYS3yShwYoCXfpmnLzhjVzeRCnbk1Mx4Gz?=
 =?us-ascii?Q?jnPuymKUdG2WZaKqbWV6TznqIP0lXLz9LuY3Olgpi9f8ZV8c57mz/S8hfYzi?=
 =?us-ascii?Q?crsZOIWFNAgrlT25zzsNiFHmtaUYA1YUsb8GxqoY2rPac8pWyyw9kbWgo1Ps?=
 =?us-ascii?Q?Xh0ftJqO/c1vQEyi97bq0RKSueNxC4+mTKtft+NPILKuG9jkFAw+kI+6Wr3n?=
 =?us-ascii?Q?Ke88M5ESqwNFcIF1qIql7+BOHM38iRaNE9tbRpxLFjMubDLx+e484+ij+tqA?=
 =?us-ascii?Q?aLvkw4wY2K5g1ilnKN9uYGlQ0ldVshd49MwxQ0gErnUkDFd8FlA8D4ZjCzFS?=
 =?us-ascii?Q?39nUy7dg949aHPF83p0+twmgK4YI8ZXSObJy4nM7Gn5MUU6ajy8ztjp9ohq5?=
 =?us-ascii?Q?+IaMYoeWuhPR/7O0LxztTUqwB8YM2zFYato6aS0W+IbqOtpYUPEbge+p27/d?=
 =?us-ascii?Q?/4vjyx+qZ7uVgbLhmfMr+dR7oFyJs3/4LSTzNcARDUGOJ0Tyh3JDzNl55AW6?=
 =?us-ascii?Q?CKIS4ttB7Ox5jvIWlovhWUNMJD98mhfQLLBhePUnJXnbOMdnyWVAjvZe++GD?=
 =?us-ascii?Q?WQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ttkkQeYbWoqK9r279pkQjQFK7wA2d6ddKzHjsCunQPBIZrigUcEnGIayHDo7zuznfD7nueaRxHb3a0AMJKLxNeiX68KctGievXTah4YWbfG6uZgc5bB9R+HYJANlSIGyxTfxffW+DNDFcDgJz2uFuKQ9Jxwz/UJ9QjHtfAysIj7u0yhC0KAWAHFyn3VMYG6iG/2JHeth+Hy37WNFNWrtQxZspWcDCbbW0z6ajT5ki0/jVU34lUXWySoKpFac3/dBzVrOgM0Yzl+ouFVtHvPGRyhz1oue4o4CmRe/UQouz0jxDMn3R+tHE30k4FyAuneR+lr5Kuv4Pl0/UvfIVV6kY5HaA2vq+EJ6hLDAMzLMn18e/iIJJ/xQjVNJGZ3WYhQtKjqG0pAUaSfD1YJ3PZy9MJhMiEOhPiPWC6F6zN+iXnp7HmI0lKcGTNvj/hyRxPHYY9dtV3h6wWucE/o5XzGTbTTB6J3A2jiieCChPdROMpp46RZuClON12FDbIY+um2K088OwPLagYbQ2V5Bue5H9zdndPTXpOkULlFE1AdvYAtuS7AZpUp8zyrSlqU3Na58QziElKAF8F7yzBIzRzUUAwfIEgBzDWbYdCD9VGqyjmf3KKeEMOenTnit4+T089R5cRdf5jzvcLzJANu6+vBQq+Dig8H8YmDviV6ehRw+907xTGuqLedzkxlFZkciO8BdQ+XfZNbgTOzpnRKeBBLhDEOvp+zI/vzD86AjM4i8yb8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 923009f7-f54e-4e56-70f9-08db09fb316d
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Feb 2023 17:37:48.4702 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P/uXcjMToIUKlLAVRwprRAooAP82uFSSy9Dq4Dr6bCH6VC3Wqdn3Z7eR0s9L84hjpGQZoFucQ6dwTYRINGJhVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR10MB5960
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.930,Hydra:6.0.562,FMLib:17.11.122.1
 definitions=2023-02-08_08,2023-02-08_02,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 mlxscore=0 mlxlogscore=972 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2302080153
X-Proofpoint-ORIG-GUID: -iNoXUclegtVANtDeYBZG9dCQHiqC9xK
X-Proofpoint-GUID: -iNoXUclegtVANtDeYBZG9dCQHiqC9xK
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 08 Feb 2023 17:37:58 -0000

On Fri, Feb 03, 2023 at 05:18:14PM -0500, Alec Brown wrote:
> In the function send_dhcp_packet(), added an error check for the return value of
> grub_netbuff_push().
>
> Fixes: CID 404614
>
> Signed-off-by: Alec Brown <alec.r.brown@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

