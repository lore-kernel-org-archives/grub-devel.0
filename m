Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kvsWP-0003Xo-Ev
	for mharc-grub-devel@gnu.org; Sat, 02 Jan 2021 20:49:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43790)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kvsWN-0003XC-MT
 for grub-devel@gnu.org; Sat, 02 Jan 2021 20:49:27 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e]:37246)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kvsWK-00008m-58
 for grub-devel@gnu.org; Sat, 02 Jan 2021 20:49:27 -0500
Received: by mail-pg1-x52e.google.com with SMTP id z21so16492261pgj.4
 for <grub-devel@gnu.org>; Sat, 02 Jan 2021 17:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=C9fLkc9M9+ZhldlaE0M+S3mZMbvucQSM7f7NRg+WXjA=;
 b=PRnj8ZEZYU66yMw29TQkgE4ts84Uq9Txu+FSbpHN9fLDxyxCYGw9jYs36BBod/c43H
 OaCbAYgCTgjwAZMXTw/ezZfQ7+RGyPGzAso9wV+kVgdn++cvsFne6EytM8gB7MfIn3Dp
 +8pQ9COkKlQfs5QsWQ8xSd495OPzM9M4j8ra9xj4L8Ou5tCUPSjuQdpXv4CvsGYArF9a
 kPQ8K+O3TlK3y5FldVbJqaZZBJ9a8A8lMeBe3eTS2ZTCWWBllF54CjJvKFkYz6fS9YYp
 S20HxGXz+sU82+TkakmA0AeCTMHJYB2gL7SNIdBo5pBPhFob2iyJU5nl17suFqbTKcYi
 lMgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=C9fLkc9M9+ZhldlaE0M+S3mZMbvucQSM7f7NRg+WXjA=;
 b=k3n5+h7qf482WCiqcxFaE37lSlAKka8osTy2FwQ9GW3b44w0fx0kpEOLuF0m+sOMFJ
 nTzfUqPWNOA6f+74+q1eq6Zxx8wy/nYev+v0TJxXAoojACe7EzYxR259ZOhfnUGKOZ0D
 CU4TQIEGg2e1809Ta43TD01ug6cXFvOpYeQWz8FJPfQaNfa2/4AkhD7JkAD1u8/eusi/
 eRrLuU8ghLTypH7AB1DipbVZDL5nA/1r5q1HGPZRlF6Uunz1zZvINErbSsWX7BOa+RN/
 Y3uRMw0BPVPo4Rk7P6frIqYK+wZ+ThhN2WuFRr7VUn24s3UEWKFBFna6WXU8ds9vRDDt
 DosQ==
X-Gm-Message-State: AOAM533/qMsKKzaY7sk3DuTXSl740FfgzXC+A/IkIm/luY9eJkSuRclj
 mAk5LBBic7fnFy1WIb9SsS4Bnw==
X-Google-Smtp-Source: ABdhPJwHgfNvW7y0AdjeN3qpfQh0/PQLoyVxEvA7fODIvZC5soee/LtkvVWWTzBZND/8yw7GZXY0jQ==
X-Received: by 2002:a62:e212:0:b029:19d:8cff:f179 with SMTP id
 a18-20020a62e2120000b029019d8cfff179mr60521884pfi.44.1609638562466; 
 Sat, 02 Jan 2021 17:49:22 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id i13sm57453919pgd.32.2021.01.02.17.49.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2021 17:49:22 -0800 (PST)
Date: Sat, 2 Jan 2021 19:49:06 -0600
From: Glenn Washburn <development@efficientek.com>
To: Dmitry <reagentoo@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 thomas.lendacky@amd.com, ashish.kalra@amd.com, brijesh.singh@amd.com,
 david.kaplan@amd.com, jejb@linux.ibm.com, jon.grimm@amd.com, tobin@ibm.com,
 "Dr . David Alan Gilbert" <dgilbert@redhat.com>, frankeh@us.ibm.com,
 Dov.Murik1@il.ibm.com, dovmurik@linux.vnet.ibm.com
Subject: Re: [PATCH v3 1/3] cryptodisk: make the password getter and
 additional argument to recover_key
Message-ID: <20210102194906.6ce293f9@crass-HP-ZBook-15-G2>
In-Reply-To: <CABqXoSfC_XmDF+-QS6p6YRDfT+G4Jr5W0qn8=VsZqf5DpDhMEw@mail.gmail.com>
References: <20201231173618.20751-1-jejb@linux.ibm.com>
 <20201231173618.20751-2-jejb@linux.ibm.com>
 <CABqXoSfC_XmDF+-QS6p6YRDfT+G4Jr5W0qn8=VsZqf5DpDhMEw@mail.gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=development@efficientek.com; helo=mail-pg1-x52e.google.com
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
X-List-Received-Date: Sun, 03 Jan 2021 01:49:27 -0000

On Thu, 31 Dec 2020 21:42:55 +0300
Dmitry <reagentoo@gmail.com> wrote:

> Hi,
>=20
> Please see inline
>=20
> =D1=87=D1=82, 31 =D0=B4=D0=B5=D0=BA. 2020 =D0=B3. =D0=B2 20:39, James Bot=
tomley <jejb@linux.ibm.com>:
> >
> > For AMD SEV environments, the grub boot password has to be retrieved
> > from a given memory location rather than prompted for.  This means
> > that the standard password getter needs to be replaced with one that
> > gets the passphrase from the SEV area and uses that instead.  Adding
> > the password getter as a passed in argument to recover_key() makes
> > this possible.
> >
> > Signed-off-by: James Bottomley <jejb@linux.ibm.com>
> >
> > ---
> >
> > v2: add conditional prompting to geli.c
> > v3: make getter specify prompt requirement
> > ---
> >  grub-core/disk/cryptodisk.c        |  2 +-
> >  grub-core/disk/geli.c              | 12 +++++++-----
> >  grub-core/disk/luks.c              | 12 +++++++-----
> >  grub-core/disk/luks2.c             | 12 +++++++-----
> >  grub-core/lib/crypto.c             |  4 ++++
> >  grub-core/osdep/unix/password.c    |  4 ++++
> >  grub-core/osdep/windows/password.c |  4 ++++
> >  include/grub/cryptodisk.h          |  6 +++++-
> >  8 files changed, 39 insertions(+), 17 deletions(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c
> > b/grub-core/disk/cryptodisk.c index b62835acc..c51c2edb8 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -1011,7 +1011,7 @@ grub_cryptodisk_scan_device_real (const char
> > *name, grub_disk_t source) if (!dev)
> >        continue;
> >
> > -    err =3D cr->recover_key (source, dev);
> > +    err =3D cr->recover_key (source, dev, grub_password_get);
> >      if (err)
> >      {
> >        cryptodisk_close (dev);
> > diff --git a/grub-core/disk/geli.c b/grub-core/disk/geli.c
> > index 2f34a35e6..3d826104d 100644
> > --- a/grub-core/disk/geli.c
> > +++ b/grub-core/disk/geli.c
> > @@ -398,7 +398,8 @@ configure_ciphers (grub_disk_t disk, const char
> > *check_uuid, }
> >
> >  static grub_err_t
> > -recover_key (grub_disk_t source, grub_cryptodisk_t dev)
> > +recover_key (grub_disk_t source, grub_cryptodisk_t dev,
> > +            grub_passwd_cb *password_get)
> >  {
> >    grub_size_t keysize;
> >    grub_uint8_t digest[GRUB_CRYPTO_MAX_MDLEN];
> > @@ -438,11 +439,12 @@ recover_key (grub_disk_t source,
> > grub_cryptodisk_t dev) tmp =3D NULL;
> >    if (source->partition)
> >      tmp =3D grub_partition_get_name (source->partition);
> > -  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "),
> > source->name,
> > -               source->partition ? "," : "", tmp ? : "",
> > -               dev->uuid);
> > +  if (password_get (NULL, 0))
> > +    grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "),
> > source->name,
> > +                 source->partition ? "," : "", tmp ? : "",
> > +                 dev->uuid);
> >    grub_free (tmp);
> > -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> > +  if (!password_get (passphrase, MAX_PASSPHRASE))
> >      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not
> > supplied");
> >
> >    /* Calculate the PBKDF2 of the user supplied passphrase.  */
> > diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
> > index 13103ea6a..13eee2a18 100644
> > --- a/grub-core/disk/luks.c
> > +++ b/grub-core/disk/luks.c
> > @@ -152,7 +152,8 @@ configure_ciphers (grub_disk_t disk, const char
> > *check_uuid,
> >
> >  static grub_err_t
> >  luks_recover_key (grub_disk_t source,
> > -                 grub_cryptodisk_t dev)
> > +                 grub_cryptodisk_t dev,
> > +                 grub_passwd_cb *password_get)
> >  {
> >    struct grub_luks_phdr header;
> >    grub_size_t keysize;
> > @@ -187,11 +188,12 @@ luks_recover_key (grub_disk_t source,
> >    tmp =3D NULL;
> >    if (source->partition)
> >      tmp =3D grub_partition_get_name (source->partition);
> > -  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "),
> > source->name,
> > -              source->partition ? "," : "", tmp ? : "",
> > -              dev->uuid);
> > +  if (password_get (NULL, 0))
> > +         grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "),
> > source->name,
> > +                       source->partition ? "," : "", tmp ? : "",
> > +                       dev->uuid);
> >    grub_free (tmp);
> > -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> > +  if (!password_get (passphrase, MAX_PASSPHRASE))
> >      {
> >        grub_free (split_key);
> >        return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not
> > supplied"); diff --git a/grub-core/disk/luks2.c
> > b/grub-core/disk/luks2.c index 7460d7b58..7597d8576 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -542,7 +542,8 @@ luks2_decrypt_key (grub_uint8_t *out_key,
> >
> >  static grub_err_t
> >  luks2_recover_key (grub_disk_t source,
> > -                  grub_cryptodisk_t crypt)
> > +                  grub_cryptodisk_t crypt,
> > +                  grub_passwd_cb *password_get)
>=20
> Do you have any thoughts for the future if we want to add luks header
> and master key passing to this function?
>=20
> I'm using my own branch where I added this in a trivial way:
> static grub_err_t
> luks2_recover_key (grub_disk_t source,
>            grub_cryptodisk_t crypt,
>            grub_file_t hdr_file, grub_file_t key_file, grub_file_t
> mkey_file)
>=20
> https://gitlab.com/reagentoo/grub/-/blob/cryptopatch_tiny_v2/grub-core/di=
sk/luks2.c#L571-573
>=20
> But I'm at a loss to think of how this can be done in combination with
> a 'grub_passwd_cb*'.

I don't think that this adding parameters to luks2_recovery_key is the
best/right approach (yet). We should/need not be modifying the function
signature. See my other response for more details that cover this
question.=20

Glenn

>=20
> >  {
> >    grub_uint8_t candidate_key[GRUB_CRYPTODISK_MAX_KEYLEN];
> >    char passphrase[MAX_PASSPHRASE], cipher[32];
> > @@ -584,10 +585,11 @@ luks2_recover_key (grub_disk_t source,
> >    /* Get the passphrase from the user. */
> >    if (source->partition)
> >      part =3D grub_partition_get_name (source->partition);
> > -  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "),
> > source->name,
> > -               source->partition ? "," : "", part ? : "",
> > -               crypt->uuid);
> > -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> > +  if (password_get (NULL, 0))
> > +    grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "),
> > source->name,
> > +                 source->partition ? "," : "", part ? : "",
> > +                 crypt->uuid);
> > +  if (!password_get (passphrase, MAX_PASSPHRASE))
> >      {
> >        ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not
> > supplied"); goto err;
> > diff --git a/grub-core/lib/crypto.c b/grub-core/lib/crypto.c
> > index ca334d5a4..34272a7ad 100644
> > --- a/grub-core/lib/crypto.c
> > +++ b/grub-core/lib/crypto.c
> > @@ -456,6 +456,10 @@ grub_password_get (char buf[], unsigned
> > buf_size) unsigned cur_len =3D 0;
> >    int key;
> >
> > +  if (!buf)
> > +    /* want prompt */
> > +    return 1;
> > +
> >    while (1)
> >      {
> >        key =3D grub_getkey ();
> > diff --git a/grub-core/osdep/unix/password.c
> > b/grub-core/osdep/unix/password.c index 9996b244b..365ac4bad 100644
> > --- a/grub-core/osdep/unix/password.c
> > +++ b/grub-core/osdep/unix/password.c
> > @@ -34,6 +34,10 @@ grub_password_get (char buf[], unsigned buf_size)
> >    int tty_changed =3D 0;
> >    char *ptr;
> >
> > +  if (!buf)
> > +    /* want prompt */
> > +    return 1;
> > +
> >    grub_refresh ();
> >
> >    /* Disable echoing. Based on glibc.  */
> > diff --git a/grub-core/osdep/windows/password.c
> > b/grub-core/osdep/windows/password.c index 1d3af0c2c..2a6615611
> > 100644 --- a/grub-core/osdep/windows/password.c
> > +++ b/grub-core/osdep/windows/password.c
> > @@ -33,6 +33,10 @@ grub_password_get (char buf[], unsigned buf_size)
> >    DWORD mode =3D 0;
> >    char *ptr;
> >
> > +  if (!buf)
> > +    /* want prompt */
> > +    return 1;
> > +
> >    grub_refresh ();
> >
> >    GetConsoleMode (hStdin, &mode);
> > diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
> > index dcf17fbb3..737487bb4 100644
> > --- a/include/grub/cryptodisk.h
> > +++ b/include/grub/cryptodisk.h
> > @@ -112,6 +112,9 @@ struct grub_cryptodisk
> >  };
> >  typedef struct grub_cryptodisk *grub_cryptodisk_t;
> >
> > +/* must match prototype for grub_password_get */
> > +typedef int (grub_passwd_cb)(char buf[], unsigned buf_size);
> > +
> >  struct grub_cryptodisk_dev
> >  {
> >    struct grub_cryptodisk_dev *next;
> > @@ -119,7 +122,8 @@ struct grub_cryptodisk_dev
> >
> >    grub_cryptodisk_t (*scan) (grub_disk_t disk, const char
> > *check_uuid, int boot_only);
> > -  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t
> > dev);
> > +  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t
> > dev,
> > +                            grub_passwd_cb *get_password);
>=20
> password_get?
>=20
> >  };
> >  typedef struct grub_cryptodisk_dev *grub_cryptodisk_dev_t;
> >
> > --
> > 2.26.2
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

