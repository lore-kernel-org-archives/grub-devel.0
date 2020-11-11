Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kcgyf-00026p-GK
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2020 22:39:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50530)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1kcgyd-00026h-QB
 for grub-devel@gnu.org; Tue, 10 Nov 2020 22:39:19 -0500
Received: from de-smtp-delivery-52.mimecast.com ([62.140.7.52]:45391)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1kcgya-0002nQ-Us
 for grub-devel@gnu.org; Tue, 10 Nov 2020 22:39:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1605065952;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ER0Vb8WO8F8UkxjfIa1irpwOcSe9/LpBjipsi+SHas8=;
 b=R1rC7RktxvwUToaz0nhDKCG3C9ssIrWzNX7rld4PvqGybPWwCmNJqt9GFAm0jEd7yw9zHv
 Qk0PUS9C7N+Z5E1V6dKgFg/CGZYxclsOTOu7M96uBQ4g2M+OYh/AKT+dXqV9Fs4DNXJ9a8
 jueVSg633APbVNwUo0uBN0Ejpfoe/Hc=
Received: from EUR04-DB3-obe.outbound.protection.outlook.com
 (mail-db3eur04lp2053.outbound.protection.outlook.com [104.47.12.53]) (Using
 TLS) by relay.mimecast.com with ESMTP id
 de-mta-36-A3xL25kVO12Epfm-_f6hOA-1; Wed, 11 Nov 2020 04:39:11 +0100
X-MC-Unique: A3xL25kVO12Epfm-_f6hOA-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=EyJjFVUKAF8uAJxH9nIocoGOygs7HatNbohjnSarCmS/vAK1kCgz6HZ7scjxgCiYmpsSmhijClHiEMoxOGfyXpMui5qbT2STIHXIiMPCotpSUR4wHJUQOKoE80PrGoirB3DADq4/c6BwOAx8VclI7wBuFoYSJvnCTpFUQEilOwZSHFGfw0HfQHS0teSy0RBO/Mdu6cGrHI1emXTbPqKhbt0sUD/jYF5j5UmRtMGfj2kAYyqMv6YLHtRAVr0CsrsU8FYVKunKSvkq0QMJx1suFJ/Omgn8I2G2ceHez64VTFCT/hQTHelkuq3J/6/XvnWPNLKbcq37Cw0hrheIF4SXLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ER0Vb8WO8F8UkxjfIa1irpwOcSe9/LpBjipsi+SHas8=;
 b=YRea3oCerKBIhq2gwUYrkwpq3yuO3nI9TwHH5BpAPzDZSRmob/xKJfE8qntRQsMw4U/bwrHDFWyIsWtPhAfvhEXRDS8S06cr7jlrYHELC5PzG8gCsHVI7q6jd53yKXdsEvMfq+Gb1vD+qwlGOzdvlST1a3Ct+kRRAUAU5zPXOMH38yhNnGnSZ67kDkUKlP06yijbrOxopiErc0n2gT8677hPWOvxKNL36OGXZvGVs5QuZXAwYPRkwUK2NYRL3LW1yN9sP96/jnL8SjFJigepJV8Fc7m/q26bu7e24/kIc7sHPIRqusFSvTnVxS/6DLDR0wWhVBXvW6itSJo3uoByag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com (2603:10a6:803:57::28)
 by VI1PR04MB5630.eurprd04.prod.outlook.com (2603:10a6:803:e6::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3541.25; Wed, 11 Nov
 2020 03:39:09 +0000
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::3103:76b1:ed7f:8994]) by VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::3103:76b1:ed7f:8994%7]) with mapi id 15.20.3541.025; Wed, 11 Nov 2020
 03:39:09 +0000
Date: Wed, 11 Nov 2020 11:38:58 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/2] Warn on small MBR gaps on complicated setups
Message-ID: <20201111033858.GA6134@mercury>
References: <CAEaD8JMimJVTnPHtYqVKAcnzdb7hKtGwnj3JeuDYEnvjz-bykA@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JMimJVTnPHtYqVKAcnzdb7hKtGwnj3JeuDYEnvjz-bykA@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-Originating-IP: [2001:b011:30d0:3b68:cf7:2e1a:304e:3fbb]
X-ClientProxiedBy: HKAPR03CA0011.apcprd03.prod.outlook.com
 (2603:1096:203:c8::16) To VI1PR04MB4991.eurprd04.prod.outlook.com
 (2603:10a6:803:57::28)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (2001:b011:30d0:3b68:cf7:2e1a:304e:3fbb) by
 HKAPR03CA0011.apcprd03.prod.outlook.com (2603:1096:203:c8::16) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3564.14 via Frontend Transport; Wed, 11 Nov 2020 03:39:08 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 7fe1b922-521a-4fab-adad-08d885f358d8
X-MS-TrafficTypeDiagnostic: VI1PR04MB5630:
X-Microsoft-Antispam-PRVS: <VI1PR04MB563066898B536A879A8BB3F4ABE80@VI1PR04MB5630.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2582;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: X6mFBfXc7M1kQ11UchoMmfvfK99JSszNQzCN8A6xF2oq6+esKrjHJFMY13MfqLPXmQBnwE95hYRBD7gTSTfC2l9lTOcw1SYAYgQ71gSJzkdwuznJr5CLOUqVy2I0Kx4KYHQLSFZuy7deV14cYKJp1uVLFcIam51AEyPPNidPos5nPSjW22Ve/u/dEUmbx/E/nkGdm1sQ7ipQTfL6DijE+AVGVkTJk0+Ft4KfahlPWG0pdsQWZz9D7Vjjy4yS29PR7wjhl3U2i6qaE6l8OYlVCti+YPP6hQuAElQt9eMK4Dr9MH0hTQg/GYt2MWNin68AH6o9JwiuH5Syb8t9nGjYxMCpRsUXw3zyLuoB2OKxek7NAr6QJxzIojdq9cLHiXT1H5PlJPgWweEqx/ikL+4/Qw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:VI1PR04MB4991.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(346002)(136003)(366004)(376002)(396003)(8676002)(2906002)(478600001)(52116002)(6496006)(316002)(9686003)(6916009)(33716001)(53546011)(9576002)(55016002)(5660300002)(966005)(8936002)(83380400001)(1076003)(86362001)(16526019)(6666004)(66556008)(66476007)(66946007)(33656002)(186003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?eOYR1oSCVeXbx+LjY5/Ab5KFvoQH0UrUKUyfOcGjxIYAXg5k6uMS5NkBltIq?=
 =?us-ascii?Q?i1DnKw2VfU7AL096/LI7Jlgfj89uqO1W+YPufQ8rakLcn+HlRryGo34d65wB?=
 =?us-ascii?Q?wTzTbxmelB+EI/Vuy4jNOW2qtQS8DFIh7bafQPn1LEcqf7k8+kk+K11cbTNH?=
 =?us-ascii?Q?SN5OJoFZXOJKqMZaJHXt3SEM2QjYV+rHbEyHnVwc6VI3uFx0e+tohmOw6OZ/?=
 =?us-ascii?Q?JlMvHMhT2fjoKVasyA//qaXKedHDiwj1zWWzCnQFL6/DwXekhh/tfZimhhRm?=
 =?us-ascii?Q?8Go2oXKFEDQFy/3q866JGkS7ukbIc3Zft5iJTmacXIeAnemS7+IMbZmWYoFx?=
 =?us-ascii?Q?G1IQUYLmD7+V5IQcAU42eHT2plvZ3HJ7u3KmM5+VBWUF8y8/tsbiyhUHO49+?=
 =?us-ascii?Q?BynUx/WRsw6T40rodnWAinKLdOJh1Ixofw8nJalQ4/DVhcIfMqYnOG9fwnVa?=
 =?us-ascii?Q?J2hVU/bQW1J/2ZN6KrfqQ7hpNNSzSscWCAOvYp9GOzvni/rjP0KJRj8HkBQk?=
 =?us-ascii?Q?jy1t9swvl/hdxwuVjfIBgpEQulDWLnFJzwLJ1iL2gMNcGUmEUyYUOvxbipNS?=
 =?us-ascii?Q?LlOT+UT6BLbkZ5v0fb1bV+hsPWO9b+mSi3TJW4qMbHcDSLfZ+quF3BTZhcze?=
 =?us-ascii?Q?fziecyuQ/UIZYsAH5VL9CmRgaXL2ER2CI90rEG2zK2sjqKWI0AWghPwJ/dJ5?=
 =?us-ascii?Q?AGxRbEFBGVITsXuKhWwuK+C1Z0a3T57bMuP6BVDrTus8InlGzltSDa0GePeH?=
 =?us-ascii?Q?x55Du4D5rE7ONfoAoAmGWE3a5NfcFbwfurl75MP1TtdDyQbT0PvnAQ05Xgk1?=
 =?us-ascii?Q?BfDjoXM4ZxV9EekrU6Rm1H9PLBZfGXOyTahYMz0z+Vp8Cji2aCwPZJHEyhoI?=
 =?us-ascii?Q?PevM/YIRIse3whz4ERr4CEw2Dd4EqDk/rsSYxe8PaW6soc4AadVtU1GMQ/1J?=
 =?us-ascii?Q?o43ASUEIRlNelIoKklSs1Q=3D=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fe1b922-521a-4fab-adad-08d885f358d8
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB4991.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Nov 2020 03:39:08.9596 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P/b5k90S9VeVLhTfjU7MsdlrKn4WPXYBrY0UAlLx4143+/bCXKybNJhXC5p4EYo4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB5630
Received-SPF: pass client-ip=62.140.7.52; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-52.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/11/10 22:39:12
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 11 Nov 2020 03:39:20 -0000

On Tue, Nov 10, 2020 at 08:49:52PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> From: Vladimir Serbinenko <phcoder@gmail.com>
> Date: Tue, 10 Nov 2020 20:42:12 +0100
> Subject: [PATCH 1/2] Warn on small MBR gaps on complicated setups
> 
> Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
> ---
>  grub-core/partmap/gpt.c     |  9 ++++++++-
>  grub-core/partmap/msdos.c   |  7 ++++++-
>  include/grub/partition.h    |  3 ++-
>  include/grub/util/install.h |  7 +++++--
>  util/grub-install-common.c  | 24 ++++++++++++++++++++++++
>  util/grub-install.c         |  9 ++++++---
>  util/grub-setup.c           |  2 +-
>  util/setup.c                |  5 +++--
>  8 files changed, 55 insertions(+), 11 deletions(-)
> 
> diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c
> index 72a2e37cd..38e4eaef8 100644
> --- a/grub-core/partmap/gpt.c
> +++ b/grub-core/partmap/gpt.c
> @@ -25,6 +25,9 @@
>  #include <grub/msdos_partition.h>
>  #include <grub/gpt_partition.h>
>  #include <grub/i18n.h>
> +#ifdef GRUB_UTIL
> +#include <grub/emu/misc.h>
> +#endif
> 
>  GRUB_MOD_LICENSE ("GPLv3+");
> 
> @@ -169,7 +172,8 @@ static grub_err_t
>  gpt_partition_map_embed (struct grub_disk *disk, unsigned int *nsectors,
>   unsigned int max_nsectors,
>   grub_embed_type_t embed_type,
> - grub_disk_addr_t **sectors)
> + grub_disk_addr_t **sectors,
> + int warn_short)
>  {
>    struct gpt_partition_map_embed_ctx ctx = {
>      .start = 0,
> @@ -191,6 +195,9 @@ gpt_partition_map_embed (struct grub_disk *disk,
> unsigned int *nsectors,
>          N_("this GPT partition label contains no BIOS Boot Partition;"
>     " embedding won't be possible"));
> 
> +  if (ctx.len < 450) {
> +    grub_util_warn("Your BIOS Boot Partition is under 1 MiB, please
> increase its size.");
> +  }

Why did you drop the GRUB_MIN_RECOMMENDED_MBRGAP introduced in v2 patch
? Also the limitation is differently put (450 vs 1900) compared with
previous version. 

>    if (ctx.len < *nsectors)
>      return grub_error (GRUB_ERR_OUT_OF_RANGE,
>          N_("your BIOS Boot Partition is too small;"
> diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
> index ee3f24982..d1b81cbd0 100644
> --- a/grub-core/partmap/msdos.c
> +++ b/grub-core/partmap/msdos.c
> @@ -236,7 +236,8 @@ static grub_err_t
>  pc_partition_map_embed (struct grub_disk *disk, unsigned int *nsectors,
>   unsigned int max_nsectors,
>   grub_embed_type_t embed_type,
> - grub_disk_addr_t **sectors)
> + grub_disk_addr_t **sectors,
> + int warn_short)
>  {
>    grub_disk_addr_t end = ~0ULL;
>    struct grub_msdos_partition_mbr mbr;
> @@ -390,6 +391,10 @@ pc_partition_map_embed (struct grub_disk *disk,
> unsigned int *nsectors,
>        return GRUB_ERR_NONE;
>      }
> 
> +  if (end < 450 && warn_short) {
> +    grub_util_warn("You have a short MBR gap and use advanced config.
> Please increase post-MBR gap");
> +  }
> +

Same above.

In addition, the short mbr warning seems to be emitted only if certain
embedding error happened while it looked to me that the warning should be
used to remind user the potential issue before any error encountered. 

Thanks,
Michael


>    if (end <= 1)
>      return grub_error (GRUB_ERR_FILE_NOT_FOUND,
>          N_("this msdos-style partition label has no "
> diff --git a/include/grub/partition.h b/include/grub/partition.h
> index 7adb7ec6e..5697e28d5 100644
> --- a/include/grub/partition.h
> +++ b/include/grub/partition.h
> @@ -55,7 +55,8 @@ struct grub_partition_map
>    grub_err_t (*embed) (struct grub_disk *disk, unsigned int *nsectors,
>          unsigned int max_nsectors,
>          grub_embed_type_t embed_type,
> -        grub_disk_addr_t **sectors);
> +        grub_disk_addr_t **sectors,
> +        int warn_short);
>  #endif
>  };
>  typedef struct grub_partition_map *grub_partition_map_t;
> diff --git a/include/grub/util/install.h b/include/grub/util/install.h
> index 2631b1074..982115f57 100644
> --- a/include/grub/util/install.h
> +++ b/include/grub/util/install.h
> @@ -193,13 +193,13 @@ grub_util_bios_setup (const char *dir,
>         const char *boot_file, const char *core_file,
>         const char *dest, int force,
>         int fs_probe, int allow_floppy,
> -       int add_rs_codes);
> +       int add_rs_codes, int warn_short_mbr_gap);
>  void
>  grub_util_sparc_setup (const char *dir,
>          const char *boot_file, const char *core_file,
>          const char *dest, int force,
>          int fs_probe, int allow_floppy,
> -        int add_rs_codes);
> +        int add_rs_codes, int warn_short_mbr_gap);
> 
>  char *
>  grub_install_get_image_targets_string (void);
> @@ -265,4 +265,7 @@ grub_util_get_target_name (const struct
> grub_install_image_target_desc *t);
>  extern char *grub_install_copy_buffer;
>  #define GRUB_INSTALL_COPY_BUFFER_SIZE 1048576
> 
> +int
> +grub_install_is_short_mgrgap_supported(void);
> +
>  #endif
> diff --git a/util/grub-install-common.c b/util/grub-install-common.c
> index 277eaf4e2..5696507a9 100644
> --- a/util/grub-install-common.c
> +++ b/util/grub-install-common.c
> @@ -234,6 +234,30 @@ char *grub_install_source_directory = NULL;
>  char *grub_install_locale_directory = NULL;
>  char *grub_install_themes_directory = NULL;
> 
> +int
> +grub_install_is_short_mgrgap_supported()
> +{
> +  int i, j;
> +  static const char *whitelist[] =
> +    {
> +     "part_msdos", "biosdisk", "affs", "afs", "bfs", "archelp",
> +     "cpio", "cpio_be", "newc", "odc", "ext2", "fat", "exfat",
> +     "f2fs", "fshelp", "hfs", "hfsplus",
> +     "iso9660", "jfs", "minix", "minix2", "minix3", "minix_be",
> +     "minix2_be", "minix2_be", "nilfs2", "ntfs", "ntfscomp",
> +     "reiserfs", "romfs", "sfs", "tar", "udf",
> +     "ufs1", "ufs1_be", "ufs2", "xfs"
> +    };
> +  for (i = 0; i < modules.n_entries; i++) {
> +    for (j = 0; j < ARRAY_SIZE (whitelist); j++)
> +      if (strcmp(modules.entries[i], whitelist[j]) == 0)
> + break;
> +    if (j == ARRAY_SIZE (whitelist))
> +      return 0;
> +  }
> +  return 1;
> +}
> +
>  void
>  grub_install_push_module (const char *val)
>  {
> diff --git a/util/grub-install.c b/util/grub-install.c
> index a35a2e2e8..6813f3144 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -1718,10 +1718,13 @@ main (int argc, char *argv[])
>   install_device);
> 
>   /*  Now perform the installation.  */
> - if (install_bootsector)
> + if (install_bootsector) {
> +   int support_short_mbr_gap = grub_install_is_short_mgrgap_supported();
>     grub_util_bios_setup (platdir, "boot.img", "core.img",
>   install_drive, force,
> - fs_probe, allow_floppy, add_rs_codes);
> + fs_probe, allow_floppy, add_rs_codes,
> + !support_short_mbr_gap);
> + }
>   break;
>        }
>      case GRUB_INSTALL_PLATFORM_SPARC64_IEEE1275:
> @@ -1748,7 +1751,7 @@ main (int argc, char *argv[])
>     grub_util_sparc_setup (platdir, "boot.img", "core.img",
>   install_drive, force,
>   fs_probe, allow_floppy,
> - 0 /* unused */ );
> + 0 /* unused */, 0 /* unused */ );
>   break;
>        }
> 
> diff --git a/util/grub-setup.c b/util/grub-setup.c
> index 42b98ad3c..1783224dd 100644
> --- a/util/grub-setup.c
> +++ b/util/grub-setup.c
> @@ -315,7 +315,7 @@ main (int argc, char *argv[])
>      arguments.core_file ? : DEFAULT_CORE_FILE,
>      dest_dev, arguments.force,
>      arguments.fs_probe, arguments.allow_floppy,
> -    arguments.add_rs_codes);
> +    arguments.add_rs_codes, 0);
> 
>    /* Free resources.  */
>    grub_fini_all ();
> diff --git a/util/setup.c b/util/setup.c
> index 3be88aae1..acba4eca1 100644
> --- a/util/setup.c
> +++ b/util/setup.c
> @@ -254,7 +254,8 @@ SETUP (const char *dir,
>         const char *boot_file, const char *core_file,
>         const char *dest, int force,
>         int fs_probe, int allow_floppy,
> -       int add_rs_codes __attribute__ ((unused))) /* unused on sparc64 */
> +       int add_rs_codes __attribute__ ((unused)), /* unused on sparc64 */
> +       int warn_small __attribute__ ((unused))) /* unused on sparc64 */
>  {
>    char *core_path;
>    char *boot_img, *core_img, *boot_path;
> @@ -530,7 +531,7 @@ SETUP (const char *dir,
>   GRUB_EMBED_PCBIOS, &sectors);
>      else if (ctx.dest_partmap)
>        err = ctx.dest_partmap->embed (dest_dev->disk, &nsec, maxsec,
> -      GRUB_EMBED_PCBIOS, &sectors);
> +      GRUB_EMBED_PCBIOS, &sectors, warn_small);
>      else
>        err = fs->fs_embed (dest_dev, &nsec, maxsec,
>     GRUB_EMBED_PCBIOS, &sectors);
> -- 
> 2.20.1
> 
> -- 
> Regards
> Vladimir 'phcoder' Serbinenko
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


