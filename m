Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jA4Li-000482-Ky
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2020 23:12:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:42133)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <MChang@suse.com>) id 1jA4Lf-00047j-JH
 for grub-devel@gnu.org; Thu, 05 Mar 2020 23:12:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1jA4Lc-0005ro-Qn
 for grub-devel@gnu.org; Thu, 05 Mar 2020 23:12:30 -0500
Received: from m9a0013g.houston.softwaregrp.com ([15.124.64.91]:38999)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1jA4Lc-0005po-JK
 for grub-devel@gnu.org; Thu, 05 Mar 2020 23:12:28 -0500
Received: FROM m9a0013g.houston.softwaregrp.com (15.121.0.190) BY
 m9a0013g.houston.softwaregrp.com WITH ESMTP FOR grub-devel@gnu.org;
 Fri,  6 Mar 2020 04:11:38 +0000
Received: from M9W0068.microfocus.com (2002:f79:bf::f79:bf) by
 M9W0067.microfocus.com (2002:f79:be::f79:be) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10; Fri, 6 Mar 2020 04:11:51 +0000
Received: from NAM11-BN8-obe.outbound.protection.outlook.com (15.124.72.11) by
 M9W0068.microfocus.com (15.121.0.191) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10 via Frontend Transport; Fri, 6 Mar 2020 04:11:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ETTmPkBqX3/eojxMf2egYNm5fpYZXORfXwph0XNOIauPYuhYeR/HTlphVWNkR28BOrCHEdVhkvrNMAPPN7V+LqzAFe/77ulbgRsgrHPbk1+1+nTaNYN5dPVcqiJ7DJjOval7emdmDlWvJt+yga6y0PC5r+q0Y1mEY33f8W1z7XR7HE+0emQp8yscb023CEJUPP5y04QiYLKpo9hyTKQ2udHHNXf5SlP5lhecYgiJBXnBUelevvQs2Ko/4xcMkmMWPl36gnwfFem8DXw3/ar27n7RRPEgV8oVOWRh1il5cJAKNLNEfu0GME9gRQxF2+XF/m6sgjHFFD7hfnkMIX/1pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2ABc2DhJnfpSXAybo25SG0tocpMlev273qEI+TfwTQ0=;
 b=O2TSM+aFW8kxTofeefMH45x9M2HA/hwNAniOJ2vk64IbHEZuUUayXDcaHBow8ySEIxs362IB7ZrupsNfeU2H9F2QlRiRcWQW4T508Tp04Olpw7UHWJJRfT+OsaGLTSUu3mr74ErJBxZ8aQLeNbjpGRwRzzPSe/OgboMObkBNxjAgLgSRLNaXRHJZ8v+iXjV0r0HP+mpErrMOVGhdRN3L0c2Qhq+AHK+szHggCrDRRZ6tQ+XJrNv3bg1CDyghNDaZOPIXURblkEWvNMYRDlMITAerMp0FsxlzJaRaRFu2Dt+y6bHF5feEdhuCq2va+ZjMHjWJ5cUkr4ACRBqq2pK9ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: spf=none (sender IP is )
 smtp.mailfrom=MChang@suse.com; 
Received: from BY5PR18MB3188.namprd18.prod.outlook.com (2603:10b6:a03:1ac::18)
 by BY5PR18MB3347.namprd18.prod.outlook.com (2603:10b6:a03:1ac::31)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.2772.18; Fri, 6 Mar
 2020 04:11:49 +0000
Received: from BY5PR18MB3188.namprd18.prod.outlook.com
 ([fe80::28ac:20e6:d692:e83]) by BY5PR18MB3188.namprd18.prod.outlook.com
 ([fe80::28ac:20e6:d692:e83%5]) with mapi id 15.20.2772.019; Fri, 6 Mar 2020
 04:11:49 +0000
Date: Fri, 6 Mar 2020 12:11:41 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] docs: Update for stopping small mbr gap support
Message-ID: <20200306041141.GA3353@mercury>
References: <20200305104001.GA32361@mercury>
 <20200305143820.qikcgpl3iabn4h6j@tomti.i.net-space.pl>
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20200305143820.qikcgpl3iabn4h6j@tomti.i.net-space.pl>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: HK2PR02CA0187.apcprd02.prod.outlook.com
 (2603:1096:201:21::23) To BY5PR18MB3188.namprd18.prod.outlook.com
 (2603:10b6:a03:1ac::18)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (36.229.19.35) by
 HK2PR02CA0187.apcprd02.prod.outlook.com (2603:1096:201:21::23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2793.15 via Frontend Transport; Fri, 6 Mar 2020 04:11:47 +0000
X-Originating-IP: [36.229.19.35]
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a9b7b15e-838d-4090-19c0-08d7c1847da6
X-MS-TrafficTypeDiagnostic: BY5PR18MB3347:
X-Microsoft-Antispam-PRVS: <BY5PR18MB33478B86AB1568F2200217EDABE30@BY5PR18MB3347.namprd18.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5516;
X-Forefront-PRVS: 0334223192
X-Forefront-Antispam-Report: SFV:NSPM;
 SFS:(10019020)(4636009)(376002)(366004)(136003)(346002)(39860400002)(396003)(189003)(199004)(52116002)(6496006)(81166006)(8936002)(6916009)(9576002)(81156014)(2906002)(8676002)(1076003)(33656002)(66946007)(33716001)(6666004)(9686003)(55016002)(5660300002)(66476007)(66556008)(478600001)(26005)(16526019)(186003)(966005)(316002)(956004)(86362001);
 DIR:OUT; SFP:1102; SCL:1; SRVR:BY5PR18MB3347;
 H:BY5PR18MB3188.namprd18.prod.outlook.com; FPR:; SPF:None; LANG:en;
 PTR:InfoNoRecords; MX:1; A:1; 
Received-SPF: None (protection.outlook.com: suse.com does not designate
 permitted sender hosts)
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: oktNWfOcCX/uuSFPA1mAQlKGh//qBPm9V1Yf4PZBFOARacTBDy8N2WdIe/fnTCsP48pP7qZUOBijKiXx+As4tbcWmOagay92pY2U4j/T+7g3+gweS/w0RpiekAbhB00XCsvaE4vS7fmzFRrcCLbrJH06p1+gCeqbGtH6LJh2iv8n3u1eFRWL601cbKWrfSl17Kt5+N9MUFUmauV7Ksw4+SpR1FmTD9wLoZ7XAk8bpqzEp+uqs9p+/V2cKtEBbLSQamzzuDyOlPDUWzMlAM8JiqlE4fJ96nYKCElXhotIT5guQGiu9s/u4vjScGgTc5PlitGXRHOiEhBg+7Yx3lp8qefp1yrRZyZ6YTaywgWrwIxMiNWGDnl/2kBS9/hH9jtd0WoGdWL/mFLo8s601Yzt+RcEuTXVv00pNzrlrYl156foRnKEJKQtOKV8JypWkFYHJwYIuB2s/mpGuy01hV70X1olxMfduAVpDZFtap4NxqfIrKflBR1u4x2zK7JlJYRLrJOpDOg+/+DoNlC0Wub47w==
X-MS-Exchange-AntiSpam-MessageData: Pk8hPR303Qe1zi1hSOPMxydY1BJKpYw09bpD/Jbz2qytGtsb2jqC1zz7uYSQVtutE0KdErVkB5JKzvq4+iVbncHjADLmqGjjysiQbgoMvgOrTgWKhajPJ5SjCoi5MtOzDTO7uhq1lka82rB705ux2g==
X-MS-Exchange-CrossTenant-Network-Message-Id: a9b7b15e-838d-4090-19c0-08d7c1847da6
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Mar 2020 04:11:49.1481 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 856b813c-16e5-49a5-85ec-6f081e13b527
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DfjapftzcvBBwXqocafIP/KGU6I4PKm98X1FyWnTlrq5VMm/wzBTXp1V+jWnooIT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR18MB3347
X-OriginatorOrg: suse.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 15.124.64.91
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
X-List-Received-Date: Fri, 06 Mar 2020 04:12:33 -0000

On Thu, Mar 05, 2020 at 03:38:20PM +0100, Daniel Kiper wrote:
> On Thu, Mar 05, 2020 at 06:40:01PM +0800, Michael Chang wrote:
> > Further to the discussion about disabling btrfs zstd support for
> > i386-pc[1], this paragraph in manual about mbr gap size doesn't seem to
> > hold true any longer.
> >
> > "You must ensure that the first partition starts at least 31 KiB (63
> > sectors) from the start of the disk"
> >
> > As in many occasions we inevitablely have to provide core image size
> > that goes beyond 31 KiB, this statement becomes a true liability as
> > people would be misguided and think it is still fine to use small MBR
> > gap, that has always been a headache in distribution's upgrade path as
> > growing new feature would render the size requirement bigger but no way
> > for the user to relocate their partitions.
> 
> Could you split this paragraph into a few sentences? Now it does not
> read very well...

OK. I'll come up with a better expression next version.

> 
> > The patch tries to correct the paragraph with a more practical size that
> > works for grub and also for modern computer systems in general.
> >
> > [1] https://lists.gnu.org/archive/html/grub-devel/2019-11/msg00025.html
> >
> > Signed-off-by: Michael Chang <mchang@suse.com>
> > ---
> >  docs/grub.texi | 20 ++++++++++++++------
> >  1 file changed, 14 insertions(+), 6 deletions(-)
> >
> > diff --git a/docs/grub.texi b/docs/grub.texi
> > index 83979af38..651468268 100644
> > --- a/docs/grub.texi
> > +++ b/docs/grub.texi
> > @@ -845,12 +845,20 @@ only be used if the @file{/boot} filesystem is on the same disk that the
> >  BIOS boots from, so that GRUB does not have to rely on guessing BIOS drive
> >  numbers.
> >
> > -The GRUB development team generally recommends embedding GRUB before the
> > -first partition, unless you have special requirements.  You must ensure that
> > -the first partition starts at least 31 KiB (63 sectors) from the start of
> > -the disk; on modern disks, it is often a performance advantage to align
> > -partitions on larger boundaries anyway, so the first partition might start 1
> > -MiB from the start of the disk.
> > +The GRUB development team generally recommends embedding GRUB before the first
> > +partition, unless you have special requirements. You must ensure that the first
> > +partition starts at least 1 MiB from the start of the disk; on modern disks, it
> 
> s/; on modern disks, it/. Additionally, on modern disks it/

OK.

> 
> > +is often a performance advantage to align partitions on larger boundaries and 1
> > +MiB is the least common multiple of many used alignment sizes. For SSD, it
> 
> s/For SSD, it/E.g. SSD, it/

OK.

> 
> > +became crucial to have the partition correctly aligned to avoid excessive
> > +read-modify-write cycles and thus modern tools set to use 1 MiB as a stardard
> > +practice.
> > +
> > +In case legacy systems that cannot boot if first partition not on the cylinder
> 
> s/In case legacy/In case of legacy/
> s/partition not/partition is not/

OK.

> 
> > +boundary, the fallback blocklist install method should remain working for them
> > +if the core image growing too much someday. Here we just can't advertise that
> > +31 KiB (63 sectors) is a sensible size any longer as that would pose great
> > +constraint to include new features as time goes by.

Thanks a lot for taking time to review.

Regards,
Michael

> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

