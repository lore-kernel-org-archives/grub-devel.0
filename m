Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1msWzt-0005sf-Qm
	for mharc-grub-devel@gnu.org; Wed, 01 Dec 2021 16:18:38 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38522)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1msWzr-0005sE-Tk
 for grub-devel@gnu.org; Wed, 01 Dec 2021 16:18:36 -0500
Received: from [2607:f8b0:4864:20::f2b] (port=36705
 helo=mail-qv1-xf2b.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1msWzo-0001aU-Pw
 for grub-devel@gnu.org; Wed, 01 Dec 2021 16:18:35 -0500
Received: by mail-qv1-xf2b.google.com with SMTP id kl8so23063710qvb.3
 for <grub-devel@gnu.org>; Wed, 01 Dec 2021 13:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=fVEZ57wsW3HQhU/s5uyBld49s21bIrUHYL14a/yryU8=;
 b=KVAiOWUrpNEFBHj73aEYFKfe6s0U9xlDE/knXlUYL0my3+yejYr4eEsBE3PHQmpezp
 V3m8YGYmQ1m1GdlfNmVVmFmzfK5N/xZEcPoVh8UNzAb9Gnsuo1IR0Z6S/r8mKNFHqXCQ
 UUoj1lrVKNccjrnyYsAEi/RLEOSeSeIVWXzS7kDdbjo6egrMJCzA9vTciihOeGpTCKBy
 AFAzhXxCSgxMhUD45Jmr2GOPhh3TbtQO1/lhdsntt4qCLdMn0EhIIYzEonR+kE5M5/X5
 jH0XIUKEibPC7YMuE1Ddpk50EtwKfYdvdm2VpJES0ivrzMBWpyTECyUc4PwnzznuT07a
 odhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=fVEZ57wsW3HQhU/s5uyBld49s21bIrUHYL14a/yryU8=;
 b=56J8YJHWj5DTPA3V/L5kYR3oYux++NE5w6Z2tKsrNK8rRXSlUXwusH0w8PnfUptgv4
 TCqwSxJvBwr07/mQIb6OLiPAa6RyHcF+SvPXg8pqlRsLmIRM6MtSUT6oVcDiGhwhSTHU
 XGJKE+XtpEBBws2Xy+z47iMtVo7cr1+DOcigMaqRBPxMWwvWLuapHl2b7zN2oWV2ihm2
 q+61afL3l9uNlxxStFB5Nmn90j/BCYJ3ScTAZId8VCE+7qoELuPPmYsU97ytpzI8wDUJ
 e9SK/G89L1BNJ/lo6wnqBBJVH8cY0txc7c4CY53zaxeEgodUawZ3OLHv6AX7iK/E/1OQ
 hsgw==
X-Gm-Message-State: AOAM532jg07Fwd09BmKB7YNCyAxgtcev/SRgDXwQYyrwn7wOSd1Ibwcq
 5ckhIykThNkzSKtOTdC70xq8+w==
X-Google-Smtp-Source: ABdhPJxuKlUxAXh7If0EB/r4upQ45/n6yva2S6bqLzefy1UgjWhk0GZm5R6mqlmn2ZmsIMdE4MQK5A==
X-Received: by 2002:ad4:550f:: with SMTP id az15mr9092281qvb.100.1638393493872; 
 Wed, 01 Dec 2021 13:18:13 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id e20sm562575qty.14.2021.12.01.13.18.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Dec 2021 13:18:13 -0800 (PST)
Date: Wed, 1 Dec 2021 15:18:06 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, James Bottomley
 <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH v3 1/4] cryptodisk: Add infrastructure to pass data from
 cryptomount to cryptodisk modules
Message-ID: <20211201151806.607c9c2e@crass-HP-ZBook-15-G2>
In-Reply-To: <20211117172936.rplsrn4xtzcxeli2@tomti.i.net-space.pl>
References: <cover.1634081029.git.development@efficientek.com>
 <83112518f260ca02831478a921cc1a73c489a987.1634081029.git.development@efficientek.com>
 <20211117172936.rplsrn4xtzcxeli2@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f2b
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2b;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2b.google.com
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
X-List-Received-Date: Wed, 01 Dec 2021 21:18:36 -0000

On Wed, 17 Nov 2021 18:29:36 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Oct 12, 2021 at 06:26:26PM -0500, Glenn Washburn wrote:
> > As an example, passing a password as a cryptomount argument is implemented.
> 
> I am not very happy with that. Splitting this into separate patch or
> merging with patch #2 probably would not help either.

Its not clear to me what action you're desiring. I don't particularly
like it either, but haven't thought of something better. Ideas?

> > However, the backends are not implemented, so testing this will return a not
> > implemented error.
> 
> The commit message lacks of explanation why this change is needed.
> I think you can copy part of the cover letter here.

I can add an explanation.

> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 31 +++++++++++++++++++++----------
> >  grub-core/disk/geli.c       |  6 +++++-
> >  grub-core/disk/luks.c       |  7 ++++++-
> >  grub-core/disk/luks2.c      |  7 ++++++-
> >  include/grub/cryptodisk.h   |  9 ++++++++-
> >  5 files changed, 46 insertions(+), 14 deletions(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > index 90f82b2d3..577942088 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -41,6 +41,7 @@ static const struct grub_arg_option options[] =
> >      /* TRANSLATORS: It's still restricted to cryptodisks only.  */
> >      {"all", 'a', 0, N_("Mount all."), 0, 0},
> >      {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."), 0, 0},
> > +    {"password", 'p', 0, N_("Password to open volumes."), 0, ARG_TYPE_STRING},
> 
> Should not you update docs/grub.texi as well?

Yep, good catch. I think the doc change should be in patch #2 because
that's where the option actually becomes useful. What do you think?

> >      {0, 0, 0, 0, 0, 0}
> >    };
> >
> > @@ -996,7 +997,9 @@ cryptodisk_close (grub_cryptodisk_t dev)
> >  }
> >
> >  static grub_err_t
> > -grub_cryptodisk_scan_device_real (const char *name, grub_disk_t source)
> > +grub_cryptodisk_scan_device_real (const char *name,
> > +				  grub_disk_t source,
> > +				  grub_cryptomount_args_t cargs)
> >  {
> >    grub_err_t err;
> >    grub_cryptodisk_t dev;
> > @@ -1015,7 +1018,7 @@ grub_cryptodisk_scan_device_real (const char *name, grub_disk_t source)
> >      if (!dev)
> >        continue;
> >
> > -    err = cr->recover_key (source, dev);
> > +    err = cr->recover_key (source, dev, cargs);
> >      if (err)
> >      {
> >        cryptodisk_close (dev);
> > @@ -1080,10 +1083,11 @@ grub_cryptodisk_cheat_mount (const char *sourcedev, const char *cheat)
> >
> >  static int
> >  grub_cryptodisk_scan_device (const char *name,
> > -			     void *data __attribute__ ((unused)))
> > +			     void *data)
> >  {
> >    grub_err_t err;
> >    grub_disk_t source;
> > +  grub_cryptomount_args_t cargs = data;
> >
> >    /* Try to open disk.  */
> >    source = grub_disk_open (name);
> > @@ -1093,7 +1097,7 @@ grub_cryptodisk_scan_device (const char *name,
> >        return 0;
> >      }
> >
> > -  err = grub_cryptodisk_scan_device_real (name, source);
> > +  err = grub_cryptodisk_scan_device_real (name, source, cargs);
> >
> >    grub_disk_close (source);
> >
> > @@ -1106,12 +1110,19 @@ static grub_err_t
> >  grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >  {
> >    struct grub_arg_list *state = ctxt->state;
> > +  struct grub_cryptomount_args cargs = {0};
> >
> >    if (argc < 1 && !state[1].set && !state[2].set)
> >      return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
> >
> > +  if (state[3].set) /* password */
> > +    {
> > +      cargs.key_data = (grub_uint8_t *) state[3].arg;
> > +      cargs.key_len = grub_strlen (state[3].arg);
> > +    }
> > +
> >    have_it = 0;
> > -  if (state[0].set)
> > +  if (state[0].set) /* uuid */
> 
> Nice but if you want to do that please put that change into separate patch.
> Or at least advise in the commit message you are doing this on occasion.

I'll add a sentence to the commit message.

> >      {
> >        grub_cryptodisk_t dev;
> >
> > @@ -1125,18 +1136,18 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >
> >        check_boot = state[2].set;
> >        search_uuid = args[0];
> > -      grub_device_iterate (&grub_cryptodisk_scan_device, NULL);
> > +      grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> >        search_uuid = NULL;
> >
> >        if (!have_it)
> >  	return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such cryptodisk found");
> >        return GRUB_ERR_NONE;
> >      }
> > -  else if (state[1].set || (argc == 0 && state[2].set))
> > +  else if (state[1].set || (argc == 0 && state[2].set)) /* -a|-b */
> 
> Ditto.
> 
> >      {
> >        search_uuid = NULL;
> >        check_boot = state[2].set;
> > -      grub_device_iterate (&grub_cryptodisk_scan_device, NULL);
> > +      grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> >        search_uuid = NULL;
> >        return GRUB_ERR_NONE;
> >      }
> > @@ -1178,7 +1189,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >  	  return GRUB_ERR_NONE;
> >  	}
> >
> > -      err = grub_cryptodisk_scan_device_real (diskname, disk);
> > +      err = grub_cryptodisk_scan_device_real (diskname, disk, &cargs);
> >
> >        grub_disk_close (disk);
> >        if (disklast)
> > @@ -1317,7 +1328,7 @@ GRUB_MOD_INIT (cryptodisk)
> >  {
> >    grub_disk_dev_register (&grub_cryptodisk_dev);
> >    cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
> > -			      N_("SOURCE|-u UUID|-a|-b"),
> > +			      N_("[-p password] <SOURCE|-u UUID|-a|-b>"),
> 
> s/[-p password] <SOURCE|-u UUID|-a|-b>/<SOURCE|-u UUID|-a|-b|-p password>/?

The change you're suggesting indicates that "cryptomount -u UUID -p
password" is not correct usage of the command, only "cryptomount -p
password". My version doesn't support that either, but it does indicate
that "cryptomount -p password -u UUID" is an option. The idea behind my
version is that "-p password" is optional and can be used with any of
the other options, but not alone. So I don't believe the suggestion is
correct.

> >  			      N_("Mount a crypto device."), options);
> >    grub_procfs_register ("luks_script", &luks_script);
> >  }
> > diff --git a/grub-core/disk/geli.c b/grub-core/disk/geli.c
> > index 2f34a35e6..4e8c377e7 100644
> > --- a/grub-core/disk/geli.c
> > +++ b/grub-core/disk/geli.c
> > @@ -398,7 +398,7 @@ configure_ciphers (grub_disk_t disk, const char *check_uuid,
> >  }
> >
> >  static grub_err_t
> > -recover_key (grub_disk_t source, grub_cryptodisk_t dev)
> > +recover_key (grub_disk_t source, grub_cryptodisk_t dev, grub_cryptomount_args_t cargs)
> >  {
> >    grub_size_t keysize;
> >    grub_uint8_t digest[GRUB_CRYPTO_MAX_MDLEN];
> > @@ -414,6 +414,10 @@ recover_key (grub_disk_t source, grub_cryptodisk_t dev)
> >    grub_disk_addr_t sector;
> >    grub_err_t err;
> >
> > +  /* Keyfiles are not implemented yet */
> > +  if (cargs->key_data || cargs->key_len)
> 
> if (cargs->key_data != NULL || cargs->key_len)
> 
> > +     return GRUB_ERR_NOT_IMPLEMENTED_YET;
> > +
> >    if (dev->cipher->cipher->blocksize > GRUB_CRYPTO_MAX_CIPHER_BLOCKSIZE)
> >      return grub_error (GRUB_ERR_BUG, "cipher block is too long");
> >
> > diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
> > index 13103ea6a..0462edc6e 100644
> > --- a/grub-core/disk/luks.c
> > +++ b/grub-core/disk/luks.c
> > @@ -152,7 +152,8 @@ configure_ciphers (grub_disk_t disk, const char *check_uuid,
> >
> >  static grub_err_t
> >  luks_recover_key (grub_disk_t source,
> > -		  grub_cryptodisk_t dev)
> > +		  grub_cryptodisk_t dev,
> > +		  grub_cryptomount_args_t cargs)
> >  {
> >    struct grub_luks_phdr header;
> >    grub_size_t keysize;
> > @@ -165,6 +166,10 @@ luks_recover_key (grub_disk_t source,
> >    grub_size_t max_stripes = 1;
> >    char *tmp;
> >
> > +  /* Keyfiles are not implemented yet */
> > +  if (cargs->key_data || cargs->key_len)
> 
> Ditto.
> 
> > +     return GRUB_ERR_NOT_IMPLEMENTED_YET;
> > +
> >    err = grub_disk_read (source, 0, 0, sizeof (header), &header);
> >    if (err)
> >      return err;
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index 371a53b83..455a78cb0 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -542,7 +542,8 @@ luks2_decrypt_key (grub_uint8_t *out_key,
> >
> >  static grub_err_t
> >  luks2_recover_key (grub_disk_t source,
> > -		   grub_cryptodisk_t crypt)
> > +		   grub_cryptodisk_t crypt,
> > +		   grub_cryptomount_args_t cargs)
> >  {
> >    grub_uint8_t candidate_key[GRUB_CRYPTODISK_MAX_KEYLEN];
> >    char passphrase[MAX_PASSPHRASE], cipher[32];
> > @@ -556,6 +557,10 @@ luks2_recover_key (grub_disk_t source,
> >    grub_json_t *json = NULL, keyslots;
> >    grub_err_t ret;
> >
> > +  /* Keyfiles are not implemented yet */
> > +  if (cargs->key_data || cargs->key_len)
> 
> Ditto.
> 
> > +     return GRUB_ERR_NOT_IMPLEMENTED_YET;
> > +
> >    ret = luks2_read_header (source, &header);
> >    if (ret)
> >      return ret;
> 
> Daniel

Glenn


