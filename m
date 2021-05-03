Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ldQpM-0001bY-Lu
	for mharc-grub-devel@gnu.org; Mon, 03 May 2021 01:09:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55928)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1ldQpL-0001bQ-EK
 for grub-devel@gnu.org; Mon, 03 May 2021 01:09:03 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:57166)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1ldQpG-0001OK-62
 for grub-devel@gnu.org; Mon, 03 May 2021 01:09:03 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1620018534;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=x2DrXkuUA01HRXlrg8+zWlaSz+56l8Xw2ZzXD17pBp0=;
 b=SQcK6cKnvIFUjGXqzvoGbrPE7bYE22VLx2eXoUlW0Xgav6EWF9aCMtALeSmNCpTZ2qod02
 sD+OFyS9rs8zygjGjTN+U1UGbrUM6anJkswue4u2eVrLO15hVPtBHDs5o+clP+IUuga4Ne
 0jZg2bBS7CC+4Gzek4DoYTpM9L+oGmc=
Received: from EUR04-HE1-obe.outbound.protection.outlook.com
 (mail-he1eur04lp2051.outbound.protection.outlook.com [104.47.13.51]) (Using
 TLS) by relay.mimecast.com with ESMTP id
 de-mta-37-9Lh5RqcOO5KQaksJEHHaYw-1; Mon, 03 May 2021 07:08:49 +0200
X-MC-Unique: 9Lh5RqcOO5KQaksJEHHaYw-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hNwdl6+j3TUM/IjVeQGSJhf54/lWMmxFtovnEBWVBngQAfKI696OTf+At7CzhvJuoz+dsoOEAseiSckpGzXT4ZiqpCxL5K1wdhk3wvFl71hs60L1ksOhWs3Y9x8sjO5aNFzbJpNWvNqPr9bd+z76LTuqlopmboX+tLNtRgLL0LrqeKnjb+cUloUWPMCALCsHjSFJUNVXRPhNGFpz5MT2i788z7mBBjn/lMAGRncDjkH4UMbDCvO52Zw9Gw17fF92O8WUGxYQjrZKM2nTPgUOpK2S23culYUN+AvM72K47xFRxo7KdTA/JwkRgVNHwBe+hJbP0z28qsod4f7dpL2usw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x2DrXkuUA01HRXlrg8+zWlaSz+56l8Xw2ZzXD17pBp0=;
 b=nDqIAT8xPWYxqqxML4VAOxQOU7u5o+6kd1rzEOldT/BKRwc6u/7DXFkgY3YzDjqonSwGPlxHBdQiU0xL3Ng8NWAn8+98RAP61ru7AciimaxVr+ThBJUii86pob5jN/2HhA5BgjAiQX2ZgFxuH8i5H76q/1cafleDXlETbXKcy917zPNWbDTYWPDnjnMhBk9DBD3WG3PATP5L0e4jf0DOTWovSkUUMsUfgZH3OheafTVOb3QrdOFMbH3ovc+4Dl4TdlDA3ltLcFcEdUJN+lKXcF7jCpC5lMam+BHE4/PRABix9cNMdMW0pzRq3fynzS7Y3rgtrtwpgIUYHnGJgv4uGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com (2603:10a6:803:57::28)
 by VI1PR04MB4989.eurprd04.prod.outlook.com (2603:10a6:803:60::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4065.21; Mon, 3 May
 2021 05:08:48 +0000
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::3126:1ffd:89c:bf4f]) by VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::3126:1ffd:89c:bf4f%3]) with mapi id 15.20.4065.039; Mon, 3 May 2021
 05:08:48 +0000
Date: Mon, 3 May 2021 13:08:39 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] grub-install: Add backup and restore
Message-ID: <20210503050839.GA5530@mercury>
References: <20210429113637.25476-1-xnox@ubuntu.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210429113637.25476-1-xnox@ubuntu.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-Originating-IP: [2001:b011:30d0:16ba:1086:ef04:17a4:9897]
X-ClientProxiedBy: HK2PR03CA0047.apcprd03.prod.outlook.com
 (2603:1096:202:17::17) To VI1PR04MB4991.eurprd04.prod.outlook.com
 (2603:10a6:803:57::28)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (2001:b011:30d0:16ba:1086:ef04:17a4:9897) by
 HK2PR03CA0047.apcprd03.prod.outlook.com (2603:1096:202:17::17) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4108.8 via Frontend Transport; Mon, 3 May 2021 05:08:47 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: e2dd312f-c02a-4c02-be38-08d90df18891
X-MS-TrafficTypeDiagnostic: VI1PR04MB4989:
X-Microsoft-Antispam-PRVS: <VI1PR04MB4989D9CB1751AF665ACD360DAB5B9@VI1PR04MB4989.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: bdlevBqZ8owHCimFuy6RmxaQac3v63VWUXPRiXiYAM0sNdYfHWJ9+IbGiGcBwpGFSvccYywH2QphrU0+CpFBR4gEu6xnUeGcvNLYfaZtArAwWo+7IJIENnB5qKsSYsSh8rlTBoF9hMuvdtUCUR0CUPQQrp+f8G1KPPmflYm3/6LeiSnVZwKomlgEZIBPl+CwfwqGwSXKQnkDW9NnSMZcvGKMsxII6k8aDuchSRUAxm/LNAfmtlbq0ogyxBlCMkiVC55huiagvs/02B7uy2WAeo2WbH7vjhwUanNfMwg7d4vabG1tVLYs3IPLOAl9NikMM5xZl6HcpbwReSOtj8pSRrxA9IqGBM7lhgdnCtT8+yEh5orOGfR6GtzIrpzrQhHg2aTqu/UFLlEwoWLPmU/SN1EuCcbZg44m5cff2LCTw5QLOkdmkmm2tDliZkIb9Ujmu1LrnQUq++4LBt0/xgucFRygqxtiN9o8Qot41mHbU0YVcIAeJGbCRuY2ztZRmtVxDIglif4tM/fFVe/DPoIF1jArOuAey31s9avR4nmzzHXX23F0FhRhAbcx8NiMlqkDJbUZStf7lOLb33PJ2GtF8LhNiB917wpR+mcsApIXcm4H/D1f7F9QorfJVnUXmPVG+arcTV0FYGOxm0pzuShaTBsWGMQ7FHQIijMRv8DyJsI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:VI1PR04MB4991.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(396003)(39860400002)(346002)(136003)(8676002)(30864003)(2906002)(16526019)(5660300002)(8936002)(186003)(1076003)(6496006)(52116002)(9576002)(6666004)(38100700002)(316002)(66556008)(9686003)(66476007)(86362001)(55016002)(83380400001)(66946007)(478600001)(6916009)(33716001)(966005)(33656002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?OSQSFWjORjN/BInFQZbjGvjdHe2D5eQYXXUnPnsHCUzA0alnqZKoLH5o88GV?=
 =?us-ascii?Q?ouy4nN2OSYwKA7IWCYdxFvkSk5sBg5iUJvrtoF4Hk7yWef+joF1iIgL/+Aqj?=
 =?us-ascii?Q?aQiSO2mta+3xIDsY5aaS3enTAt06YZHPyQ+33nybizC/ip7CfTEIRjNfHkxx?=
 =?us-ascii?Q?JcptNWYehP650dFrnJ0v8dDhWzdJxkO1pxsCDxN461Rbji62ZMG9MxJmXoOn?=
 =?us-ascii?Q?R+ms+RJnE65fsLqtGYKNLfzYUL6N1CVLGlNuQuq8r14s6R9Ty2WeQKsH8Qr3?=
 =?us-ascii?Q?s85XZCYE7OmOSemKvEEmn243zq3j8oTESy1GTr38V93c6xY3pegCNDhvHJiq?=
 =?us-ascii?Q?ddY0DNi2Rq+X6CPDhIzbH1sm1T6adoEtyjNXBvVycpjRuitB5RqICZ7p4BaF?=
 =?us-ascii?Q?xCYOQpgiPMP4S+yVXdaThIXng6QGB/JOWarinnik5CBUm/aKQ0X88iAs792S?=
 =?us-ascii?Q?S/uTk57cULkGl6gl6xlTK/NqzfOSK/9At01+1sHaXJEIWUKrydNLvvjld9ou?=
 =?us-ascii?Q?/VVOBopdObD91su0c4ZMF7ZMcAxHjBpB3m6lX8ULJ5O+GtFoabLtkJW/VTYB?=
 =?us-ascii?Q?3ZTFKNvEwjpakg6rQAMHu+OQ902CK6ixwZtYvM5e97ntSPBycqC/pYgy1YbZ?=
 =?us-ascii?Q?ylURwQ3CjEawBrfMMbaydjZbJV5lhWVviIFqpefUreHpDP4HR34miVxLaLEL?=
 =?us-ascii?Q?Wsgn0qKcOEGB/fiMosMyg25QmCj1lme3JsesNoeRJeO7eLb6P31jkEXMEVrX?=
 =?us-ascii?Q?gEOEpk16CietAeSGu956RmDiRKC8YuwGENrdCbykXYH1l2nD8l2VMdlMnO+1?=
 =?us-ascii?Q?Jtu9WDQLklzf/dKqfWFGFwcH4jCAPnKWQKdqV8UktDfn/WVys1O/jQwPGDoq?=
 =?us-ascii?Q?Ug2iNOojIDyBkU49U1Fsf1x/ca7L1PeqvjJXECfQTVI9psrgx3FE5Y6jAWi5?=
 =?us-ascii?Q?wTbE1ii1PqKvdmdmK8bCRcaVQjvx3ST4M2Ckv21GEsBBPWcIZ1qRC4OgKZg4?=
 =?us-ascii?Q?AIh5um4t4NEeIIF/0XunE4tPlFJjdP5XYcTBzgRi7U9Ye1CSnpyDQBeR9x0u?=
 =?us-ascii?Q?PADMC+RqOslLTB97IRsziU0GFdcrtS3tIMpCnUw2uudrflJlX0Ija1ZKXGjz?=
 =?us-ascii?Q?7SiQOKQ1O1Fjflk2VOPkyTxquAbqMp9RIgVXzbVQ4a9t5FNlpzb4eQvtLzkC?=
 =?us-ascii?Q?+ZDQQDdJlD0734MhQlQLWVCgSCYBnSwzOHY3bQqrKq5tfti9MkGdoPH9r4tu?=
 =?us-ascii?Q?muy4zLjUWucPmj8dRpuFHlinlPXjsF+aPZopVXlknrNgbT/IMRuGZejfkpVj?=
 =?us-ascii?Q?i3La2Aml2ukzIKKu49IUOXg5xbLL6qo4yaLhlT1hu4WKya72tEsEhE8YWYN3?=
 =?us-ascii?Q?/EpTDBRpILHOtRXQLWuPwsZOd5UU?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2dd312f-c02a-4c02-be38-08d90df18891
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB4991.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 May 2021 05:08:48.1466 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JPJ2TAay3SQr++AEUdA02xMcBHYmxeGfhD5MrcKbO90O8ant0rK8WB/YrSWhftIb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB4989
Received-SPF: pass client-ip=194.104.109.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 03 May 2021 05:09:03 -0000

On Thu, Apr 29, 2021 at 12:36:37PM +0100, Dimitri John Ledkov wrote:
> Refactor clean_grub_dir to create a backup of all the files, instead
> of just irrevocably removing them as the first action. If available,
> register atexit handle to restore the backup if errors occur before
> point of no return, or remove the backup if everything was
> successful. If atexit is not available, the backup remains on disk for
> manual recovery.
> 
> Some platforms defined a point of no return, i.e. after modules & core
> images were updated. Failures from any commands after that stage are
> ignored, and backup is cleanedup. For example, on EFI platforms update
> is not reverted when efibootmgr fails.

Thank you for implementing this. I think it has addressed my question in
other discussion that backup/restore may be inadvertently triggered in
some cases which is not desirable, for eg when efibootmgr errors out as
you also depicted.

> 
> Extra care is taken to ensure atexit handler is only invoked by the
> parent process and not any children forks. Some older grub codebases
> can invoke parent atexit hooks from forks, which can mess up the
> backup.
> 
> This allows safer upgrades of MBR & modules, such that
> modules/images/fonts/translations are consistent with MBR in case of
> errors. For example accidental grub-install /dev/non-existent-disk
> currently clobbers and upgrades modules in /boot/grub, despite not
> actually updating any MBR. This increases peak disk-usage slightly, by
> requiring temporarily twice the disk space to complete grub-install.
> 
> Also add modinfo.sh and *.efi to the cleanup/backup/restore codepath,
> to ensure it is also cleaned / backed up / restored.

There's a corner case that the installation can be done via blocklist,
which means restore files doesn't help at all to recover error, given
the blocklist recorded in the images no longer apply to the lately
restored core.img.

I know the blocklist is neither recommended nor enabled by default so it
is good for me to neglect that. Just to complete the message here in
case anyone else would hold an opinion otherwise. 

Thanks,
Michael

> 
> Signed-off-by: Dimitri John Ledkov <xnox@ubuntu.com>
> ---
> 
>  Changes since v2:
>  - switch from on_exit, to atexit
>  - introduce point of no return flag, as atexit doesn't know about
>    exit status and at times it is desired to declare point of no
>    return earlier and ignore some error.
>  - address review feedback wrt styling
>  - improve reliablity, verify that only parent process calls atexit
>    hook
> 
>  configure.ac                |   2 +-
>  include/grub/util/install.h |  11 +++
>  util/grub-install-common.c  | 142 ++++++++++++++++++++++++++++++++----
>  util/grub-install.c         |  33 +++++++--
>  util/grub-mknetdir.c        |   3 +
>  util/grub-mkrescue.c        |   3 +
>  util/grub-mkstandalone.c    |   2 +
>  7 files changed, 172 insertions(+), 24 deletions(-)
> 
> diff --git a/configure.ac b/configure.ac
> index 74719416c4..a5e94f360e 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -419,7 +419,7 @@ else
>  fi
>  
>  # Check for functions and headers.
> -AC_CHECK_FUNCS(posix_memalign memalign getextmntent)
> +AC_CHECK_FUNCS(posix_memalign memalign getextmntent atexit)
>  AC_CHECK_HEADERS(sys/param.h sys/mount.h sys/mnttab.h limits.h)
>  
>  # glibc 2.25 still includes sys/sysmacros.h in sys/types.h but emits deprecation
> diff --git a/include/grub/util/install.h b/include/grub/util/install.h
> index b93c73caac..d729060ce7 100644
> --- a/include/grub/util/install.h
> +++ b/include/grub/util/install.h
> @@ -275,4 +275,15 @@ extern char *grub_install_copy_buffer;
>  int
>  grub_install_is_short_mbrgap_supported (void);
>  
> +/* grub-install-common tries to make backups of modules & auxilary
> +files, and restore the backup upon failure to install core.img. There
> +are platforms with additional actions after modules & core got
> +installed in place. It is a point of no return, as core.img cannot be
> +reverted from this point onwards, and new modules should be kept
> +installed. Before performing these additional actions raise
> +grub_install_backup_ponr flag, this way failure to perform additional
> +actions will not result in reverting new modules to the old
> +ones. (i.e. in case efivars updates fails) */
> +extern size_t grub_install_backup_ponr;
> +
>  #endif
> diff --git a/util/grub-install-common.c b/util/grub-install-common.c
> index b4f28840f1..db7feae7d3 100644
> --- a/util/grub-install-common.c
> +++ b/util/grub-install-common.c
> @@ -185,38 +185,150 @@ grub_install_mkdir_p (const char *dst)
>    free (t);
>  }
>  
> +static int
> +strcmp_ext (const char *a, const char *b, const char *ext)
> +{
> +  char *bsuffix = grub_util_path_concat_ext (1, b, ext);
> +  int r = strcmp (a, bsuffix);
> +
> +  free (bsuffix);
> +  return r;
> +}
> +
> +enum clean_grub_dir_mode
> +{
> +  CLEAN,
> +  CLEAN_BACKUP,
> +  CREATE_BACKUP,
> +  RESTORE_BACKUP,
> +};
> +
> +static size_t backup_dirs_len = 0;
> +static char **backup_dirs;
> +static pid_t backup_process = 0;
> +size_t grub_install_backup_ponr = 0;
> +
>  static void
> -clean_grub_dir (const char *di)
> +clean_grub_dir_real (const char *di, enum clean_grub_dir_mode mode)
>  {
>    grub_util_fd_dir_t d;
>    grub_util_fd_dirent_t de;
> +  char suffix[2] = "";
> +
> +  if ((mode == CLEAN_BACKUP) || (mode == RESTORE_BACKUP))
> +    strcpy (suffix, "~");
>  
>    d = grub_util_fd_opendir (di);
>    if (!d)
> -    grub_util_error (_("cannot open directory `%s': %s"),
> -		     di, grub_util_fd_strerror ());
> +    {
> +      if (mode == CLEAN_BACKUP)
> +	return;
> +      grub_util_error (_("cannot open directory `%s': %s"),
> +		       di, grub_util_fd_strerror ());
> +    }
>  
>    while ((de = grub_util_fd_readdir (d)))
>      {
>        const char *ext = strrchr (de->d_name, '.');
> -      if ((ext && (strcmp (ext, ".mod") == 0
> -		   || strcmp (ext, ".lst") == 0
> -		   || strcmp (ext, ".img") == 0
> -		   || strcmp (ext, ".mo") == 0)
> -	   && strcmp (de->d_name, "menu.lst") != 0)
> -	  || strcmp (de->d_name, "efiemu32.o") == 0
> -	  || strcmp (de->d_name, "efiemu64.o") == 0)
> +
> +      if ((ext && (strcmp_ext (ext, ".mod", suffix) == 0
> +		   || strcmp_ext (ext, ".lst", suffix) == 0
> +		   || strcmp_ext (ext, ".img", suffix) == 0
> +		   || strcmp_ext (ext, ".efi", suffix) == 0
> +		   || strcmp_ext (ext, ".mo", suffix) == 0)
> +	   && strcmp_ext (de->d_name, "menu.lst", suffix) != 0)
> +	  || strcmp_ext (de->d_name, "modinfo.sh", suffix) == 0
> +	  || strcmp_ext (de->d_name, "efiemu32.o", suffix) == 0
> +	  || strcmp_ext (de->d_name, "efiemu64.o", suffix) == 0)
>  	{
> -	  char *x = grub_util_path_concat (2, di, de->d_name);
> -	  if (grub_util_unlink (x) < 0)
> -	    grub_util_error (_("cannot delete `%s': %s"), x,
> -			     grub_util_fd_strerror ());
> -	  free (x);
> +	  char *srcf = grub_util_path_concat (2, di, de->d_name);
> +
> +	  if (mode == CREATE_BACKUP)
> +	    {
> +	      char *dstf = grub_util_path_concat_ext (2, di, de->d_name, "~");
> +
> +	      if (grub_util_rename (srcf, dstf) < 0)
> +		grub_util_error (_("cannot backup `%s': %s"), srcf,
> +				 grub_util_fd_strerror ());
> +	      free (dstf);
> +	    }
> +	  else if (mode == RESTORE_BACKUP)
> +	    {
> +	      char *dstf = grub_util_path_concat (2, di, de->d_name);
> +
> +	      dstf[strlen (dstf) - 1] = 0;
> +	      if (grub_util_rename (srcf, dstf) < 0)
> +		grub_util_error (_("cannot restore `%s': %s"), dstf,
> +				 grub_util_fd_strerror ());
> +	      free (dstf);
> +	    }
> +	  else
> +	    {
> +	      if (grub_util_unlink (srcf) < 0)
> +		grub_util_error (_("cannot delete `%s': %s"), srcf,
> +				 grub_util_fd_strerror ());
> +	    }
> +	  free (srcf);
>  	}
>      }
>    grub_util_fd_closedir (d);
>  }
>  
> +static void
> +restore_backup_atexit (void)
> +{
> +  /* some child inherited atexit handler, did not clear it, and
> +   * called it, skip clean or restore logic */
> +  if (backup_process != getpid ())
> +    return;
> +
> +  for (size_t i = 0; i < backup_dirs_len; i++)
> +    {
> +      /* if past point of no return simply clean the
> +         backups.  Otherwise cleanup newly installed files,
> +         and restore the backups */
> +      if (grub_install_backup_ponr == 1)
> +	clean_grub_dir_real (backup_dirs[i], CLEAN_BACKUP);
> +      else
> +	{
> +	  clean_grub_dir_real (backup_dirs[i], CLEAN);
> +	  clean_grub_dir_real (backup_dirs[i], RESTORE_BACKUP);
> +	}
> +      free (backup_dirs[i]);
> +    }
> +
> +  backup_dirs_len = 0;
> +
> +  free (backup_dirs);
> +}
> +
> +static void
> +append_to_backup_dirs (const char *dir)
> +{
> +  if (backup_dirs_len == 0)
> +    backup_dirs = xmalloc (sizeof (char *) * (backup_dirs_len + 1));
> +  else
> +    backup_dirs =
> +      xrealloc (backup_dirs, sizeof (char *) * (backup_dirs_len + 1));
> +  backup_dirs[backup_dirs_len] = strdup (dir);
> +  backup_dirs_len++;
> +  if (backup_process == 0)
> +    {
> +      atexit (restore_backup_atexit);
> +      backup_process = getpid ();
> +    }
> +}
> +
> +static void
> +clean_grub_dir (const char *di)
> +{
> +  clean_grub_dir_real (di, CLEAN_BACKUP);
> +  clean_grub_dir_real (di, CREATE_BACKUP);
> +#if defined(HAVE_ATEXIT)
> +  append_to_backup_dirs (di);
> +#endif
> +}
> +
>  struct install_list
>  {
>    int is_default;
> diff --git a/util/grub-install.c b/util/grub-install.c
> index a0babe3eff..f85cf473ff 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -1719,10 +1719,14 @@ main (int argc, char *argv[])
>  			
>  	/*  Now perform the installation.  */
>  	if (install_bootsector)
> -	  grub_util_bios_setup (platdir, "boot.img", "core.img",
> -				install_drive, force,
> -				fs_probe, allow_floppy, add_rs_codes,
> -				!grub_install_is_short_mbrgap_supported ());
> +	  {
> +	    grub_util_bios_setup (platdir, "boot.img", "core.img",
> +				  install_drive, force,
> +				  fs_probe, allow_floppy, add_rs_codes,
> +				  !grub_install_is_short_mbrgap_supported ());
> +
> +	    grub_install_backup_ponr = 1;
> +	  }
>  	break;
>        }
>      case GRUB_INSTALL_PLATFORM_SPARC64_IEEE1275:
> @@ -1746,10 +1750,14 @@ main (int argc, char *argv[])
>  			
>  	/*  Now perform the installation.  */
>  	if (install_bootsector)
> -	  grub_util_sparc_setup (platdir, "boot.img", "core.img",
> -				 install_drive, force,
> -				 fs_probe, allow_floppy,
> -				 0 /* unused */, 0 /* unused */ );
> +	  {
> +	    grub_util_sparc_setup (platdir, "boot.img", "core.img",
> +				   install_drive, force,
> +				   fs_probe, allow_floppy,
> +				   0 /* unused */, 0 /* unused */ );
> +
> +	    grub_install_backup_ponr = 1;
> +	  }
>  	break;
>        }
>  
> @@ -1776,6 +1784,8 @@ main (int argc, char *argv[])
>  	  grub_elf = grub_util_path_concat (2, core_services, "grub.elf");
>  	  grub_install_copy_file (imgfile, grub_elf, 1);
>  
> +	  grub_install_backup_ponr = 1;
> +
>  	  f = grub_util_fopen (mach_kernel, "a+");
>  	  if (!f)
>  	    grub_util_error (_("Can't create file: %s"), strerror (errno));
> @@ -1878,6 +1888,8 @@ main (int argc, char *argv[])
>  	  boot_efi = grub_util_path_concat (2, core_services, "boot.efi");
>  	  grub_install_copy_file (imgfile, boot_efi, 1);
>  
> +	  grub_install_backup_ponr = 1;
> +
>  	  f = grub_util_fopen (mach_kernel, "r+");
>  	  if (!f)
>  	    grub_util_error (_("Can't create file: %s"), strerror (errno));
> @@ -1916,6 +1928,9 @@ main (int argc, char *argv[])
>        {
>  	char *dst = grub_util_path_concat (2, efidir, efi_file);
>  	grub_install_copy_file (imgfile, dst, 1);
> +
> +	grub_install_backup_ponr = 1;
> +
>  	free (dst);
>        }
>        if (!removable && update_nvram)
> @@ -1967,6 +1982,8 @@ main (int argc, char *argv[])
>        break;
>      }
>  
> +  grub_install_backup_ponr = 1;
> +
>    fprintf (stderr, "%s\n", _("Installation finished. No error reported."));
>  
>    /* Free resources.  */
> diff --git a/util/grub-mknetdir.c b/util/grub-mknetdir.c
> index 602574d52e..c9ea345b37 100644
> --- a/util/grub-mknetdir.c
> +++ b/util/grub-mknetdir.c
> @@ -159,6 +159,9 @@ process_input_dir (const char *input_dir, enum grub_install_plat platform)
>    grub_install_make_image_wrap (input_dir, prefix, output,
>  				0, load_cfg,
>  				targets[platform].mkimage_target, 0);
> +
> +  grub_install_backup_ponr = 1;
> +
>    grub_install_pop_module ();
>  
>    /* TRANSLATORS: First %s is replaced by platform name. Second one by filename.  */
> diff --git a/util/grub-mkrescue.c b/util/grub-mkrescue.c
> index 51831027f7..cc87fde38e 100644
> --- a/util/grub-mkrescue.c
> +++ b/util/grub-mkrescue.c
> @@ -530,6 +530,9 @@ main (int argc, char *argv[])
>  			       boot_grub, plat);
>        source_dirs[plat] = xstrdup (grub_install_source_directory);
>      }
> +
> +  grub_install_backup_ponr = 1;
> +
>    if (system_area == SYS_AREA_AUTO || grub_install_source_directory)
>      {
>        if (source_dirs[GRUB_INSTALL_PLATFORM_I386_PC]
> diff --git a/util/grub-mkstandalone.c b/util/grub-mkstandalone.c
> index edf309717c..3d23ee71e5 100644
> --- a/util/grub-mkstandalone.c
> +++ b/util/grub-mkstandalone.c
> @@ -318,6 +318,8 @@ main (int argc, char *argv[])
>    grub_install_copy_files (grub_install_source_directory,
>  			   boot_grub, plat);
>  
> +  grub_install_backup_ponr = 1;
> +
>    char *memdisk_img = grub_util_make_temporary_file ();
>  
>    memdisk = grub_util_fopen (memdisk_img, "wb");
> -- 
> 2.27.0
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


