Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pGS1z-0001kl-PD
	for mharc-grub-devel@gnu.org; Fri, 13 Jan 2023 16:56:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pGS1v-0001jd-Ha
 for grub-devel@gnu.org; Fri, 13 Jan 2023 16:56:07 -0500
Received: from mail-yb1-xb2c.google.com ([2607:f8b0:4864:20::b2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pGS1t-0001YL-RJ
 for grub-devel@gnu.org; Fri, 13 Jan 2023 16:56:07 -0500
Received: by mail-yb1-xb2c.google.com with SMTP id a9so7321968ybb.3
 for <grub-devel@gnu.org>; Fri, 13 Jan 2023 13:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=rU1RGLsmRtkhPfdeFP8MduQkv5vXJahNzV3aXJERELI=;
 b=pBEgJsVumDyJE50grcwrN1wz7FVZ5O4Gcd7KbHd6YDB55RdQ4DUKOCIabrADuLOPfN
 pL5UcHVXttyUvwsXOyn2TM/PTRgxQMrzjmtE7qtxMawnjIDBqArTL6u69lJoiIEKoAC2
 eq89e4OYjRCG2oBApsQPlbNThTkl4dqG4XZAg8c3oC/4vwV86wOQSfmzaZJARXwFR22d
 tnY/9VfrJnb+q72PKnjTQjVdAqZ+emNY8/chmGVo89UwV/S7yYlkfKh4ZoPgTedJDQHC
 Y6dA9a1gxUMlaNOIvJW2vdDG2s6EjQk9yR4uOUwP364vxaitaCT0ORxUZgT8b16RySDJ
 9TrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=rU1RGLsmRtkhPfdeFP8MduQkv5vXJahNzV3aXJERELI=;
 b=VW6waunwlq+DKRaTEMKW5c8/AwipDXbr898KN9ln3/YlrnebnYhImocUWCEbEamW/m
 M575Zy8KW+ZTNJEcba8dT3JmzmguLLxOsmlQfNjQ0uxZ3pZZmRglHbyqWRcYHIH/tg06
 Qt9QHbRSfu5kIp0IgFqRXyQa8muEa1HXl7royDqE/Lmbh9fuTt4xCVWUtS0JmbSJzdNt
 OTdoah8LTMtvs73wUh/GM7k90a7Ba+XONTd9OuS3+Xd2T0/shl8sbsfZRx6l35xMg5rT
 ixLu+bDad7yhVMUoJ16O86gIZSrkjXpo2wYgddkhogtAfK3jmLaTbiCFoeigtypzBF/o
 1cpA==
X-Gm-Message-State: AFqh2kol1GyaikSR/D+aj+Xp2QeU9cNr1nwy1CN7ofK1C3cgCVqhCRus
 dgUngtQ8X14mcoZeSgABivNDnurrI/VYxEFAB12eNiiKah0=
X-Google-Smtp-Source: AMrXdXt3/YjhhtY3iYQfThcj9ZbMcrq+kTx/cWB1cjAdGcaaZZv+XSqT7MA4HAUZkrtDwbofgj3EB8NO7LiNO/rvhM8=
X-Received: by 2002:a25:b944:0:b0:7b2:4421:82be with SMTP id
 s4-20020a25b944000000b007b2442182bemr2876791ybm.380.1673646964289; Fri, 13
 Jan 2023 13:56:04 -0800 (PST)
MIME-Version: 1.0
References: <20230113202651.15607-1-rharwood@redhat.com>
 <20230113202651.15607-2-rharwood@redhat.com>
In-Reply-To: <20230113202651.15607-2-rharwood@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 13 Jan 2023 22:55:51 +0100
Message-ID: <CAEaD8JNSE_Xd6dNZPyuDemNFccrUpN1e9eLdEQ45=4iJ-pYzaA@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] Skip diskfilter on powerpc CDs
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2c;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb2c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 13 Jan 2023 21:56:10 -0000

This is not properly restricted to just raid. Only mdraid 1.1 is
affected. The condition should probably be along the lines "if msdos
is embedded in a device of unknown size, then skip mdraid 1.1 probing"

On Fri, Jan 13, 2023 at 9:27 PM Robbie Harwood <rharwood@redhat.com> wrote:
>
> Prior to this change, on ppc64le with part_msdos and the mdraid* modules
> enabled, we see:
>
>     disk/diskfilter.c:191: scanning ieee1275/cdrom
>     kern/disk.c:196: Opening `ieee1275/cdrom'...
>     disk/ieee1275/ofdisk.c:477: Opening `cdrom'.
>     disk/ieee1275/ofdisk.c:502: MAX_RETRIES set to 20
>     kern/disk.c:288: Opening `ieee1275/cdrom' succeeded.
>     disk/diskfilter.c:136: Scanning for DISKFILTER devices on disk ieee1275/cdrom
>     partmap/msdos.c:184: partition 0: flag 0x80, type 0x96, start 0x0, len
>     0x6a5d70
>     disk/diskfilter.c:136: Scanning for DISKFILTER devices on disk ieee1275/cdrom
>     SCSI-DISK: Access beyond end of device !
>     SCSI-DISK: Access beyond end of device !
>     SCSI-DISK: Access beyond end of device !
>     SCSI-DISK: Access beyond end of device !
>     SCSI-DISK: Access beyond end of device !
>     disk/ieee1275/ofdisk.c:578: MAX_RETRIES set to 20
>
> These latter two lines repeat many times, eventually ending in:
>
>     kern/disk.c:388: ieee1275/cdrom read failed
>     error: ../../grub-core/disk/ieee1275/ofdisk.c:608:failure reading sector
>     0x1a9720 from `ieee1275/cdrom'.
>
> and the system drops to a "grub>" prompt.
>
> The firmware and the iso image appear to diagree on the blocksize (512
> vs. 2048), and the diskfilter RAID probing is too much for it.  We won't
> be seeing RAID on bootable CDs, so just turn it off.
>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  grub-core/disk/diskfilter.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c
> index 1c568927b8..35f45cb95e 100644
> --- a/grub-core/disk/diskfilter.c
> +++ b/grub-core/disk/diskfilter.c
> @@ -133,6 +133,11 @@ scan_disk_partition_iter (grub_disk_t disk, grub_partition_t p, void *data)
>    struct grub_diskfilter_pv_id id;
>    grub_diskfilter_t diskfilter;
>
> +#ifdef __powerpc__
> +  if (!grub_strcmp (name, "ieee1275/cdrom"))
> +    return 0;
> +#endif
> +
>    grub_dprintf ("diskfilter", "Scanning for DISKFILTER devices on disk %s\n",
>                 name);
>  #ifdef GRUB_UTIL
> --
> 2.39.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards
Vladimir 'phcoder' Serbinenko

