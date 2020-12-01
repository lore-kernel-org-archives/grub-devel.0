Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kjy0v-0001PN-2d
	for mharc-grub-devel@gnu.org; Tue, 01 Dec 2020 00:15:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34880)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kjy0t-0001Nv-DH
 for grub-devel@gnu.org; Tue, 01 Dec 2020 00:15:43 -0500
Received: from mail-lj1-x241.google.com ([2a00:1450:4864:20::241]:38872)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kjy0q-0001qY-Ft
 for grub-devel@gnu.org; Tue, 01 Dec 2020 00:15:43 -0500
Received: by mail-lj1-x241.google.com with SMTP id j10so755753lja.5
 for <grub-devel@gnu.org>; Mon, 30 Nov 2020 21:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=0wVUuqfRzIPsGLHDlNyi5cZug/NhQGi3qQZKtRUie4o=;
 b=I0iWxK/1PpGzMm7f8y4ksJeN+Kh1EnNOUlQykDY3NI0v5oGq90Uzy20kNJkgEDe9ZB
 RMVN4j/G25Rv12KVAmT+G047PwkKLbG/QrX6qIkmkLoUdY9yMw8wRMxAEBXnvVeQiYBM
 nqyUqM1l5VSXnQ51qnURdxsuBwlVBHe5I3xOSOeV2uDUQ3+NjC0RdOktNqF5oWPukX7b
 pIw8SyTPGj55wfiO5audcckHHujHn5ZMfq6d20qC2Xg7AQ/bL12/0KJWGJ0jns3a674q
 Z/6S4MJFKfT0eY8KPOTsMBkB6Q2PFWIu9qdakEgFnFMRHNiH1Y3Y/x2ekkxauur7DrVl
 wfWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=0wVUuqfRzIPsGLHDlNyi5cZug/NhQGi3qQZKtRUie4o=;
 b=OtYEUXnPYlE9GnUP8pFiMwnnGiaP3SC5e+xhbLO2lHn3Z91M7epCWdOAIjNoZF/H/o
 wjaIcf/qWROGgjW5KESjky8IWinpH1stBK1ydpdh0HVpj8ayUQRfk3qjWbgIIUTLR9kJ
 SJJz/JE4DX6rdVSBd05wqfGGYgsd9gkAP2Jm2j2JAJ2titGgdVXhkzAbAFln48Lg5xPe
 WG62j6iMIq1vcVm19ct+3+oqvsfL+BA6LupBCkKp4My8E8h/ZybBam3U55QBv3EHqd6y
 EZivTI+B1jiArjYaZ3FUytlXn3ukfGF1VcW3kZEX7bRV0Mfjl3WooQwoCurDi1VjfnHY
 Oa3g==
X-Gm-Message-State: AOAM533r1S9tke0r5e8fH10abs1kGcp9PBv9k02/Qwv6UCbrxFkwrOK5
 ze3XEbUxvZRAIHiL7i2VZKqBPg==
X-Google-Smtp-Source: ABdhPJzhAqsFqmYLK/kaAnFWRGFxdFIlv8vbUOVtcuqM+jgaW7RvZ8cxCnzrtb1LWF7Jn+N2QJz04g==
X-Received: by 2002:a2e:888c:: with SMTP id k12mr450847lji.448.1606799736965; 
 Mon, 30 Nov 2020 21:15:36 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id f1sm79487ljp.65.2020.11.30.21.15.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2020 21:15:36 -0800 (PST)
Date: Mon, 30 Nov 2020 23:15:23 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] disk: Move hardcoded max disk size literal to a
 GRUB_DISK_MAX_SECTORS in disk.h
Message-ID: <20201130231523.1926440b@crass-HP-ZBook-15-G2>
In-Reply-To: <20201130144214.tamzdgvu5q5dzbhd@tomti.i.net-space.pl>
References: <20201127083624.3482953-1-development@efficientek.com>
 <20201130144214.tamzdgvu5q5dzbhd@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::241;
 envelope-from=development@efficientek.com; helo=mail-lj1-x241.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 01 Dec 2020 05:15:43 -0000

On Mon, 30 Nov 2020 15:42:14 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Nov 27, 2020 at 02:36:23AM -0600, Glenn Washburn wrote:
> > There is a hardcoded maximum disk size that can be read or written
> > from, currently set at 1EiB in grub_disk_adjust_range. Move the
> > literal into a macro in disk.h, so our assumptions are more
> > visible. This hard coded limit does not prevent using larger disks,
> > just grub won't read/write past the limit. The comment accompanying
> > this restriction didn't quite make sense to me, so its been
> > modified.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/kern/disk_common.c | 13 +++++++------
> >  include/grub/disk.h          |  6 ++++++
> >  2 files changed, 13 insertions(+), 6 deletions(-)
> >
> > diff --git a/grub-core/kern/disk_common.c
> > b/grub-core/kern/disk_common.c index 5b92f670b..d20ed20d2 100644
> > --- a/grub-core/kern/disk_common.c
> > +++ b/grub-core/kern/disk_common.c
> > @@ -32,13 +32,14 @@ grub_disk_adjust_range (grub_disk_t disk,
> > grub_disk_addr_t *sector, /* Transform total_sectors to number of
> > 512B blocks.  */ total_sectors = grub_disk_from_native_sector
> > (disk, disk->total_sectors);
> >
> > -  /* Some drivers have problems with disks above reasonable.
> > -     Treat unknown as 1EiB disk. While on it, clamp the size to
> > 1EiB.
> > -     Just one condition is enough since GRUB_DISK_UNKNOWN_SIZE <<
> > ls is always
> > -     above 9EiB.
> > +  /*
> > +     Some drivers have problems with disks above reasonable sizes.
> > +     Clamp the size to GRUB_DISK_MAX_SECTORS. Just one condition
> > is enough
> > +     since GRUB_DISK_UNKNOWN_SIZE is always above
> > GRUB_DISK_MAX_SECTORS,
> > +     assuming a maximum 4KiB sector size.
> >    */
> > -  if (total_sectors > (1ULL << 51))
> > -    total_sectors = (1ULL << 51);
> > +  if (total_sectors > GRUB_DISK_MAX_SECTORS)
> > +    total_sectors = GRUB_DISK_MAX_SECTORS;
> >
> >    if ((total_sectors <= *sector
> >         || ((*offset + size + GRUB_DISK_SECTOR_SIZE - 1)
> > diff --git a/include/grub/disk.h b/include/grub/disk.h
> > index 1a9e8fcf4..0bf08091f 100644
> > --- a/include/grub/disk.h
> > +++ b/include/grub/disk.h
> > @@ -157,6 +157,12 @@ struct grub_disk_memberlist
> >  typedef struct grub_disk_memberlist *grub_disk_memberlist_t;
> >  #endif
> >
> > +/*
> > +   Some drivers have problems with disks above reasonable sizes.
> > +   Set max disk size at 1EiB.
> 
> The comment is formatted incorrectly [1].

Yep, copy/paste from the comment changed in previous diff which had an
incorrectly formatted comment and didn't catch it. Good catch. I'll
fix the comment in the previous diff as well.

> > +*/
> > +#define GRUB_DISK_MAX_SECTORS	(1ULL << (60 - 9))
> > +
> >  /* The sector size.  */
> >  #define GRUB_DISK_SECTOR_SIZE	0x200
> >  #define GRUB_DISK_SECTOR_BITS	9
> 
> Please move the constant below these definitions and do this:
>   #define GRUB_DISK_MAX_SECTORS		(1ULL << (60 -
> GRUB_DISK_SECTOR_BITS))

Great idea.

> [1]
> https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Comments

