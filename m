Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m3eQF-0000nX-VL
	for mharc-grub-devel@gnu.org; Wed, 14 Jul 2021 08:55:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47782)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1m3eQF-0000nP-1Q
 for grub-devel@gnu.org; Wed, 14 Jul 2021 08:55:31 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:41202)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1m3eQA-0004zM-Gg
 for grub-devel@gnu.org; Wed, 14 Jul 2021 08:55:30 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 16ECpWQe018337; Wed, 14 Jul 2021 12:55:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=L/aBEIEKDX3Ndgx7s8pHGt2E2eproa7xBl2tIcoR6/k=;
 b=Sxmt4wcqmMmlfY8K82XRbgna+0MicilUxebqNRbKnneskqwkPWkTEEgIiSz3pXn/vNTU
 c1C9wAZu3ER2itHEvS2mbhjZXW1du9cTR0QY5WWRpJiqvAWBq0EztEgpWYwqawzMVWDy
 NASu3qAO9/NCCTQQnVso6oGJabUOtMB7YFVUkThAtjpfg8cAduSVAES1sCKJhnnRvE+d
 Jgdqn+LHDYKHasczdspRPvAuCSr1QQhcR5nSuDH1dPZehtPTRi63ivhDj/L8UZyaBif/
 nQ0iJtQW4oTYpSC+T0YfuBUsgmSiMTmYek154CMpWD336XrTqiC2WyysO0n4i4cjLqWe Dw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 39suk8rjpg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Jul 2021 12:55:21 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 16ECsxYv050989;
 Wed, 14 Jul 2021 12:55:14 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2175.outbound.protection.outlook.com [104.47.58.175])
 by userp3020.oracle.com with ESMTP id 39qnb36ran-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Jul 2021 12:55:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jxSygDT9iIMrbdHGBolDdei4fsLnTH4l5NjVLjvPWj2Y526TiMpcrTK10hzNFwnUUdxCR/A34/ln4tTq3CilWsds348YVQVC39GOweqxBPSEXfiZf3T8DLtf06RL0lukKPImpX91gSb/bXkf9PuIJ/9qWX/+HFYfixv5Olb5031qvK90ZKTRHNDHd2Vhxd1Sa/1R8pMb93bCYaRm9L3ko7FfN6IzDo1Crr8sjBNEcuFdokTlcpkfMOZXzj9RMN8COmTcwVQxFH97iYRQcU3aXOdt7WHkdKaoltOuKsJfRuRoot5XphvijUFrIlRV0UdK3Qi5r0M3RKCead+4p0K+/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L/aBEIEKDX3Ndgx7s8pHGt2E2eproa7xBl2tIcoR6/k=;
 b=lLrklryHx4bfwzAh0ilWOqvzBnDnQOfymjT4zMxdbGVXWePqGCGKckULNIRTkksj+zqCG3USenzLew9rSIBHfmztnRWkGijCTwZZ/KyGRK2myTvnKfjY3CdMMZG3bxybvHdWBXtb4Fom9z1ljAHlbdRDNhnyd4CVII/q9MMTm9CCTPOOiRFKcZfQhvu10I3AtQBghxMnWJlk+/u+b99xvvNDu9X9AGPvGdqOwedzu8EukmTTGD+l8i0J6NdbXY5Pdi5Ns+86fQotjiy2DW0XFfxwHHzWj0DPDHhBV22NxN6+BK+uxQsb+sKdPh69FFTTk4R7PPLjaz6GdpiPwCY3hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L/aBEIEKDX3Ndgx7s8pHGt2E2eproa7xBl2tIcoR6/k=;
 b=OPy/rGPDGUjtRME/JHEJ48p7ooRgdPc1+3WGOTD9DgA6YtkuE8dXKXDA97BfXHgP8IUzGAtb5pBq0nrCK5R+FEgxAe0KaKwao8AXAyC3pf2etisiJdtw/rUDgNd23Dro2usyBN6cnvCkYKj2rtsaS8dInMI1bcfPrM3yJN9mcjo=
Authentication-Results: suse.cz; dkim=none (message not signed)
 header.d=none;suse.cz; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1315.namprd10.prod.outlook.com
 (2603:10b6:404:44::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.23; Wed, 14 Jul
 2021 12:55:07 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4308.027; Wed, 14 Jul 2021
 12:55:07 +0000
Date: Wed, 14 Jul 2021 14:55:00 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org, Michael Chang <mchang@suse.com>,
 Mike Gilbert <floppym@gentoo.org>, Jeff Mahoney <jeffm@suse.com>
Subject: Re: [PATCH 1/2] osdep: Introduce major.h and use it
Message-ID: <20210714125500.b6ncgaldn2rxck2z@tomti.i.net-space.pl>
References: <20210708155558.26466-1-pvorel@suse.cz>
 <20210708155558.26466-2-pvorel@suse.cz>
 <20210713173658.fc23yio5tqfwkozi@tomti.i.net-space.pl>
 <YO3kXiM6/GCFvKZT@pevik> <YO6KJbOe9fwJ6j55@pevik>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <YO6KJbOe9fwJ6j55@pevik>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6P192CA0064.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:209:82::41) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P192CA0064.EURP192.PROD.OUTLOOK.COM (2603:10a6:209:82::41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4331.21 via Frontend Transport; Wed, 14 Jul 2021 12:55:06 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 16b75d66-78d7-4718-a90e-08d946c69b1c
X-MS-TrafficTypeDiagnostic: BN6PR10MB1315:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1315E128577BFD7D17EB8C98E3139@BN6PR10MB1315.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:439;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: c485VZdSML8MZV8yDfQz4F5sTeV9d+ZUqSncp1mAqE1+7V67c4/AwvKXCbi2FHHXLNTb7MvCQ6NSG/1NpggKTzeBKXQOWStGzpSFr8eWiO8ymEbNaNNsGkik1mOvMBUbYpH6KCg2fYhtd8DqCc1XtkbY8LtO6r1bOBscdmN7rtdmEqTnWtFfovOdKgbwCemUvYLqLm8bdJft8DuugsXK+QgMCIqgbnsyvxEmHEuBltxqmmv2dyQ7OyQG4Cdd2bCFCFI/9C7O1p69MaIS32PcVUF7fLW08APXfAJnQfdfI/8xYfjOeY9KXG6wRVJbiLXzlLjfVcli3w82GzNp571hBlXsMH4JTxr6Vgc4WwnY8h12tHYvnIKzak02qKcOy2GZSlYPAugG/Aazvmsf7ZVH3BYOcR3xlGxhpyA/LcFubfI3OHUgE+TyCYMPlM4Swox4iPGtcQATRdw28otCyk6xSP3fLqTFKJxFtDwy4tVAaxiLkdX8eg7KOWWSPOnLCzH54uiqEAULAmFSfZ9syLVi76u15qx2HeRMSA7tuY1pxzUwAY32ak7ELxVqzQ6t0QeMvY7LsfvNsI9Tvl1/l6lb39Cu0NJAPfzPMzl9PxZLG3Izg4x4XuwrEjifsVfUvBz9Va+JOlAxXe2CabyQe6zNFSEgZciDXJk4jsycwPzAFXJhtBFlouGlH4Fwjd1FUOb8Af+f/lXpRdDFjelvPCEgdw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(396003)(376002)(39860400002)(346002)(9686003)(6506007)(4326008)(66556008)(52116002)(8676002)(66946007)(316002)(86362001)(66476007)(7696005)(38350700002)(38100700002)(26005)(478600001)(186003)(6666004)(8936002)(956004)(54906003)(55016002)(83380400001)(6916009)(44832011)(1076003)(2906002)(5660300002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jXbyVvGqM07PkYs7vMG76LY9sU58VVWUsfyPmAyaPgZe2uuJhtxgnaQ38IBC?=
 =?us-ascii?Q?z921sjBoNHtRaNzHh+m4oRBx3DiPultqgyOqAqFdjVplVCzSB9aCABoNhEFr?=
 =?us-ascii?Q?wCLEiHNEqsFhXV9SC3zoMNP4GqOEFPBuVOqtSVULldc2S1q8En3bbWnFBB+6?=
 =?us-ascii?Q?vK/59IUBOXqzWD5SCRy1vaPzF0MXrk5JIMciyFfJ9IeVt+CSf1SUmG7kYumZ?=
 =?us-ascii?Q?1MAMD2l47tQGLOc1RoGas9SN/q8FYA76jvt5vyYM5FrDVVTiBFzj46hU8ouF?=
 =?us-ascii?Q?Fgwjia9l2L9GwB3yxZ5YES0cYOZUwKiLzwbQoWC0MVo7zp2OqDrxnZB9YesE?=
 =?us-ascii?Q?TZVfQ58bUKTApQNkwtJWRFsywhjKYHL7aYq8eIFv6oeUQyHk2w7OMMTkyglJ?=
 =?us-ascii?Q?xUDPVyCfW1i/DZ+SCt82R6s+aKSEZaNyhpPye8XD3haruj6oNebOEhmTf78c?=
 =?us-ascii?Q?u9L43/m4fyJDPvWdF4lSGz6baX8ZRMNKqTDtdfWcdhSO07wc+3VH/P3X4KKd?=
 =?us-ascii?Q?IwrdIadtXFsnA3CQclKvXAli7JSCMTpprR1zaTJAG5FowUXLwmE4ij5b7Bl3?=
 =?us-ascii?Q?Mmj4SfrsznYA1g3piHT7bBqf2pv94fG9g7Gl9c3V2x8UMj9PpCHj4GylcXv/?=
 =?us-ascii?Q?j6ozjxQ3QxIlSRK5v7gtceNXAibF2nsxoTmMFKMono8hrs1IVuSwOr1gJ3+8?=
 =?us-ascii?Q?rn6pggBKx0mlWgVMsjNnWk6HKy4mCd4IOHByEtYXqcgT+0SHgbOdEXsxZxJ9?=
 =?us-ascii?Q?RmedqU8syvpbf/jHIPvVYgtLJpYC2bocqucqsTygHr0/C6eJyOqy2oIv/2GL?=
 =?us-ascii?Q?w+oeGQdyWtLQaCiB6+R6un2jp8lsz1tSTCgff/+BZZmGGpV0j4LwWLm+GvTg?=
 =?us-ascii?Q?OyeayIYmZlG1Sq1OWjKPzJnN5LjvKlgagOMEzT15tS78HopZM4Ms5OSO0Of6?=
 =?us-ascii?Q?ps0hRwp7/NK7r+zgTnOSVVjClvD9Bz6YhjGHCkbWfER7FEfLIsT+f1+/kRyK?=
 =?us-ascii?Q?uE/aYbzsbRIox7UJKZ3H5c6e32i4HiV3UuB4DvsvpyNbswJycXomY0x4Czgu?=
 =?us-ascii?Q?k9mzNxeL0gC3q93bGEM3DIo2EwKBRwChN8OiWCMSOz7Jq4DChVLJj5pbuevk?=
 =?us-ascii?Q?2mH4HqGBMyWvBPEFuaXReEu8v5dpmfh8Pz8LR1opPoviiqpHPnLyr/9itCDo?=
 =?us-ascii?Q?FTVJYwIz7As0hS0SbDRNnVwa9BTfhWZNHspl0u/EErHALEpHqHgCbJGIlw/q?=
 =?us-ascii?Q?jUXj0L2khjWSGTWnKYm5sglgGXNkAUWPxHJK/e7nUBGYQBi/1mYB2tbr5mhk?=
 =?us-ascii?Q?x8lhgQbEr88qqr1/mGc83dWN?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16b75d66-78d7-4718-a90e-08d946c69b1c
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Jul 2021 12:55:07.1280 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ptIj0CmTnnrDY3yl4RGsGDcT1Dg/uSWZU06LMg93BU4yuqhsQTIBYSWiX0771Cq86gTUH7ajmHtk0hz7gGOGBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1315
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10044
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 malwarescore=0
 spamscore=0 suspectscore=0 adultscore=0 mlxlogscore=830 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2107140080
X-Proofpoint-ORIG-GUID: ySfd8wxjgjHlzc2LzIcBkpVO96m_v4j5
X-Proofpoint-GUID: ySfd8wxjgjHlzc2LzIcBkpVO96m_v4j5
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
X-List-Received-Date: Wed, 14 Jul 2021 12:55:31 -0000

On Wed, Jul 14, 2021 at 08:54:29AM +0200, Petr Vorel wrote:
> Hi Daniel,
>
> > > On Thu, Jul 08, 2021 at 05:55:57PM +0200, Petr Vorel wrote:
> > > > Signed-off-by: Petr Vorel <pvorel@suse.cz>
> > > > ---
> > > >  grub-core/osdep/devmapper/getroot.c  |  7 +------
> > > >  grub-core/osdep/devmapper/hostdisk.c |  7 +------
> > > >  grub-core/osdep/linux/getroot.c      |  7 +------
> > > >  grub-core/osdep/unix/getroot.c       |  7 +------
> > > >  include/grub/osdep/major.h           | 30 ++++++++++++++++++++++++++++
> > > >  5 files changed, 34 insertions(+), 24 deletions(-)
> > > >  create mode 100644 include/grub/osdep/major.h
>
> > > May I ask you to explain in the commit message why this patch is needed?
> > It's just a small cleanup. If you're not against it, sure, I can mention it in
> > the commit message.

I am OK with the cleanup.

> Ah, you probably mean to put the description from major.h also to the commit
> message.

To some extent. I think it should be phrased a bit better in the commit message.

> Kind regards,
> Petr
>
> +/*
> + * Fix for glibc 2.25 is deprecating the namespace pollution of sys/types.h
> + * injecting major(), minor(), and makedev() into the compilation environment.
> + * See configure.ac.

It seems to me "See configure.ac." is not relevant in the GRUB source.
So, probably it should be replaced with some text from glibc configure.ac.

Daniel

