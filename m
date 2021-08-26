Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJJgL-0006RZ-LI
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 14:00:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56970)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mJJgI-0006N7-D0
 for grub-devel@gnu.org; Thu, 26 Aug 2021 14:00:50 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:50286)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mJJgE-0003yc-1l
 for grub-devel@gnu.org; Thu, 26 Aug 2021 14:00:48 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.0.43) with SMTP id 17QExtPx004948;
 Thu, 26 Aug 2021 18:00:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=B6sm7mD/fYk83d2bVHFLAKKDN0SQGxlg3rALAAP+RXE=;
 b=eT0in5ZMifOW1fBwPtMw7h005cQMQ3jk++7Bav98WebnrQK5SjSK8NpnhfBTlL6qPMM6
 8ZUWtLBFtPkP8+7WwjyhFX/pzLOjsilN09ffukAqgycCEjJ8fughVfFidtaaoIA+BZKv
 kFLlOkdtIl/QLJG3qngbWwlITOOcYyAqXVSgUioJAjrBptfgDpjukiI+A8btT6l+7dRV
 gFExhWB9LdR1PHOYC46B9QNaPshD0tzlHAofq7KKGh1W+GYtsK7ZU/rkbnrn0DRsOqWc
 e+sSpMimGuKQEuijTH1EWEWBu59kaqj+YUe/ESf9Q7P4erxppKljy2FKb2RJ2lI+rbhv mg== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=B6sm7mD/fYk83d2bVHFLAKKDN0SQGxlg3rALAAP+RXE=;
 b=l93yAYy9DXNdItyi5z3JKn3ctiP2/s6JMnSSJM9Czs/vd0JsseBiuV0db34jLIuLV5nQ
 Ma2bKt9o+vQt63HS+6Z3vclcx+1HEOaeQdrgVvpmvfkQ9zBA+8Sv1Uxn72ku9cTbMHg0
 pw035+ak6Sh8Fjm/UXmgBp0aT7dsKyRSZPi14yQ7vSjzvHfFFUEr3kiHtZ/vYMr924Kt
 LvDGFy/JftgjguPy3KOom3ubhU+YJzdyV0jfZ/yi5Vi2RdiQKepZ0kXicl4YeabnBxsl
 nI2YD4KFSAmCU8lJ2K9A/IMe1c0B4yU+ztNTSflaGt6X7XC2epmCa7yfHwrr4m+WgIN5 HQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ap3easu95-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 26 Aug 2021 18:00:44 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 17QHupGS146250;
 Thu, 26 Aug 2021 18:00:43 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2174.outbound.protection.outlook.com [104.47.59.174])
 by aserp3030.oracle.com with ESMTP id 3ajqhk1pyp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 26 Aug 2021 18:00:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=DsjiIBPeLOrljfvXBISdFKnlPFOkEUn+GizSNVRLkAyYVhl2RCbJ/kjtCluKyHPjP/Zz6j1cn1TQd/cpLT6YH6tgAI0UExR6vtK4DfLSHKWhCxf4ydrqSsIoVmRyeouIXBesyLWqaB05IMcu+ZB+v+U6JDzlEB0qL0Q+wkABLt+AU/yzajqWGJfVuLdCQlKBXwUNn6z9GmzZEi8dmnHVNfskkP5sCzvS9TWVe/nYquZUcXQniSV0GK34cidXGctITMZvfMYs/EPwTEYJsofHjKdhTwnJd4aT0rpdWgu+I2dCjKhBeQj2eSCxt8mnxMQWhuT1uD2onOlJWNJydrCM2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B6sm7mD/fYk83d2bVHFLAKKDN0SQGxlg3rALAAP+RXE=;
 b=JKuvhDJ8/8yJPYAeow215s4GUVUC0E68Qwsp9xuUqxpbM42QJkqnTykzo77A/N/beUF2PDPZEX52oYK3vcinA8BiqDjOU4DO2i4FxKE7NYCUtOEK0euRSMB0lraHFrK+KG10eEyPZYEF86796occVdBQ2MIPmeZu7Nrc6aEqU5XPiIh5s33grxoPJu95jJI+IWP5oMxMlTQKsEVrbsO8gT0AxzomIeDNFXD3f4gCjN3Zw6ZetnyvCULB7wMrsWeFOXyPKkVIBrJwrvep+Pt+IuOcQnwzkdiXeIA5acPqZvlVtNrEEHorP5evt92dtVsw0KH7BKepOuaIJrZHY5KJiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B6sm7mD/fYk83d2bVHFLAKKDN0SQGxlg3rALAAP+RXE=;
 b=vLXUlCqluyqJ2Og/r+ymLIufiCq1tjGnC0xVfVz3QXVr0g0TlBHfeWXXEhqB5G9FpbeKPxb4wmRV/sT+bopSNkEzrqSdxb5xjx9RAzQzGsIj30JJyKLCMd4TaFFYRXPniFEPGJ4sG2WAF2gQ4+wVVQihXBi04/fNnfjfc+MNj0w=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36) by CY4PR1001MB2264.namprd10.prod.outlook.com
 (2603:10b6:910:43::33) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4436.19; Thu, 26 Aug
 2021 18:00:40 +0000
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::e0a6:ce87:61ef:b0ba]) by CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::e0a6:ce87:61ef:b0ba%7]) with mapi id 15.20.4436.024; Thu, 26 Aug 2021
 18:00:40 +0000
Date: Thu, 26 Aug 2021 20:00:32 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 00/12] Grub-shell improvements
Message-ID: <20210826180032.qf7z5ybrizro3wdt@tomti.i.net-space.pl>
References: <cover.1617240986.git.development@efficientek.com>
 <20210825180630.5378bb5c@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210825180630.5378bb5c@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6PR0202CA0068.eurprd02.prod.outlook.com
 (2603:10a6:20b:3a::45) To CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0202CA0068.eurprd02.prod.outlook.com (2603:10a6:20b:3a::45) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4457.20 via Frontend
 Transport; Thu, 26 Aug 2021 18:00:39 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f4b31689-b457-4adf-67f5-08d968bb6a27
X-MS-TrafficTypeDiagnostic: CY4PR1001MB2264:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <CY4PR1001MB226480F1CC92529F5AD498B5E3C79@CY4PR1001MB2264.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 4TtmRuLLBCi6d68+ante+klhQIlnOk7cwlGsVBsDU3yPLqonKxrXy8WIJ4Efgij1M8vgde0hcBl3i0VzlcGdbhX26vEJGpeX0UZYcSodb8hPwll01iQxIfMqB17yZAbUB6OF34FFB6jh+dfVkwWyXqRUVvbWzzF1Nn2hlAxwhPLA8f6gyp2aIR0ML+N28M2DtnlZ7aQcHjxBVNn9fLPHzlBDoKn8w8tU6I1+xTGhBzebYQMgxSgXcwPZ0OELW9N23hxkLM38mQxfk2mZV2sElnIIhqNt2DPNhYwd6gB0CJMEOE8V2IDi+Mtm2m49oi3Ai7DSufOiSMVqP4Ybf+7dh9zaVgTf0xFy1hS5CN073SpaJys26j9GZFj71EZErnr/Q96QfVE5TzlT7zIhRjpcFgHO90FQy74OLehmfPt+NNlFzk27t5F5QFyFZ6T/4sv2Bc4nWvykqz26VwqcyrKBGLmrSx2ZfoYBlxGDjLdXfSTuzAtdHkc4uzfGk+0m13HW4rkYyE/WvFJayUbW2/65Q8B9zq/L65yqyBW3wmHgamXSK5b7T7tkILe6guT7+vj6Vp1cXVqpnQiYaD3WcK+9uP4xXH0yupqdVndOgv+dtUxUKqncotQRCkuPNyueAaLgCu4lIXpKYvlx12dppCbR+RNaYcRBz6x5hMeoPo124RZAA60qVj6urIs0G970fBQ+ONtXgznaVvmD31hsNzV3sgtSRqx/6+jjfn6cThSIER5ee6hmN83MlhVPziuj4ml9+vmINAKw5cWAR7NGTC21cUqRs1IgxwIrjTThlcyUi1mIvVpT9Qe71AMpcn25NCjGG1Ko/3thpqjsnVBWQD86ew==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY4PR1001MB2230.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(376002)(39860400002)(396003)(346002)(6666004)(1076003)(8936002)(4326008)(8676002)(478600001)(316002)(5660300002)(52116002)(55016002)(186003)(7696005)(966005)(2906002)(9686003)(83380400001)(956004)(66476007)(66556008)(38100700002)(66946007)(86362001)(38350700002)(6916009)(26005)(6506007)(44832011);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KLCzO9kADYkaIn2j/tY6Ml38wkxGO5Ji3TLUMAoGy6bod+8SyJflucTZ+TSj?=
 =?us-ascii?Q?maWCEYuydnF0SHIKzPQnmDaWhPbR7MvOrOIQ71XkRTp55t3NJ9XwtqUO3Wi7?=
 =?us-ascii?Q?oBg1IL8ZM675AHmLCjwBlq2bMJF9qV6q0w2fsjk6jgxbkPGuS00KzXXLk74T?=
 =?us-ascii?Q?hHpX4BSVJuDifQ55t18Yiu8al4SWlsRKVPXzrwxNDIHrJ25CBIkLwxMPaEL0?=
 =?us-ascii?Q?Z35Kw6/FfwsDYGOtSZMfHTazoMAUPkZsQWl7tgujUIiBBW+4+jzFvb98+MsG?=
 =?us-ascii?Q?Fe98+95J9jAv5/4BO5d23eU5gJWKr3J75r1oUr65E06Wly4lNCN/INK0B3AU?=
 =?us-ascii?Q?UxSgVM5/jn959CciZ76O+V8ZA39NM2dsiRVO4sfXQz8DbTQHwHuAja9+kFTE?=
 =?us-ascii?Q?kgpSjkM23CkDK7guWdDSiyD/potlTlr44IHHGovZnK7WpdnX/yUS0EgbILZk?=
 =?us-ascii?Q?2hPkH2jgCbLoiAaHtHLjqssrhzqp1eaT7NKlTxjeDXS0O622ItlUpXMvvf+A?=
 =?us-ascii?Q?b0FHX8IJqncNHFTjbKwnkKxzIgpBi/YH1s6qlrG2HYUOBHzTvlf65+dd5dEI?=
 =?us-ascii?Q?SKn70YL2xKIuo1jTEJp0RhHhEP3n1HDEfZmboUpE7edgAX2PkcIu6GukbM/w?=
 =?us-ascii?Q?bH/KAHB7Ddo2iYc9FNb5t7yaV9FgXDEgPj8f8vrA+90qFQW/FPTFhEJTPRl7?=
 =?us-ascii?Q?XYUfltrTxBons2TBeUO1rDvMiA+JtUb7PeJw/4RiTWwLVnH/87zI6tY0d+7h?=
 =?us-ascii?Q?eNncGfTpNlXGIVDSr4NIqfd4lOSA6vA2AwO2I2u0/O786UGFLcWakC3wJPBt?=
 =?us-ascii?Q?FHctye8WeBiRE5pdMpEGvnFhFoAk1VdFVcm1jLon4FDLbIwYeFqCwoETLlFy?=
 =?us-ascii?Q?i6PsJa8tNc7gUkNTYImqfiquNO7nk42eMdGdlVgZ+X+EM7ScC+FtjSOIRobf?=
 =?us-ascii?Q?mH4myHziIs/GGSR47RKO4KeM3R6hBzi7YBwUn0HDBFcAmNFQhg/gK1gjhIrq?=
 =?us-ascii?Q?sj1alhm7b0J04T4iR8yhaWi2HAN+gx+eYWTiZaBgT+diuhLySp6OdaHufAZ/?=
 =?us-ascii?Q?HmuVlZm6o7vUhbw1SheGpui/GA6FNhrXGEMkVcKCoffdlLNbA5Y40v94bGk7?=
 =?us-ascii?Q?o1GKeKRpST5gYfnvI3b54UHobn2igJh2bg5WjC/HdLi1R5gK5bVVcY+y1y4A?=
 =?us-ascii?Q?bwrRH1R6LBE7hw961OLd5aDAoLbvIc3+KFAAbwaWzc0L1j435RUUOy/IDRX5?=
 =?us-ascii?Q?2JHGAem9pNlU8Izv/T8hkHnCZZ0rjD7Oe5R7/vEqV9nHksJbpz3iTEEA5EyG?=
 =?us-ascii?Q?NjrRExigRQ2VD5GczFMPgfOj?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4b31689-b457-4adf-67f5-08d968bb6a27
X-MS-Exchange-CrossTenant-AuthSource: CY4PR1001MB2230.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Aug 2021 18:00:40.2150 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nSpI8FvJN1PVuvMOspsbsBm4kotUXb1B+VdVq1IfG8wvTri6g2rwDgdAOyWyPIrPlA+URybcE6Hv+VnfFwugpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY4PR1001MB2264
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10088
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 malwarescore=0
 spamscore=0 adultscore=0 mlxlogscore=999 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2107140000
 definitions=main-2108260100
X-Proofpoint-ORIG-GUID: YwAFbZM_9WTqwO6GGDO9SeIuO9m3VbQm
X-Proofpoint-GUID: YwAFbZM_9WTqwO6GGDO9SeIuO9m3VbQm
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 26 Aug 2021 18:00:51 -0000

Hi Glenn,

On Wed, Aug 25, 2021 at 06:06:30PM -0500, Glenn Washburn wrote:
> Hi Daniel,
>
> What are the chances this patch series can be reviewed in the near
> future? Some feedback would be greatly appreciated.

I can see the following patches from you waiting in my review queue:
  - [CRYPTO-LUKS v1 00/19] Fixes and improvements for cryptodisks+luks2 and a few other things.
    https://lists.gnu.org/archive/html/grub-devel/2020-07/msg00088.html
  - [CRYPTOMOUNT-TEST 0/7] Add LUKS1/2 tests for cryptomount
    https://lists.gnu.org/archive/html/grub-devel/2020-08/msg00010.html
  - [PATCH 0/5] Testing improvements
    https://lists.gnu.org/archive/html/grub-devel/2020-12/msg00246.html
  - [CI 00/17] Gitlab CI and test framework improvements
    https://lists.gnu.org/archive/html/grub-devel/2021-02/msg00071.html
  - [PROCFS 0/5] Add and improve (proc) entries
    https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00264.html
  - [PATCH 0/4] Various LUKS2 improvements
    https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00272.html
  - [PATCH 0/4] Miscellaneous changes to aid in troubleshooting
    https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00279.html
  - [PATCH] fs: Allow number of blocks in block list to be optional, defaulting length to device length
    https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00286.html
  - [PATCH v2 0/2] cryptodisk: Allows UUIDs to be compared in a dash-insensitive manner
    https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00344.html
  - [PATCH] command: Add silent mode to read command to suppress input echo
    https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00291.html
  - [PATCH 0/2] Allow overriding commands
    https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00292.html
  - [PATCH 00/12] Grub-shell improvements
    https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00390.html
  - [PATCH v2 0/8] Various fixes/improvements for tests
    https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00110.html
  - [PATCH 0/3] Refactor/improve cryptomount data passing to crypto modules
    https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00129.html

Please sort them in the order of importance/preference/... Then I will be
looking at them (more or less) in that order, one patch set at a time.

I hope I did not miss any of your patches.

Daniel

