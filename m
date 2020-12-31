Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kv2up-000168-Tc
	for mharc-grub-devel@gnu.org; Thu, 31 Dec 2020 13:43:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36222)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <reagentoo@gmail.com>)
 id 1kv2um-00015x-GK
 for grub-devel@gnu.org; Thu, 31 Dec 2020 13:43:14 -0500
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636]:40998)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <reagentoo@gmail.com>)
 id 1kv2uj-0004U6-D3
 for grub-devel@gnu.org; Thu, 31 Dec 2020 13:43:12 -0500
Received: by mail-ej1-x636.google.com with SMTP id ce23so26208145ejb.8
 for <grub-devel@gnu.org>; Thu, 31 Dec 2020 10:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc:content-transfer-encoding;
 bh=Vj+15QGi/CCQARaOBb81wkJ/cCKAPn/CLe2nfT9EiS4=;
 b=ugy9lIVysrQCwF0iNwH2cvfg/Zb9tqU2NHyJWQfl6z04r/u8z6LRANe1zOxXk9qXW4
 evLm2Fvn1C4VzokiqwJ4wDJjaosDh9kxqhd91CVGsyvq5kF/Wq/WnaNXKCb2XfNVU+tn
 aSlkm+0fi7e8q+QqCTJA5gw+9Uva/aBOAbzkehXNLLIbEmPP29CbqEd3o+zkekpUyg1W
 F+Ne+H4Sy47vnSrYupjP9JmWxdJBPNvYgLSYaiplVomgLnJx1Bd9Y/a+vNQQwwwYhmyE
 SVCMfnQ2HsU5sGmUq4eaY6zqDuluI/wZOA/hXQ2lgzlhMXVreoV1/TL1Es5CI+NLitYV
 dzwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc:content-transfer-encoding;
 bh=Vj+15QGi/CCQARaOBb81wkJ/cCKAPn/CLe2nfT9EiS4=;
 b=F3v6c41QrPffWao+fUhPb85lPrKVLKmLB9d8UKf5SGDdbWrP/UCbUyjLGjqNcJDS3d
 ChFPq8nFQd+L9v0YgMsc1LfK53M3Y1jItIw/K4368/B+iCvVD71IVLoJ/eXJgOpAMgbA
 Fkp/yIbrnaWO5zVA91FPSU7xcwAslo7bJRgwrws9UOUWQEFAi4gNLaNaUJlw4GjgCDDE
 r+OXJE9IST5qxZSCOs+RoWp677gejyIupTqUIgFWG3FHTnzor+Yp4BYYNBBOFbCthPnH
 y6raP9CNcc/F4v73oV58fSmRnBooBfWZPEAqBMcFbzYQBPvj+XJaw6WzQ0mQjMZOahVa
 7gpA==
X-Gm-Message-State: AOAM5306DHFUHv/waU8BGz1C/Pt4zkwVX2H2drxQVQTZF2W+177/Wdr0
 lcon4tdwbcnGJPJ0T8Q8sgHaC/EzXCnHXbLUPQdytXvCTpP1+w==
X-Google-Smtp-Source: ABdhPJwfprr/UMmdOk7nbtEnHTIh2HiQ/57K2dvHroyFw/pX/Ufu944OCPCNLi+/PCeNSpq1tpE2IfD/a9vaHGEiLdw=
X-Received: by 2002:a17:906:410e:: with SMTP id
 j14mr54620951ejk.253.1609440186724; 
 Thu, 31 Dec 2020 10:43:06 -0800 (PST)
MIME-Version: 1.0
References: <20201231173618.20751-1-jejb@linux.ibm.com>
 <20201231173618.20751-2-jejb@linux.ibm.com>
In-Reply-To: <20201231173618.20751-2-jejb@linux.ibm.com>
From: Dmitry <reagentoo@gmail.com>
Date: Thu, 31 Dec 2020 21:42:55 +0300
Message-ID: <CABqXoSfC_XmDF+-QS6p6YRDfT+G4Jr5W0qn8=VsZqf5DpDhMEw@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] cryptodisk: make the password getter and
 additional argument to recover_key
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: thomas.lendacky@amd.com, ashish.kalra@amd.com, brijesh.singh@amd.com, 
 david.kaplan@amd.com, jejb@linux.ibm.com, jon.grimm@amd.com, tobin@ibm.com, 
 frankeh@us.ibm.com, "Dr . David Alan Gilbert" <dgilbert@redhat.com>,
 dovmurik@linux.vnet.ibm.com, Dov.Murik1@il.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=reagentoo@gmail.com; helo=mail-ej1-x636.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 31 Dec 2020 18:43:14 -0000

Hi,

Please see inline

=D1=87=D1=82, 31 =D0=B4=D0=B5=D0=BA. 2020 =D0=B3. =D0=B2 20:39, James Botto=
mley <jejb@linux.ibm.com>:
>
> For AMD SEV environments, the grub boot password has to be retrieved
> from a given memory location rather than prompted for.  This means
> that the standard password getter needs to be replaced with one that
> gets the passphrase from the SEV area and uses that instead.  Adding
> the password getter as a passed in argument to recover_key() makes
> this possible.
>
> Signed-off-by: James Bottomley <jejb@linux.ibm.com>
>
> ---
>
> v2: add conditional prompting to geli.c
> v3: make getter specify prompt requirement
> ---
>  grub-core/disk/cryptodisk.c        |  2 +-
>  grub-core/disk/geli.c              | 12 +++++++-----
>  grub-core/disk/luks.c              | 12 +++++++-----
>  grub-core/disk/luks2.c             | 12 +++++++-----
>  grub-core/lib/crypto.c             |  4 ++++
>  grub-core/osdep/unix/password.c    |  4 ++++
>  grub-core/osdep/windows/password.c |  4 ++++
>  include/grub/cryptodisk.h          |  6 +++++-
>  8 files changed, 39 insertions(+), 17 deletions(-)
>
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index b62835acc..c51c2edb8 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -1011,7 +1011,7 @@ grub_cryptodisk_scan_device_real (const char *name,=
 grub_disk_t source)
>      if (!dev)
>        continue;
>
> -    err =3D cr->recover_key (source, dev);
> +    err =3D cr->recover_key (source, dev, grub_password_get);
>      if (err)
>      {
>        cryptodisk_close (dev);
> diff --git a/grub-core/disk/geli.c b/grub-core/disk/geli.c
> index 2f34a35e6..3d826104d 100644
> --- a/grub-core/disk/geli.c
> +++ b/grub-core/disk/geli.c
> @@ -398,7 +398,8 @@ configure_ciphers (grub_disk_t disk, const char *chec=
k_uuid,
>  }
>
>  static grub_err_t
> -recover_key (grub_disk_t source, grub_cryptodisk_t dev)
> +recover_key (grub_disk_t source, grub_cryptodisk_t dev,
> +            grub_passwd_cb *password_get)
>  {
>    grub_size_t keysize;
>    grub_uint8_t digest[GRUB_CRYPTO_MAX_MDLEN];
> @@ -438,11 +439,12 @@ recover_key (grub_disk_t source, grub_cryptodisk_t =
dev)
>    tmp =3D NULL;
>    if (source->partition)
>      tmp =3D grub_partition_get_name (source->partition);
> -  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
> -               source->partition ? "," : "", tmp ? : "",
> -               dev->uuid);
> +  if (password_get (NULL, 0))
> +    grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name=
,
> +                 source->partition ? "," : "", tmp ? : "",
> +                 dev->uuid);
>    grub_free (tmp);
> -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> +  if (!password_get (passphrase, MAX_PASSPHRASE))
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not supplied")=
;
>
>    /* Calculate the PBKDF2 of the user supplied passphrase.  */
> diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
> index 13103ea6a..13eee2a18 100644
> --- a/grub-core/disk/luks.c
> +++ b/grub-core/disk/luks.c
> @@ -152,7 +152,8 @@ configure_ciphers (grub_disk_t disk, const char *chec=
k_uuid,
>
>  static grub_err_t
>  luks_recover_key (grub_disk_t source,
> -                 grub_cryptodisk_t dev)
> +                 grub_cryptodisk_t dev,
> +                 grub_passwd_cb *password_get)
>  {
>    struct grub_luks_phdr header;
>    grub_size_t keysize;
> @@ -187,11 +188,12 @@ luks_recover_key (grub_disk_t source,
>    tmp =3D NULL;
>    if (source->partition)
>      tmp =3D grub_partition_get_name (source->partition);
> -  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
> -              source->partition ? "," : "", tmp ? : "",
> -              dev->uuid);
> +  if (password_get (NULL, 0))
> +         grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source-=
>name,
> +                       source->partition ? "," : "", tmp ? : "",
> +                       dev->uuid);
>    grub_free (tmp);
> -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> +  if (!password_get (passphrase, MAX_PASSPHRASE))
>      {
>        grub_free (split_key);
>        return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not supplied=
");
> diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> index 7460d7b58..7597d8576 100644
> --- a/grub-core/disk/luks2.c
> +++ b/grub-core/disk/luks2.c
> @@ -542,7 +542,8 @@ luks2_decrypt_key (grub_uint8_t *out_key,
>
>  static grub_err_t
>  luks2_recover_key (grub_disk_t source,
> -                  grub_cryptodisk_t crypt)
> +                  grub_cryptodisk_t crypt,
> +                  grub_passwd_cb *password_get)

Do you have any thoughts for the future if we want to add luks header and
master key passing to this function?

I'm using my own branch where I added this in a trivial way:
static grub_err_t
luks2_recover_key (grub_disk_t source,
           grub_cryptodisk_t crypt,
           grub_file_t hdr_file, grub_file_t key_file, grub_file_t mkey_fil=
e)

https://gitlab.com/reagentoo/grub/-/blob/cryptopatch_tiny_v2/grub-core/disk=
/luks2.c#L571-573

But I'm at a loss to think of how this can be done in combination with
a 'grub_passwd_cb*'.

Best regards,
Dmitry

>  {
>    grub_uint8_t candidate_key[GRUB_CRYPTODISK_MAX_KEYLEN];
>    char passphrase[MAX_PASSPHRASE], cipher[32];
> @@ -584,10 +585,11 @@ luks2_recover_key (grub_disk_t source,
>    /* Get the passphrase from the user. */
>    if (source->partition)
>      part =3D grub_partition_get_name (source->partition);
> -  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
> -               source->partition ? "," : "", part ? : "",
> -               crypt->uuid);
> -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> +  if (password_get (NULL, 0))
> +    grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name=
,
> +                 source->partition ? "," : "", part ? : "",
> +                 crypt->uuid);
> +  if (!password_get (passphrase, MAX_PASSPHRASE))
>      {
>        ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not supplie=
d");
>        goto err;
> diff --git a/grub-core/lib/crypto.c b/grub-core/lib/crypto.c
> index ca334d5a4..34272a7ad 100644
> --- a/grub-core/lib/crypto.c
> +++ b/grub-core/lib/crypto.c
> @@ -456,6 +456,10 @@ grub_password_get (char buf[], unsigned buf_size)
>    unsigned cur_len =3D 0;
>    int key;
>
> +  if (!buf)
> +    /* want prompt */
> +    return 1;
> +
>    while (1)
>      {
>        key =3D grub_getkey ();
> diff --git a/grub-core/osdep/unix/password.c b/grub-core/osdep/unix/passw=
ord.c
> index 9996b244b..365ac4bad 100644
> --- a/grub-core/osdep/unix/password.c
> +++ b/grub-core/osdep/unix/password.c
> @@ -34,6 +34,10 @@ grub_password_get (char buf[], unsigned buf_size)
>    int tty_changed =3D 0;
>    char *ptr;
>
> +  if (!buf)
> +    /* want prompt */
> +    return 1;
> +
>    grub_refresh ();
>
>    /* Disable echoing. Based on glibc.  */
> diff --git a/grub-core/osdep/windows/password.c b/grub-core/osdep/windows=
/password.c
> index 1d3af0c2c..2a6615611 100644
> --- a/grub-core/osdep/windows/password.c
> +++ b/grub-core/osdep/windows/password.c
> @@ -33,6 +33,10 @@ grub_password_get (char buf[], unsigned buf_size)
>    DWORD mode =3D 0;
>    char *ptr;
>
> +  if (!buf)
> +    /* want prompt */
> +    return 1;
> +
>    grub_refresh ();
>
>    GetConsoleMode (hStdin, &mode);
> diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
> index dcf17fbb3..737487bb4 100644
> --- a/include/grub/cryptodisk.h
> +++ b/include/grub/cryptodisk.h
> @@ -112,6 +112,9 @@ struct grub_cryptodisk
>  };
>  typedef struct grub_cryptodisk *grub_cryptodisk_t;
>
> +/* must match prototype for grub_password_get */
> +typedef int (grub_passwd_cb)(char buf[], unsigned buf_size);
> +
>  struct grub_cryptodisk_dev
>  {
>    struct grub_cryptodisk_dev *next;
> @@ -119,7 +122,8 @@ struct grub_cryptodisk_dev
>
>    grub_cryptodisk_t (*scan) (grub_disk_t disk, const char *check_uuid,
>                              int boot_only);
> -  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t dev);
> +  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t dev,
> +                            grub_passwd_cb *get_password);

password_get?

>  };
>  typedef struct grub_cryptodisk_dev *grub_cryptodisk_dev_t;
>
> --
> 2.26.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

