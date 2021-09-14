Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mQ6FE-0001iP-Rj
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2021 07:04:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60612)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mQ6FD-0001iH-Ld
 for grub-devel@gnu.org; Tue, 14 Sep 2021 07:04:55 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:41626)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mQ6FB-0002nx-2M
 for grub-devel@gnu.org; Tue, 14 Sep 2021 07:04:55 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 18E9ceuD029029; 
 Tue, 14 Sep 2021 11:04:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=KP1qtPwOaF91c6KyZVCBfMp55yM0LHTh/qkmBiXitf0=;
 b=mSXDSZectWZ9tx42Xvz9+l8M9gSLcDzbMpI3J6kvfCLQVj9tEIWkHz2fniwDnpYs1/qF
 oBVGgZ+frIsiOQM2KtkwYtFAWxdzPcYx45B1r6HsZ9F2cCAFHlY0E+BfbvuGo0uAcNh4
 yKTh20GUoYCX3VCqhdY90gUn8i6jF+mxoP6tY1g7w+W5U7/vSHks10XdoVGrxeAFzA9P
 KG2upNCPPZbgLWQDHNJ1U+WXrWPQq/Ta7StmCrw7nqX9faKkauF/+5n15IKgJQZVV9oY
 /26LfEr5weusSpy8XtNI8GVM+VjFcCum9Ydv0XwmOmrnT/UpTIo9p+PQptZdl0+bjo2b PA== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=KP1qtPwOaF91c6KyZVCBfMp55yM0LHTh/qkmBiXitf0=;
 b=gYhJwqBS9WG2CVuuCmkc/cW+rold/+2gNXNEJ45FAKWIRpWkpoPwEl04jgMtz2jODlws
 u8yyaMj4s+XzEM6FjBQJuzuij/RQ31fpmayX59RsNdVHTbyAUPVuIRZuhq4MkHv4L+Ws
 NxI/nbasYRcMhpZdf6cGdw+JyBonKy4gk5TyOJBUz76E4efcag6KNgu+Q7H8DIFfN1BG
 m0qDMBNBs517SKDLc8+sEQVFQSx3otk5huFRezq/gmvQqcLwjtifGN3GctyJBEuAV+Ku
 YZCc+U5fMvm8dcPpRKvDCr78Wk6nmvzJtmyqIqckgzq9/WstCjgAgwsmMiQqhB9qfLpP 7w== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3b2kj5scdy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 14 Sep 2021 11:04:43 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 18EB1TXZ165700;
 Tue, 14 Sep 2021 11:04:41 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2176.outbound.protection.outlook.com [104.47.57.176])
 by userp3020.oracle.com with ESMTP id 3b167rwfpm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 14 Sep 2021 11:04:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IynnavguUELZh7zbPz2rNKbkwLxbPorcyqSHPfDhDqwUHylbV/NgzLvIhu71cxdVe88+nUILFwXj+AaJn8ixj8sfzw8/quhRbwwN+bCaPHUHHr2qr8/VX3alF3N4vJoF7Rf+9ah2Oc18eUAlzsObAjVp8GzsDVYA0xGWJEUxMBy9Xcrg21S2T+5Ce7ShxaGpb2gVvfvTKiI08zWDGJtrBO1uNVtoYwCvCCEGljF3AdBaW/UPcvPJ0BqSbGsthS2+QBCWR/I1q0/lHt6YMzIDHrkQbmZiriP8lCy1nG4OXFCQKgade55cJ7QJeMOcvk66WRDqAjKhxo0ugPYCNBwrCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
 bh=KP1qtPwOaF91c6KyZVCBfMp55yM0LHTh/qkmBiXitf0=;
 b=E7fIomQgtQWaorLs5KczAyEXcbxRseREDX5WBkm6b6Qe8niRDo1mVEDBc+WA7TFT+xmDth6ayE/sr21BUWJMTj0d6VQwa+SH/S1RDgDE0pJPhDr6cKKh68KK2Su8dbza+jcYjSI3SjjHUY3GB2BpLoxZqtJMhoI6FUrUx04sMnY1Pcb0NXGBC0A+kyZRn2IFm/ain4dOInKCqEP8snswnsWaoaD5DC1nuYwPNA56D03dXwmOpsRkl8db0wYck0M5pnj4mS6TYsx1OiaV6gQlqqRrZh6Mffwy9SLCF1U+stNiCSx2iq5bXBnGuRZEBavQThdLxmE5jfC1InxcMXnLfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KP1qtPwOaF91c6KyZVCBfMp55yM0LHTh/qkmBiXitf0=;
 b=rC4FYa1MOn6hHPTZLdJzOq+pvmIH5/+6+O/aTrTIhi8zRvKDfUpxfsQiuViDG6AxuXMk8qW8wzrzozGdPOTDRxN50MYOjV7XkIUM7cDIXxyTk08ndYpHtP4cScphIcC/RKoNjhROcQpeecY8/GWvl64vwcRlMN/WQ3PfHIdS+8c=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4500.14; Tue, 14 Sep
 2021 11:04:39 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::3cca:22b1:cbcf:eeed]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::3cca:22b1:cbcf:eeed%7]) with mapi id 15.20.4500.019; Tue, 14 Sep 2021
 11:04:39 +0000
Date: Tue, 14 Sep 2021 13:04:31 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, GNUtoo@cyberdimension.org, ps@pks.im
Subject: IS: Glenn's patches status WAS: Re: [PATCH 00/12] Grub-shell
 improvements
Message-ID: <20210914110431.hhsjqcrl7xghm3ad@tomti.i.net-space.pl>
References: <cover.1617240986.git.development@efficientek.com>
 <20210825180630.5378bb5c@crass-HP-ZBook-15-G2>
 <20210826180032.qf7z5ybrizro3wdt@tomti.i.net-space.pl>
 <20210826170821.040d202b@crass-HP-ZBook-15-G2>
 <20210830152344.v6rgven6wnpnygcg@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210830152344.v6rgven6wnpnygcg@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM5PR1001CA0063.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:206:15::40) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM5PR1001CA0063.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:206:15::40) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4500.14 via Frontend
 Transport; Tue, 14 Sep 2021 11:04:38 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ad31503f-17aa-4c86-336f-08d9776f7217
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB48870DFC2B871DAABC2CE965E3DA9@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: lWvB0EMvB8pnW/OjRnzUvih6XCZUOH0nA+QIwADYTlPSf1+4nw5L+TnXJa/etHtBssXZzme3tk10lgYxMiNTlSXiaZ2in9ybTMLqHizZKLZzcUOeyTiODaJ9rhvsYxeB1GgKpqEvfFhnf17hcPJcNFtSfGXdWDm1dm22yPhHB7HKRJRMxAlsNkq8Y6mwiujiAndgd2PbQiGjv5YndqzWwCi/PWev9ySHa5m3NNmK8zquwBoa4vr2ctJq7FR+2rGnka2AZnaHDKGBU1zVQ9f7Lk3lJpKnzdOqZbxidGZv38Ff5dVQhCGhAfpTZ3RTFliQVZUuvlRAQ5SHUnA3738zvPSK8uK9aQLFJV78VHrxolarcqTu6pNru04wCAdsx290Y6wlNpyvf1pDUwJtvnqL00ZWeaCLotFUUiN9SPEQ5z1fJTXhv0IuP+4LM90wrgxYAI3lZMdYIZYoKeXHA/rqLP7R2NqMi32/QrhzPjPjftOKT26QbaTqw8j3LbJTOj8HO9p5v7xC5Yu0dJFvcrM/hZjvyMc3dj1FX85g4W/QwxjSgAoy3JuP5jwdJYVL0csBTRGfJBz2l5EG+hBWT7pivQbWcnJXStbmXc1loZSKeoABN3rvMTzdnUZZ5hGEoVBUtyuc+MtNcLRh4Drb5xv2ZSyQrTrZHXp4yifSpzSpSmw2LGNXQUckT3k+YbdgEwKnbkhSc/9PeoLn1lzpynXtzqdJ+bLhFjxhEOTEGHFGvAS2Zf5vLfCb8efxRE3YQxYg7g2r81KitTWtt0gv/f1GH2XRCgzCkZkn60ZKFldhLQNQhzS0umUH0qTwGPWcMxd7
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(346002)(396003)(136003)(376002)(366004)(83380400001)(55016002)(1076003)(44832011)(6506007)(316002)(86362001)(26005)(6916009)(966005)(66476007)(186003)(6666004)(66946007)(478600001)(8936002)(66556008)(5660300002)(7696005)(8676002)(4326008)(2906002)(9686003)(52116002)(38100700002)(38350700002)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QySnMdzyq+iFC6KGtZyaRGeCQ1yiN/tEpZ8Wk0Ivhcd7XHCxgZjWK01PZltC?=
 =?us-ascii?Q?+eZRhpyRqW/0zfrMp3fnfgd6kQCrsIfmPiCwdjxnVv2JRnRkOoI+/p6WItQ8?=
 =?us-ascii?Q?HTDnCBHqWHwM08cbvDMRgXdyhGUYBKCJPvKFij1nYiXrrJUFm8nE1DMmuQix?=
 =?us-ascii?Q?T21DHRSkohMMp1ghE1NE5/WwM1cdD1JTBDWoriO7ByiwiFjvGNiUEPPkg1yR?=
 =?us-ascii?Q?Ke0FunIPzgBV6Yp7z/nN3Png6YR5oc11VicXe01MwKoOZggeJ0mVkVOw0dS2?=
 =?us-ascii?Q?PI+TbKSyhIpljdlShzPyb97xUZ7yWgMb1yaq7wZgjO1SOSDlyLewE3y+XlkF?=
 =?us-ascii?Q?YwR0XLJi+e9mBdCt2ZTpDHqzOCDMbC3VYsbrCNq+xc0V1fpjH7fd3Tw78wLg?=
 =?us-ascii?Q?1siH+f9WbifDWvBaBk7/4hcO7fwTKamTySSpUeluwVTDppjXlG+yPYg4H33b?=
 =?us-ascii?Q?sw+7OwrqH0nkYjOIg2GiGBgv80Ofp+Ycwb5w3/XJVzk5IuIajDgaOsCqs2GH?=
 =?us-ascii?Q?ukuK6R+D79UTHlkPZ9I6SbI93iIdv4O7MoCn79QmCCuMh0S7vSXTzmT0OHyy?=
 =?us-ascii?Q?sVPQ/d5ehcQjWGjJhKEZPYhi2OXurbKgb74A6k7v+AKezNlWsCGoMmISsFU4?=
 =?us-ascii?Q?5wbj9bTEn2RKWA67w6BhBeFsoR78z/AMTDPli5+dnRpvZy2ZMfOgckhFkda8?=
 =?us-ascii?Q?D8dyfhXVcTdTM325fW/zA3kQqVij9fUFQi2mO9wpWsFL84titzuO2E9p8Pj4?=
 =?us-ascii?Q?ffOm0ekCSAE72v5lAb5NcBe7GREDPaEkJvzIG5MsC3y8NniyiwM6OKe+nSmV?=
 =?us-ascii?Q?2roNr/bBmzT2BH6tVM91t6YPQ+jRewz0SRNdItmGPxCmCrhQSUWBss1p/ytn?=
 =?us-ascii?Q?6HqRTHOoZkHiNOTPOdPEZf3EQOTxVSG9zcvR+ru9T5Js9bSpVZbmVIcbm39N?=
 =?us-ascii?Q?D/U5PkooaxZm45k7KITCkCkN3To3Hef465yAj6Q4EbOMcJGUDfVqxVS4lXva?=
 =?us-ascii?Q?IG3m3CYwDjj1zuMkvE7mY7sO3r7u7vyCUvzVcvLPIGwXNIYkUZoKTmdPBE05?=
 =?us-ascii?Q?KQjfqFvTC7XEPzbq8/+yKH4d6SkYFyI5GDabWJc7xhjjNVIFDxFCxWHlrmcT?=
 =?us-ascii?Q?JrXnE+XEtgzfIs3TMXVowYF/zrrUJUWlbXyyCfTZsa71M/y94/Ak4AKl6aDr?=
 =?us-ascii?Q?9fkU2qnGY8K8FbDeRXV7TdpYhyFJ5ooZbeouKC/pPRj6ijSjgrI2B9wOnqGV?=
 =?us-ascii?Q?Hk1Th45T0vvqyNSspitTf/JVDTPb2I27Wu0AdKA0wpVf95BOLylOrGqJMwVG?=
 =?us-ascii?Q?Zxxb3TTPJEoFGAiDoY4gyDyx?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad31503f-17aa-4c86-336f-08d9776f7217
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Sep 2021 11:04:39.1352 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jGhGJ4BSjOHMPrzpADLk0lXC9cYxtTUi4AzD2PiXBQvR599nOVN82J8tjBgQtUGiPkjcAsdmqKY29gkotK8z6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4887
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10106
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 adultscore=0 suspectscore=0
 phishscore=0 mlxlogscore=999 malwarescore=0 mlxscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2109030001
 definitions=main-2109140068
X-Proofpoint-ORIG-GUID: zTwMW3gZYLoTHHMgq9RguXVKe0R5Ve05
X-Proofpoint-GUID: zTwMW3gZYLoTHHMgq9RguXVKe0R5Ve05
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 14 Sep 2021 11:04:55 -0000

On Mon, Aug 30, 2021 at 05:23:44PM +0200, Daniel Kiper wrote:
> CC-ing Denis and Patrick...
>
> On Thu, Aug 26, 2021 at 05:08:21PM -0500, Glenn Washburn wrote:
> > Hi Daniel,
> >
> > On Thu, 26 Aug 2021 20:00:32 +0200
> > Daniel Kiper <daniel.kiper@oracle.com> wrote:
> >
> > > Hi Glenn,
> > >
> > > On Wed, Aug 25, 2021 at 06:06:30PM -0500, Glenn Washburn wrote:
> > > > Hi Daniel,

[...]

> > As far as I can tell, this is the full list.
>
> Great!

It looks I missed at least this one:
  - [PATCH 00/17] Fixes and improvements for cryptodisks+luks2 and a few other things.
    https://lists.gnu.org/archive/html/grub-devel/2020-07/msg00050.html

Do you still care about it?

> > My order preference is as follows:
> >
> > These two patches are only first because it should be a quick review.
> >   - [PATCH] command: Add silent mode to read command to suppress
> >     input echo
> >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00291.html
> >   - [PATCH] fs: Allow number of blocks in block list to be optional,
> >     defaulting length to device length
> >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00286.html
>
> OK.

I merged them yesterday.

> > This is a high priority because I think it should be merged before the
> > keyfile and detached header support patch series. If this is merged,
> > I'll submit and updated keyfile and detached header patch series that
> > works with this patch series.
> >   - [PATCH 0/3] Refactor/improve cryptomount data passing to crypto
> >     modules
> >     https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00129.html
>
> Denis, Patrick, are you both OK with this?

I can see a discussion about this patch set. Should I wait for a new
version for review?

> > Based on discussion with Thomas Schmitt, I think the first patch of
> > this series should be dropped. Should I make a v3, or would you review
> > it and if acceptable drop the first patch?
> >   - [PATCH v2 0/8] Various fixes/improvements for tests
> >     https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00110.html

Next on my list for review...

Daniel

