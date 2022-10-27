Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oo0jK-0001y7-U3
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2022 07:07:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1oo0jI-0001OB-Ky
 for grub-devel@gnu.org; Thu, 27 Oct 2022 07:07:20 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1oo0jG-0006o7-7o
 for grub-devel@gnu.org; Thu, 27 Oct 2022 07:07:20 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 29R918Uw020269
 for <grub-devel@gnu.org>; Thu, 27 Oct 2022 11:07:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=An45AIiLENfHPBgtIRkkh5MUlC9AroTFRCmN5coJelo=;
 b=zaiwxYDHMVq/+R2Y0M7MzpVV+yXfnZLnx43dndqwbcM7kMwWsVQNVLkKZE65GJALlBQn
 yLDDkplHP+efHl9gClnqrtlghZMHXa5AI247OLouAOz/iB5a9Ihi9OimCWI3+IlELY25
 1xbYZNPZNS9J8DaenQEFqzxaP8jDfZMmMVIy0EayBbDGQFCk/TqUxzhCE7PM8gQapeC2
 hjhz69DQhEx2x/gj9r7CdzBb+ZYAitdy+oj8nHCe10ii+xJvVex8NTuPZd2U52B0J/lJ
 3E/sH1YTJcx5XOqIqridklJg14dy/1ZV22GGhK8zjqZbwBkDcvlWWmPhAy3QXuLtQvKP Ng== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kfax7sm73-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 27 Oct 2022 11:07:13 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 29R7dUG0009411
 for <grub-devel@gnu.org>; Thu, 27 Oct 2022 11:07:12 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2106.outbound.protection.outlook.com [104.47.70.106])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3kfageurv3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 27 Oct 2022 11:07:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=SH6jtn688ndxVJfD0SsRTnl3OoI0SUXWSTubrfY/O4thgGc1XIaThrL5uOAcdgXoGxLJXbflPSSOsD/aaGrKBP/J+H4Yw03MjptqOjk7F79nsco5xVDovK0FHRigoV/yNw/4qeHicIRqnJRuFIiJhb2thPAoAJ4QD1zrNE/bWHBBSeFFXY0J307xtmzzJccjtlwugRwB/YR94VE0xf3iuM/Yhxn0VwaR7ufyOyqsL2fkropscbr/nEPHvVcSuuI5o5qd0j0FTgqefZ8wiKD1JS77GYzlycgEGThXuiHgIk3D1Pqgpnwnyoicz601XhDcOqAoZT5eKqPuWztQKnrwtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=An45AIiLENfHPBgtIRkkh5MUlC9AroTFRCmN5coJelo=;
 b=TyvZwE+tCwOsdKp1EgjbCf4+Jm2AKG6/MeTi3NZUpuh5ANlbPcd+rhoXhojDU+HlfiaXBtOJjMj8z1LDa1k1juAUuhW9YDlWVCTBh3dP/XHAgQx5huodKvfTuLoskc0NK8ILjmJprQq8PDmsfYZpfaC2+BQ57O2miM8Mer2S71viiOPS+dSuOtFGvfueJrqok9ijlTRiP1hF7p1MQ8haWNioezp77xWGxHEEJoS5e9/7vrYAAw1pQm4AMJb8lltlUN1ETTv9Fgfk8dPwpdWBJPyaDPYmoMYMpLPmnCNT1XPdhsz8Wt1ExqrVUwZU72bHt3PGrjer9np112GzcinBNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=An45AIiLENfHPBgtIRkkh5MUlC9AroTFRCmN5coJelo=;
 b=h0RIo89mYu64zPefGvVMfN360K1HjKFKNRbEm2KRxcfyyfRrOTTQbKW0r+g6AdyjQp+4PPwmOtB56mAIBUGw/b5yN4t23iuIAvLZpdkcNRs9ZCYBy3OBZ1y19R1EWa6NxZfHP9NeBvCmP71iSp2FyXuHIqqQpGBTTRMayuJIWTM=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BLAPR10MB5249.namprd10.prod.outlook.com (2603:10b6:208:327::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5769.14; Thu, 27 Oct
 2022 11:07:10 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5746.021; Thu, 27 Oct 2022
 11:07:10 +0000
Date: Thu, 27 Oct 2022 13:07:05 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH v2] video/readers: Add artificial limit to image dimensions
Message-ID: <Y1pmWULMGlDmJO+R@tomti.i.net-space.pl>
References: <1666829804-25372-1-git-send-email-alec.r.brown@oracle.com>
 <m2h6zp1v15.fsf@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <m2h6zp1v15.fsf@oracle.com>
X-ClientProxiedBy: BE1P281CA0043.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:22::7) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|BLAPR10MB5249:EE_
X-MS-Office365-Filtering-Correlation-Id: 508d3454-9fe7-4ae2-06f7-08dab80b64b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: +gB1Z99hmDFOjhYwhFwqicEzGXn7TxDwmds3UoFY1ZJp6YwkQoXESCMO+Bkmfki2yWQVg0IoJgZrKFAoSnkjQjaV+2vG72/rnUq6XsUZFulhIhtm4sDG/eBgiMZe1NcZA8vriG5Jtg1hQx1cANEHi+Y0JdkEOsK8QTE2HMA5Em01cvQbb0LuXr62T8tHkV29s0Xo32TKNpI5zVpIizLTWyJqPg9tLdBzpLi4LCoyX+vQ1FGq2zEDfuJrJ463xhm31Ctb7WdsO5W1VR7MhlRuRFfSWPc5sSBSA+MxNbL2iu+lx9tSQMej7cttZ9qS3IvYVA0QGNmXtul6MqQ177C8uvRT+gS+JDrLj/PphPTMS7IMrZtWERubi7ytlAEBYma7dgd7gXNlKQPxwSj+9BwLwDTq/kNcEguhiJFqahbHD6p+NcU8nyAa8R2GYirfHRZgZh229AhlERB0YWclkLILJNICcx1O6VxvYvnBUT5Fcku1vKDM1sutsqNqxGUjtWcUSujhpo3toyENKzu8LrWVCd8l9Hyhh23r5rF06xTFDXA+nOe750hEwIlzgNh6RrQIu4rMSJD+O7J8g6ZXqYN0rmL9Z86oQCtvvO5GBCFKalUOAHCmIed2SFlAUpTUMIFxxLG+gEIDGqBbrQl0wbrc6VymAgbnwtvb1FwVAzFQ7zFnWMmQuMZeIHdKnbeX6sx53glxHAQT6qCg1P7PLmJr4WR4Io8dISCekjsBSJ1C/ZTEVyObfsGaUSeGilgoY+LK
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(396003)(39860400002)(136003)(376002)(366004)(346002)(451199015)(6666004)(66476007)(316002)(6636002)(54906003)(6862004)(8936002)(5660300002)(4001150100001)(4326008)(2906002)(4744005)(44832011)(186003)(66946007)(6506007)(86362001)(8676002)(26005)(9686003)(6512007)(66556008)(83380400001)(41300700001)(478600001)(38100700002)(6486002)(67856001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?P0QOfONi3MzjzG9pTYW6arb9xq0H8SLdaJNQZ0Mst/xvZqnv8Xzpc1jvuPXs?=
 =?us-ascii?Q?F1EMPUP0pmJIZb3hXFv23ohUNknAznXOPsZMJjrsUZVKUFKIOtU3qJzjuhYR?=
 =?us-ascii?Q?A+I8WyzO3nDG9Juh1IpLbzdbVtEhDqrZv79brw2oRdXg6UW+Ix5ku/QdNVCd?=
 =?us-ascii?Q?eIicRxkRr+lvTlVnOysC/lTt6gk3smS4k6iOagWPvXINzrf/UtXKMcfBRmt5?=
 =?us-ascii?Q?RppBA8I80aZfYeqSwYZHu1w8O9iPr+zT9og0OfGPTIAkV9/Q1pgwqCIc/YWn?=
 =?us-ascii?Q?B2d1JlHrP0fo7k8XzgAc4Jp36iu3Jihhympx4zB5WBmdpintyaVue7TC/N/6?=
 =?us-ascii?Q?Q89au6txwvCiEuDYzTVTyceM1mo2IRV9BRkMu7JLnCbzNxlC6yqsIKgDD9ni?=
 =?us-ascii?Q?dJvd8eysZSPGyGkJ4NO5kRr6XwBoPLO4l9O5NYnljM9DheX72PSboGHQjNYf?=
 =?us-ascii?Q?BkbmjBPSFiSOOkELv4Wx+lS3JgDT1Sz6I/hHLGJI+/fPvmJGpTiva/w8ugBe?=
 =?us-ascii?Q?UazGQO1nWS8LUe1H5Lfuvga2xIZCw4gCaqEcfQvBsnmKakQkN0geTbJuGaKH?=
 =?us-ascii?Q?KnwlDTndBDoN6NeHBkFIVgdzdNWzPxoVjecMCXMXaXBBFaFjYypSGkofr2rO?=
 =?us-ascii?Q?n6tZ+aSm4/ifAr4LP3TudNTorV0oCUBFbDYsQJT7rgAOpHk66eaIm8L1L7Wh?=
 =?us-ascii?Q?rbYT0j/xERuJt9SCS3pM/pHTIJPNX+5wVyn07zpbXU2a3xUa3kH4j+IdaUh0?=
 =?us-ascii?Q?7hesnOMlcNvr5xwY5l8N/tonSL4FV7WWK9hfJPWXNSrh5/90pbIOYByzSSua?=
 =?us-ascii?Q?kOGW8cCqHJeb5TFRXOkPZgMRxyfqTKJSwVoYRTLMp9m9nIjFZK2/7kyoElBO?=
 =?us-ascii?Q?rBPrxcx2f7MQZOULzb6P9/BRElpkWLYS83/5Olw6w0vPklvF5EI7k1V/M9vp?=
 =?us-ascii?Q?wl+Zicwxq2cxjui4CE/yEZpn2HbGwNypKeDL+AqguFkgPM5zos8/VEqtCle+?=
 =?us-ascii?Q?9jfDeeTENdkgzzbCqq1H97NcMzsmb3pi+Zmm+xD6IlcpE51iMH0B3E8DGZi1?=
 =?us-ascii?Q?i+VLXdPbBWLt7AEewsIQdcX/RdRByCV9ZG3ubQC3MCBvlnApoNyuIuU+ke5x?=
 =?us-ascii?Q?Yysil1aqeoX3FA+R4UjSJCEHcZ6kXgpSLhEAvqKihajsmoGqnSFXIp2PA6lY?=
 =?us-ascii?Q?vXiw58pRBc52ZYpzVQm5BGe4B7NeDIY9ytZcJRiilbjvNLh/Ev4BEBh6ZOQR?=
 =?us-ascii?Q?OC7vzB/qEOAMeC5SrbX4rSpq5fko7D4qoOoh/0iT/LkmvneM/TSnWHBGWght?=
 =?us-ascii?Q?G7zjavdkc3TZJoq31NJ/4i/sjQUVg4XpcMuB6REBkCssEHm2zpbl60qiTQr4?=
 =?us-ascii?Q?yFyAdEqTpxq9Y6bcktkbwsPKLY8x4jYLPhq7RIoUhnRh8NoX72lX1BxvsRmm?=
 =?us-ascii?Q?CnOYx5OG3LALhw2jIF3PUp8NWXc27WoN/iuYifESH7yXxp53nmv8f3K3u20+?=
 =?us-ascii?Q?8Azg9mr+5aEp8kF3a6zwKWysUoJRj8w3enfRJ3ySGlFbrvnZx56/E/41pWwd?=
 =?us-ascii?Q?ThCOJ8bgpj9CZsJ4XXFaHPWvEjluflr95juQlOLl?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 508d3454-9fe7-4ae2-06f7-08dab80b64b9
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Oct 2022 11:07:10.1751 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yZo13DckJFUVp3Ssp154YzfVzaEeFJAey0jBV4OcPh4MYiPQMES4VQBOJCZgvPd1A5ToujoCkX6brTgd0fuujg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB5249
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-10-27_05,2022-10-27_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=999
 suspectscore=0 mlxscore=0 spamscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2210170000 definitions=main-2210270061
X-Proofpoint-GUID: 1gSXw61XjfqzRLwuJltV1r58Zqe0ctJD
X-Proofpoint-ORIG-GUID: 1gSXw61XjfqzRLwuJltV1r58Zqe0ctJD
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 27 Oct 2022 11:07:21 -0000

On Thu, Oct 27, 2022 at 10:21:42AM +0100, Darren Kenny wrote:
> Hi Alec,
>
> On Thursday, 2022-10-27 at 01:16:44 +01, Alec Brown wrote:
> > In grub-core/video/readers/jpeg.c, the height and width of a JPEG image don't
> > have an upper limit for how big the JPEG image can be. In coverity, this is
> > getting flagged as an untrusted loop bound. This issue can also seen in PNG and
> > TGA format images as well but coverity isn't flagging it. To prevent this, the
> > constant IMAGE_HW_MAX_PX is being added to bitmap.h, which has a value of 16384,
> > to act as an artifical limit and restrict the height and width of images. This
> > value was picked as it is double the current max resolution size, which is 8K.
> >
> > Fixes: CID 292450
> >
> > Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
> >
> Looks good to me, so:
>
> Reviewed-by: Darren Kenny <darren.kenny@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

