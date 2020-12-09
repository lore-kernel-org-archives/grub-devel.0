Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmrpM-0000Vh-GF
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2020 00:15:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40978)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1kmrpH-0000VP-FE
 for grub-devel@gnu.org; Wed, 09 Dec 2020 00:15:43 -0500
Received: from de-smtp-delivery-102.mimecast.com ([51.163.158.102]:29277)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1kmrpA-0003l9-HW
 for grub-devel@gnu.org; Wed, 09 Dec 2020 00:15:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1607490929;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Sz50jD7pke2sBybYFacGXdxO020SoJ9z5lL+MSUc08Y=;
 b=FmoP+aeiwqqY6Cvcs8UPUhHr00uuCjchUpf9hooAjwhXp/twoy5woHXdBH5XcQoRoXLL/+
 +97WfPPZQZVYe4PHvgBFdrAAkKI+3wtp8DnmFv+s6f6PPFYqO/Me8jX6hqeRXpxRJv8Bpc
 4aki6iEz0bv/f+Ta8XdkeI1o9QaSo9g=
Received: from EUR05-DB8-obe.outbound.protection.outlook.com
 (mail-db8eur05lp2108.outbound.protection.outlook.com [104.47.17.108])
 (Using TLS) by relay.mimecast.com with ESMTP id
 de-mta-21--2pPR-SrPD6ZjXICB-vrrg-1; Wed, 09 Dec 2020 06:15:26 +0100
X-MC-Unique: -2pPR-SrPD6ZjXICB-vrrg-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Ow2PyHjgC15Y9Kve1aDVFdSHUwdtSrXdkfgxddY+4JJsv4NGJVc9pbE3A2gjiZiJLeQclgEnMVTU31RHgD8CxE6fkZR8PeoptDNi7cllmeYXyXaTE0sC0OjwSJek47l3My1oWdibg7iX4i2yPzhh8NCOKEHhe8lCL/kRly5e03gsFk0KcrZTfecowFiI920Bo5wV5t05Pf+a2ZhDhAp88NEeEzNSkpJQAOlL1mnOQGYCtbi5dIsv0dZ5pkfJYIUGG3Wsg1EUOwjEWeVOqAf3bykOGjeCQnpsammcWEW4c9exFGzaLbUyhngvha/0wRxx4PHWaE/PqbI86zL+cE7iqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sz50jD7pke2sBybYFacGXdxO020SoJ9z5lL+MSUc08Y=;
 b=Mer631dKOVez6O6rd4UbnUM60Ij1/MlrADEqi8c9WdkxGTmisogJNXqN5VV+6xexvF7pVAtLjFSu9RHpZ4r6TtkjKzsh+LOjO1dT5cnDixM1k37tkNeeswXfFmqnqUUlSHu8gC8xuYatNM+WFLteWzA8SrJ7QOGxc14p3IJXRKSUBjlUCByAwb75yHZsgjNLpIDFFwLzoky6FQ7IQV249Z3gFdofNr4pDt9l85boAGf8F4WR4s09Vh2eGOa28ko+mMKGh/DGYLrjjKGa29UsNSiKJc1KCZAd2szWPep0o1p9wEhmE0r4tnJy+Fy1dHJqZkD7ax7duzJTY2Aq6g/dQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: ubuntu.com; dkim=none (message not signed)
 header.d=none;ubuntu.com; dmarc=none action=none header.from=suse.com;
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com (2603:10a6:803:57::28)
 by VI1PR04MB6960.eurprd04.prod.outlook.com (2603:10a6:803:12d::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3632.17; Wed, 9 Dec
 2020 05:15:25 +0000
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::3103:76b1:ed7f:8994]) by VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::3103:76b1:ed7f:8994%7]) with mapi id 15.20.3632.023; Wed, 9 Dec 2020
 05:15:25 +0000
Date: Wed, 9 Dec 2020 13:15:16 +0800
From: Michael Chang <mchang@suse.com>
To: Dimitri John Ledkov <xnox@ubuntu.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCHv2] grub-install: Add backup and restore
Message-ID: <20201209051516.GA6273@mercury>
References: <20200825233820.315098-1-xnox@ubuntu.com>
 <20201207123728.100393-1-xnox@ubuntu.com>
 <20201208031700.GA10094@mercury>
 <CANBHLUgV2h5JoXyx7LhDNm2WmD89o=0N-xotOpMSZFzm6L9X6Q@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANBHLUgV2h5JoXyx7LhDNm2WmD89o=0N-xotOpMSZFzm6L9X6Q@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-Originating-IP: [2001:b011:30d0:3a16:e73d:ae23:13d6:2215]
X-ClientProxiedBy: HKAPR04CA0016.apcprd04.prod.outlook.com
 (2603:1096:203:d0::26) To VI1PR04MB4991.eurprd04.prod.outlook.com
 (2603:10a6:803:57::28)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (2001:b011:30d0:3a16:e73d:ae23:13d6:2215) by
 HKAPR04CA0016.apcprd04.prod.outlook.com (2603:1096:203:d0::26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3654.12 via Frontend Transport; Wed, 9 Dec 2020 05:15:24 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a9f38a64-70a6-4fb9-46cf-08d89c016faa
X-MS-TrafficTypeDiagnostic: VI1PR04MB6960:
X-Microsoft-Antispam-PRVS: <VI1PR04MB6960692D9F334230E71742A0ABCC0@VI1PR04MB6960.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8273;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: FYTQrOOsQI3TfLQy7Bj5JHu20x/O6KjTSC6vDOxLFv9Jm+Xx0C8++ger68+r1bDc+fEQ6sbzCYP4fykGqE3Pvqtmni0w7oaRX7atuexi+MrLGg8MS13+rks5VjGo0xmJD2QaawBeqbXpg+Fw5klpZBvI9kjz0keFiLJOkl2SHpKU1Zu3p6dtrPqzmZbaTI1EOQFesAZ4gm7v1Lz/pSYVhS/cLgSnAYYAoNbRtV5k2LPiAiNyQpmov/bNAR/Ga8cPrih3epgu7S5NhCmtQf8lXpJ7FOyyCxQfnvNEndNLts5Ns9pXzIUcBaJvHHr6n29l3LHdeVamiaLXradWXmHLVjTXnFjJu64y0ipW+tDR/MR2QpJbE4VlCwCK+pI6s7K577aixfeu4nIvX5ekxE80Wg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:VI1PR04MB4991.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(376002)(136003)(366004)(2906002)(186003)(33656002)(5660300002)(66476007)(1076003)(33716001)(55016002)(9576002)(4326008)(9686003)(66946007)(16526019)(86362001)(83380400001)(8936002)(966005)(8676002)(508600001)(6666004)(66556008)(6496006)(6916009)(30864003)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?fjw3nsNIf0aPqD7WsCzw5aQmmg3T54BzBlQmvB3Av3oYZniWJC7C6kHHQ2Xd?=
 =?us-ascii?Q?AxPHg/gnJcPN3QwBy1Cp9Uu/wGh3oOZm8WZx0USymJAtz8o9wt6MrOtUX8x4?=
 =?us-ascii?Q?ut/BnwWQqSuNJ98RgLBrBMibk02gYiY2okR8sxkRL2lI1MgD16O4Mfao+nfV?=
 =?us-ascii?Q?cK9u0blHFhbNt1qVVKARHoH7aXohsZjI0GJ0sNRSawj+h4XhuerwAFpAQlrx?=
 =?us-ascii?Q?VgCcnJFFuJsMQvQlkuBIB69f6CCg76TGBRteH0QqP9cWNI6wjb9VgUnRjOJY?=
 =?us-ascii?Q?0z8kJPM+1D9Jka0P3dvgYhOL9bveomcoaEOgWj6O4sgbFKVkVbBZZrdV9Fy0?=
 =?us-ascii?Q?4C8C4Ggp4PQBL+AG9vmAZrxmm56dLVibFvl9ztN8T5VC5CgDfJPYoXjryhkm?=
 =?us-ascii?Q?9K9ZI97q7TT+vOGEiYP3I9XgjdiVwXITwUhp9dkEiBxAQ+lFqRj5P9xhg9zb?=
 =?us-ascii?Q?w0bJI9+4lnbO7Tk2fwL6Mdo2Np1WeWPljHGz0Jehr4aQwdWlbzLbt1vC6Q4g?=
 =?us-ascii?Q?5kADPvkKWqu2XXDKlec8lhXU/k2Ipus6GBTDPf68FDBBffF2Vn0WRFAE6LLJ?=
 =?us-ascii?Q?nON75MprJDaLiJaufCzY7lfStfxR831s01HvwH6khGAl5KfhsnPpnOG5R74q?=
 =?us-ascii?Q?H76E8shCPr6AUMaT/6p77xmDxye+rYl5ZYKZ0IiXb1dTjPlTmA1cDzixJl80?=
 =?us-ascii?Q?CknX8zKrSVYZs/fMMgdEYE9Hyptku+Tbm1n+64+gPy3JGi79TGHoced5oLo5?=
 =?us-ascii?Q?zSQgo60RQw84yEQlaeziajuE+N6BjT7O4m/OUuMmCB6T+FLft2SEpJpIOZOj?=
 =?us-ascii?Q?Fh/6jB6OyEHrrvw60aKekT/1SnwXPgdAUMuFFBW3fkRy5frczKsyg0z99ZIk?=
 =?us-ascii?Q?Ee6HRIMscu8zhuP0y7goHpFWtfMQWN5rhx1AGUjwBVxNNutUQTy9N2cp+AH1?=
 =?us-ascii?Q?Vd/cxeAI6bkznorHDIbHfvUg0A+67fw23+O3sI+Xu9f6UA9D6aDMS47mwMGH?=
 =?us-ascii?Q?YBDr9RBk2Si2gq/KP6ONHXWDjY+VH8OtMyqWhP2r63xJPmQZF8UxT+twVzyE?=
 =?us-ascii?Q?T6D9eFE8?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB4991.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2020 05:15:25.4036 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-Network-Message-Id: a9f38a64-70a6-4fb9-46cf-08d89c016faa
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ur932b5Datjj1mYhRUVAFHosUDyFlpGhwqWF7DSEarrh5p8eXRbgBSEaPKn7W+2a
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6960
Received-SPF: pass client-ip=51.163.158.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 09 Dec 2020 05:15:43 -0000

On Tue, Dec 08, 2020 at 05:58:40AM +0000, Dimitri John Ledkov wrote:
> On Tue, 8 Dec 2020, 03:17 Michael Chang, <mchang@suse.com> wrote:
> 
> > On Mon, Dec 07, 2020 at 12:37:28PM +0000, Dimitri John Ledkov wrote:
> > > Refactor clean_grub_dir to create a backup of all the files, instead
> > > of just irrevocably removing them as the first action. If available,
> > > register on_exit handle to restore the backup if any errors occur, or
> > > remove the backup if everything was successful. If on_exit is not
> > > available, the backup remains on disk for manual recovery.
> > >
> > > This allows safer upgrades of MBR & modules, such that
> > > modules/images/fonts/translations are consistent with MBR in case of
> > > errors. For example accidental grub-install /dev/non-existent-disk
> > > currently clobbers and upgrades modules in /boot/grub, despite not
> > > actually updating any MBR. This increases peak disk-usage slightly, by
> > > requiring temporarily twice the disk space to complete grub-install.
> >
> > I'd love to have the described problem fixed too, as it helps a lot in
> > the update path to survive grub-install error which can be contributed
> > by many different reasons, even though grub has to stay with old version
> > but still much better than unbootable system.
> >
> > But here I have a concern, as to what will happen if the error comes
> > after image installation ? For example, the efibootmgr may fail to
> > register boot entry after copying the images to efi partition. It looks
> > to me that the restoring backup would be triggerd incorrectly for the
> > new image to load restored old backups.
> >
> > Would you please help to clarify that ?
> >
> 
> 
> On Ubuntu we install secureboot signed prebuilt EFI images only which
> prohibit module loading. Hence usually it is irrelevant if the EFI grub
> modules are old or new.
> 
> And we do not call efibootmgr at all, as it does excessive writes to
> efivars. Instead we don't even try to update efivars if there is no need.
> It was submitted to this mailing list but I am not sure on the acceptance
> status https://lists.gnu.org/archive/html/grub-devel/2019-03/msg00123.html
> 
> Above two things make EFI updates less fatal, as it is harder for a
> prebuilt signed grub, which does not use modules, to fail booting. Unlike
> i386-pc case.

My concern is exactly that these are not upstreamed yet so accepting the
patch would be premature. Either it has to be adapted to satisfy the
expected behavior of existing codebase or wait until those dependent
patches gets merged.

Besides, other architecture like openfirmware would update nvram in a
similar fashion to uefi but cannot be covered by the aforementioned
efivars enhacement patch.

> 
> And to answer your immediate question - the new EFI image will be used for
> boot without rolling back.
> 
> Also, I am not sure how everyone installs signed grubs. Thus adding support
> for ESP backup and restore might be futile upstream. As far as I can tell
> it is safe to call grub-install on Ubuntu, whereas it might not be on other
> distros. As Ubuntu preserves / reinstalls signed grub EFI images, instead
> of generating a new random one and putting it on ESP thus causing failure
> to boot with secureboot due to effectively replacing signed grub with an
> unsigned one. And for resilient boot we have support for maintaining and
> synchronising multiple ESP for Linux raid.

Installing signed grub can happen in parallel with any unsigned one
installed by grub-install as long as they didn't overlap in the position
on EFI System partition. For that matters the efibootmgr is used to
manage them.

The signed grub is so far not controlled by grub-install, so should be
disregared at this moment. The entire backup/recovery should be done
only for those made aware by grub-install.

> 
> I kind of wish we'd prebuilt more core images at package build time and
> simply copy them around. Not just the ones that have signing. Instead of
> invoking mkimage on every installed system.
> 
> Nonetheless, it should be possible to hook up more files and directories to
> perform backup, cleanup and restore on. Is there is a desire. The function
> calls simply need to be added in the appropriate places.

IMHO the hook should be unregistered right after the state is considered
complete for new image and modules, or it would be triggered
inadvertently if any error comes after that and hence render the system
incompete again by restoring old backup.

Thanks,
Michael

> 
> 
> > >
> > > Also add modinfo.sh to the cleanup/backup/restore codepath, to ensure
> > > it is also cleaned / backed up / restored.
> > >
> > > Signed-off-by: Dimitri John Ledkov <xnox@ubuntu.com>
> > > ---
> > >
> > >  Changes since v1: as reported on linux-ext4 mailing list and debugged
> > >  by Colin Watson, the grub_util_path_concat_ext call was incorrect in
> > >  the restore backup case as there was no extention needed. Instead the
> > >  call is corrected to just grub_util_path_concat.
> > >
> > >  This patch is now shipped in Ubuntu & Debian in multiple series. It
> > >  would be nice to have this merged upstream, as it greatly improves
> > >  grub upgrades and prevents missmatches of MBR & modules.
> > >
> > >  configure.ac               |   2 +-
> > >  util/grub-install-common.c | 105 +++++++++++++++++++++++++++++++------
> > >  2 files changed, 91 insertions(+), 16 deletions(-)
> > >
> > > diff --git a/configure.ac b/configure.ac
> > > index 7c10a4db7..71cd414c3 100644
> > > --- a/configure.ac
> > > +++ b/configure.ac
> > > @@ -419,7 +419,7 @@ else
> > >  fi
> > >
> > >  # Check for functions and headers.
> > > -AC_CHECK_FUNCS(posix_memalign memalign getextmntent)
> > > +AC_CHECK_FUNCS(posix_memalign memalign getextmntent on_exit)
> > >  AC_CHECK_HEADERS(sys/param.h sys/mount.h sys/mnttab.h limits.h)
> > >
> > >  # glibc 2.25 still includes sys/sysmacros.h in sys/types.h but emits
> > deprecation
> > > diff --git a/util/grub-install-common.c b/util/grub-install-common.c
> > > index 277eaf4e2..74584b92b 100644
> > > --- a/util/grub-install-common.c
> > > +++ b/util/grub-install-common.c
> > > @@ -185,38 +185,113 @@ grub_install_mkdir_p (const char *dst)
> > >    free (t);
> > >  }
> > >
> > > +static int
> > > +strcmp_ext (const char *a, const char *b, const char *ext)
> > > +{
> > > +  char *bsuffix = grub_util_path_concat_ext (1, b, ext);
> > > +  int r = strcmp (a, bsuffix);
> > > +  free (bsuffix);
> > > +  return r;
> > > +}
> > > +
> > > +enum clean_grub_dir_mode
> > > +{
> > > +  CLEAN = 0,
> > > +  CLEAN_BACKUP = 1,
> > > +  CREATE_BACKUP = 2,
> > > +  RESTORE_BACKUP = 3,
> > > +};
> > > +
> > >  static void
> > > -clean_grub_dir (const char *di)
> > > +clean_grub_dir_real (const char *di, enum clean_grub_dir_mode mode)
> > >  {
> > >    grub_util_fd_dir_t d;
> > >    grub_util_fd_dirent_t de;
> > > +  char suffix[2] = "";
> > > +
> > > +  if ((mode == CLEAN_BACKUP) || (mode == RESTORE_BACKUP))
> > > +    {
> > > +      strcpy (suffix, "-");
> > > +    }
> > >
> > >    d = grub_util_fd_opendir (di);
> > >    if (!d)
> > > -    grub_util_error (_("cannot open directory `%s': %s"),
> > > -                  di, grub_util_fd_strerror ());
> > > +    {
> > > +      if (mode == CLEAN_BACKUP)
> > > +     return;
> > > +      grub_util_error (_("cannot open directory `%s': %s"),
> > > +                    di, grub_util_fd_strerror ());
> > > +    }
> > >
> > >    while ((de = grub_util_fd_readdir (d)))
> > >      {
> > >        const char *ext = strrchr (de->d_name, '.');
> > > -      if ((ext && (strcmp (ext, ".mod") == 0
> > > -                || strcmp (ext, ".lst") == 0
> > > -                || strcmp (ext, ".img") == 0
> > > -                || strcmp (ext, ".mo") == 0)
> > > -        && strcmp (de->d_name, "menu.lst") != 0)
> > > -       || strcmp (de->d_name, "efiemu32.o") == 0
> > > -       || strcmp (de->d_name, "efiemu64.o") == 0)
> > > +      if ((ext && (strcmp_ext (ext, ".mod", suffix) == 0
> > > +                || strcmp_ext (ext, ".lst", suffix) == 0
> > > +                || strcmp_ext (ext, ".img", suffix) == 0
> > > +                || strcmp_ext (ext, ".mo", suffix) == 0)
> > > +        && strcmp_ext (de->d_name, "menu.lst", suffix) != 0)
> > > +       || strcmp_ext (de->d_name, "modinfo.sh", suffix) == 0
> > > +       || strcmp_ext (de->d_name, "efiemu32.o", suffix) == 0
> > > +       || strcmp_ext (de->d_name, "efiemu64.o", suffix) == 0)
> > >       {
> > > -       char *x = grub_util_path_concat (2, di, de->d_name);
> > > -       if (grub_util_unlink (x) < 0)
> > > -         grub_util_error (_("cannot delete `%s': %s"), x,
> > > -                          grub_util_fd_strerror ());
> > > -       free (x);
> > > +       char *srcf = grub_util_path_concat (2, di, de->d_name);
> > > +
> > > +       if (mode == CREATE_BACKUP)
> > > +         {
> > > +           char *dstf = grub_util_path_concat_ext (2, di, de->d_name,
> > "-");
> > > +           if (grub_util_rename (srcf, dstf) < 0)
> > > +             grub_util_error (_("cannot backup `%s': %s"), srcf,
> > > +                              grub_util_fd_strerror ());
> > > +           free (dstf);
> > > +         }
> > > +       else if (mode == RESTORE_BACKUP)
> > > +         {
> > > +           char *dstf = grub_util_path_concat (2, di, de->d_name);
> > > +           dstf[strlen (dstf) - 1] = 0;
> > > +           if (grub_util_rename (srcf, dstf) < 0)
> > > +             grub_util_error (_("cannot restore `%s': %s"), dstf,
> > > +                              grub_util_fd_strerror ());
> > > +           free (dstf);
> > > +         }
> > > +       else
> > > +         {
> > > +           if (grub_util_unlink (srcf) < 0)
> > > +             grub_util_error (_("cannot delete `%s': %s"), srcf,
> > > +                              grub_util_fd_strerror ());
> > > +         }
> > > +       free (srcf);
> > >       }
> > >      }
> > >    grub_util_fd_closedir (d);
> > >  }
> > >
> > > +static void
> > > +restore_backup_on_exit (int status, void *arg)
> > > +{
> > > +  if (status == 0)
> > > +    {
> > > +      clean_grub_dir_real ((char *) arg, CLEAN_BACKUP);
> > > +    }
> > > +  else
> > > +    {
> > > +      clean_grub_dir_real ((char *) arg, CLEAN);
> > > +      clean_grub_dir_real ((char *) arg, RESTORE_BACKUP);
> > > +    }
> > > +  free (arg);
> > > +  arg = NULL;
> > > +}
> > > +
> > > +static void
> > > +clean_grub_dir (const char *di)
> > > +{
> > > +  clean_grub_dir_real (di, CLEAN_BACKUP);
> > > +  clean_grub_dir_real (di, CREATE_BACKUP);
> > > +#if defined(HAVE_ON_EXIT)
> > > +  on_exit (restore_backup_on_exit, strdup (di));
> > > +#endif
> > > +}
> > > +
> > >  struct install_list
> > >  {
> > >    int is_default;
> > > --
> > > 2.27.0
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >


