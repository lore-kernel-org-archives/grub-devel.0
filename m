Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nxvIc-000739-F9
	for mharc-grub-devel@gnu.org; Sun, 05 Jun 2022 14:48:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36054)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nxvIb-00071U-Gh
 for grub-devel@gnu.org; Sun, 05 Jun 2022 14:48:29 -0400
Received: from mail-vs1-xe32.google.com ([2607:f8b0:4864:20::e32]:46592)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nxvIZ-00044o-Om
 for grub-devel@gnu.org; Sun, 05 Jun 2022 14:48:29 -0400
Received: by mail-vs1-xe32.google.com with SMTP id l13so10541846vsi.13
 for <grub-devel@gnu.org>; Sun, 05 Jun 2022 11:48:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=heofSubOXGnFHXotLNcQA5R2UKwrLmESDCXAfpUUkgI=;
 b=pYNyVHvODfrwAKo3gaE/u8/JPv5JF5tZiY0f0LeJmMedoavmCVVnWR47jk7nRhKcy9
 VQ5Ofpcr9/cSepzHSYYQ5XL/eucrwLg1HAT7pn4qXdbQyLNjN1FGka+xOc7zELwiwJm7
 Vcsvc6OqwgmVbgiw/o75l2gP3HgN5cLDmUmR1F0oyOvgSVUzKocnEuey1lBdXJx49883
 pBvn9dePlU8/5IkMNwSWGhANRKfVdIXqgJywIZD2jkO/SEVbuE07uPx3AmySng7ha0r0
 /YnfFvorAudVvPh93VxdkI5BeOXBFthPc1yXzqJ7EOdRceJPDCsmLp5mNPku42p1iNhl
 l3HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=heofSubOXGnFHXotLNcQA5R2UKwrLmESDCXAfpUUkgI=;
 b=KtC8vJK7lKFnf4vGlhDWhqyokkpYYS9peG4ge0tIs3mAMjdxGw+3tvpXOjuZiSqMdR
 9ot+DZ+NX/6QnumM/Kp9tRFPusO0AuAEpFjyyOr7G+eH51T9XU6Y7FV9by9/FDn9zDpB
 m8u7Tf1F3BDMuUR1t3LBlW5/h6wc0IW5zezMU8n17Ewv+HdCPWGC6DEa5uQ/wHPAjxwd
 RjFDVfYBUn2vS3VA2JEErVevFvzt83jegcdMuJdAPpUEaimEV5SY1LhTywcXOjUT4rKM
 aGlszhaUSzU6tb+QeQdNCSwpOPHW28mzWOFso0Sqj4glPf0zwbCWYEBQZh4yVtNm5tlr
 RAPQ==
X-Gm-Message-State: AOAM530y/dF/61Tel6C1wFLw1JzA5o5F4p2sIjyswVVZsKpq+VFpfs45
 AgumpDBoKAumSuz3v1/if+VYNw==
X-Google-Smtp-Source: ABdhPJyvO2M3YMOhXHWqNLK2dQEFrx6TJNdke6zzMco2UMIXjfxREwRELIZ3Ta1wVDJ6aeiYlPUVFg==
X-Received: by 2002:a05:6102:40a:b0:34b:aaf2:cb1f with SMTP id
 d10-20020a056102040a00b0034baaf2cb1fmr2292086vsq.1.1654454906546; 
 Sun, 05 Jun 2022 11:48:26 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 s190-20020a1fa9c7000000b0034e6f1fd052sm1667611vke.28.2022.06.05.11.48.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Jun 2022 11:48:26 -0700 (PDT)
Date: Sun, 5 Jun 2022 13:47:47 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>, Denis 'GNUtoo'
 Carikli <GNUtoo@cyberdimension.org>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH v2 2/3] cryptodisk: Add support for using detached
 header files
Message-ID: <20220605134747.3f4ff16a@crass-HP-ZBook-15-G2>
In-Reply-To: <YpMWkxhOBWYYhvIk@xps>
References: <cover.1652736873.git.development@efficientek.com>
 <25db3635ff873144d749c29e12e996af03600ab2.1652736873.git.development@efficientek.com>
 <YpMWkxhOBWYYhvIk@xps>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e32;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe32.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 05 Jun 2022 18:48:29 -0000

On Sun, 29 May 2022 08:45:39 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> On Mon, May 16, 2022 at 04:49:47PM -0500, Glenn Washburn wrote:
> > Using the disk read hook mechanism, setup a read hook on the source disk
> > which will read from the given header file during the scan and recovery
> > cryptodisk backend functions. Disk read hooks are executed after the data
> > has been read from the disk. This is okay, because the read hook is given
> > the read buffer before its sent back to the caller. In this case, the hook
> > can then overwrite the data read from the disk device with data from the
> > header file sent in as the read hook data. This is transparent to the
> > read caller. Since the callers of this function have just opened the
> > source disk, there are no current read hooks, so there's no need to
> > save/restore them nor consider if they should be called or not.
> > 
> > This hook assumes that the header is at the start of the volume, which
> > is not the case for some formats (eg. GELI). So GELI will return an
> > error if a detached header is specified. It also can only be used
> > with formats where the detached header file can be written to the
> > first blocks of the volume and the volume could still be unlocked.
> > So the header file can not be formatted differently from the on-disk
> > header. If these assumpts are not met, detached header file processing
> > must be specially handled in the cryptodisk backend module.
> > 
> > The hook will be called potentially many times by a backend. This is fine
> > because of the assumptions mentioned and the read hook reads from absolute
> > offsets and is stateless.
> > 
> > Also add a --header (short -H) option to cryptomount which takes a file
> > argument.
> > 
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 93 +++++++++++++++++++++++++++++++++++--
> >  grub-core/disk/geli.c       |  4 ++
> >  include/grub/cryptodisk.h   |  2 +
> >  include/grub/file.h         |  2 +
> >  4 files changed, 97 insertions(+), 4 deletions(-)
> > 
> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > index ecbda7ce9..fdb0461a8 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -43,7 +43,8 @@ enum
> >      OPTION_PASSWORD,
> >      OPTION_KEYFILE,
> >      OPTION_KEYFILE_OFFSET,
> > -    OPTION_KEYFILE_SIZE
> > +    OPTION_KEYFILE_SIZE,
> > +    OPTION_HEADER
> >    };
> >  
> >  static const struct grub_arg_option options[] =
> > @@ -56,9 +57,16 @@ static const struct grub_arg_option options[] =
> >      {"key-file", 'k', 0, N_("Key file"), 0, ARG_TYPE_STRING},
> >      {"keyfile-offset", 'O', 0, N_("Key file offset (bytes)"), 0, ARG_TYPE_INT},
> >      {"keyfile-size", 'S', 0, N_("Key file data size (bytes)"), 0, ARG_TYPE_INT},
> > +    {"header", 'H', 0, N_("Read header from file"), 0, ARG_TYPE_STRING},
> >      {0, 0, 0, 0, 0, 0}
> >    };
> >  
> > +struct cryptodisk_read_hook_ctx
> > +{
> > +  grub_file_t hdr_file;
> > +};
> > +typedef struct cryptodisk_read_hook_ctx *cryptodisk_read_hook_ctx_t;
> > +
> >  /* Our irreducible polynom is x^128+x^7+x^2+x+1. Lowest byte of it is:  */
> >  #define GF_POLYNOM 0x87
> >  static inline int GF_PER_SECTOR (const struct grub_cryptodisk *dev)
> > @@ -1004,6 +1012,31 @@ cryptodisk_close (grub_cryptodisk_t dev)
> >    grub_free (dev);
> >  }
> >  
> > +static grub_err_t
> > +cryptodisk_read_hook (grub_disk_addr_t sector, unsigned offset,
> > +		      unsigned length, char *buf, void *data)
> > +{
> > +  grub_err_t ret = GRUB_ERR_NONE;
> 
> Nit: `ret` is effectively unused. We only set it here and then return it
> at the end of this function. It prompted me to search whether I just
> missed it being set, but it's not. So I'd just remove this variable and
> return `GRUB_ERR_NONE` directly to simplify this.

Agreed. I think it was more useful in a prior version. I'll remove it.

Glenn

