Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1msY72-0000ZW-AY
	for mharc-grub-devel@gnu.org; Wed, 01 Dec 2021 17:30:09 -0500
Received: from eggs.gnu.org ([209.51.188.92]:56092)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1msY6y-0000Yx-Cq
 for grub-devel@gnu.org; Wed, 01 Dec 2021 17:30:01 -0500
Received: from [2607:f8b0:4864:20::831] (port=35797
 helo=mail-qt1-x831.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1msY6u-0007i1-Sn
 for grub-devel@gnu.org; Wed, 01 Dec 2021 17:29:59 -0500
Received: by mail-qt1-x831.google.com with SMTP id j17so25695983qtx.2
 for <grub-devel@gnu.org>; Wed, 01 Dec 2021 14:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=i9/iWLwnReNIY7bDXBSHJDwOFl5V0Fs5ezI9IgFmqMU=;
 b=WqBuVUkNSlXrV3++5EKVCbpUpJIUsLJwLGc9xJoJ3eV6Mbdgs3yRX38axmCtd3oleG
 3Yx6SCaBzFZPeIj9rF9zaa3SfaGY6xsaK0+pDIdqH4efd01EuwhV4o0jDyP+JOHz6u1F
 FspslMLG+ha4vqCsf+LrWsWo00tLFHi+0oIE/Q+KaEkVQwi8dHEAEQD5TGdkDz5tNLvY
 MX/TdwC/LBeR838KhXLzbRMjBgnDls7eDgDwXjackY49OoYb4WHFhPQXQMXNJJQrhpAy
 OT/+SGsDQoYyDOe1Akac8d8j8Xzk//3fJ/QmzIp2gpJQLQ25Xqd/HVUm+8hCRd272Wmc
 svXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=i9/iWLwnReNIY7bDXBSHJDwOFl5V0Fs5ezI9IgFmqMU=;
 b=qPvmpUPs3rtleMWa7kvsQ6NXGdVDRJ2ud4cGVHeKd5DdxIgPQBvbVLTLyWe2bD0dot
 Qd+Tlg5Mi04DLPqYMASqBYVFsYFnoeNESgBbc0yoqNSNHSu5FsWUD2tt9/qYAkRchrwX
 XHkmc+Gc+zzsOoxejzboIRG0ZVqtgCsl7t0PGQYEKV84NgFBmSjhKcv5GZioTftQU+Fy
 DltrEC+CjjQAbdKkX6g70HDboTfnhlvwbdrI8mXq8Yb1vYKzC5OCUMbyKHHn9LYf6b7E
 GBCXmWYDE3MNNiZVn7EE27zfS0wKjXUOkpjUsgUoEl1DdCD6Qsrw6q/CuBtm1ISO6APk
 4LzA==
X-Gm-Message-State: AOAM533Mohu9DEw/dCasqa6tYKhVbwGKTfG6dG+LhOTLJijmMKH1Ctam
 9WgK4FEROygLyn3XBSjSk14q+g==
X-Google-Smtp-Source: ABdhPJz/KdJ8tTaOfhlx6Iltng089/IrZgV2Z/qZEgycL0HlWZRDye15TKoaUTeVyJxgXwSTCLgQ8Q==
X-Received: by 2002:ac8:5856:: with SMTP id h22mr10006118qth.375.1638397795708; 
 Wed, 01 Dec 2021 14:29:55 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id j22sm557746qko.68.2021.12.01.14.29.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Dec 2021 14:29:55 -0800 (PST)
Date: Wed, 1 Dec 2021 16:29:48 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, James Bottomley
 <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH v3 3/4] cryptodisk: Move global variables into
 grub_cryptomount_args struct
Message-ID: <20211201162948.3aa01032@crass-HP-ZBook-15-G2>
In-Reply-To: <20211118140656.sfwyvqt3nq5ec77g@tomti.i.net-space.pl>
References: <cover.1634081029.git.development@efficientek.com>
 <fed38b3dc76fdbc70d4d0907715211c30aa9bc06.1634081029.git.development@efficientek.com>
 <20211118140656.sfwyvqt3nq5ec77g@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::831
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::831;
 envelope-from=development@efficientek.com; helo=mail-qt1-x831.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 01 Dec 2021 22:30:02 -0000

On Thu, 18 Nov 2021 15:06:56 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Oct 12, 2021 at 06:26:28PM -0500, Glenn Washburn wrote:
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 26 +++++++++-----------------
> >  grub-core/disk/geli.c       |  9 ++++-----
> >  grub-core/disk/luks.c       | 11 +++++------
> >  grub-core/disk/luks2.c      |  6 +++---
> >  include/grub/cryptodisk.h   | 10 ++++++++--
> >  5 files changed, 29 insertions(+), 33 deletions(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > index a5f7b860c..5b38606ed 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -984,9 +984,6 @@ grub_util_cryptodisk_get_uuid (grub_disk_t disk)
> >
> >  #endif
> >
> > -static int check_boot, have_it;
> > -static char *search_uuid;
> > -
> >  static void
> >  cryptodisk_close (grub_cryptodisk_t dev)
> >  {
> > @@ -1014,7 +1011,7 @@ grub_cryptodisk_scan_device_real (const char *name,
> >
> >    FOR_CRYPTODISK_DEVS (cr)
> >    {
> > -    dev = cr->scan (source, search_uuid, check_boot);
> > +    dev = cr->scan (source, cargs);
> >      if (grub_errno)
> >        return grub_errno;
> >      if (!dev)
> > @@ -1049,7 +1046,7 @@ grub_cryptodisk_scan_device_real (const char *name,
> >
> >      grub_cryptodisk_insert (dev, name, source);
> >
> > -    have_it = 1;
> > +    cargs->found_uuid = 1;
> 
> Please say in the commit message you are changing variable/member name too.
> Or maybe it would be better if you do this in separate patch.

I'll see about moving the next patch such that this is not a concern.

> >      goto cleanup;
> >    }
> > @@ -1091,7 +1088,7 @@ grub_cryptodisk_cheat_mount (const char *sourcedev, const char *cheat)
> >
> >    FOR_CRYPTODISK_DEVS (cr)
> >    {
> > -    dev = cr->scan (source, search_uuid, check_boot);
> > +    dev = cr->scan (source, NULL);
> >      if (grub_errno)
> >        return grub_errno;
> >      if (!dev)
> > @@ -1135,7 +1132,7 @@ grub_cryptodisk_scan_device (const char *name,
> >
> >    if (err)
> >      grub_print_error ();
> > -  return have_it && search_uuid ? 1 : 0;
> > +  return (cargs->found_uuid && cargs->search_uuid) ? 1 : 0;
> 
> I think this should be enough:
>   return (cargs->found_uuid && cargs->search_uuid != NULL)
> 
> >  }
> >
> >  static grub_err_t
> > @@ -1153,7 +1150,6 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >        cargs.key_len = grub_strlen (state[3].arg);
> >      }
> >
> > -  have_it = 0;
> 
> cargs->found_uuid = 0?
> 
> >    if (state[0].set) /* uuid */
> >      {
> >        grub_cryptodisk_t dev;
> > @@ -1166,21 +1162,18 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >  	  return GRUB_ERR_NONE;
> >  	}
> >
> > -      check_boot = state[2].set;
> > -      search_uuid = args[0];
> > +      cargs.check_boot = state[2].set;
> > +      cargs.search_uuid = args[0];
> >        grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> > -      search_uuid = NULL;
> 
> cargs.search_uuid = NULL?

The initializer used for the struct declaration should already take
care of this.

> 
> > -      if (!have_it)
> > +      if (!cargs.found_uuid)
> >  	return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such cryptodisk found");
> >        return GRUB_ERR_NONE;
> >      }
> >    else if (state[1].set || (argc == 0 && state[2].set)) /* -a|-b */
> >      {
> > -      search_uuid = NULL;
> > -      check_boot = state[2].set;
> > +      cargs.check_boot = state[2].set;
> >        grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> > -      search_uuid = NULL;
> 
> Ditto. If this is correct then I think it should be shortly explained in
> the commit message why you can drop these assignments.

Since the storage for search_uuid is not global anymore, the struct
initializer tkes care of this. I'll add a line in the commit message.

> >        return GRUB_ERR_NONE;
> >      }
> >    else
> > @@ -1192,8 +1185,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >        char *disklast = NULL;
> >        grub_size_t len;
> >
> > -      search_uuid = NULL;
> 
> Ditto.
> 
> > -      check_boot = state[2].set;
> > +      cargs.check_boot = state[2].set;
> >        diskname = args[0];
> >        len = grub_strlen (diskname);
> >        if (len && diskname[0] == '(' && diskname[len - 1] == ')')
> > diff --git a/grub-core/disk/geli.c b/grub-core/disk/geli.c
> > index 32f34d5c3..32d35521b 100644
> > --- a/grub-core/disk/geli.c
> > +++ b/grub-core/disk/geli.c
> > @@ -240,8 +240,7 @@ grub_util_get_geli_uuid (const char *dev)
> >  #endif
> >
> >  static grub_cryptodisk_t
> > -configure_ciphers (grub_disk_t disk, const char *check_uuid,
> > -		   int boot_only)
> > +configure_ciphers (grub_disk_t disk, grub_cryptomount_args_t cargs)
> >  {
> >    grub_cryptodisk_t newdev;
> >    struct grub_geli_phdr header;
> > @@ -289,7 +288,7 @@ configure_ciphers (grub_disk_t disk, const char *check_uuid,
> >        return NULL;
> >      }
> >
> > -  if (boot_only && !(grub_le_to_cpu32 (header.flags) & GRUB_GELI_FLAGS_BOOT))
> > +  if (cargs->check_boot && !(grub_le_to_cpu32 (header.flags) & GRUB_GELI_FLAGS_BOOT))
> >      {
> >        grub_dprintf ("geli", "not a boot volume\n");
> >        return NULL;
> > @@ -302,9 +301,9 @@ configure_ciphers (grub_disk_t disk, const char *check_uuid,
> >        return NULL;
> >      }
> >
> > -  if (check_uuid && grub_strcasecmp (check_uuid, uuid) != 0)
> > +  if (cargs->search_uuid && grub_strcasecmp (cargs->search_uuid, uuid) != 0)
> >      {
> > -      grub_dprintf ("geli", "%s != %s\n", uuid, check_uuid);
> > +      grub_dprintf ("geli", "%s != %s\n", uuid, cargs->search_uuid);
> >        return NULL;
> >      }
> >
> > diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
> > index 51646cefe..6ced312c7 100644
> > --- a/grub-core/disk/luks.c
> > +++ b/grub-core/disk/luks.c
> > @@ -63,8 +63,7 @@ gcry_err_code_t AF_merge (const gcry_md_spec_t * hash, grub_uint8_t * src,
> >  			  grub_size_t blocknumbers);
> >
> >  static grub_cryptodisk_t
> > -configure_ciphers (grub_disk_t disk, const char *check_uuid,
> > -		   int check_boot)
> > +configure_ciphers (grub_disk_t disk, grub_cryptomount_args_t cargs)
> >  {
> >    grub_cryptodisk_t newdev;
> >    const char *iptr;
> > @@ -76,7 +75,7 @@ configure_ciphers (grub_disk_t disk, const char *check_uuid,
> >    char hashspec[sizeof (header.hashSpec) + 1];
> >    grub_err_t err;
> >
> > -  if (check_boot)
> > +  if (cargs->check_boot)
> >      return NULL;
> >
> >    /* Read the LUKS header.  */
> > @@ -103,9 +102,9 @@ configure_ciphers (grub_disk_t disk, const char *check_uuid,
> >      }
> >    *optr = 0;
> >
> > -  if (check_uuid && grub_strcasecmp (check_uuid, uuid) != 0)
> > +  if (cargs->search_uuid && grub_strcasecmp (cargs->search_uuid, uuid) != 0)
> 
> if (cargs->search_uuid != NULL...
> 
> Please fix similar things below too.
> 
> >      {
> > -      grub_dprintf ("luks", "%s != %s\n", uuid, check_uuid);
> > +      grub_dprintf ("luks", "%s != %s\n", uuid, cargs->search_uuid);
> >        return NULL;
> >      }
> >
> > @@ -162,7 +161,7 @@ luks_recover_key (grub_disk_t source,
> >    grub_err_t err;
> >    grub_size_t max_stripes = 1;
> >
> > - if (cargs->key_data == NULL || cargs->key_len == 0)
> > +  if (cargs->key_data == NULL || cargs->key_len == 0)
> >      return grub_error (GRUB_ERR_BAD_ARGUMENT, "No key data");
> >    err = grub_disk_read (source, 0, 0, sizeof (header), &header);
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index c77380cbb..28fad54aa 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -346,14 +346,14 @@ luks2_read_header (grub_disk_t disk, grub_luks2_header_t *outhdr)
> >  }
> >
> >  static grub_cryptodisk_t
> > -luks2_scan (grub_disk_t disk, const char *check_uuid, int check_boot)
> > +luks2_scan (grub_disk_t disk, grub_cryptomount_args_t cargs)
> >  {
> >    grub_cryptodisk_t cryptodisk;
> >    grub_luks2_header_t header;
> >    char uuid[sizeof (header.uuid) + 1];
> >    grub_size_t i, j;
> >
> > -  if (check_boot)
> > +  if (cargs->check_boot)
> >      return NULL;
> >
> >    if (luks2_read_header (disk, &header))
> > @@ -367,7 +367,7 @@ luks2_scan (grub_disk_t disk, const char *check_uuid, int check_boot)
> >        uuid[j++] = header.uuid[i];
> >    uuid[j] = '\0';
> >
> > -  if (check_uuid && grub_strcasecmp (check_uuid, uuid) != 0)
> > +  if (cargs->search_uuid && grub_strcasecmp (cargs->search_uuid, uuid) != 0)
> >      return NULL;
> >
> >    cryptodisk = grub_zalloc (sizeof (*cryptodisk));
> > diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
> > index 5bd970692..2823fa80f 100644
> > --- a/include/grub/cryptodisk.h
> > +++ b/include/grub/cryptodisk.h
> > @@ -69,7 +69,14 @@ typedef gcry_err_code_t
> >
> >  struct grub_cryptomount_args
> >  {
> > +  /* scan: Flag to indicate that only bootable volumes should be decrypted */
> > +  grub_uint32_t check_boot : 1;
> 
> Could you add a comment what found_uuid flags means too?
> 
> > +  grub_uint32_t found_uuid : 1;
> > +  /* scan: Only volumes matching this UUID should be decrpyted */
> > +  char *search_uuid;
> > +  /* recover_key: Key data used to decrypt voume */
> >    grub_uint8_t *key_data;
> > +  /* recover_key: Length of key_data */
> >    grub_size_t key_len;
> >  };
> 
> Please address Patrick's concern expressed in the other email too.
> 
> Daniel

Glenn

