Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kc3gc-0001iW-Vx
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2020 04:42:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60706)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <reagentoo@gmail.com>)
 id 1kc3ga-0001iI-7C
 for grub-devel@gnu.org; Mon, 09 Nov 2020 04:42:04 -0500
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:41269)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <reagentoo@gmail.com>)
 id 1kc3gU-0001bb-8N
 for grub-devel@gnu.org; Mon, 09 Nov 2020 04:42:03 -0500
Received: by mail-ed1-x544.google.com with SMTP id t9so4623272edq.8
 for <grub-devel@gnu.org>; Mon, 09 Nov 2020 01:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=sHDMep+LARhfd099yTenlJGqoXbhTqqfpLuiK+K9KNM=;
 b=UzJjAjaMslRiyzfjivByLCFhqmdY+e32KIU4UaCc0S0jnf/Jgzs7jg2A+q4uCVUHck
 YRpl43BrzV/YCoF6C/OCnU+cbJprGR+lWRK9nq5DUErSsH2IQj+LTYUCTcXYnUVsfKU1
 JNyAZt6OxrsLGoPLPCnQU2Goczi1Qouzc9s/g9LxYFoldQJ9w+Nz3X76Y7A1T61gsOEy
 1r+qWGsQumVkqxOSjnQW+Xq8RSDZ8O0N8Abp1bS17RtwutvEydtE6PAxlOSytcVvoV4Q
 6HjQkrJPL8Kf6G87Fvi5pmICmjaq4XzytTWYzLaJ32SSKPIwtEZnQkfyAZ1tuwG4YfUQ
 viFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=sHDMep+LARhfd099yTenlJGqoXbhTqqfpLuiK+K9KNM=;
 b=BI6MAcs8fUnEtOdYduLl188f/dAHC3J4bKprksbc5E6bN0zoJ1BPyg93Irpa938Ygi
 NErjaRtuVvCMc4qi/a4DF11CEyIkWKdJZfL5mW0dW3i0ZlVn2N3I3jcWxEhYMzf0UPKl
 fuOuKj1stQFjq82XDHAsQpCZH7f/Q1OeF1RXk13Plb/80dNkP555JRt/ehNco/ucw/gc
 Qgz+lnMowcEenRDYQLbXzw5wYhqMbY5PqY3G6hQYx6X8unbnjgftNoG7sru6lMiw0HSc
 Swb0fHZZbvORWBRbPDbwe0UsAi5GRfKz9dIwV6DHZZrSLZvX9DsxlJ3xHnLL01Q+CFS8
 IhKA==
X-Gm-Message-State: AOAM530BbxvQoMwibe4ZhhlJ6fCfL4Z0gGMFBmxKX1iw5alGVLdeEzjJ
 0QrA29FTblTHifneMAOyB5+pTH+JdlZPZxWDPD4=
X-Google-Smtp-Source: ABdhPJwaAnCNYfwsjsgU08k26YUx8TCD02w30HTyAi5Ke6bSk8lxh41+PIIaVwmOECotFHAORUXFQ+02AXt/J+WAH/Q=
X-Received: by 2002:aa7:d404:: with SMTP id z4mr14795920edq.334.1604914916694; 
 Mon, 09 Nov 2020 01:41:56 -0800 (PST)
MIME-Version: 1.0
References: <20201107163635.5019-1-reagentoo@gmail.com>
 <20201108211651.694d30de@crass-HP-ZBook-15-G2>
 <CABqXoSeioxMGgSJ6gbK=atJ-NZe3_wuE5p5G6-ifFqRPO2Hv4A@mail.gmail.com>
In-Reply-To: <CABqXoSeioxMGgSJ6gbK=atJ-NZe3_wuE5p5G6-ifFqRPO2Hv4A@mail.gmail.com>
From: Dmitry <reagentoo@gmail.com>
Date: Mon, 9 Nov 2020 12:42:59 +0300
Message-ID: <CABqXoScP4ndhwBkkfgE1HB-af1bVG3ehCBFF-t8V_aquPjiYGA@mail.gmail.com>
Subject: Re: [PATCH] Cryptomount support for key files and detached header
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000811fed05b3a95ffe"
Received-SPF: pass client-ip=2a00:1450:4864:20::544;
 envelope-from=reagentoo@gmail.com; helo=mail-ed1-x544.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 09 Nov 2020 09:42:04 -0000

--000000000000811fed05b3a95ffe
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

And it seems the next function can be used to allow
keyfile-offset and keyfile-size:
file.h:
grub_file_t
grub_file_offset_open (grub_file_t parent, enum grub_file_type type,
      grub_off_t start, grub_off_t size);
So only grub_cmd_cryptomount can be modified for this.

Dmitry

=D0=BF=D0=BD, 9 =D0=BD=D0=BE=D1=8F=D0=B1. 2020 =D0=B3. =D0=B2 10:56, Dmitry=
 <reagentoo@gmail.com>:

> Thanks for feedback. First of all I think it's preferable to introduce
> the master-key option at the beginning. Because I see no point for a user
> to use a standard slot key along with a detached header.
> Decryption from key to master key takes a long time. (30 seconds for
> argon2i).
> Regarding keyfile-offset and keyfile-size options I suggest to introduce
> this options in separate patches. Yes, maybe you variant to pass the
> pointer and size
> (correct me if I am wrong) to luks2_recover_key is better of files.
> But then you need to think in advance how to add master-key option.
>
> Dmitry
>
> =D0=BF=D0=BD, 9 =D0=BD=D0=BE=D1=8F=D0=B1. 2020 =D0=B3. =D0=B2 06:16, Glen=
n Washburn <development@efficientek.com>:
>
>> I've read through the patch but not applied or tested it.  However, it
>> looks like it does the job.  In fact, its fairly similar in parts to a
>> patch, which adds LUKS2 keyfile and detached header support, I've been
>> waiting to send to the list until the previous LUKS1 keyfile and
>> detached header support gets included (which my patches rely on).
>>
>> One implementation difference in this patch from the other one is that
>> this one passes the key file to recover_key as a grub_file_t instead of
>> passing the key contents.  I prefer the previous method because it
>> consolidates key file reading in grub_cmd_cryptomount, whereas this
>> patch requires each module to do its own reading.  The disadvantage is
>> this causes extra code in the modules that could be consolidated and I
>> don't see much advantage to this.  By having grub_cmd_cryptomount do
>> the work we also get keyfile-offset and keyfile-size options in the
>> previous patch, for not much extra work.
>>
>> A minor nit, there is not error checking on grub_file_seek calls and
>> grub_file_read errors are occluded.  However, there are some changes in
>> this patch which I think make the code a bit more aesthetically
>> pleasing.
>>
>> While, I like that this patch allows for passing a master key file, I
>> think this feature should be build on the previous patch series. So I
>> don't recommend this patch be accepted.
>>
>> Glenn
>>
>> On Sat,  7 Nov 2020 19:36:35 +0300
>> reagentoo <reagentoo@gmail.com> wrote:
>>
>> > From: Dmitry Baranov <reagentoo@gmail.com>
>> >
>> > Hello.
>> > Could someone make initial review?
>> > The main difference between this patch and the previous ones is
>> > the ability to use a master key file with a detached header.
>> > This patch does not provide luks1 and geli support yet (luks2 only).
>> >
>> > Best Regards,
>> > Dmitry
>> >
>> > ---
>> >  grub-core/disk/cryptodisk.c |  99 +++++++++++++++-----
>> >  grub-core/disk/luks2.c      | 178
>> > ++++++++++++++++++++++++++++-------- include/grub/cryptodisk.h   |
>> > 9 +- 3 files changed, 222 insertions(+), 64 deletions(-)
>> >
>> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
>> > index 13af84dd1..987a39b16 100644
>> > --- a/grub-core/disk/cryptodisk.c
>> > +++ b/grub-core/disk/cryptodisk.c
>> > @@ -41,6 +41,9 @@ static const struct grub_arg_option options[] =3D
>> >      /* TRANSLATORS: It's still restricted to cryptodisks only.  */
>> >      {"all", 'a', 0, N_("Mount all."), 0, 0},
>> >      {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."),
>> > 0, 0},
>> > +    {"header", 'H', 0, N_("Read header from file"), 0,
>> > ARG_TYPE_STRING},
>> > +    {"key-file", 'k', 0, N_("Read key from file"), 0,
>> > ARG_TYPE_STRING},
>> > +    {"master-key-file", 'K', 0, N_("Use a master key stored in a
>> > file"), 0, ARG_TYPE_STRING}, {0, 0, 0, 0, 0, 0}
>> >    };
>> >
>> > @@ -967,6 +970,7 @@ grub_util_cryptodisk_get_uuid (grub_disk_t disk)
>> >
>> >  static int check_boot, have_it;
>> >  static char *search_uuid;
>> > +static grub_file_t hdr_file, key_file, mkey_file;
>> >
>> >  static void
>> >  cryptodisk_close (grub_cryptodisk_t dev)
>> > @@ -991,13 +995,13 @@ grub_cryptodisk_scan_device_real (const char
>> > *name, grub_disk_t source)
>> >    FOR_CRYPTODISK_DEVS (cr)
>> >    {
>> > -    dev =3D cr->scan (source, search_uuid, check_boot);
>> > +    dev =3D cr->scan (source, hdr_file, search_uuid, check_boot);
>> >      if (grub_errno)
>> >        return grub_errno;
>> >      if (!dev)
>> >        continue;
>> >
>> > -    err =3D cr->recover_key (source, dev);
>> > +    err =3D cr->recover_key (source, dev, hdr_file, key_file,
>> > mkey_file); if (err)
>> >      {
>> >        cryptodisk_close (dev);
>> > @@ -1038,7 +1042,7 @@ grub_cryptodisk_cheat_mount (const char
>> > *sourcedev, const char *cheat)
>> >    FOR_CRYPTODISK_DEVS (cr)
>> >    {
>> > -    dev =3D cr->scan (source, search_uuid, check_boot);
>> > +    dev =3D cr->scan (source, 0, search_uuid, check_boot);
>> >      if (grub_errno)
>> >        return grub_errno;
>> >      if (!dev)
>> > @@ -1087,11 +1091,59 @@ grub_cryptodisk_scan_device (const char *name,
>> >  static grub_err_t
>> >  grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char
>> > **args) {
>> > +  grub_err_t ret =3D GRUB_ERR_NONE;
>> > +
>> >    struct grub_arg_list *state =3D ctxt->state;
>> >
>> >    if (argc < 1 && !state[1].set && !state[2].set)
>> >      return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name
>> > required");
>> > +  hdr_file =3D NULL;
>> > +  key_file =3D NULL;
>> > +  mkey_file =3D NULL;
>> > +
>> > +  if (state[3].set)
>> > +    {
>> > +      if (state[0].set)
>> > +     {
>> > +       ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "cannot use UUID
>> > lookup with detached header");
>> > +       goto err;
>> > +     }
>> > +
>> > +      hdr_file =3D grub_file_open (state[3].arg, GRUB_FILE_TYPE_NONE)=
;
>> > +      if (!hdr_file)
>> > +     {
>> > +       ret =3D grub_errno;
>> > +       goto err;
>> > +     }
>> > +    }
>> > +
>> > +  if (state[4].set)
>> > +    {
>> > +      if (state[5].set)
>> > +     {
>> > +       ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "cannot use key
>> > with master key");
>> > +       goto err;
>> > +     }
>> > +
>> > +      key_file =3D grub_file_open (state[4].arg, GRUB_FILE_TYPE_NONE)=
;
>> > +      if (!key_file)
>> > +     {
>> > +       ret =3D grub_errno;
>> > +       goto err;
>> > +     }
>> > +    }
>> > +
>> > +  if (state[5].set)
>> > +    {
>> > +      mkey_file =3D grub_file_open (state[5].arg, GRUB_FILE_TYPE_NONE=
);
>> > +      if (!mkey_file)
>> > +     {
>> > +       ret =3D grub_errno;
>> > +       goto err;
>> > +     }
>> > +    }
>> > +
>> >    have_it =3D 0;
>> >    if (state[0].set)
>> >      {
>> > @@ -1102,7 +1154,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t
>> > ctxt, int argc, char **args) {
>> >         grub_dprintf ("cryptodisk",
>> >                       "already mounted as crypto%lu\n", dev->id);
>> > -       return GRUB_ERR_NONE;
>> > +       goto err;
>> >       }
>> >
>> >        check_boot =3D state[2].set;
>> > @@ -1111,8 +1163,11 @@ grub_cmd_cryptomount (grub_extcmd_context_t
>> > ctxt, int argc, char **args) search_uuid =3D NULL;
>> >
>> >        if (!have_it)
>> > -     return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such
>> > cryptodisk found");
>> > -      return GRUB_ERR_NONE;
>> > +     {
>> > +       ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "no such
>> > cryptodisk found");
>> > +       goto err;
>> > +     }
>> > +      goto err;
>> >      }
>> >    else if (state[1].set || (argc =3D=3D 0 && state[2].set))
>> >      {
>> > @@ -1120,11 +1175,10 @@ grub_cmd_cryptomount (grub_extcmd_context_t
>> > ctxt, int argc, char **args) check_boot =3D state[2].set;
>> >        grub_device_iterate (&grub_cryptodisk_scan_device, NULL);
>> >        search_uuid =3D NULL;
>> > -      return GRUB_ERR_NONE;
>> > +      goto err;
>> >      }
>> >    else
>> >      {
>> > -      grub_err_t err;
>> >        grub_disk_t disk;
>> >        grub_cryptodisk_t dev;
>> >        char *diskname;
>> > @@ -1147,27 +1201,30 @@ grub_cmd_cryptomount (grub_extcmd_context_t
>> > ctxt, int argc, char **args) {
>> >         if (disklast)
>> >           *disklast =3D ')';
>> > -       return grub_errno;
>> > +       ret =3D grub_errno;
>> > +       goto err;
>> >       }
>> >
>> >        dev =3D grub_cryptodisk_get_by_source_disk (disk);
>> >        if (dev)
>> > -     {
>> > -       grub_dprintf ("cryptodisk", "already mounted as
>> > crypto%lu\n", dev->id);
>> > -       grub_disk_close (disk);
>> > -       if (disklast)
>> > -         *disklast =3D ')';
>> > -       return GRUB_ERR_NONE;
>> > -     }
>> > -
>> > -      err =3D grub_cryptodisk_scan_device_real (diskname, disk);
>> > +     grub_dprintf ("cryptodisk", "already mounted as
>> > crypto%lu\n", dev->id);
>> > +      else
>> > +     ret =3D grub_cryptodisk_scan_device_real (diskname, disk);
>> >
>> >        grub_disk_close (disk);
>> >        if (disklast)
>> >       *disklast =3D ')';
>> > -
>> > -      return err;
>> >      }
>> > +
>> > + err:
>> > +  if (hdr_file)
>> > +    grub_file_close (hdr_file);
>> > +  if (key_file)
>> > +    grub_file_close (key_file);
>> > +  if (mkey_file)
>> > +    grub_file_close (mkey_file);
>> > +
>> > +  return ret;
>> >  }
>> >
>> >  static struct grub_disk_dev grub_cryptodisk_dev =3D {
>> > @@ -1299,7 +1356,7 @@ GRUB_MOD_INIT (cryptodisk)
>> >  {
>> >    grub_disk_dev_register (&grub_cryptodisk_dev);
>> >    cmd =3D grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, =
0,
>> > -                           N_("SOURCE|-u UUID|-a|-b"),
>> > +                           N_("SOURCE|-u UUID|-a|-b|-H file|-k
>> > file|-K file"), N_("Mount a crypto device."), options);
>> >    grub_procfs_register ("luks_script", &luks_script);
>> >  }
>> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
>> > index 31d7166fc..c29b472e6 100644
>> > --- a/grub-core/disk/luks2.c
>> > +++ b/grub-core/disk/luks2.c
>> > @@ -309,13 +309,22 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k,
>> > grub_luks2_digest_t *d, grub_luks2_s
>> >  /* Determine whether to use primary or secondary header */
>> >  static grub_err_t
>> > -luks2_read_header (grub_disk_t disk, grub_luks2_header_t *outhdr)
>> > +luks2_read_header (grub_disk_t disk, grub_file_t hdr_file,
>> > grub_luks2_header_t *outhdr) {
>> >    grub_luks2_header_t primary, secondary, *header =3D &primary;
>> >    grub_err_t ret;
>> >
>> >    /* Read the primary LUKS header. */
>> > -  ret =3D grub_disk_read (disk, 0, 0, sizeof (primary), &primary);
>> > +  if (hdr_file)
>> > +    {
>> > +      grub_file_seek (hdr_file, 0);
>> > +      if (grub_file_read (hdr_file, &primary, sizeof (primary)) !=3D
>> > sizeof (primary))
>> > +       ret =3D GRUB_ERR_READ_ERROR;
>> > +      else
>> > +       ret =3D GRUB_ERR_NONE;
>> > +    }
>> > +  else
>> > +      ret =3D grub_disk_read (disk, 0, 0, sizeof (primary), &primary)=
;
>> >    if (ret)
>> >      return ret;
>> >
>> > @@ -325,7 +334,16 @@ luks2_read_header (grub_disk_t disk,
>> > grub_luks2_header_t *outhdr) return GRUB_ERR_BAD_SIGNATURE;
>> >
>> >    /* Read the secondary header. */
>> > -  ret =3D grub_disk_read (disk, 0, grub_be_to_cpu64
>> > (primary.hdr_size), sizeof (secondary), &secondary);
>> > +  if (hdr_file)
>> > +    {
>> > +      grub_file_seek (hdr_file, grub_be_to_cpu64 (primary.hdr_size));
>> > +      if (grub_file_read (hdr_file, &secondary, sizeof (secondary))
>> > !=3D sizeof (secondary))
>> > +       ret =3D GRUB_ERR_READ_ERROR;
>> > +      else
>> > +       ret =3D GRUB_ERR_NONE;
>> > +    }
>> > +  else
>> > +      ret =3D grub_disk_read (disk, 0, grub_be_to_cpu64
>> > (primary.hdr_size), sizeof (secondary), &secondary); if (ret)
>> >      return ret;
>> >
>> > @@ -342,7 +360,7 @@ luks2_read_header (grub_disk_t disk,
>> > grub_luks2_header_t *outhdr) }
>> >
>> >  static grub_cryptodisk_t
>> > -luks2_scan (grub_disk_t disk, const char *check_uuid, int check_boot)
>> > +luks2_scan (grub_disk_t disk, grub_file_t hdr_file, const char
>> > *check_uuid, int check_boot) {
>> >    grub_cryptodisk_t cryptodisk;
>> >    grub_luks2_header_t header;
>> > @@ -352,7 +370,7 @@ luks2_scan (grub_disk_t disk, const char
>> > *check_uuid, int check_boot) if (check_boot)
>> >      return NULL;
>> >
>> > -  if (luks2_read_header (disk, &header))
>> > +  if (luks2_read_header (disk, hdr_file, &header))
>> >      {
>> >        grub_errno =3D GRUB_ERR_NONE;
>> >        return NULL;
>> > @@ -415,7 +433,7 @@ luks2_verify_key (grub_luks2_digest_t *d,
>> > grub_uint8_t *candidate_key,
>> >  static grub_err_t
>> >  luks2_decrypt_key (grub_uint8_t *out_key,
>> > -                grub_disk_t disk, grub_cryptodisk_t crypt,
>> > +                grub_disk_t disk, grub_cryptodisk_t crypt,
>> > grub_file_t hdr_file, grub_luks2_keyslot_t *k,
>> >                  const grub_uint8_t *passphrase, grub_size_t
>> > passphraselen) {
>> > @@ -491,7 +509,16 @@ luks2_decrypt_key (grub_uint8_t *out_key,
>> >      }
>> >
>> >    grub_errno =3D GRUB_ERR_NONE;
>> > -  ret =3D grub_disk_read (disk, 0, k->area.offset, k->area.size,
>> > split_key);
>> > +  if (hdr_file)
>> > +    {
>> > +      grub_file_seek (hdr_file, k->area.offset);
>> > +      if (grub_file_read (hdr_file, split_key, k->area.size) !=3D
>> > k->area.size)
>> > +       ret =3D GRUB_ERR_READ_ERROR;
>> > +      else
>> > +       ret =3D GRUB_ERR_NONE;
>> > +    }
>> > +  else
>> > +      ret =3D grub_disk_read (disk, 0, k->area.offset, k->area.size,
>> > split_key); if (ret)
>> >      {
>> >        grub_error (GRUB_ERR_IO, "Read error: %s\n", grub_errmsg);
>> > @@ -531,12 +558,16 @@ luks2_decrypt_key (grub_uint8_t *out_key,
>> >
>> >  static grub_err_t
>> >  luks2_recover_key (grub_disk_t disk,
>> > -                grub_cryptodisk_t crypt)
>> > +                grub_cryptodisk_t crypt,
>> > +                grub_file_t hdr_file, grub_file_t key_file,
>> > grub_file_t mkey_file) {
>> > +  char cipher[32];
>> > +  char *passphrase =3D NULL;
>> >    grub_uint8_t candidate_key[GRUB_CRYPTODISK_MAX_KEYLEN];
>> > -  char passphrase[MAX_PASSPHRASE], cipher[32];
>> > +  grub_size_t candidate_key_len, passphrase_len;
>> >    char *json_header =3D NULL, *part =3D NULL, *ptr;
>> > -  grub_size_t candidate_key_len =3D 0, i, size;
>> > +  grub_off_t json_header_offset;
>> > +  grub_size_t json_header_size, i, size;
>> >    grub_luks2_header_t header;
>> >    grub_luks2_keyslot_t keyslot;
>> >    grub_luks2_digest_t digest;
>> > @@ -545,7 +576,7 @@ luks2_recover_key (grub_disk_t disk,
>> >    grub_json_t *json =3D NULL, keyslots;
>> >    grub_err_t ret;
>> >
>> > -  ret =3D luks2_read_header (disk, &header);
>> > +  ret =3D luks2_read_header (disk, hdr_file, &header);
>> >    if (ret)
>> >      return ret;
>> >
>> > @@ -554,8 +585,19 @@ luks2_recover_key (grub_disk_t disk,
>> >        return GRUB_ERR_OUT_OF_MEMORY;
>> >
>> >    /* Read the JSON area. */
>> > -  ret =3D grub_disk_read (disk, 0, grub_be_to_cpu64
>> > (header.hdr_offset) + sizeof (header),
>> > -                     grub_be_to_cpu64 (header.hdr_size) - sizeof
>> > (header), json_header);
>> > +  json_header_offset =3D grub_be_to_cpu64 (header.hdr_offset) + sizeo=
f
>> > (header);
>> > +  json_header_size =3D grub_be_to_cpu64 (header.hdr_size) - sizeof
>> > (header); +
>> > +  if (hdr_file)
>> > +    {
>> > +      grub_file_seek (hdr_file, json_header_offset);
>> > +      if (grub_file_read (hdr_file, json_header, json_header_size)
>> > !=3D json_header_size)
>> > +       ret =3D GRUB_ERR_READ_ERROR;
>> > +      else
>> > +       ret =3D GRUB_ERR_NONE;
>> > +    }
>> > +  else
>> > +      ret =3D grub_disk_read (disk, 0, json_header_offset,
>> > json_header_size, json_header); if (ret)
>> >        goto err;
>> >
>> > @@ -570,16 +612,47 @@ luks2_recover_key (grub_disk_t disk,
>> >        goto err;
>> >      }
>> >
>> > -  /* Get the passphrase from the user. */
>> > -  if (disk->partition)
>> > -    part =3D grub_partition_get_name (disk->partition);
>> > -  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), disk->name,
>> > -             disk->partition ? "," : "", part ? : "",
>> > -             crypt->uuid);
>> > -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
>> > +  if (mkey_file)
>> >      {
>> > -      ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not
>> > supplied");
>> > -      goto err;
>> > +      /* Get the master key from file. */
>> > +      candidate_key_len =3D grub_file_read (mkey_file, candidate_key,
>> > GRUB_CRYPTODISK_MAX_KEYLEN);
>> > +      if (candidate_key_len =3D=3D (grub_size_t)-1)
>> > +     {
>> > +       ret =3D grub_error (GRUB_ERR_FILE_READ_ERROR, "Error reading
>> > key file");
>> > +       goto err;
>> > +     }
>> > +      if (candidate_key_len =3D=3D 0)
>> > +     {
>> > +       ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Key not
>> > supplied");
>> > +       goto err;
>> > +     }
>> > +    }
>> > +  else if (key_file)
>> > +    {
>> > +      /* Get the passphrase from file. */
>> > +      passphrase =3D grub_malloc (GRUB_CRYPTODISK_MAX_PASSPHRASE);
>> > +      passphrase_len =3D grub_file_read (key_file, passphrase,
>> > GRUB_CRYPTODISK_MAX_PASSPHRASE);
>> > +      if (passphrase_len =3D=3D (grub_size_t)-1)
>> > +     {
>> > +       ret =3D grub_error (GRUB_ERR_FILE_READ_ERROR, "Error reading
>> > passphrase file");
>> > +       goto err;
>> > +     }
>> > +    }
>> > +  else
>> > +    {
>> > +      /* Get the passphrase from the user. */
>> > +      if (disk->partition)
>> > +     part =3D grub_partition_get_name (disk->partition);
>> > +      grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "),
>> > disk->name,
>> > +                 disk->partition ? "," : "", part ? : "",
>> > +                 crypt->uuid);
>> > +      passphrase =3D grub_malloc (MAX_PASSPHRASE);
>> > +      if (!grub_password_get (passphrase, MAX_PASSPHRASE))
>> > +     {
>> > +       ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not
>> > supplied");
>> > +       goto err;
>> > +     }
>> > +      passphrase_len =3D grub_strlen (passphrase);
>> >      }
>> >
>> >    if (grub_json_getvalue (&keyslots, json, "keyslots") ||
>> > @@ -604,6 +677,26 @@ luks2_recover_key (grub_disk_t disk,
>> >
>> >        grub_dprintf ("luks2", "Trying keyslot %"PRIuGRUB_SIZE"\n", i);
>> >
>> > +      if (mkey_file)
>> > +     {
>> > +       if (candidate_key_len !=3D keyslot.key_size)
>> > +         {
>> > +           grub_dprintf ("luks2", "Wrong key length for keyslot
>> > %"PRIuGRUB_SIZE": %s\n",
>> > +                         i, grub_errmsg);
>> > +           continue;
>> > +         }
>> > +
>> > +       ret =3D luks2_verify_key (&digest, candidate_key,
>> > candidate_key_len);
>> > +       if (ret)
>> > +         {
>> > +           grub_dprintf ("luks2", "Could not open keyslot
>> > %"PRIuGRUB_SIZE": %s\n",
>> > +                         i, grub_errmsg);
>> > +           continue;
>> > +         }
>> > +     }
>> > +      else
>> > +       candidate_key_len =3D keyslot.key_size;
>> > +
>> >        /* Set up disk according to keyslot's segment. */
>> >        crypt->offset =3D grub_divmod64 (segment.offset,
>> > segment.sector_size, NULL); crypt->log_sector_size =3D sizeof (unsigne=
d
>> > int) * 8 @@ -613,21 +706,24 @@ luks2_recover_key (grub_disk_t disk,
>> >        else
>> >       crypt->total_length =3D grub_strtoull (segment.size, NULL, 10);
>> >
>> > -      ret =3D luks2_decrypt_key (candidate_key, disk, crypt, &keyslot=
,
>> > -                            (const grub_uint8_t *) passphrase,
>> > grub_strlen (passphrase));
>> > -      if (ret)
>> > +      if (passphrase)
>> >       {
>> > -       grub_dprintf ("luks2", "Decryption with keyslot
>> > %"PRIuGRUB_SIZE" failed: %s\n",
>> > -                     i, grub_errmsg);
>> > -       continue;
>> > -     }
>> > -
>> > -      ret =3D luks2_verify_key (&digest, candidate_key,
>> > keyslot.key_size);
>> > -      if (ret)
>> > -     {
>> > -       grub_dprintf ("luks2", "Could not open keyslot
>> > %"PRIuGRUB_SIZE": %s\n",
>> > -                     i, grub_errmsg);
>> > -       continue;
>> > +       ret =3D luks2_decrypt_key (candidate_key, disk, crypt,
>> > hdr_file, &keyslot,
>> > +                                (const grub_uint8_t *)
>> > passphrase, passphrase_len);
>> > +       if (ret)
>> > +         {
>> > +           grub_dprintf ("luks2", "Decryption with keyslot
>> > %"PRIuGRUB_SIZE" failed: %s\n",
>> > +                         i, grub_errmsg);
>> > +           continue;
>> > +         }
>> > +
>> > +       ret =3D luks2_verify_key (&digest, candidate_key,
>> > candidate_key_len);
>> > +       if (ret)
>> > +         {
>> > +           grub_dprintf ("luks2", "Could not open keyslot
>> > %"PRIuGRUB_SIZE": %s\n",
>> > +                         i, grub_errmsg);
>> > +           continue;
>> > +         }
>> >       }
>> >
>> >        /*
>> > @@ -635,13 +731,14 @@ luks2_recover_key (grub_disk_t disk,
>> >         * where each element is either empty or holds a key.
>> >         */
>> >        grub_printf_ (N_("Slot %"PRIuGRUB_SIZE" opened\n"), i);
>> > -
>> > -      candidate_key_len =3D keyslot.key_size;
>> >        break;
>> >      }
>> > -  if (candidate_key_len =3D=3D 0)
>> > +  if (i =3D=3D size)
>> >      {
>> > -      ret =3D grub_error (GRUB_ERR_ACCESS_DENIED, "Invalid
>> > passphrase");
>> > +      if (mkey_file)
>> > +       ret =3D grub_error (GRUB_ERR_ACCESS_DENIED, "Invalid key");
>> > +      else
>> > +       ret =3D grub_error (GRUB_ERR_ACCESS_DENIED, "Invalid
>> > passphrase"); goto err;
>> >      }
>> >
>> > @@ -666,6 +763,7 @@ luks2_recover_key (grub_disk_t disk,
>> >
>> >   err:
>> >    grub_free (part);
>> > +  grub_free (passphrase);
>> >    grub_free (json_header);
>> >    grub_json_free (json);
>> >    return ret;
>> > diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
>> > index e1b21e785..b53006854 100644
>> > --- a/include/grub/cryptodisk.h
>> > +++ b/include/grub/cryptodisk.h
>> > @@ -21,6 +21,7 @@
>> >
>> >  #include <grub/disk.h>
>> >  #include <grub/crypto.h>
>> > +#include <grub/file.h>
>> >  #include <grub/list.h>
>> >  #ifdef GRUB_UTIL
>> >  #include <grub/emu/hostdisk.h>
>> > @@ -53,6 +54,7 @@ typedef enum
>> >  #define GRUB_CRYPTODISK_GF_LOG_BYTES (GRUB_CRYPTODISK_GF_LOG_SIZE -
>> > 3) #define GRUB_CRYPTODISK_GF_BYTES (1U <<
>> > GRUB_CRYPTODISK_GF_LOG_BYTES) #define GRUB_CRYPTODISK_MAX_KEYLEN 128
>> > +#define GRUB_CRYPTODISK_MAX_PASSPHRASE 8192
>> >
>> >  struct grub_cryptodisk;
>> >
>> > @@ -106,9 +108,10 @@ struct grub_cryptodisk_dev
>> >    struct grub_cryptodisk_dev *next;
>> >    struct grub_cryptodisk_dev **prev;
>> >
>> > -  grub_cryptodisk_t (*scan) (grub_disk_t disk, const char
>> > *check_uuid,
>> > -                          int boot_only);
>> > -  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t
>> > dev);
>> > +  grub_cryptodisk_t (*scan) (grub_disk_t disk, grub_file_t hdr_file,
>> > +                          const char *check_uuid, int boot_only);
>> > +  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t dev,
>> > +                          grub_file_t hdr_file, grub_file_t
>> > key_file, grub_file_t mkey_file); };
>> >  typedef struct grub_cryptodisk_dev *grub_cryptodisk_dev_t;
>> >
>>
>

--000000000000811fed05b3a95ffe
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>And it seems the next function can be used to allow</=
div><div>keyfile-offset and keyfile-size:</div><div>file.h:</div><div>grub_=
file_t<br>grub_file_offset_open (grub_file_t parent, enum grub_file_type ty=
pe,<br>		 =C2=A0 =C2=A0 =C2=A0 grub_off_t start, grub_off_t size);</div><di=
v></div><div>So only grub_cmd_cryptomount can be modified for this.</div><d=
iv><br></div><div>Dmitry<br></div></div><br><div class=3D"gmail_quote"><div=
 dir=3D"ltr" class=3D"gmail_attr">=D0=BF=D0=BD, 9 =D0=BD=D0=BE=D1=8F=D0=B1.=
 2020 =D0=B3. =D0=B2 10:56, Dmitry &lt;<a href=3D"mailto:reagentoo@gmail.co=
m">reagentoo@gmail.com</a>&gt;:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pa=
dding-left:1ex"><div dir=3D"ltr"><div>Thanks for feedback. First of all I t=
hink it&#39;s preferable to introduce</div><div>the master-key option<span =
lang=3D"en"><span title=3D""> at the beginning</span></span>. Because <span=
 lang=3D"en"><span title=3D"">I see no point for a user</span></span></div>=
<div><span lang=3D"en"><span title=3D"">to use a standard slot key along wi=
th a detached header.<span lang=3D"en"><span title=3D""><br></span></span><=
/span></span></div><div><span lang=3D"en"><span title=3D""><span lang=3D"en=
"><span title=3D"">Decryption from key to master key takes a long time. (30=
 seconds for argon2i).</span></span></span></span></div><div><span lang=3D"=
en"><span title=3D""><span lang=3D"en"><span title=3D"">Regarding keyfile-o=
ffset and keyfile-size options I suggest to introduce</span></span></span><=
/span></div><div><span lang=3D"en"><span title=3D""><span lang=3D"en"><span=
 title=3D"">this options <span lang=3D"en"><span title=3D"">in separate pat=
ches. Yes, maybe you variant to pass the pointer and size</span></span></sp=
an></span></span></span></div><div><span lang=3D"en"><span title=3D""><span=
 lang=3D"en"><span title=3D""><span lang=3D"en"><span title=3D"">(<span lan=
g=3D"en"><span title=3D"">correct me if I am wrong</span></span>) to luks2_=
recover_key is better of files.<br></span></span></span></span></span></spa=
n></div><div><span lang=3D"en"><span title=3D""><span lang=3D"en"><span tit=
le=3D""><span lang=3D"en"><span title=3D""><span lang=3D"en"><span title=3D=
"">But then you need to think in advance how to add master-key option.</spa=
n></span></span></span></span></span></span></span></div><div><span lang=3D=
"en"><span title=3D""><span lang=3D"en"><span title=3D""><span lang=3D"en">=
<span title=3D""><span lang=3D"en"><span title=3D""><br></span></span></spa=
n></span></span></span></span></span></div><div><span lang=3D"en"><span tit=
le=3D""><span lang=3D"en"><span title=3D""><span lang=3D"en"><span title=3D=
""><span lang=3D"en"><span title=3D"">Dmitry<br></span></span></span></span=
></span></span></span></span></div></div><br><div class=3D"gmail_quote"><di=
v dir=3D"ltr" class=3D"gmail_attr">=D0=BF=D0=BD, 9 =D0=BD=D0=BE=D1=8F=D0=B1=
. 2020 =D0=B3. =D0=B2 06:16, Glenn Washburn &lt;<a href=3D"mailto:developme=
nt@efficientek.com" target=3D"_blank">development@efficientek.com</a>&gt;:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex">I&#39;ve read th=
rough the patch but not applied or tested it.=C2=A0 However, it<br>
looks like it does the job.=C2=A0 In fact, its fairly similar in parts to a=
<br>
patch, which adds LUKS2 keyfile and detached header support, I&#39;ve been<=
br>
waiting to send to the list until the previous LUKS1 keyfile and<br>
detached header support gets included (which my patches rely on).<br>
<br>
One implementation difference in this patch from the other one is that<br>
this one passes the key file to recover_key as a grub_file_t instead of<br>
passing the key contents.=C2=A0 I prefer the previous method because it<br>
consolidates key file reading in grub_cmd_cryptomount, whereas this<br>
patch requires each module to do its own reading.=C2=A0 The disadvantage is=
<br>
this causes extra code in the modules that could be consolidated and I<br>
don&#39;t see much advantage to this.=C2=A0 By having grub_cmd_cryptomount =
do<br>
the work we also get keyfile-offset and keyfile-size options in the<br>
previous patch, for not much extra work.<br>
<br>
A minor nit, there is not error checking on grub_file_seek calls and<br>
grub_file_read errors are occluded.=C2=A0 However, there are some changes i=
n<br>
this patch which I think make the code a bit more aesthetically<br>
pleasing.<br>
<br>
While, I like that this patch allows for passing a master key file, I<br>
think this feature should be build on the previous patch series. So I<br>
don&#39;t recommend this patch be accepted.<br>
<br>
Glenn<br>
<br>
On Sat,=C2=A0 7 Nov 2020 19:36:35 +0300<br>
reagentoo &lt;<a href=3D"mailto:reagentoo@gmail.com" target=3D"_blank">reag=
entoo@gmail.com</a>&gt; wrote:<br>
<br>
&gt; From: Dmitry Baranov &lt;<a href=3D"mailto:reagentoo@gmail.com" target=
=3D"_blank">reagentoo@gmail.com</a>&gt;<br>
&gt; <br>
&gt; Hello.<br>
&gt; Could someone make initial review?<br>
&gt; The main difference between this patch and the previous ones is<br>
&gt; the ability to use a master key file with a detached header.<br>
&gt; This patch does not provide luks1 and geli support yet (luks2 only).<b=
r>
&gt; <br>
&gt; Best Regards,<br>
&gt; Dmitry<br>
&gt; <br>
&gt; ---<br>
&gt;=C2=A0 grub-core/disk/cryptodisk.c |=C2=A0 99 +++++++++++++++-----<br>
&gt;=C2=A0 grub-core/disk/luks2.c=C2=A0 =C2=A0 =C2=A0 | 178<br>
&gt; ++++++++++++++++++++++++++++-------- include/grub/cryptodisk.h=C2=A0 =
=C2=A0|<br>
&gt; 9 +- 3 files changed, 222 insertions(+), 64 deletions(-)<br>
&gt; <br>
&gt; diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c=
<br>
&gt; index 13af84dd1..987a39b16 100644<br>
&gt; --- a/grub-core/disk/cryptodisk.c<br>
&gt; +++ b/grub-core/disk/cryptodisk.c<br>
&gt; @@ -41,6 +41,9 @@ static const struct grub_arg_option options[] =3D<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 /* TRANSLATORS: It&#39;s still restricted to crypt=
odisks only.=C2=A0 */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {&quot;all&quot;, &#39;a&#39;, 0, N_(&quot;Mount a=
ll.&quot;), 0, 0},<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {&quot;boot&quot;, &#39;b&#39;, 0, N_(&quot;Mount =
all volumes with `boot&#39; flag set.&quot;),<br>
&gt; 0, 0},<br>
&gt; +=C2=A0 =C2=A0 {&quot;header&quot;, &#39;H&#39;, 0, N_(&quot;Read head=
er from file&quot;), 0,<br>
&gt; ARG_TYPE_STRING},<br>
&gt; +=C2=A0 =C2=A0 {&quot;key-file&quot;, &#39;k&#39;, 0, N_(&quot;Read ke=
y from file&quot;), 0,<br>
&gt; ARG_TYPE_STRING},<br>
&gt; +=C2=A0 =C2=A0 {&quot;master-key-file&quot;, &#39;K&#39;, 0, N_(&quot;=
Use a master key stored in a<br>
&gt; file&quot;), 0, ARG_TYPE_STRING}, {0, 0, 0, 0, 0, 0}<br>
&gt;=C2=A0 =C2=A0 };<br>
&gt;=C2=A0 <br>
&gt; @@ -967,6 +970,7 @@ grub_util_cryptodisk_get_uuid (grub_disk_t disk)<b=
r>
&gt;=C2=A0 <br>
&gt;=C2=A0 static int check_boot, have_it;<br>
&gt;=C2=A0 static char *search_uuid;<br>
&gt; +static grub_file_t hdr_file, key_file, mkey_file;<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 static void<br>
&gt;=C2=A0 cryptodisk_close (grub_cryptodisk_t dev)<br>
&gt; @@ -991,13 +995,13 @@ grub_cryptodisk_scan_device_real (const char<br>
&gt; *name, grub_disk_t source) <br>
&gt;=C2=A0 =C2=A0 FOR_CRYPTODISK_DEVS (cr)<br>
&gt;=C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 dev =3D cr-&gt;scan (source, search_uuid, check_boot);<=
br>
&gt; +=C2=A0 =C2=A0 dev =3D cr-&gt;scan (source, hdr_file, search_uuid, che=
ck_boot);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 if (grub_errno)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 if (!dev)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 <br>
&gt; -=C2=A0 =C2=A0 err =3D cr-&gt;recover_key (source, dev);<br>
&gt; +=C2=A0 =C2=A0 err =3D cr-&gt;recover_key (source, dev, hdr_file, key_=
file,<br>
&gt; mkey_file); if (err)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 cryptodisk_close (dev);<br>
&gt; @@ -1038,7 +1042,7 @@ grub_cryptodisk_cheat_mount (const char<br>
&gt; *sourcedev, const char *cheat) <br>
&gt;=C2=A0 =C2=A0 FOR_CRYPTODISK_DEVS (cr)<br>
&gt;=C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 dev =3D cr-&gt;scan (source, search_uuid, check_boot);<=
br>
&gt; +=C2=A0 =C2=A0 dev =3D cr-&gt;scan (source, 0, search_uuid, check_boot=
);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 if (grub_errno)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 if (!dev)<br>
&gt; @@ -1087,11 +1091,59 @@ grub_cryptodisk_scan_device (const char *name,=
<br>
&gt;=C2=A0 static grub_err_t<br>
&gt;=C2=A0 grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char=
<br>
&gt; **args) {<br>
&gt; +=C2=A0 grub_err_t ret =3D GRUB_ERR_NONE;<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 struct grub_arg_list *state =3D ctxt-&gt;state;<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 if (argc &lt; 1 &amp;&amp; !state[1].set &amp;&amp; !stat=
e[2].set)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;de=
vice name<br>
&gt; required&quot;); <br>
&gt; +=C2=A0 hdr_file =3D NULL;<br>
&gt; +=C2=A0 key_file =3D NULL;<br>
&gt; +=C2=A0 mkey_file =3D NULL;<br>
&gt; +<br>
&gt; +=C2=A0 if (state[3].set)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (state[0].set)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT,=
 &quot;cannot use UUID<br>
&gt; lookup with detached header&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 hdr_file =3D grub_file_open (state[3].arg, GRUB_=
FILE_TYPE_NONE);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!hdr_file)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_errno;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (state[4].set)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (state[5].set)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT,=
 &quot;cannot use key<br>
&gt; with master key&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 key_file =3D grub_file_open (state[4].arg, GRUB_=
FILE_TYPE_NONE);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!key_file)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_errno;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (state[5].set)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 mkey_file =3D grub_file_open (state[5].arg, GRUB=
_FILE_TYPE_NONE);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!mkey_file)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_errno;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 have_it =3D 0;<br>
&gt;=C2=A0 =C2=A0 if (state[0].set)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; @@ -1102,7 +1154,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t<br>
&gt; ctxt, int argc, char **args) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;cryptodisk&quot;,=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0&quot;already mounted as crypto%lu\n&quot;, dev-&gt;id);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 check_boot =3D state[2].set;<br>
&gt; @@ -1111,8 +1163,11 @@ grub_cmd_cryptomount (grub_extcmd_context_t<br>
&gt; ctxt, int argc, char **args) search_uuid =3D NULL;<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!have_it)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;n=
o such<br>
&gt; cryptodisk found&quot;);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT,=
 &quot;no such<br>
&gt; cryptodisk found&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 goto err;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 =C2=A0 else if (state[1].set || (argc =3D=3D 0 &amp;&amp; state[=
2].set))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; @@ -1120,11 +1175,10 @@ grub_cmd_cryptomount (grub_extcmd_context_t<br=
>
&gt; ctxt, int argc, char **args) check_boot =3D state[2].set;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_device_iterate (&amp;grub_cryptodisk_s=
can_device, NULL);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 search_uuid =3D NULL;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 goto err;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 =C2=A0 else<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 grub_err_t err;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_disk_t disk;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cryptodisk_t dev;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 char *diskname;<br>
&gt; @@ -1147,27 +1201,30 @@ grub_cmd_cryptomount (grub_extcmd_context_t<br=
>
&gt; ctxt, int argc, char **args) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (disklast)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*disklast =3D &#39;)&#39;;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_errno;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 dev =3D grub_cryptodisk_get_by_source_disk =
(disk);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (dev)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;cryptodisk&quot;, &quo=
t;already mounted as<br>
&gt; crypto%lu\n&quot;, dev-&gt;id);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_close (disk);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0if (disklast)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*disklast =3D &#39;)&#39;;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0}<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 err =3D grub_cryptodisk_scan_device_real (diskna=
me, disk);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;cryptodisk&quot;, &quot;alrea=
dy mounted as<br>
&gt; crypto%lu\n&quot;, dev-&gt;id);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0ret =3D grub_cryptodisk_scan_device_real (disknam=
e, disk);<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_disk_close (disk);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (disklast)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0*disklast =3D &#39;)&#39;;<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 return err;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; + err:<br>
&gt; +=C2=A0 if (hdr_file)<br>
&gt; +=C2=A0 =C2=A0 grub_file_close (hdr_file);<br>
&gt; +=C2=A0 if (key_file)<br>
&gt; +=C2=A0 =C2=A0 grub_file_close (key_file);<br>
&gt; +=C2=A0 if (mkey_file)<br>
&gt; +=C2=A0 =C2=A0 grub_file_close (mkey_file);<br>
&gt; +<br>
&gt; +=C2=A0 return ret;<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 static struct grub_disk_dev grub_cryptodisk_dev =3D {<br>
&gt; @@ -1299,7 +1356,7 @@ GRUB_MOD_INIT (cryptodisk)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 grub_disk_dev_register (&amp;grub_cryptodisk_dev);<br>
&gt;=C2=A0 =C2=A0 cmd =3D grub_register_extcmd (&quot;cryptomount&quot;, gr=
ub_cmd_cryptomount, 0,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;SOURCE|-u UUID|-a|-b&quot;),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;SOURCE|-u UUID|-a|-b|-H file|-k<br>
&gt; file|-K file&quot;), N_(&quot;Mount a crypto device.&quot;), options);=
<br>
&gt;=C2=A0 =C2=A0 grub_procfs_register (&quot;luks_script&quot;, &amp;luks_=
script);<br>
&gt;=C2=A0 }<br>
&gt; diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c<br>
&gt; index 31d7166fc..c29b472e6 100644<br>
&gt; --- a/grub-core/disk/luks2.c<br>
&gt; +++ b/grub-core/disk/luks2.c<br>
&gt; @@ -309,13 +309,22 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k,<br>
&gt; grub_luks2_digest_t *d, grub_luks2_s <br>
&gt;=C2=A0 /* Determine whether to use primary or secondary header */<br>
&gt;=C2=A0 static grub_err_t<br>
&gt; -luks2_read_header (grub_disk_t disk, grub_luks2_header_t *outhdr)<br>
&gt; +luks2_read_header (grub_disk_t disk, grub_file_t hdr_file,<br>
&gt; grub_luks2_header_t *outhdr) {<br>
&gt;=C2=A0 =C2=A0 grub_luks2_header_t primary, secondary, *header =3D &amp;=
primary;<br>
&gt;=C2=A0 =C2=A0 grub_err_t ret;<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 /* Read the primary LUKS header. */<br>
&gt; -=C2=A0 ret =3D grub_disk_read (disk, 0, 0, sizeof (primary), &amp;pri=
mary);<br>
&gt; +=C2=A0 if (hdr_file)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_file_seek (hdr_file, 0);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (grub_file_read (hdr_file, &amp;primary, size=
of (primary)) !=3D<br>
&gt; sizeof (primary))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D GRUB_ERR_READ_ERROR;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 ret =3D grub_disk_read (disk, 0, 0, sizeof (prim=
ary), &amp;primary);<br>
&gt;=C2=A0 =C2=A0 if (ret)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return ret;<br>
&gt;=C2=A0 <br>
&gt; @@ -325,7 +334,16 @@ luks2_read_header (grub_disk_t disk,<br>
&gt; grub_luks2_header_t *outhdr) return GRUB_ERR_BAD_SIGNATURE;<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 /* Read the secondary header. */<br>
&gt; -=C2=A0 ret =3D grub_disk_read (disk, 0, grub_be_to_cpu64<br>
&gt; (primary.hdr_size), sizeof (secondary), &amp;secondary);<br>
&gt; +=C2=A0 if (hdr_file)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_file_seek (hdr_file, grub_be_to_cpu64 (prim=
ary.hdr_size));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (grub_file_read (hdr_file, &amp;secondary, si=
zeof (secondary))<br>
&gt; !=3D sizeof (secondary))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D GRUB_ERR_READ_ERROR;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 ret =3D grub_disk_read (disk, 0, grub_be_to_cpu6=
4<br>
&gt; (primary.hdr_size), sizeof (secondary), &amp;secondary); if (ret)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return ret;<br>
&gt;=C2=A0 <br>
&gt; @@ -342,7 +360,7 @@ luks2_read_header (grub_disk_t disk,<br>
&gt; grub_luks2_header_t *outhdr) }<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 static grub_cryptodisk_t<br>
&gt; -luks2_scan (grub_disk_t disk, const char *check_uuid, int check_boot)=
<br>
&gt; +luks2_scan (grub_disk_t disk, grub_file_t hdr_file, const char<br>
&gt; *check_uuid, int check_boot) {<br>
&gt;=C2=A0 =C2=A0 grub_cryptodisk_t cryptodisk;<br>
&gt;=C2=A0 =C2=A0 grub_luks2_header_t header;<br>
&gt; @@ -352,7 +370,7 @@ luks2_scan (grub_disk_t disk, const char<br>
&gt; *check_uuid, int check_boot) if (check_boot)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 if (luks2_read_header (disk, &amp;header))<br>
&gt; +=C2=A0 if (luks2_read_header (disk, hdr_file, &amp;header))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return NULL;<br>
&gt; @@ -415,7 +433,7 @@ luks2_verify_key (grub_luks2_digest_t *d,<br>
&gt; grub_uint8_t *candidate_key, <br>
&gt;=C2=A0 static grub_err_t<br>
&gt;=C2=A0 luks2_decrypt_key (grub_uint8_t *out_key,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_disk_t d=
isk, grub_cryptodisk_t crypt,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_disk_t d=
isk, grub_cryptodisk_t crypt,<br>
&gt; grub_file_t hdr_file, grub_luks2_keyslot_t *k,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const gr=
ub_uint8_t *passphrase, grub_size_t<br>
&gt; passphraselen) {<br>
&gt; @@ -491,7 +509,16 @@ luks2_decrypt_key (grub_uint8_t *out_key,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
&gt; -=C2=A0 ret =3D grub_disk_read (disk, 0, k-&gt;area.offset, k-&gt;area=
.size,<br>
&gt; split_key);<br>
&gt; +=C2=A0 if (hdr_file)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_file_seek (hdr_file, k-&gt;area.offset);<br=
>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (grub_file_read (hdr_file, split_key, k-&gt;a=
rea.size) !=3D<br>
&gt; k-&gt;area.size)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D GRUB_ERR_READ_ERROR;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 ret =3D grub_disk_read (disk, 0, k-&gt;area.offs=
et, k-&gt;area.size,<br>
&gt; split_key); if (ret)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_IO, &quot;Read error: =
%s\n&quot;, grub_errmsg);<br>
&gt; @@ -531,12 +558,16 @@ luks2_decrypt_key (grub_uint8_t *out_key,<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 static grub_err_t<br>
&gt;=C2=A0 luks2_recover_key (grub_disk_t disk,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cryptodi=
sk_t crypt)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cryptodi=
sk_t crypt,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_file_t h=
dr_file, grub_file_t key_file,<br>
&gt; grub_file_t mkey_file) {<br>
&gt; +=C2=A0 char cipher[32];<br>
&gt; +=C2=A0 char *passphrase =3D NULL;<br>
&gt;=C2=A0 =C2=A0 grub_uint8_t candidate_key[GRUB_CRYPTODISK_MAX_KEYLEN];<b=
r>
&gt; -=C2=A0 char passphrase[MAX_PASSPHRASE], cipher[32];<br>
&gt; +=C2=A0 grub_size_t candidate_key_len, passphrase_len;<br>
&gt;=C2=A0 =C2=A0 char *json_header =3D NULL, *part =3D NULL, *ptr;<br>
&gt; -=C2=A0 grub_size_t candidate_key_len =3D 0, i, size;<br>
&gt; +=C2=A0 grub_off_t json_header_offset;<br>
&gt; +=C2=A0 grub_size_t json_header_size, i, size;<br>
&gt;=C2=A0 =C2=A0 grub_luks2_header_t header;<br>
&gt;=C2=A0 =C2=A0 grub_luks2_keyslot_t keyslot;<br>
&gt;=C2=A0 =C2=A0 grub_luks2_digest_t digest;<br>
&gt; @@ -545,7 +576,7 @@ luks2_recover_key (grub_disk_t disk,<br>
&gt;=C2=A0 =C2=A0 grub_json_t *json =3D NULL, keyslots;<br>
&gt;=C2=A0 =C2=A0 grub_err_t ret;<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 ret =3D luks2_read_header (disk, &amp;header);<br>
&gt; +=C2=A0 ret =3D luks2_read_header (disk, hdr_file, &amp;header);<br>
&gt;=C2=A0 =C2=A0 if (ret)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return ret;<br>
&gt;=C2=A0 <br>
&gt; @@ -554,8 +585,19 @@ luks2_recover_key (grub_disk_t disk,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_OUT_OF_MEMORY;<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 /* Read the JSON area. */<br>
&gt; -=C2=A0 ret =3D grub_disk_read (disk, 0, grub_be_to_cpu64<br>
&gt; (header.hdr_offset) + sizeof (header),<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0grub_be_to_cpu64 (header.hdr_size) - sizeof<br>
&gt; (header), json_header);<br>
&gt; +=C2=A0 json_header_offset =3D grub_be_to_cpu64 (header.hdr_offset) + =
sizeof<br>
&gt; (header);<br>
&gt; +=C2=A0 json_header_size =3D grub_be_to_cpu64 (header.hdr_size) - size=
of<br>
&gt; (header); +<br>
&gt; +=C2=A0 if (hdr_file)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_file_seek (hdr_file, json_header_offset);<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (grub_file_read (hdr_file, json_header, json_=
header_size)<br>
&gt; !=3D json_header_size)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D GRUB_ERR_READ_ERROR;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 ret =3D grub_disk_read (disk, 0, json_header_off=
set,<br>
&gt; json_header_size, json_header); if (ret)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 goto err;<br>
&gt;=C2=A0 <br>
&gt; @@ -570,16 +612,47 @@ luks2_recover_key (grub_disk_t disk,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 goto err;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 /* Get the passphrase from the user. */<br>
&gt; -=C2=A0 if (disk-&gt;partition)<br>
&gt; -=C2=A0 =C2=A0 part =3D grub_partition_get_name (disk-&gt;partition);<=
br>
&gt; -=C2=A0 grub_printf_ (N_(&quot;Enter passphrase for %s%s%s (%s): &quot=
;), disk-&gt;name,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0disk-&gt;partition ? =
&quot;,&quot; : &quot;&quot;, part ? : &quot;&quot;,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0crypt-&gt;uuid);<br>
&gt; -=C2=A0 if (!grub_password_get (passphrase, MAX_PASSPHRASE))<br>
&gt; +=C2=A0 if (mkey_file)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, &quot=
;Passphrase not<br>
&gt; supplied&quot;);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 goto err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 /* Get the master key from file. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 candidate_key_len =3D grub_file_read (mkey_file,=
 candidate_key,<br>
&gt; GRUB_CRYPTODISK_MAX_KEYLEN);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (candidate_key_len =3D=3D (grub_size_t)-1)<br=
>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_error (GRUB_ERR_FILE_READ_ERR=
OR, &quot;Error reading<br>
&gt; key file&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (candidate_key_len =3D=3D 0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT,=
 &quot;Key not<br>
&gt; supplied&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 else if (key_file)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 /* Get the passphrase from file. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 passphrase =3D grub_malloc (GRUB_CRYPTODISK_MAX_=
PASSPHRASE);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 passphrase_len =3D grub_file_read (key_file, pas=
sphrase,<br>
&gt; GRUB_CRYPTODISK_MAX_PASSPHRASE);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (passphrase_len =3D=3D (grub_size_t)-1)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_error (GRUB_ERR_FILE_READ_ERR=
OR, &quot;Error reading<br>
&gt; passphrase file&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 /* Get the passphrase from the user. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (disk-&gt;partition)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0part =3D grub_partition_get_name (disk-&gt;partit=
ion);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_printf_ (N_(&quot;Enter passphrase for %s%s=
%s (%s): &quot;),<br>
&gt; disk-&gt;name,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0disk-&g=
t;partition ? &quot;,&quot; : &quot;&quot;, part ? : &quot;&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0crypt-&=
gt;uuid);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 passphrase =3D grub_malloc (MAX_PASSPHRASE);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!grub_password_get (passphrase, MAX_PASSPHRA=
SE))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT,=
 &quot;Passphrase not<br>
&gt; supplied&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 passphrase_len =3D grub_strlen (passphrase);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 if (grub_json_getvalue (&amp;keyslots, json, &quot;keyslo=
ts&quot;) ||<br>
&gt; @@ -604,6 +677,26 @@ luks2_recover_key (grub_disk_t disk,<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;luks2&quot;, &quot;Tryi=
ng keyslot %&quot;PRIuGRUB_SIZE&quot;\n&quot;, i);<br>
&gt;=C2=A0 <br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (mkey_file)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (candidate_key_len !=3D keyslot.key_siz=
e)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;luks2&qu=
ot;, &quot;Wrong key length for keyslot<br>
&gt; %&quot;PRIuGRUB_SIZE&quot;: %s\n&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0i, grub_errmsg);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D luks2_verify_key (&amp;digest, can=
didate_key,<br>
&gt; candidate_key_len);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;luks2&qu=
ot;, &quot;Could not open keyslot<br>
&gt; %&quot;PRIuGRUB_SIZE&quot;: %s\n&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0i, grub_errmsg);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0candidate_key_len =3D keyslot.key_size;<br=
>
&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Set up disk according to keyslot&#39;s s=
egment. */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 crypt-&gt;offset =3D grub_divmod64 (segment=
.offset,<br>
&gt; segment.sector_size, NULL); crypt-&gt;log_sector_size =3D sizeof (unsi=
gned<br>
&gt; int) * 8 @@ -613,21 +706,24 @@ luks2_recover_key (grub_disk_t disk,<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0crypt-&gt;total_length =3D grub_strtoull (se=
gment.size, NULL, 10);<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 =C2=A0 =C2=A0 ret =3D luks2_decrypt_key (candidate_key, disk, =
crypt, &amp;keyslot,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (const grub_uint8_t *) passphrase,<br>
&gt; grub_strlen (passphrase));<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if (ret)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (passphrase)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;luks2&quot;, &quot;Dec=
ryption with keyslot<br>
&gt; %&quot;PRIuGRUB_SIZE&quot; failed: %s\n&quot;,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0i, grub_errmsg);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0}<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 ret =3D luks2_verify_key (&amp;digest, candidate=
_key,<br>
&gt; keyslot.key_size);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if (ret)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;luks2&quot;, &quot;Cou=
ld not open keyslot<br>
&gt; %&quot;PRIuGRUB_SIZE&quot;: %s\n&quot;,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0i, grub_errmsg);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D luks2_decrypt_key (candidate_key, =
disk, crypt,<br>
&gt; hdr_file, &amp;keyslot,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (const grub_uint8_t *)<br>
&gt; passphrase, passphrase_len);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;luks2&qu=
ot;, &quot;Decryption with keyslot<br>
&gt; %&quot;PRIuGRUB_SIZE&quot; failed: %s\n&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0i, grub_errmsg);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D luks2_verify_key (&amp;digest, can=
didate_key,<br>
&gt; candidate_key_len);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;luks2&qu=
ot;, &quot;Could not open keyslot<br>
&gt; %&quot;PRIuGRUB_SIZE&quot;: %s\n&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0i, grub_errmsg);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*<br>
&gt; @@ -635,13 +731,14 @@ luks2_recover_key (grub_disk_t disk,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* where each element is either empty =
or holds a key.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf_ (N_(&quot;Slot %&quot;PRIuGRUB=
_SIZE&quot; opened\n&quot;), i);<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 candidate_key_len =3D keyslot.key_size;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; -=C2=A0 if (candidate_key_len =3D=3D 0)<br>
&gt; +=C2=A0 if (i =3D=3D size)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 ret =3D grub_error (GRUB_ERR_ACCESS_DENIED, &quo=
t;Invalid<br>
&gt; passphrase&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (mkey_file)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_error (GRUB_ERR_ACCESS_DENIED=
, &quot;Invalid key&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_error (GRUB_ERR_ACCESS_DENIED=
, &quot;Invalid<br>
&gt; passphrase&quot;); goto err;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; @@ -666,6 +763,7 @@ luks2_recover_key (grub_disk_t disk,<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0err:<br>
&gt;=C2=A0 =C2=A0 grub_free (part);<br>
&gt; +=C2=A0 grub_free (passphrase);<br>
&gt;=C2=A0 =C2=A0 grub_free (json_header);<br>
&gt;=C2=A0 =C2=A0 grub_json_free (json);<br>
&gt;=C2=A0 =C2=A0 return ret;<br>
&gt; diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h<br>
&gt; index e1b21e785..b53006854 100644<br>
&gt; --- a/include/grub/cryptodisk.h<br>
&gt; +++ b/include/grub/cryptodisk.h<br>
&gt; @@ -21,6 +21,7 @@<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 #include &lt;grub/disk.h&gt;<br>
&gt;=C2=A0 #include &lt;grub/crypto.h&gt;<br>
&gt; +#include &lt;grub/file.h&gt;<br>
&gt;=C2=A0 #include &lt;grub/list.h&gt;<br>
&gt;=C2=A0 #ifdef GRUB_UTIL<br>
&gt;=C2=A0 #include &lt;grub/emu/hostdisk.h&gt;<br>
&gt; @@ -53,6 +54,7 @@ typedef enum<br>
&gt;=C2=A0 #define GRUB_CRYPTODISK_GF_LOG_BYTES (GRUB_CRYPTODISK_GF_LOG_SIZ=
E -<br>
&gt; 3) #define GRUB_CRYPTODISK_GF_BYTES (1U &lt;&lt;<br>
&gt; GRUB_CRYPTODISK_GF_LOG_BYTES) #define GRUB_CRYPTODISK_MAX_KEYLEN 128<b=
r>
&gt; +#define GRUB_CRYPTODISK_MAX_PASSPHRASE 8192<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 struct grub_cryptodisk;<br>
&gt;=C2=A0 <br>
&gt; @@ -106,9 +108,10 @@ struct grub_cryptodisk_dev<br>
&gt;=C2=A0 =C2=A0 struct grub_cryptodisk_dev *next;<br>
&gt;=C2=A0 =C2=A0 struct grub_cryptodisk_dev **prev;<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 grub_cryptodisk_t (*scan) (grub_disk_t disk, const char<br>
&gt; *check_uuid,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 int boot_only);<br>
&gt; -=C2=A0 grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t=
<br>
&gt; dev);<br>
&gt; +=C2=A0 grub_cryptodisk_t (*scan) (grub_disk_t disk, grub_file_t hdr_f=
ile,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 const char *check_uuid, int boot_only);<br>
&gt; +=C2=A0 grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t=
 dev,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 grub_file_t hdr_file, grub_file_t<br>
&gt; key_file, grub_file_t mkey_file); };<br>
&gt;=C2=A0 typedef struct grub_cryptodisk_dev *grub_cryptodisk_dev_t;<br>
&gt;=C2=A0 <br>
</blockquote></div>
</blockquote></div>

--000000000000811fed05b3a95ffe--

