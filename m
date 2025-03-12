Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 59A95C28B28
	for <grub-devel@archiver.kernel.org>; Wed, 12 Mar 2025 07:41:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsGiF-0002Ax-UJ; Wed, 12 Mar 2025 03:41:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <diorcet.yann@gmail.com>)
 id 1tsGi5-00029l-9W
 for grub-devel@gnu.org; Wed, 12 Mar 2025 03:41:02 -0400
Received: from mail-yb1-xb35.google.com ([2607:f8b0:4864:20::b35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <diorcet.yann@gmail.com>)
 id 1tsGhw-0007es-KK
 for grub-devel@gnu.org; Wed, 12 Mar 2025 03:41:01 -0400
Received: by mail-yb1-xb35.google.com with SMTP id
 3f1490d57ef6-e5dc299deb4so5739809276.1
 for <grub-devel@gnu.org>; Wed, 12 Mar 2025 00:40:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1741765248; x=1742370048; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=RXLw1t5vqBvAW8NuoeLXwexeKBhJfNGYWOF7BYLyOWs=;
 b=ZYC35zaar4dvHxoQiEsXawTpliYkAABMLVmgAbjqa3lfCz5jlBwpUVRxuyQMh4fblP
 ntOLg8fhosqlCBcvoABSD1jjR2BwFleAxFJrFaeEicy0wUOGCJAY5pt4CqddUAfx4I5c
 HPezvv50tcO/qPDXsYXjOu0sRY/NWY7LK/Fd1WYqysQjl4fphTtfzRX7pgwnhd4d/QH5
 OBHq2ta1wzd4mkQegd7bygZ8tawii+/PqlEmvaBTd4VSGV2GB8MaLgqj/oHKxoQSrNHk
 r36pl1z/ka5ivWtUcOeXKv/5FhUrz0gvp7BMT+mFasegLWZbTNocrGzyAtRv/Zo4VC3y
 FwUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741765248; x=1742370048;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=RXLw1t5vqBvAW8NuoeLXwexeKBhJfNGYWOF7BYLyOWs=;
 b=kuxKQAzyQHl63uNSAxoeODn2PTuMfBMkJ7AsvEzlJu7SlTcnSTXnkjehR5darYUFbK
 jR4yM4W7u9gqISZae2f/yHn6NNEB2GF514fvTmuy5UQP+QEVpqUUKz1O1afk1iQrJ5zx
 RK5UgJP+sQundZzQZb18lczHZBkNjD0CYk4CRFLMjUkwqTgjJ+UzHSR8FX5V3sxlFeBY
 W9wI3dS3q8yYubFYpkipcN8BwxWY6JX3nRfj6Cq5E1CUoApXWUHB8jQAczHYcvm6XkTh
 Jeqr9+Fe+Nnl+RiHgyHr+sPwbRmhXdZ7L6GyGsaMTUV3i+WWTFcI7jjQWAPQP/zKVkc0
 o7IQ==
X-Gm-Message-State: AOJu0Yxq4eGbAeSphtj+XXjXCbE7gqwJoB/RP80/b/2VpemfpJXwH2WH
 N/eoytS8RIcsM9/Fc66s9tWyoedg3jNYMdvp6mmZKpvmuk3pBPr229pKsFGQIrX2yulwSiL57eC
 4+FKYPf0o1hhuu+xSmnOPhQ6wnHwDow==
X-Gm-Gg: ASbGncuhPo9XQkuQxdLFzYTfYyyQ13RiaSrdlRvhuEjYZFM9BHXIdFYI5fvK/lcIDPX
 4G3mAanNxxr39xCeyJQkpdbDOEwe/Cet54xR222ta8a5tsmWfCatKoEmkBaiojHj4jfTtkNyI4J
 zHcHS1VjN1J2uCDOpY3/ESr9Pc6pQp2h6iM9y64rStUNk5c86gQnRbkLvjD/ZJ
X-Google-Smtp-Source: AGHT+IEncCD37QZOlv9DYYaCFnQjjR1bcI0XdrGgqveABW9zefcAHSxQkwCXEvNoWs8HbEx9vAsonMR6YkgtrzzOEX4=
X-Received: by 2002:a05:6902:a85:b0:e5d:f878:7b50 with SMTP id
 3f1490d57ef6-e635c172288mr26227100276.23.1741765247795; Wed, 12 Mar 2025
 00:40:47 -0700 (PDT)
MIME-Version: 1.0
References: <b2ad8baf-ea16-4922-b805-15165e3024c3@gmail.com>
 <l6zssztduyxf3gehm4urfztksnlyzsrmsdmuw4dyocdbz7a3rl@5dlysbbxudv7>
In-Reply-To: <l6zssztduyxf3gehm4urfztksnlyzsrmsdmuw4dyocdbz7a3rl@5dlysbbxudv7>
From: Yann Diorcet <diorcet.yann@gmail.com>
Date: Wed, 12 Mar 2025 08:40:36 +0100
X-Gm-Features: AQ5f1JptCJ5oxDxnxVdwgxZLd9bN8fMUumrwIGU3SawcZDmgVykalB5eyMieWaA
Message-ID: <CACPcEYntq-VwBDKVO830ogp1LWtYrazKdpz94wcY2TSo7DWa+w@mail.gmail.com>
Subject: Re: [PATCH] key_protector: Add systemd TPM2 Key Protector
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::b35;
 envelope-from=diorcet.yann@gmail.com; helo=mail-yb1-xb35.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5725575354647962972=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5725575354647962972==
Content-Type: multipart/alternative; boundary="000000000000e0939106302052e1"

--000000000000e0939106302052e1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Good idea, I will rework the patch with the few modifications that I talked
about.

Le mer. 12 mars 2025 =C3=A0 08:35, Gary Lin <glin@suse.com> a =C3=A9crit :

> On Thu, Mar 06, 2025 at 10:15:09PM +0100, Diorcet Yann wrote:
> > The systemd TPM2 key protector is a module that enables the automatic
> > retrieval
> > of a fully-encrypted disk's unlocking key from a systemd token in luks2
> > partition header.
> >
> > Inspired by the tpm2_key_protector module and the cryptsetup systemd
> > implementation.
> >
> > The systemd TPM2 key protector registers two commands:
> >
> > - systemd_tpm2_key_protector_init: Initializes the state of the TPM2 ke=
y
> >                                    protector for later usage, clearing
> any
> >                                    previous state, too, if any.
> >
> > - systemd_tpm2_key_protector_clear: Clears any state set by
> >                                     systemd_tpm2_key_protector_init.
> >
> > Create the token inside LUKS2 header using TPM2 device:
> >   systemd-cryptenroll /dev/sdXY --tpm2-device=3Dauto
> >
> > Mount the partition in GRUB2:
> >   systemd_tpm2_key_protector_init --device=3DhdX,gptY
> >   cryptomount hdX,gptY -P systemd-tpm2
> >
> > New tpm2srk module is created in order to factorize the code between
> > tpm2_key_protector and systemd_tpm2_key_protector.
> >
> Instead of a new module/command, is it possible to treat the systemd key
> slot as a new key format for tpm2_key_protector? E.g. a new parameter,
> '--device=3DhdX,gptY' or '-u <UUID>' is introduced to locate the partitio=
n
> and interpret the systemd key slot within tpm2_key_protector.
>
> Thanks,
>
> Gary Lin
>
> > New base64 module is created in order to factorize the code between
> > luks2 and systemd_tpm2_key_protector.
> >
> > Exposing some structures and functions from luks2 notably the new
> > luks2_iterate_keyslot function and adding the token parsing code
> > in luks2_get_keyslot.
> >
> > Signed-off-by: Diorcet Yann <diorcet.yann@gmail.com>
> > ---
> >  Makefile.util.def                             |   1 +
> >  grub-core/Makefile.core.def                   |  28 +-
> >  .../systemd_tpm2_key_protector/module.c       | 346 ++++++++++++++++++
> >  .../systemd_tpm2_key_protector/tpm2_luks2.c   | 238 ++++++++++++
> >  .../systemd_tpm2_key_protector/tpm2_luks2.h   |  37 ++
> >  .../commands/tpm2_key_protector/module.c      | 171 +--------
> >  .../commands/tpm2_key_protector/tpm2_args.h   |  13 +-
> >  grub-core/disk/luks2.c                        | 252 +++++++++----
> >  grub-core/lib/base64.c                        |  21 ++
> >  grub-core/lib/tpm2srk.c                       | 191 ++++++++++
> >  include/grub/luks2.h                          | 148 ++++++++
> >  .../grub}/tpm2.h                              |  11 +
> >  include/grub/tpm2srk.h                        |  44 +++
> >  util/grub-protect.c                           |  60 +--
> >  14 files changed, 1259 insertions(+), 302 deletions(-)
> >  create mode 100644
> grub-core/commands/systemd_tpm2_key_protector/module.c
> >  create mode 100644
> > grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.c
> >  create mode 100644
> > grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.h
> >  create mode 100644 grub-core/lib/base64.c
> >  create mode 100644 grub-core/lib/tpm2srk.c
> >  create mode 100644 include/grub/luks2.h
> >  rename {grub-core/commands/tpm2_key_protector =3D> include/grub}/tpm2.=
h
> (85%)
> >  create mode 100644 include/grub/tpm2srk.h
> >
> > diff --git a/Makefile.util.def b/Makefile.util.def
> > index 3a80e6d28..744ff6337 100644
> > --- a/Makefile.util.def
> > +++ b/Makefile.util.def
> > @@ -213,6 +213,7 @@ program =3D {
> >
> >    common =3D grub-core/kern/emu/argp_common.c;
> >    common =3D grub-core/osdep/init.c;
> > +  common =3D grub-core/lib/tpm2srk.c;
> >    common =3D grub-core/lib/tss2/buffer.c;
> >    common =3D grub-core/lib/tss2/tss2_mu.c;
> >    common =3D grub-core/lib/tss2/tpm2_cmd.c;
> > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > index f6d312033..792460e54 100644
> > --- a/grub-core/Makefile.core.def
> > +++ b/grub-core/Makefile.core.def
> > @@ -1215,6 +1215,14 @@ module =3D {
> >    common =3D lib/json/json.c;
> >  };
> >
> > +module =3D {
> > +  name =3D base64;
> > +  common =3D lib/gnulib/base64.c;
> > +  common =3D lib/base64.c;
> > +  cflags =3D '$(CFLAGS_POSIX) $(CFLAGS_GNULIB)';
> > +  cppflags =3D '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB)';
> > +};
> > +
> >  module =3D {
> >    name =3D afsplitter;
> >    common =3D disk/AFSplitter.c;
> > @@ -1228,7 +1236,6 @@ module =3D {
> >  module =3D {
> >    name =3D luks2;
> >    common =3D disk/luks2.c;
> > -  common =3D lib/gnulib/base64.c;
> >    cflags =3D '$(CFLAGS_POSIX) $(CFLAGS_GNULIB)';
> >    cppflags =3D '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB)
> -I$(srcdir)/lib/json';
> >  };
> > @@ -2570,6 +2577,14 @@ module =3D {
> >    cppflags =3D '-I$(srcdir)/lib/tss2';
> >  };
> >
> > +module =3D {
> > +  name =3D tpm2srk;
> > +  common =3D lib/tpm2srk.c;
> > +  enable =3D efi;
> > +  enable =3D emu;
> > +  cppflags =3D '-I$(srcdir)/lib/tss2';
> > +};
> > +
> >  module =3D {
> >    name =3D tpm2_key_protector;
> >    common =3D commands/tpm2_key_protector/args.c;
> > @@ -2582,6 +2597,17 @@ module =3D {
> >    cppflags =3D '-I$(srcdir)/lib/tss2 -I$(srcdir)/lib/libtasn1-grub';
> >  };
> >
> > +module =3D {
> > +  name =3D systemd_tpm2_key_protector;
> > +  common =3D commands/systemd_tpm2_key_protector/tpm2_luks2.c;
> > +  common =3D commands/systemd_tpm2_key_protector/module.c;
> > +  /* The plaform support of systemd_tpm2_key_protector depends on the
> tcg2
> > implementation in tss2. */
> > +  enable =3D efi;
> > +  enable =3D emu;
> > +  cflags =3D '$(CFLAGS_POSIX) $(CFLAGS_GNULIB)';
> > +  cppflags =3D '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB) -I$(srcdir)/lib/j=
son
> > -I$(srcdir)/lib/tss2';
> > +};
> > +
> >  module =3D {
> >    name =3D tr;
> >    common =3D commands/tr.c;
> > diff --git a/grub-core/commands/systemd_tpm2_key_protector/module.c
> > b/grub-core/commands/systemd_tpm2_key_protector/module.c
> > new file mode 100644
> > index 000000000..827e93c04
> > --- /dev/null
> > +++ b/grub-core/commands/systemd_tpm2_key_protector/module.c
> > @@ -0,0 +1,346 @@
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2024 Free Software Foundation, Inc.
> > + *
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as published =
by
> > + *  the Free Software Foundation, either version 3 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +#include <grub/dl.h>
> > +#include <grub/extcmd.h>
> > +#include <grub/file.h>
> > +#include <grub/list.h>
> > +#include <grub/misc.h>
> > +#include <grub/err.h>
> > +#include <grub/mm.h>
> > +#include <grub/key_protector.h>
> > +
> > +#include <base64.h>
> > +
> > +#include <grub/luks2.h>
> > +
> > +#include "tpm2_luks2.h"
> > +
> > +GRUB_MOD_LICENSE ("GPLv3+");
> > +
> > +typedef enum systemd_tpm2_protector_device
> > +{
> > +  SYSTEMD_TPM2_PROTECTOR_DEVICE_UNSET,
> > +  SYSTEMD_TPM2_PROTECTOR_DEVICE_SET,
> > +} systemd_tpm2_protector_device_t;
> > +
> > +typedef enum tpm2_protector_options
> > +{
> > +  OPTION_DEVICE,
> > +} systemd_tpm2_protector_options_t;
> > +
> > +typedef struct systemd_tpm2_protector_context
> > +{
> > +  systemd_tpm2_protector_device_t mode;
> > +  grub_luks2_token_t token;
> > +} systemd_tpm2_protector_context_t;
> > +
> > +static const struct grub_arg_option
> > systemd_tpm2_protector_init_cmd_options[] =3D
> > +  {
> > +    {
> > +      .longarg  =3D "device",
> > +      .shortarg =3D 'd',
> > +      .flags    =3D 0,
> > +      .arg      =3D NULL,
> > +      .type     =3D ARG_TYPE_STRING,
> > +      .doc      =3D N_("Set LUKS partition to use"),
> > +    },
> > +    /* End of list */
> > +    {0, 0, 0, 0, 0, 0}
> > +  };
> > +
> > +static grub_extcmd_t systemd_tpm2_protector_init_cmd;
> > +static grub_extcmd_t systemd_tpm2_protector_clear_cmd;
> > +static systemd_tpm2_protector_context_t systemd_tpm2_protector_ctx =3D
> {0};
> > +
> > +static inline int
> > +hex2val (char hex)
> > +{
> > +  if ('0' <=3D hex && hex <=3D '9')
> > +    return hex - '0';
> > +  if ('a' <=3D hex && hex <=3D 'f')
> > +    return hex - 'a' + 10;
> > +  if ('A' <=3D hex && hex <=3D 'F')
> > +    return hex - 'A' + 10;
> > +  return -1;
> > +}
> > +
> > +static grub_err_t
> > +unhex_hash (const char *p, idx_t l, void **ret, idx_t *ret_len) {
> > +  char *buf =3D NULL;
> > +  idx_t buf_size;
> > +  char *z;
> > +  int r =3D GRUB_ERR_NONE;
> > +
> > +  if (p =3D=3D NULL || l =3D=3D 0 || ret =3D=3D NULL || ret_len =3D=3D=
 NULL)
> > +    return GRUB_ERR_BAD_ARGUMENT;
> > +
> > +  if (l =3D=3D SIZE_MAX)
> > +    l =3D grub_strlen(p);
> > +
> > +  /* Note that the calculation of memory size is an upper boundary,
> > +     as we ignore whitespace while decoding */
> > +  buf_size =3D (l + 1) / 2 + 1;
> > +  buf =3D z =3D grub_malloc(buf_size);
> > +  if (!buf)
> > +          return GRUB_ERR_OUT_OF_MEMORY;
> > +
> > +  while (p[0] !=3D 0)
> > +  {
> > +    int high, low;
> > +
> > +    /* Remove spaces before first hex character */
> > +    while (p[0] !=3D 0 && grub_isspace (p[0]))
> > +      p++;
> > +
> > +    /* End of the string */
> > +    if (p[0] =3D=3D 0)
> > +      break;
> > +
> > +    /* First hex character */
> > +    high =3D hex2val (*p++);
> > +
> > +    /* Remove spaces after first hex character */
> > +    while (p[0] !=3D 0 && grub_isspace (p[0]))
> > +      p++;
> > +    if (p[0] =3D=3D 0 || high < 0)
> > +    {
> > +      grub_error (GRUB_ERR_BAD_ARGUMENT, "invalid hex string");
> > +      goto on_failure;
> > +    }
> > +
> > +    /* Second hex character */
> > +    low =3D hex2val (*p++);
> > +    if (low < 0)
> > +    {
> > +      grub_error (GRUB_ERR_BAD_ARGUMENT, "invalid hex string");
> > +      goto on_failure;
> > +    }
> > +
> > +    *z++ =3D (high << 4) | low;
> > +  }
> > +
> > +  *z =3D 0;
> > +
> > +  *ret_len =3D (size_t) (z - buf);
> > +  *ret =3D buf;
> > +
> > +  return r;
> > +
> > +on_failure:
> > +  grub_free(buf);
> > +  *ret =3D NULL;
> > +  *ret_len =3D 0;
> > +
> > +  return r;
> > +}
> > +
> > +static grub_err_t
> > +systemd_tpm2_protector_recover_key (grub_uint8_t **key, grub_size_t
> > *key_size)
> > +{
> > +  const char *base64_blob;
> > +  char *blob;
> > +  idx_t blob_size;
> > +  void *decrypted_key;
> > +  grub_size_t decrypted_key_size;
> > +  char *base64_encode;
> > +  idx_t base64_encode_size;
> > +
> > +  const char *hex_hash;
> > +  char *policy_hash;
> > +  idx_t policy_hash_size;
> > +  grub_err_t ret =3D GRUB_ERR_NONE;
> > +
> > +  /* Expect a call to systemd_tpm2_protector_init before anybody tries
> to
> > use us */
> > +  if (systemd_tpm2_protector_ctx.mode =3D=3D
> > SYSTEMD_TPM2_PROTECTOR_DEVICE_UNSET)
> > +    return grub_error (GRUB_ERR_INVALID_COMMAND, N_("cannot use system=
d
> > TPM2 key protector without initializing it, call
> systemd_tpm2_protector_init
> > first"));
> > +
> > +  if (key =3D=3D NULL || key_size =3D=3D NULL)
> > +    return GRUB_ERR_BAD_ARGUMENT;
> > +
> > +  base64_blob =3D
> > systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob;
> > +  if(base64_decode_alloc(base64_blob, grub_strlen (base64_blob), &blob=
,
> > &blob_size) =3D=3D 0)
> > +    {
> > +      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Can't decode base6=
4
> > blob"));
> > +    }
> > +
> > +  hex_hash =3D
> > systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_hash;
> > +  ret =3D unhex_hash(hex_hash, grub_strlen (hex_hash),
> (void*)&policy_hash,
> > &policy_hash_size);
> > +  if(ret !=3D GRUB_ERR_NONE)
> > +    {
> > +      ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Can't unhex polic=
y
> > hash"));
> > +      goto exit1;
> > +    }
> > +
> > +  ret =3D tpm2_luks2_acquire_luks2_key(
> > +    systemd_tpm2_protector_ctx.token.u.systemd_tpm2.pcr_mask,
> > +    systemd_tpm2_protector_ctx.token.u.systemd_tpm2.pcr_bank,
> > +    systemd_tpm2_protector_ctx.token.u.systemd_tpm2.primary_alg,
> > +    blob,
> > +    blob_size,
> > +    policy_hash,
> > +    policy_hash_size,
> > +    &decrypted_key,
> > +    &decrypted_key_size);
> > +
> > +  if (ret !=3D GRUB_ERR_NONE)
> > +    goto exit2;
> > +
> > +  /* Before using this key as passphrase we base64 encode it, for comp=
at
> > with homed */
> > +  base64_encode_size =3D base64_encode_alloc(decrypted_key,
> > decrypted_key_size, &base64_encode);
> > +  if (base64_encode_size <=3D 0)
> > +  {
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Can't encode
> > passphrase"));
> > +    goto exit3;
> > +  }
> > +
> > +  *key =3D (grub_uint8_t *) base64_encode;
> > +  *key_size =3D grub_strlen(base64_encode);
> > +
> > +exit3:
> > +  grub_free(decrypted_key);
> > +exit2:
> > +  grub_free(policy_hash);
> > +exit1:
> > +  grub_free(blob);
> > +
> > +  return ret;
> > +}
> > +
> > +static grub_err_t
> > +tpm2_protector_parse_device (const char *value, const char **file)
> > +{
> > +  if (grub_strlen (value) =3D=3D 0)
> > +    return GRUB_ERR_BAD_ARGUMENT;
> > +
> > +  *file =3D value;
> > +
> > +  return GRUB_ERR_NONE;
> > +}
> > +
> > +static void
> > +luks2_iterate_fct(grub_luks2_keyslot_t *k __attribute__ ((unused)),
> > +                  grub_luks2_digest_t *d __attribute__ ((unused)),
> > +                  grub_luks2_segment_t *s __attribute__ ((unused)),
> > +                  grub_luks2_token_t *t)
> > +{
> > +  grub_memcpy(&systemd_tpm2_protector_ctx.token, t,
> > sizeof(grub_luks2_token_t));
> > +  systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob =3D
> > +
> grub_strdup(systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob);
> > +  systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_hash =3D
> > +
> >
> grub_strdup(systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_ha=
sh);
> > +}
> > +
> > +static grub_err_t
> > +systemd_tpm2_protector_init_cmd_handler (grub_extcmd_context_t ctxt, i=
nt
> > argc,
> > +                                         char **args __attribute__
> > ((unused)))
> > +{
> > +  grub_err_t err;
> > +  struct grub_arg_list *state =3D ctxt->state;
> > +  const char *device =3D NULL;
> > +
> > +  if (systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob !=3D
> NULL)
> > +    grub_free((void
> > *)systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob);
> > +  if (systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_hash =
!=3D
> > NULL)
> > +    grub_free((void
> > *)systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_hash);
> > +  grub_memset (&systemd_tpm2_protector_ctx, 0, sizeof
> > (systemd_tpm2_protector_ctx));
> > +
> > +  if (argc !=3D 0)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > N_("systemd_tpm2_key_protector_init accepts no arguments"));
> > +
> > +  if (state[OPTION_DEVICE].set)  /* device */
> > +    {
> > +      err =3D tpm2_protector_parse_device (state[OPTION_DEVICE].arg,
> > &device);
> > +      if (err !=3D GRUB_ERR_NONE)
> > +        return err;
> > +    }
> > +
> > +  if (device =3D=3D NULL)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > N_("systemd_tpm2_key_protector_init: no device provided"));
> > +
> > +  /* Open disk.  */
> > +  grub_disk_t disk =3D grub_disk_open (device);
> > +  if (! disk)
> > +    {
> > +      err =3D  grub_error (GRUB_ERR_BAD_ARGUMENT,
> > N_("systemd_tpm2_key_protector_init: can't open device %s"), device);
> > +      goto error;
> > +    }
> > +
> > +  luks2_iterate_keyslot(disk, LUKS2_ITERATE_FLAGS_WITH_TOKEN,
> > luks2_iterate_fct);
> > +
> > +  if (systemd_tpm2_protector_ctx.token.type !=3D
> > LUKS2_TOKEN_TYPE_SYSTEMD_TPM2)
> > +    err =3D  grub_error (GRUB_ERR_BAD_ARGUMENT,
> > N_("systemd_tpm2_key_protector_init: no systemd-tpm2 token found on %s"=
),
> > device);
> > +  else
> > +    systemd_tpm2_protector_ctx.mode =3D SYSTEMD_TPM2_PROTECTOR_DEVICE_=
SET;
> > +
> > +  grub_disk_close(disk);
> > +
> > +error:
> > +  return err;
> > +}
> > +
> > +static grub_err_t
> > +systemd_tpm2_protector_clear_cmd_handler (grub_extcmd_context_t ctxt
> > __attribute__ ((unused)),
> > +                                 int argc, char **args __attribute__
> > ((unused)))
> > +{
> > +  if (argc !=3D 0)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > N_("systemd_tpm2_key_protector_clear accepts no arguments"));
> > +
> > +  if (systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob !=3D
> NULL)
> > +    grub_free((void
> > *)systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob);
> > +  if (systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_hash =
!=3D
> > NULL)
> > +    grub_free((void
> > *)systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_hash);
> > +  grub_memset (&systemd_tpm2_protector_ctx, 0, sizeof
> > (systemd_tpm2_protector_ctx));
> > +
> > +  return GRUB_ERR_NONE;
> > +}
> > +
> > +static struct grub_key_protector systemd_tpm2_key_protector =3D
> > +  {
> > +    .name =3D "systemd-tpm2",
> > +    .recover_key =3D systemd_tpm2_protector_recover_key
> > +  };
> > +
> > +GRUB_MOD_INIT (systemd_tpm2_key_protector)
> > +{
> > +  grub_memset (&systemd_tpm2_protector_ctx, 0, sizeof
> > (systemd_tpm2_protector_ctx));
> > +  systemd_tpm2_protector_init_cmd =3D
> > +    grub_register_extcmd ("systemd_tpm2_key_protector_init",
> > +                         systemd_tpm2_protector_init_cmd_handler, 0,
> > +                         N_("device "),
> > +                         N_("Initialize the systemd TPM2 key
> protector."),
> > +                         systemd_tpm2_protector_init_cmd_options);
> > +  systemd_tpm2_protector_clear_cmd =3D
> > +    grub_register_extcmd ("systemd_tpm2_key_protector_clear",
> > +                         systemd_tpm2_protector_clear_cmd_handler, 0,
> NULL,
> > +                         N_("Clear the systemd TPM2 key protector if
> > previously initialized."),
> > +                         NULL);
> > +  grub_key_protector_register (&systemd_tpm2_key_protector);
> > +
> > +}
> > +
> > +GRUB_MOD_FINI (systemd_tpm2_key_protector)
> > +{
> > +  if (systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob !=3D
> NULL)
> > +    grub_free((void
> > *)systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob);
> > +  if (systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_hash =
!=3D
> > NULL)
> > +    grub_free((void
> > *)systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_hash);
> > +  grub_key_protector_unregister (&systemd_tpm2_key_protector);
> > +  grub_unregister_extcmd (systemd_tpm2_protector_clear_cmd);
> > +  grub_unregister_extcmd (systemd_tpm2_protector_init_cmd);
> > +}
> > diff --git a/grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.c
> > b/grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.c
> > new file mode 100644
> > index 000000000..d07344a38
> > --- /dev/null
> > +++ b/grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.c
> > @@ -0,0 +1,238 @@
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2024 Free Software Foundation, Inc.
> > + *
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as published =
by
> > + *  the Free Software Foundation, either version 3 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +#include "tpm2_luks2.h"
> > +
> > +#include <grub/list.h>
> > +#include <grub/misc.h>
> > +#include <grub/mm.h>
> > +#include <grub/luks2.h>
> > +#include <grub/tpm2.h>
> > +#include <grub/tpm2srk.h>
> > +
> > +#include <tss2_buffer.h>
> > +#include <tss2_mu.h>
> > +
> > +static grub_err_t
> > +tpm2_luks2_unmarshal_raw (const void *sealed_key,
> > +                             grub_size_t sealed_key_size,
> > +                             tpm2_sealed_key_t *sk)
> > +{
> > +  struct grub_tpm2_buffer buf;
> > +
> > +  grub_tpm2_buffer_init (&buf);
> > +  if (sealed_key_size > buf.cap)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("sealed key larger th=
an
> > %llu bytes"), (unsigned long long)buf.cap);
> > +
> > +  grub_memcpy (buf.data, sealed_key, sealed_key_size);
> > +  buf.size =3D sealed_key_size;
> > +
> > +  grub_Tss2_MU_TPM2B_PRIVATE_Unmarshal (&buf, &sk->private);
> > +  grub_Tss2_MU_TPM2B_PUBLIC_Unmarshal (&buf, &sk->public);
> > +
> > +  if (buf.error !=3D 0)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("malformed TPM wire k=
ey
> > file"));
> > +
> > +  return GRUB_ERR_NONE;
> > +}
> > +
> > +static grub_err_t
> > +tpm2_luks2_make_pcr_session(TPMI_SH_AUTH_SESSION_t session,
> grub_uint32_t
> > pcr_mask, grub_uint16_t pcr_bank, TPM2B_DIGEST_t *digest)
> > +{
> > +  grub_uint16_t i;
> > +
> > +  TPM_RC_t rc;
> > +  TPM2B_DIGEST_t pcr_digest =3D {0};
> > +  TPM2B_DIGEST_t policy_digest =3D {0};
> > +  TPML_PCR_SELECTION_t pcr_sel =3D {
> > +        .count =3D 1,
> > +        .pcrSelections =3D {
> > +                {
> > +                .hash =3D 0,
> > +                .sizeOfSelect =3D 3,
> > +                .pcrSelect =3D {0}
> > +                },
> > +        }
> > +  };
> > +
> > +  /* Specify the bank */
> > +  if (pcr_bank =3D=3D LUKS2_TOKEN_SYSTEMD_TPM2_PCR_BANK_TYPE_SHA256)
> > +    {
> > +      pcr_sel.pcrSelections[0].hash =3D TPM_ALG_SHA256;
> > +    }
> > +  else if (LUKS2_TOKEN_SYSTEMD_TPM2_PCR_BANK_TYPE_SHA1)
> > +    {
> > +      pcr_sel.pcrSelections[0].hash =3D TPM_ALG_SHA1;
> > +    }
> > +  else
> > +    {
> > +      return GRUB_ERR_BAD_ARGUMENT;
> > +    }
> > +
> > +  /*  Convert PCR mask to PCR selection */
> > +  for(i =3D 0; i < TPM_MAX_PCRS; ++i)
> > +    if ((pcr_mask & (1 << i)) !=3D 0)
> > +      TPMS_PCR_SELECTION_SelectPCR (&pcr_sel.pcrSelections[0], i);
> > +
> > +  /* PCR Policy */
> > +  rc =3D grub_tpm2_policypcr (session, NULL, &pcr_digest, &pcr_sel, NU=
LL);
> > +  if (rc !=3D TPM_RC_SUCCESS)
> > +    {
> > +        return grub_error (GRUB_ERR_BAD_DEVICE, "Failed to submit PCR
> > policy (TPM2_PolicyPCR: 0x%x).", rc);
> > +    }
> > +
> > +  /* Retrieve Policy Digest */
> > +  rc =3D grub_tpm2_policygetdigest (session, NULL, &policy_digest, NUL=
L);
> > +  if (rc !=3D TPM_RC_SUCCESS)
> > +    {
> > +      return grub_error (GRUB_ERR_BAD_DEVICE, "failed to get policy
> digest
> > (TPM2_PolicyGetDigest: 0x%x).", rc);
> > +    }
> > +
> > +  *digest =3D policy_digest;
> > +  return GRUB_ERR_NONE;
> > +}
> > +
> > +grub_err_t
> > +tpm2_luks2_acquire_luks2_key(
> > +                grub_uint32_t pcr_mask,
> > +                grub_uint16_t pcr_bank,
> > +                grub_uint16_t primary_alg,
> > +                const void *key_data,
> > +                grub_size_t key_data_size,
> > +                const void *policy_hash,
> > +                grub_size_t policy_hash_size,
> > +                void **ret_decrypted_key,
> > +                grub_size_t *ret_decrypted_key_size) {
> > +
> > +  tpm2_sealed_key_t sk;
> > +  grub_srk_type_t srk_type;
> > +
> > +  grub_err_t err;
> > +  grub_uint8_t *key_out;
> > +
> > +  TPM_HANDLE_t parent_handle =3D 0;
> > +  TPM_HANDLE_t sealed_handle =3D 0;
> > +  TPM_HANDLE_t srk_handle =3D 0;
> > +  TPMS_AUTH_COMMAND_t authCmd =3D {0};
> > +  TPM2B_NONCE_t nonceCaller =3D {0};
> > +  TPMT_SYM_DEF_t symmetric =3D {0};
> > +  TPM2B_DIGEST_t pcr_digest =3D {0};
> > +  TPM_RC_t rc;
> > +  TPMI_SH_AUTH_SESSION_t session;
> > +  TPM2B_SENSITIVE_DATA_t data;
> > +
> > +  if (ret_decrypted_key =3D=3D NULL || ret_decrypted_key_size =3D=3D N=
ULL)
> > +    {
> > +      return GRUB_ERR_BAD_ARGUMENT;
> > +    }
> > +
> > +  /* Decode blob: PRIVATE + PUBLIC */
> > +  err =3D tpm2_luks2_unmarshal_raw(key_data, key_data_size, &sk);
> > +  if (err !=3D GRUB_ERR_NONE)
> > +    {
> > +      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Can't unmarshal blob"=
);
> > +    }
> > +
> > +  /* Use specified algo */
> > +  if (primary_alg =3D=3D LUKS2_TOKEN_SYSTEMD_TPM2_ALGO_TYPE_ECC)
> > +    {
> > +      srk_type.noDA =3D false;
> > +      srk_type.type =3D TPM_ALG_ECC;
> > +      srk_type.detail.ecc_curve =3D TPM_ECC_NIST_P256;
> > +    }
> > +  else if (LUKS2_TOKEN_SYSTEMD_TPM2_ALGO_TYPE_RSA)
> > +    {
> > +      srk_type.noDA =3D false;
> > +      srk_type.type =3D TPM_ALG_RSA;
> > +      srk_type.detail.rsa_bits =3D 2048;
> > +    }
> > +  else
> > +    {
> > +      return GRUB_ERR_BAD_ARGUMENT;
> > +    }
> > +
> > +  parent_handle =3D TPM_RH_OWNER;
> > +  if (TPM_HT_IS_PERSISTENT (parent_handle))
> > +    srk_handle =3D parent_handle;
> > +
> > +  /* Load SRK and sealed and get handles */
> > +  err =3D tpm2_protector_srk_load(srk_type, &sk, parent_handle,
> > &sealed_handle, &srk_handle);
> > +  if (err !=3D GRUB_ERR_NONE)
> > +    {
> > +      grub_print_error ();
> > +      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Can't load srk");
> > +    }
> > +
> > +  /* Start Auth Session */
> > +  nonceCaller.size =3D TPM_SHA256_DIGEST_SIZE;
> > +  symmetric.algorithm =3D TPM_ALG_NULL;
> > +  rc =3D grub_tpm2_startauthsession (TPM_RH_NULL, TPM_RH_NULL, NULL,
> > &nonceCaller, NULL,
> > +                                  TPM_SE_POLICY, &symmetric,
> > TPM_ALG_SHA256,
> > +                                  &session, NULL, NULL);
> > +  if (rc !=3D TPM_RC_SUCCESS)
> > +    {
> > +      err =3D grub_error (GRUB_ERR_BAD_DEVICE, "failed to start auth
> session
> > (TPM2_StartAuthSession: 0x%x)", rc);
> > +      goto exit1;
> > +    }
> > +
> > +  /* Create PCR digest from the given setting */
> > +  err =3D tpm2_luks2_make_pcr_session(session, pcr_mask, pcr_bank,
> > &pcr_digest);
> > +  if(err !=3D GRUB_ERR_NONE)
> > +    goto exit2;
> > +
> > +  /* Compare the computed digest with the joined one */
> > +  if (policy_hash_size > 0 && ( policy_hash_size !=3D pcr_digest.size =
||
> > grub_memcmp(pcr_digest.buffer, policy_hash, policy_hash_size)))
> > +    {
> > +      err =3D grub_error (GRUB_ERR_BAD_DEVICE, "Current policy digest =
does
> > not match stored policy digest, cancelling TPM2 authentication
> attempt.");
> > +      goto exit2;
> > +    }
> > +
> > +  /* Unseal Sealed Key */
> > +  authCmd.sessionHandle =3D session;
> > +  rc =3D grub_tpm2_unseal (sealed_handle, &authCmd, &data, NULL);
> > +  if (rc !=3D TPM_RC_SUCCESS)
> > +    {
> > +      err =3D grub_error (GRUB_ERR_BAD_DEVICE, "failed to unseal seale=
d
> key
> > (TPM2_Unseal: 0x%x)", rc);
> > +      goto exit2;
> > +    }
> > +
> > +  /* Epilogue */
> > +  key_out =3D grub_malloc (data.size);
> > +  if (key_out =3D=3D NULL)
> > +    {
> > +      err =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("no memory left t=
o
> > allocate unlock key buffer"));
> > +      goto exit2;
> > +    }
> > +
> > +  grub_memcpy (key_out, data.buffer, data.size);
> > +
> > +  *ret_decrypted_key =3D key_out;
> > +  *ret_decrypted_key_size =3D data.size;
> > +
> > +  err =3D GRUB_ERR_NONE;
> > +
> > + exit2:
> > +  grub_tpm2_flushcontext (session);
> > + exit1:
> > +  grub_tpm2_flushcontext (sealed_handle);
> > +
> > +  if (!TPM_HT_IS_PERSISTENT (srk_handle))
> > +    grub_tpm2_flushcontext (srk_handle);
> > +
> > +  return err;
> > +}
> > \ No newline at end of file
> > diff --git a/grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.h
> > b/grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.h
> > new file mode 100644
> > index 000000000..b00c42868
> > --- /dev/null
> > +++ b/grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.h
> > @@ -0,0 +1,37 @@
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2024 Free Software Foundation, Inc.
> > + *
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as published =
by
> > + *  the Free Software Foundation, either version 3 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +#ifndef GRUB_SYSTEMD_TPM2_LUKS2_TPM2_HEADER
> > +#define GRUB_SYSTEMD_TPM2_LUKS2_TPM2_HEADER 1
> > +
> > +#include <grub/types.h>
> > +#include <grub/err.h>
> > +
> > +extern grub_err_t
> > +tpm2_luks2_acquire_luks2_key(
> > +                grub_uint32_t pcr_mask,
> > +                grub_uint16_t pcr_bank,
> > +                grub_uint16_t primary_alg,
> > +                const void *key_data,
> > +                grub_size_t key_data_size,
> > +                const void *policy_hash,
> > +                grub_size_t policy_hash_size,
> > +                void **ret_decrypted_key,
> > +                grub_size_t *ret_decrypted_key_size);
> > +
> > +#endif /* GRUB_SYSTEMD_TPM2_LUKS2_TPM2_HEADER */
> > diff --git a/grub-core/commands/tpm2_key_protector/module.c
> > b/grub-core/commands/tpm2_key_protector/module.c
> > index 857f3753f..553538861 100644
> > --- a/grub-core/commands/tpm2_key_protector/module.c
> > +++ b/grub-core/commands/tpm2_key_protector/module.c
> > @@ -24,13 +24,14 @@
> >  #include <grub/misc.h>
> >  #include <grub/mm.h>
> >  #include <grub/key_protector.h>
> > +#include <grub/tpm2.h>
> > +#include <grub/tpm2srk.h>
> >
> >  #include <tss2_buffer.h>
> >  #include <tss2_types.h>
> >  #include <tss2_mu.h>
> >
> >  #include "tpm2_args.h"
> > -#include "tpm2.h"
> >  #include "tpm2key.h"
> >
> >  GRUB_MOD_LICENSE ("GPLv3+");
> > @@ -400,170 +401,6 @@ tpm2_protector_unmarshal_tpm2key (void *sealed_ke=
y,
> >    return err;
> >  }
> >
> > -/* Check if the SRK exists in the specified handle */
> > -static grub_err_t
> > -tpm2_protector_srk_check (const TPM_HANDLE_t srk_handle)
> > -{
> > -  TPM_RC_t rc;
> > -  TPM2B_PUBLIC_t public;
> > -
> > -  /* Find SRK */
> > -  rc =3D grub_tpm2_readpublic (srk_handle, NULL, &public);
> > -  if (rc =3D=3D TPM_RC_SUCCESS)
> > -    return GRUB_ERR_NONE;
> > -
> > -  return grub_error (GRUB_ERR_BAD_ARGUMENT, "failed to retrieve SRK fr=
om
> > 0x%x (TPM2_ReadPublic: 0x%x)", srk_handle, rc);
> > -}
> > -
> > -/* Get the SRK with the template */
> > -static grub_err_t
> > -tpm2_protector_srk_get (const grub_srk_type_t srk_type,
> > -                       const TPM_HANDLE_t parent,
> > -                       TPM_HANDLE_t *srk_handle)
> > -{
> > -  TPM_RC_t rc;
> > -  TPMT_PUBLIC_PARMS_t parms =3D {0};
> > -  TPMS_AUTH_COMMAND_t authCommand =3D {0};
> > -  TPM2B_SENSITIVE_CREATE_t inSensitive =3D {0};
> > -  TPM2B_PUBLIC_t inPublic =3D {0};
> > -  TPM2B_DATA_t outsideInfo =3D {0};
> > -  TPML_PCR_SELECTION_t creationPcr =3D {0};
> > -  TPM2B_PUBLIC_t outPublic =3D {0};
> > -  TPM2B_CREATION_DATA_t creationData =3D {0};
> > -  TPM2B_DIGEST_t creationHash =3D {0};
> > -  TPMT_TK_CREATION_t creationTicket =3D {0};
> > -  TPM2B_NAME_t srkName =3D {0};
> > -  TPM_HANDLE_t tmp_handle =3D 0;
> > -
> > -  inPublic.publicArea.type =3D srk_type.type;
> > -  inPublic.publicArea.nameAlg =3D TPM_ALG_SHA256;
> > -  inPublic.publicArea.objectAttributes.restricted =3D 1;
> > -  inPublic.publicArea.objectAttributes.userWithAuth =3D 1;
> > -  inPublic.publicArea.objectAttributes.decrypt =3D 1;
> > -  inPublic.publicArea.objectAttributes.fixedTPM =3D 1;
> > -  inPublic.publicArea.objectAttributes.fixedParent =3D 1;
> > -  inPublic.publicArea.objectAttributes.sensitiveDataOrigin =3D 1;
> > -  inPublic.publicArea.objectAttributes.noDA =3D 1;
> > -
> > -  if (srk_type.type =3D=3D TPM_ALG_RSA)
> > -    {
> > -      inPublic.publicArea.parameters.rsaDetail.symmetric.algorithm =3D
> > TPM_ALG_AES;
> > - inPublic.publicArea.parameters.rsaDetail.symmetric.keyBits.aes =3D 12=
8;
> > -      inPublic.publicArea.parameters.rsaDetail.symmetric.mode.aes =3D
> > TPM_ALG_CFB;
> > -      inPublic.publicArea.parameters.rsaDetail.scheme.scheme =3D
> > TPM_ALG_NULL;
> > -      inPublic.publicArea.parameters.rsaDetail.keyBits =3D
> > srk_type.detail.rsa_bits;
> > -      inPublic.publicArea.parameters.rsaDetail.exponent =3D 0;
> > -    }
> > -  else if (srk_type.type =3D=3D TPM_ALG_ECC)
> > -    {
> > -      inPublic.publicArea.parameters.eccDetail.symmetric.algorithm =3D
> > TPM_ALG_AES;
> > - inPublic.publicArea.parameters.eccDetail.symmetric.keyBits.aes =3D 12=
8;
> > -      inPublic.publicArea.parameters.eccDetail.symmetric.mode.aes =3D
> > TPM_ALG_CFB;
> > -      inPublic.publicArea.parameters.eccDetail.scheme.scheme =3D
> > TPM_ALG_NULL;
> > -      inPublic.publicArea.parameters.eccDetail.curveID =3D
> > srk_type.detail.ecc_curve;
> > -      inPublic.publicArea.parameters.eccDetail.kdf.scheme =3D
> TPM_ALG_NULL;
> > -    }
> > -  else
> > -    return grub_error (GRUB_ERR_BAD_ARGUMENT, "unknown SRK algorithm")=
;
> > -
> > -  /* Test the parameters before SRK generation */
> > -  parms.type =3D srk_type.type;
> > -  grub_memcpy (&parms.parameters, &inPublic.publicArea.parameters,
> > -              sizeof (TPMU_PUBLIC_PARMS_t));
> > -
> > -  rc =3D grub_tpm2_testparms (&parms, NULL);
> > -  if (rc !=3D TPM_RC_SUCCESS)
> > -    return grub_error (GRUB_ERR_BAD_ARGUMENT, "unsupported SRK templat=
e
> > (TPM2_TestParms: 0x%x)", rc);
> > -
> > -  /* Create SRK */
> > -  authCommand.sessionHandle =3D TPM_RS_PW;
> > -  rc =3D grub_tpm2_createprimary (parent, &authCommand, &inSensitive,
> > &inPublic,
> > -                               &outsideInfo, &creationPcr, &tmp_handle=
,
> > &outPublic,
> > -                               &creationData, &creationHash,
> > &creationTicket,
> > -                               &srkName, NULL);
> > -  if (rc !=3D TPM_RC_SUCCESS)
> > -    return grub_error (GRUB_ERR_BAD_DEVICE, "could not create SRK
> > (TPM2_CreatePrimary: 0x%x)", rc);
> > -
> > -  *srk_handle =3D tmp_handle;
> > -
> > -  return GRUB_ERR_NONE;
> > -}
> > -
> > -/*
> > - * Load the SRK from the persistent handle or create one with a given
> type
> > of
> > - * template, and then associate the sealed key with the SRK
> > - * Return values:
> > - * - GRUB_ERR_NONE: Everything is fine.
> > - * - GRUB_ERR_BAD_ARGUMENT: The SRK doesn't match. Try another one.
> > - * - Other: Something went wrong.
> > - */
> > -static grub_err_t
> > -tpm2_protector_srk_load (const grub_srk_type_t srk_type,
> > -                        const tpm2_sealed_key_t *sealed_key,
> > -                        const TPM_HANDLE_t parent,
> > -                        TPM_HANDLE_t *sealed_handle,
> > -                        TPM_HANDLE_t *srk_handle)
> > -{
> > -  TPMS_AUTH_COMMAND_t authCmd =3D {0};
> > -  TPM2B_NAME_t name =3D {0};
> > -  TPM_RC_t rc;
> > -  grub_err_t err;
> > -
> > -  if (srk_handle =3D=3D NULL)
> > -    return GRUB_ERR_BUG;
> > -
> > -  if (*srk_handle !=3D 0)
> > -    {
> > -      err =3D tpm2_protector_srk_check (*srk_handle);
> > -      if (err !=3D GRUB_ERR_NONE)
> > -       return err;
> > -    }
> > -  else
> > -    {
> > -      err =3D tpm2_protector_srk_get (srk_type, parent, srk_handle);
> > -      if (err !=3D GRUB_ERR_NONE)
> > -       return err;
> > -    }
> > -
> > -  /* Load the sealed key and associate it with the SRK */
> > -  authCmd.sessionHandle =3D TPM_RS_PW;
> > -  rc =3D grub_tpm2_load (*srk_handle, &authCmd, &sealed_key->private,
> > &sealed_key->public,
> > -                      sealed_handle, &name, NULL);
> > -  /*
> > -   * If TPM2_Load returns (TPM_RC_INTEGRITY | TPM_RC_P | TPM_RC_1),
> then it
> > -   * implies the wrong SRK is used.
> > -   */
> > -  if (rc =3D=3D (TPM_RC_INTEGRITY | TPM_RC_P | TPM_RC_1))
> > -    {
> > -      err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "SRK not matched");
> > -      goto error;
> > -    }
> > -  else if (rc !=3D TPM_RC_SUCCESS)
> > -    {
> > -      err =3D grub_error (GRUB_ERR_BAD_DEVICE, "failed to load sealed =
key
> > (TPM2_Load: 0x%x)", rc);
> > -      goto error;
> > -    }
> > -
> > -  return GRUB_ERR_NONE;
> > -
> > - error:
> > -  if (!TPM_HT_IS_PERSISTENT (*srk_handle))
> > -    grub_tpm2_flushcontext (*srk_handle);
> > -
> > -  return err;
> > -}
> > -
> > -static const char *
> > -srk_type_to_name (grub_srk_type_t srk_type)
> > -{
> > -  if (srk_type.type =3D=3D TPM_ALG_ECC && srk_type.detail.ecc_curve =
=3D=3D
> > TPM_ECC_NIST_P256)
> > -    return "ECC_NIST_P256";
> > -  else if (srk_type.type =3D=3D TPM_ALG_RSA && srk_type.detail.rsa_bit=
s =3D=3D
> > 2048)
> > -    return "RSA2048";
> > -
> > -  return "Unknown";
> > -}
> > -
> >  static grub_err_t
> >  tpm2_protector_load_key (const tpm2_protector_context_t *ctx,
> >                          const tpm2_sealed_key_t *sealed_key,
> > @@ -577,10 +414,12 @@ tpm2_protector_load_key (const
> > tpm2_protector_context_t *ctx,
> >      {
> >        .type =3D TPM_ALG_ECC,
> >        .detail.ecc_curve =3D TPM_ECC_NIST_P256,
> > +      .noDA =3D true,
> >      },
> >      {
> >        .type =3D TPM_ALG_RSA,
> >        .detail.rsa_bits =3D 2048,
> > +      .noDA =3D true,
> >      },
> >      {
> >        .type =3D TPM_ALG_ERROR,
> > @@ -1022,6 +861,7 @@ tpm2_protector_key_from_buffer (const
> > tpm2_protector_context_t *ctx,
> >           ctx_w =3D (tpm2_protector_context_t *)ctx;
> >           ctx_w->srk_type.type =3D TPM_ALG_RSA;
> >           ctx_w->srk_type.detail.rsa_bits =3D 2048;
> > +         ctx_w->srk_type.noDA =3D true;
> >         }
> >      }
> >    else
> > @@ -1289,6 +1129,7 @@ tpm2_protector_check_args (tpm2_protector_context=
_t
> > *ctx)
> >      {
> >        ctx->srk_type.type =3D TPM_ALG_ECC;
> >        ctx->srk_type.detail.ecc_curve =3D TPM_ECC_NIST_P256;
> > +      ctx->srk_type.noDA =3D true;
> >      }
> >
> >    return GRUB_ERR_NONE;
> > diff --git a/grub-core/commands/tpm2_key_protector/tpm2_args.h
> > b/grub-core/commands/tpm2_key_protector/tpm2_args.h
> > index bdbf9f373..805e293f0 100644
> > --- a/grub-core/commands/tpm2_key_protector/tpm2_args.h
> > +++ b/grub-core/commands/tpm2_key_protector/tpm2_args.h
> > @@ -21,18 +21,7 @@
> >  #define GRUB_TPM2_INTERNAL_ARGS_HEADER 1
> >
> >  #include <grub/err.h>
> > -
> > -#include "tpm2.h"
> > -
> > -struct grub_srk_type
> > -{
> > -  TPMI_ALG_PUBLIC_t type;
> > -  union {
> > -    TPM_KEY_BITS_t rsa_bits;
> > -    TPM_ECC_CURVE_t ecc_curve;
> > -  } detail;
> > -};
> > -typedef struct grub_srk_type grub_srk_type_t;
> > +#include <grub/tpm2.h>
> >
> >  extern grub_err_t
> >  grub_tpm2_protector_parse_pcrs (char *value, grub_uint8_t *pcrs,
> > grub_uint8_t *pcr_count);
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index 8036d76ff..3e0894320 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -28,6 +28,8 @@
> >  #include <grub/i18n.h>
> >  #include <grub/safemath.h>
> >
> > +#include <grub/luks2.h>
> > +
> >  #include <base64.h>
> >  #include <json.h>
> >
> > @@ -36,12 +38,8 @@ GRUB_MOD_LICENSE ("GPLv3+");
> >  #define LUKS_MAGIC_1ST "LUKS\xBA\xBE"
> >  #define LUKS_MAGIC_2ND "SKUL\xBA\xBE"
> >
> > -enum grub_luks2_kdf_type
> > -{
> > -  LUKS2_KDF_TYPE_ARGON2I,
> > -  LUKS2_KDF_TYPE_PBKDF2
> > -};
> > -typedef enum grub_luks2_kdf_type grub_luks2_kdf_type_t;
> > +/* From tss2_types.h */
> > +#define TPM_MAX_PCRS                      24
> >
> >  /* On disk LUKS header */
> >  struct grub_luks2_header
> > @@ -62,69 +60,6 @@ struct grub_luks2_header
> >  } GRUB_PACKED;
> >  typedef struct grub_luks2_header grub_luks2_header_t;
> >
> > -struct grub_luks2_keyslot
> > -{
> > -  /* The integer key to the associative array of keyslots. */
> > -  grub_uint64_t idx;
> > -  grub_int64_t key_size;
> > -  grub_int64_t priority;
> > -  struct
> > -  {
> > -    const char   *encryption;
> > -    grub_uint64_t offset;
> > -    grub_uint64_t size;
> > -    grub_int64_t  key_size;
> > -  } area;
> > -  struct
> > -  {
> > -    const char  *hash;
> > -    grub_int64_t stripes;
> > -  } af;
> > -  struct
> > -  {
> > -    grub_luks2_kdf_type_t type;
> > -    const char           *salt;
> > -    union
> > -    {
> > -      struct
> > -      {
> > -       grub_int64_t time;
> > -       grub_int64_t memory;
> > -       grub_int64_t cpus;
> > -      } argon2i;
> > -      struct
> > -      {
> > -       const char   *hash;
> > -       grub_int64_t iterations;
> > -      } pbkdf2;
> > -    } u;
> > -  } kdf;
> > -};
> > -typedef struct grub_luks2_keyslot grub_luks2_keyslot_t;
> > -
> > -struct grub_luks2_segment
> > -{
> > -  grub_uint64_t idx;
> > -  grub_uint64_t offset;
> > -  const char   *size;
> > -  const char   *encryption;
> > -  grub_int64_t sector_size;
> > -};
> > -typedef struct grub_luks2_segment grub_luks2_segment_t;
> > -
> > -struct grub_luks2_digest
> > -{
> > -  grub_uint64_t idx;
> > -  /* Both keyslots and segments are interpreted as bitfields here */
> > -  grub_uint64_t        keyslots;
> > -  grub_uint64_t        segments;
> > -  const char   *salt;
> > -  const char   *digest;
> > -  const char   *hash;
> > -  grub_int64_t iterations;
> > -};
> > -typedef struct grub_luks2_digest grub_luks2_digest_t;
> > -
> >  gcry_err_code_t AF_merge (const gcry_md_spec_t * hash, grub_uint8_t *
> src,
> >                           grub_uint8_t * dst, grub_size_t blocksize,
> >                           grub_size_t blocknumbers);
> > @@ -258,11 +193,78 @@ luks2_parse_digest (grub_luks2_digest_t *out, con=
st
> > grub_json_t *digest)
> >    return GRUB_ERR_NONE;
> >  }
> >
> > +static grub_err_t
> > +luks2_parse_token (grub_luks2_token_t *out, const grub_json_t *token)
> > +{
> > +  grub_json_t keyslots, pcrs, o;
> > +  grub_size_t i, size;
> > +  grub_uint64_t bit;
> > +  const char *type;
> > +  const char *pcr_bank;
> > +  const char *alg;
> > +
> > +  if (grub_json_getstring (&type, token, "type"))
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid digest type");
> > +  else if (grub_strcmp (type, "systemd-tpm2"))
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Unsupported digest type
> %s",
> > type);
> > +  out->type =3D LUKS2_TOKEN_TYPE_SYSTEMD_TPM2;
> > +
> > +  if (grub_json_getvalue (&keyslots, token, "keyslots") ||
> > +      grub_json_getvalue (&pcrs, token, "tpm2-pcrs") ||
> > +      grub_json_getstring (&pcr_bank, token, "tpm2-pcr-bank") ||
> > +      grub_json_getstring (&alg, token, "tpm2-primary-alg") ||
> > +      grub_json_getstring (&out->u.systemd_tpm2.base64_blob, token,
> > "tpm2-blob") ||
> > +      grub_json_getstring (&out->u.systemd_tpm2.hex_policy_hash, token=
,
> > "tpm2-policy-hash"))
> > +      {
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing token
> parameters");
> > +      }
> > +
> > +  if (grub_json_getsize (&size, &pcrs))
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "token references no
> pcrs");
> > +
> > +  out->u.systemd_tpm2.pcr_mask =3D 0;
> > +  for (i =3D 0; i < size; i++)
> > +    {
> > +      if (grub_json_getchild (&o, &pcrs, i) ||
> > +          grub_json_getuint64 (&bit, &o, NULL) || bit >=3D TPM_MAX_PCR=
S)
> > +        return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid pcr");
> > +      out->u.systemd_tpm2.pcr_mask |=3D (1 << bit);
> > +    }
> > +
> > +  if (grub_strcmp (pcr_bank, "sha256") =3D=3D 0)
> > +    out->u.systemd_tpm2.pcr_bank =3D
> > LUKS2_TOKEN_SYSTEMD_TPM2_PCR_BANK_TYPE_SHA256;
> > +  else if (grub_strcmp (pcr_bank, "sha1") =3D=3D 0)
> > +    out->u.systemd_tpm2.pcr_bank =3D
> > LUKS2_TOKEN_SYSTEMD_TPM2_PCR_BANK_TYPE_SHA1;
> > +  else
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Unsupported pcr-bank ty=
pe
> > %s", pcr_bank);
> > +
> > +  if (grub_strcmp (alg, "ecc") =3D=3D 0)
> > +    out->u.systemd_tpm2.primary_alg =3D
> > LUKS2_TOKEN_SYSTEMD_TPM2_ALGO_TYPE_ECC;
> > +  else if (grub_strcmp (alg, "rsa") =3D=3D 0)
> > +    out->u.systemd_tpm2.primary_alg =3D
> > LUKS2_TOKEN_SYSTEMD_TPM2_ALGO_TYPE_RSA;
> > +  else
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Unsupported algo type
> %s",
> > alg);
> > +
> > +  if (grub_json_getsize (&size, &keyslots))
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "token references no
> > keyslots");
> > +
> > +  out->keyslots =3D 0;
> > +  for (i =3D 0; i < size; i++)
> > +    {
> > +      if (grub_json_getchild (&o, &keyslots, i) ||
> > +               grub_json_getuint64 (&bit, &o, NULL))
> > +             return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid
> keyslot");
> > +      out->keyslots |=3D (1 << bit);
> > +    }
> > +
> > +  return GRUB_ERR_NONE;
> > +}
> > +
> >  static grub_err_t
> >  luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks2_digest_t *d,
> > grub_luks2_segment_t *s,
> > -                  const grub_json_t *root, grub_size_t keyslot_json_id=
x)
> > +  grub_luks2_token_t *t, const grub_json_t *root, grub_size_t
> > keyslot_json_idx)
> >  {
> > -  grub_json_t keyslots, keyslot, digests, digest, segments, segment;
> > +  grub_json_t keyslots, keyslot, digests, digest, segments, segment,
> > tokens, token;
> >    grub_size_t json_idx, size;
> >
> >    /* Get nth keyslot */
> > @@ -309,6 +311,27 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k,
> > grub_luks2_digest_t *d, grub_luks2_s
> >    if (json_idx =3D=3D size)
> >      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No segment for digest
> \"%"
> > PRIuGRUB_UINT64_T "\"", d->idx);
> >
> > +  if (t =3D=3D NULL)
> > +    return GRUB_ERR_NONE;
> > +
> > +    /* Get token that matches the keyslot. */
> > +  if (grub_json_getvalue (&tokens, root, "tokens") ||
> > +      grub_json_getsize (&size, &tokens))
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not get tokens");
> > +  for (json_idx =3D 0; json_idx < size; json_idx++)
> > +    {
> > +      if (grub_json_getchild (&token, &tokens, json_idx) ||
> > +         grub_json_getuint64 (&t->idx, &token, NULL) ||
> > +         grub_json_getchild (&token, &token, 0) ||
> > +         luks2_parse_token (t, &token))
> > +       return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse toke=
n
> > index %" PRIuGRUB_SIZE, json_idx);
> > +
> > +      if ((t->keyslots & (1 << k->idx)))
> > +       break;
> > +    }
> > +  if (json_idx =3D=3D size)
> > +      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No token for keyslo=
t
> > \"%" PRIuGRUB_UINT64_T "\"", k->idx);
> > +
> >    return GRUB_ERR_NONE;
> >  }
> >
> > @@ -555,6 +578,91 @@ luks2_decrypt_key (grub_uint8_t *out_key,
> >    return ret;
> >  }
> >
> > +extern grub_err_t
> > +luks2_iterate_keyslot(grub_disk_t source, grub_uint32_t flags,
> > luks2_iterate_fct_t fct)
> > +{
> > +  char *json_header =3D NULL, *ptr;
> > +  grub_size_t json_idx, size;
> > +  grub_luks2_header_t header;
> > +  grub_luks2_keyslot_t keyslot;
> > +  grub_luks2_digest_t digest;
> > +  grub_luks2_segment_t segment;
> > +  grub_luks2_token_t token;
> > +  grub_json_t *json =3D NULL, keyslots;
> > +  grub_err_t ret;
> > +  grub_size_t sz;
> > +
> > +  ret =3D luks2_read_header (source, &header);
> > +  if (ret)
> > +    return ret;
> > +
> > +  if (grub_sub (grub_be_to_cpu64 (header.hdr_size), sizeof (header),
> &sz))
> > +    return grub_error (GRUB_ERR_OUT_OF_RANGE, "underflow detected whil=
e
> > calculating json header size");
> > +
> > +  json_header =3D grub_zalloc (sz);
> > +  if (!json_header)
> > +      return GRUB_ERR_OUT_OF_MEMORY;
> > +
> > +  /* Read the JSON area. */
> > +  ret =3D grub_disk_read (source, 0, grub_be_to_cpu64 (header.hdr_offs=
et)
> +
> > sizeof (header),
> > +                       grub_be_to_cpu64 (header.hdr_size) - sizeof
> > (header), json_header);
> > +  if (ret)
> > +      goto err;
> > +
> > +  ptr =3D grub_memchr (json_header, 0, grub_be_to_cpu64 (header.hdr_si=
ze)
> -
> > sizeof (header));
> > +  if (!ptr)
> > +    goto err;
> > +
> > +  ret =3D grub_json_parse (&json, json_header, grub_be_to_cpu64
> > (header.hdr_size));
> > +  if (ret)
> > +    {
> > +      ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid LUKS2 JSON
> > header");
> > +      goto err;
> > +    }
> > +
> > +  if (grub_json_getvalue (&keyslots, json, "keyslots") ||
> > +      grub_json_getsize (&size, &keyslots))
> > +    {
> > +      ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not get
> keyslots");
> > +      goto err;
> > +    }
> > +
> > +  if (grub_disk_native_sectors (source) =3D=3D GRUB_DISK_SIZE_UNKNOWN)
> > +    {
> > +      /* FIXME: Allow use of source disk, and maybe cause errors in
> read.
> > */
> > +      grub_dprintf ("luks2", "Source disk %s has an unknown size, "
> > +                            "conservatively returning error\n",
> > source->name);
> > +      ret =3D grub_error (GRUB_ERR_BUG, "Unknown size of luks2 source
> > device");
> > +      goto err;
> > +    }
> > +
> > +  /* Try all keyslot */
> > +  for (json_idx =3D 0; json_idx < size; json_idx++)
> > +    {
> > +      grub_errno =3D GRUB_ERR_NONE;
> > +      ret =3D luks2_get_keyslot (&keyslot, &digest, &segment, (flags &
> > LUKS2_ITERATE_FLAGS_WITH_TOKEN) ? &token: NULL, json, json_idx);
> > +      if (ret)
> > +       {
> > +         /*
> > +          * luks2_get_keyslot() can fail for a variety of reasons that
> do
> > not
> > +          * necessarily mean the next keyslot should not be tried (e.g=
.
> a
> > new
> > +          * kdf type). So always try the next slot.
> > +          */
> > +         grub_dprintf ("luks2", "Failed to get keyslot %"
> PRIuGRUB_UINT64_T
> > "\n", keyslot.idx);
> > +         continue;
> > +       }
> > +      if (grub_errno !=3D GRUB_ERR_NONE)
> > +         grub_dprintf ("luks2", "Ignoring unhandled error %d from
> > luks2_get_keyslot\n", grub_errno);
> > +
> > +
> > +    fct(&keyslot, &digest, &segment, (flags &
> > LUKS2_ITERATE_FLAGS_WITH_TOKEN) ? &token: NULL);
> > +  }
> > +err:
> > +  grub_free (json_header);
> > +  grub_json_free (json);
> > +  return ret;
> > +}
> > +
> >  static grub_err_t
> >  luks2_recover_key (grub_disk_t source,
> >                    grub_cryptodisk_t crypt,
> > @@ -626,7 +734,7 @@ luks2_recover_key (grub_disk_t source,
> >        typeof (source->total_sectors) max_crypt_sectors =3D 0;
> >
> >        grub_errno =3D GRUB_ERR_NONE;
> > -      ret =3D luks2_get_keyslot (&keyslot, &digest, &segment, json,
> > json_idx);
> > +      ret =3D luks2_get_keyslot (&keyslot, &digest, &segment, NULL, js=
on,
> > json_idx);
> >        if (ret)
> >         {
> >           /*
> > diff --git a/grub-core/lib/base64.c b/grub-core/lib/base64.c
> > new file mode 100644
> > index 000000000..b12668fad
> > --- /dev/null
> > +++ b/grub-core/lib/base64.c
> > @@ -0,0 +1,21 @@
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2024 Free Software Foundation, Inc.
> > + *
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as published =
by
> > + *  the Free Software Foundation, either version 3 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +#include <grub/dl.h>
> > +
> > +GRUB_MOD_LICENSE ("GPLv2+");
> > \ No newline at end of file
> > diff --git a/grub-core/lib/tpm2srk.c b/grub-core/lib/tpm2srk.c
> > new file mode 100644
> > index 000000000..3c1e4f7dc
> > --- /dev/null
> > +++ b/grub-core/lib/tpm2srk.c
> > @@ -0,0 +1,191 @@
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2022 Microsoft Corporation
> > + *  Copyright (C) 2024 Free Software Foundation, Inc.
> > + *
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as published =
by
> > + *  the Free Software Foundation, either version 3 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +#include <grub/tpm2srk.h>
> > +
> > +#include <grub/dl.h>
> > +#include <grub/misc.h>
> > +#include <grub/types.h>
> > +#include <stddef.h>
> > +
> > +GRUB_MOD_LICENSE ("GPLv3+");
> > +
> > +/* Check if the SRK exists in the specified handle */
> > +grub_err_t
> > +tpm2_protector_srk_check (const TPM_HANDLE_t srk_handle)
> > +{
> > +  TPM_RC_t rc;
> > +  TPM2B_PUBLIC_t public;
> > +
> > +  /* Find SRK */
> > +  rc =3D grub_tpm2_readpublic (srk_handle, NULL, &public);
> > +  if (rc =3D=3D TPM_RC_SUCCESS)
> > +    return GRUB_ERR_NONE;
> > +
> > +  return grub_error (GRUB_ERR_BAD_ARGUMENT, "failed to retrieve SRK fr=
om
> > 0x%x (TPM2_ReadPublic: 0x%x)", srk_handle, rc);
> > +}
> > +
> > +/* Get the SRK with the template */
> > +grub_err_t
> > +tpm2_protector_srk_get (const grub_srk_type_t srk_type,
> > +                       const TPM_HANDLE_t parent,
> > +                       TPM_HANDLE_t *srk_handle)
> > +{
> > +  TPM_RC_t rc;
> > +  TPMT_PUBLIC_PARMS_t parms =3D {0};
> > +  TPMS_AUTH_COMMAND_t authCommand =3D {0};
> > +  TPM2B_SENSITIVE_CREATE_t inSensitive =3D {0};
> > +  TPM2B_PUBLIC_t inPublic =3D {0};
> > +  TPM2B_DATA_t outsideInfo =3D {0};
> > +  TPML_PCR_SELECTION_t creationPcr =3D {0};
> > +  TPM2B_PUBLIC_t outPublic =3D {0};
> > +  TPM2B_CREATION_DATA_t creationData =3D {0};
> > +  TPM2B_DIGEST_t creationHash =3D {0};
> > +  TPMT_TK_CREATION_t creationTicket =3D {0};
> > +  TPM2B_NAME_t srkName =3D {0};
> > +  TPM_HANDLE_t tmp_handle =3D 0;
> > +
> > +  inPublic.publicArea.type =3D srk_type.type;
> > +  inPublic.publicArea.nameAlg =3D TPM_ALG_SHA256;
> > +  inPublic.publicArea.objectAttributes.restricted =3D 1;
> > +  inPublic.publicArea.objectAttributes.userWithAuth =3D 1;
> > +  inPublic.publicArea.objectAttributes.decrypt =3D 1;
> > +  inPublic.publicArea.objectAttributes.fixedTPM =3D 1;
> > +  inPublic.publicArea.objectAttributes.fixedParent =3D 1;
> > +  inPublic.publicArea.objectAttributes.sensitiveDataOrigin =3D 1;
> > +  inPublic.publicArea.objectAttributes.noDA =3D srk_type.noDA;
> > +
> > +  if (srk_type.type =3D=3D TPM_ALG_RSA)
> > +    {
> > +      inPublic.publicArea.parameters.rsaDetail.symmetric.algorithm =3D
> > TPM_ALG_AES;
> > + inPublic.publicArea.parameters.rsaDetail.symmetric.keyBits.aes =3D 12=
8;
> > +      inPublic.publicArea.parameters.rsaDetail.symmetric.mode.aes =3D
> > TPM_ALG_CFB;
> > +      inPublic.publicArea.parameters.rsaDetail.scheme.scheme =3D
> > TPM_ALG_NULL;
> > +      inPublic.publicArea.parameters.rsaDetail.keyBits =3D
> > srk_type.detail.rsa_bits;
> > +      inPublic.publicArea.parameters.rsaDetail.exponent =3D 0;
> > +    }
> > +  else if (srk_type.type =3D=3D TPM_ALG_ECC)
> > +    {
> > +      inPublic.publicArea.parameters.eccDetail.symmetric.algorithm =3D
> > TPM_ALG_AES;
> > + inPublic.publicArea.parameters.eccDetail.symmetric.keyBits.aes =3D 12=
8;
> > +      inPublic.publicArea.parameters.eccDetail.symmetric.mode.aes =3D
> > TPM_ALG_CFB;
> > +      inPublic.publicArea.parameters.eccDetail.scheme.scheme =3D
> > TPM_ALG_NULL;
> > +      inPublic.publicArea.parameters.eccDetail.curveID =3D
> > srk_type.detail.ecc_curve;
> > +      inPublic.publicArea.parameters.eccDetail.kdf.scheme =3D
> TPM_ALG_NULL;
> > +    }
> > +  else
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "unknown SRK algorithm")=
;
> > +
> > +  /* Test the parameters before SRK generation */
> > +  parms.type =3D srk_type.type;
> > +  grub_memcpy (&parms.parameters, &inPublic.publicArea.parameters,
> > +              sizeof (TPMU_PUBLIC_PARMS_t));
> > +
> > +  rc =3D grub_tpm2_testparms (&parms, NULL);
> > +  if (rc !=3D TPM_RC_SUCCESS)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "unsupported SRK templat=
e
> > (TPM2_TestParms: 0x%x)", rc);
> > +
> > +  /* Create SRK */
> > +  authCommand.sessionHandle =3D TPM_RS_PW;
> > +  rc =3D grub_tpm2_createprimary (parent, &authCommand, &inSensitive,
> > &inPublic,
> > +                               &outsideInfo, &creationPcr, &tmp_handle=
,
> > &outPublic,
> > +                               &creationData, &creationHash,
> > &creationTicket,
> > +                               &srkName, NULL);
> > +  if (rc !=3D TPM_RC_SUCCESS)
> > +    return grub_error (GRUB_ERR_BAD_DEVICE, "could not create SRK
> > (TPM2_CreatePrimary: 0x%x)", rc);
> > +
> > +  *srk_handle =3D tmp_handle;
> > +
> > +  return GRUB_ERR_NONE;
> > +}
> > +
> > +/*
> > + * Load the SRK from the persistent handle or create one with a given
> type
> > of
> > + * template, and then associate the sealed key with the SRK
> > + * Return values:
> > + * - GRUB_ERR_NONE: Everything is fine.
> > + * - GRUB_ERR_BAD_ARGUMENT: The SRK doesn't match. Try another one.
> > + * - Other: Something went wrong.
> > + */
> > +grub_err_t
> > +tpm2_protector_srk_load (const grub_srk_type_t srk_type,
> > +                        const tpm2_sealed_key_t *sealed_key,
> > +                        const TPM_HANDLE_t parent,
> > +                        TPM_HANDLE_t *sealed_handle,
> > +                        TPM_HANDLE_t *srk_handle)
> > +{
> > +  TPMS_AUTH_COMMAND_t authCmd =3D {0};
> > +  TPM2B_NAME_t name =3D {0};
> > +  TPM_RC_t rc;
> > +  grub_err_t err;
> > +
> > +  if (srk_handle =3D=3D NULL)
> > +    return GRUB_ERR_BUG;
> > +
> > +  if (*srk_handle !=3D 0)
> > +    {
> > +      err =3D tpm2_protector_srk_check (*srk_handle);
> > +      if (err !=3D GRUB_ERR_NONE)
> > +       return err;
> > +    }
> > +  else
> > +    {
> > +      err =3D tpm2_protector_srk_get (srk_type, parent, srk_handle);
> > +      if (err !=3D GRUB_ERR_NONE)
> > +       return err;
> > +    }
> > +
> > +  /* Load the sealed key and associate it with the SRK */
> > +  authCmd.sessionHandle =3D TPM_RS_PW;
> > +  rc =3D grub_tpm2_load (*srk_handle, &authCmd, &sealed_key->private,
> > &sealed_key->public,
> > +                      sealed_handle, &name, NULL);
> > +  /*
> > +   * If TPM2_Load returns (TPM_RC_INTEGRITY | TPM_RC_P | TPM_RC_1),
> then it
> > +   * implies the wrong SRK is used.
> > +   */
> > +  if (rc =3D=3D (TPM_RC_INTEGRITY | TPM_RC_P | TPM_RC_1))
> > +    {
> > +      err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "SRK not matched");
> > +      goto error;
> > +    }
> > +  else if (rc !=3D TPM_RC_SUCCESS)
> > +    {
> > +      err =3D grub_error (GRUB_ERR_BAD_DEVICE, "failed to load sealed =
key
> > (TPM2_Load: 0x%x)", rc);
> > +      goto error;
> > +    }
> > +
> > +  return GRUB_ERR_NONE;
> > +
> > + error:
> > +  if (!TPM_HT_IS_PERSISTENT (*srk_handle))
> > +    grub_tpm2_flushcontext (*srk_handle);
> > +
> > +  return err;
> > +}
> > +
> > +const char *
> > +srk_type_to_name (grub_srk_type_t srk_type)
> > +{
> > +  if (srk_type.type =3D=3D TPM_ALG_ECC && srk_type.detail.ecc_curve =
=3D=3D
> > TPM_ECC_NIST_P256)
> > +    return "ECC_NIST_P256";
> > +  else if (srk_type.type =3D=3D TPM_ALG_RSA && srk_type.detail.rsa_bit=
s =3D=3D
> > 2048)
> > +    return "RSA2048";
> > +
> > +  return "Unknown";
> > +}
> > \ No newline at end of file
> > diff --git a/include/grub/luks2.h b/include/grub/luks2.h
> > new file mode 100644
> > index 000000000..494307398
> > --- /dev/null
> > +++ b/include/grub/luks2.h
> > @@ -0,0 +1,148 @@
> > +/* luks2.h - On disk structures for LUKS2. */
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2006,2007  Free Software Foundation, Inc.
> > + *
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as published =
by
> > + *  the Free Software Foundation, either version 3 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +#ifndef GRUB_LUKS2_H
> > +#define GRUB_LUKS2_H   1
> > +
> > +#include <grub/disk.h>
> > +#include <grub/err.h>
> > +
> > +enum grub_luks2_kdf_type
> > +{
> > +  LUKS2_KDF_TYPE_ARGON2I,
> > +  LUKS2_KDF_TYPE_PBKDF2
> > +};
> > +typedef enum grub_luks2_kdf_type grub_luks2_kdf_type_t;
> > +
> > +struct grub_luks2_keyslot
> > +{
> > +  /* The integer key to the associative array of keyslots. */
> > +  grub_uint64_t idx;
> > +  grub_int64_t key_size;
> > +  grub_int64_t priority;
> > +  struct
> > +  {
> > +    const char   *encryption;
> > +    grub_uint64_t offset;
> > +    grub_uint64_t size;
> > +    grub_int64_t  key_size;
> > +  } area;
> > +  struct
> > +  {
> > +    const char  *hash;
> > +    grub_int64_t stripes;
> > +  } af;
> > +  struct
> > +  {
> > +    grub_luks2_kdf_type_t type;
> > +    const char           *salt;
> > +    union
> > +    {
> > +      struct
> > +      {
> > +       grub_int64_t time;
> > +       grub_int64_t memory;
> > +       grub_int64_t cpus;
> > +      } argon2i;
> > +      struct
> > +      {
> > +       const char   *hash;
> > +       grub_int64_t iterations;
> > +      } pbkdf2;
> > +    } u;
> > +  } kdf;
> > +};
> > +typedef struct grub_luks2_keyslot grub_luks2_keyslot_t;
> > +
> > +struct grub_luks2_segment
> > +{
> > +  grub_uint64_t idx;
> > +  grub_uint64_t offset;
> > +  const char   *size;
> > +  const char   *encryption;
> > +  grub_int64_t sector_size;
> > +};
> > +typedef struct grub_luks2_segment grub_luks2_segment_t;
> > +
> > +struct grub_luks2_digest
> > +{
> > +  grub_uint64_t idx;
> > +  /* Both keyslots and segments are interpreted as bitfields here */
> > +  grub_uint64_t        keyslots;
> > +  grub_uint64_t        segments;
> > +  const char   *salt;
> > +  const char   *digest;
> > +  const char   *hash;
> > +  grub_int64_t iterations;
> > +};
> > +typedef struct grub_luks2_digest grub_luks2_digest_t;
> > +
> > +
> > +enum grub_luks2_token_type
> > +{
> > +  LUKS2_TOKEN_TYPE_NONE,
> > +  LUKS2_TOKEN_TYPE_SYSTEMD_TPM2
> > +};
> > +
> > +typedef enum grub_luks2_token_type grub_luks2_token_type_t;
> > +
> > +enum grub_luks2_token_systemd_tpm2_algo_type
> > +{
> > +  LUKS2_TOKEN_SYSTEMD_TPM2_ALGO_TYPE_ECC,
> > +  LUKS2_TOKEN_SYSTEMD_TPM2_ALGO_TYPE_RSA
> > +};
> > +
> > +typedef enum grub_luks2_token_systemd_tpm2_algo_type
> > grub_luks2_token_systemd_tpm2_algo_type_t;
> > +
> > +enum grub_luks2_token_systemd_tpm2_pcr_bank_type
> > +{
> > +  LUKS2_TOKEN_SYSTEMD_TPM2_PCR_BANK_TYPE_SHA256,
> > +  LUKS2_TOKEN_SYSTEMD_TPM2_PCR_BANK_TYPE_SHA1
> > +};
> > +
> > +typedef enum grub_luks2_token_systemd_tpm2_pcr_bank_type
> > grub_luks2_token_systemd_tpm2_pcr_bank_type_t;
> > +
> > +struct grub_luks2_token
> > +{
> > +  grub_uint64_t idx;
> > +  grub_luks2_token_type_t type;
> > +  grub_uint64_t        keyslots;
> > +  union
> > +  {
> > +    struct
> > +    {
> > +      grub_uint32_t pcr_mask;
> > +      grub_luks2_token_systemd_tpm2_pcr_bank_type_t pcr_bank;
> > +      grub_luks2_token_systemd_tpm2_algo_type_t primary_alg;
> > +      const char *base64_blob;
> > +      const char *hex_policy_hash;
> > +    } systemd_tpm2;
> > +  } u;
> > +};
> > +typedef struct grub_luks2_token grub_luks2_token_t;
> > +
> > +typedef void (*luks2_iterate_fct_t)(grub_luks2_keyslot_t *k,
> > grub_luks2_digest_t *d, grub_luks2_segment_t *s, grub_luks2_token_t *t)=
;
> > +
> > +#define LUKS2_ITERATE_FLAGS_NONE 0
> > +#define LUKS2_ITERATE_FLAGS_WITH_TOKEN 1 << 0
> > +
> > +extern grub_err_t
> > +luks2_iterate_keyslot(grub_disk_t source, grub_uint32_t flags,
> > luks2_iterate_fct_t fct);
> > +
> > +#endif /* ! GRUB_LUKS2_H */
> > \ No newline at end of file
> > diff --git a/grub-core/commands/tpm2_key_protector/tpm2.h
> > b/include/grub/tpm2.h
> > similarity index 85%
> > rename from grub-core/commands/tpm2_key_protector/tpm2.h
> > rename to include/grub/tpm2.h
> > index 1c1d871b4..1e25a9bdd 100644
> > --- a/grub-core/commands/tpm2_key_protector/tpm2.h
> > +++ b/include/grub/tpm2.h
> > @@ -33,4 +33,15 @@ struct tpm2_sealed_key {
> >  };
> >  typedef struct tpm2_sealed_key tpm2_sealed_key_t;
> >
> > +struct grub_srk_type
> > +{
> > +  TPMI_ALG_PUBLIC_t type;
> > +  union {
> > +    TPM_KEY_BITS_t rsa_bits;
> > +    TPM_ECC_CURVE_t ecc_curve;
> > +  } detail;
> > +  bool noDA;
> > +};
> > +typedef struct grub_srk_type grub_srk_type_t;
> > +
> >  #endif /* ! GRUB_TPM2_TPM2_HEADER */
> > diff --git a/include/grub/tpm2srk.h b/include/grub/tpm2srk.h
> > new file mode 100644
> > index 000000000..684d89bba
> > --- /dev/null
> > +++ b/include/grub/tpm2srk.h
> > @@ -0,0 +1,44 @@
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2022 Microsoft Corporation
> > + *  Copyright (C) 2024 Free Software Foundation, Inc.
> > + *
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as published =
by
> > + *  the Free Software Foundation, either version 3 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +#ifndef GRUB_TPM2_INTERNAL_SRK_HEADER
> > +#define GRUB_TPM2_INTERNAL_SRK_HEADER 1
> > +
> > +#include <grub/err.h>
> > +#include <grub/tpm2.h>
> > +
> > +grub_err_t
> > +tpm2_protector_srk_check (const TPM_HANDLE_t srk_handle);
> > +
> > +grub_err_t
> > +tpm2_protector_srk_get (const grub_srk_type_t srk_type,
> > +                       const TPM_HANDLE_t parent,
> > +                       TPM_HANDLE_t *srk_handle);
> > +
> > +grub_err_t
> > +tpm2_protector_srk_load (const grub_srk_type_t srk_type,
> > +                const tpm2_sealed_key_t *sealed_key,
> > +                const TPM_HANDLE_t parent,
> > +                TPM_HANDLE_t *sealed_handle,
> > +                TPM_HANDLE_t *srk_handle);
> > +
> > +const char *
> > +srk_type_to_name (grub_srk_type_t srk_type);
> > +
> > +#endif //GRUB_TPM2_INTERNAL_SRK_HEADER
> > diff --git a/util/grub-protect.c b/util/grub-protect.c
> > index 40d4a3fc5..c565daf5e 100644
> > --- a/util/grub-protect.c
> > +++ b/util/grub-protect.c
> > @@ -31,12 +31,14 @@
> >  #include <grub/emu/misc.h>
> >
> >  #include <grub/util/misc.h>
> > +#include <grub/tpm2.h>
> > +#include <grub/tpm2srk.h>
> >
> >  #include <tss2_buffer.h>
> >  #include <tss2_mu.h>
> >  #include <tcg2.h>
> >  #include <tpm2_args.h>
> > -#include <tpm2.h>
> > +#include <base64.h>
> >
> >  #pragma GCC diagnostic ignored "-Wmissing-prototypes"
> >  #pragma GCC diagnostic ignored "-Wmissing-declarations"
> > @@ -534,18 +536,10 @@ protect_tpm2_get_policy_digest (protect_args_t
> *args,
> > TPM2B_DIGEST_t *digest)
> >  static grub_err_t
> >  protect_tpm2_get_srk (protect_args_t *args, TPM_HANDLE_t *srk)
> >  {
> > +  grub_err_t ret;
> >    TPM_RC_t rc;
> >    TPM2B_PUBLIC_t public;
> >    TPMS_AUTH_COMMAND_t authCommand =3D {0};
> > -  TPM2B_SENSITIVE_CREATE_t inSensitive =3D {0};
> > -  TPM2B_PUBLIC_t inPublic =3D {0};
> > -  TPM2B_DATA_t outsideInfo =3D {0};
> > -  TPML_PCR_SELECTION_t creationPcr =3D {0};
> > -  TPM2B_PUBLIC_t outPublic =3D {0};
> > -  TPM2B_CREATION_DATA_t creationData =3D {0};
> > -  TPM2B_DIGEST_t creationHash =3D {0};
> > -  TPMT_TK_CREATION_t creationTicket =3D {0};
> > -  TPM2B_NAME_t srkName =3D {0};
> >    TPM_HANDLE_t srkHandle;
> >
> >    if (args->tpm2_srk !=3D 0)
> > @@ -567,50 +561,11 @@ protect_tpm2_get_srk (protect_args_t *args,
> > TPM_HANDLE_t *srk)
> >         }
> >      }
> >
> > -  /* Create SRK */
> >    authCommand.sessionHandle =3D TPM_RS_PW;
> > -  inPublic.publicArea.type =3D args->srk_type.type;
> > -  inPublic.publicArea.nameAlg =3D TPM_ALG_SHA256;
> > -  inPublic.publicArea.objectAttributes.restricted =3D 1;
> > -  inPublic.publicArea.objectAttributes.userWithAuth =3D 1;
> > -  inPublic.publicArea.objectAttributes.decrypt =3D 1;
> > -  inPublic.publicArea.objectAttributes.fixedTPM =3D 1;
> > -  inPublic.publicArea.objectAttributes.fixedParent =3D 1;
> > -  inPublic.publicArea.objectAttributes.sensitiveDataOrigin =3D 1;
> > -  inPublic.publicArea.objectAttributes.noDA =3D 1;
> > -
> > -  switch (args->srk_type.type)
> > -    {
> > -    case TPM_ALG_RSA:
> > -      inPublic.publicArea.parameters.rsaDetail.symmetric.algorithm =3D
> > TPM_ALG_AES;
> > - inPublic.publicArea.parameters.rsaDetail.symmetric.keyBits.aes =3D 12=
8;
> > -      inPublic.publicArea.parameters.rsaDetail.symmetric.mode.aes =3D
> > TPM_ALG_CFB;
> > -      inPublic.publicArea.parameters.rsaDetail.scheme.scheme =3D
> > TPM_ALG_NULL;
> > -      inPublic.publicArea.parameters.rsaDetail.keyBits =3D
> > args->srk_type.detail.rsa_bits;
> > -      inPublic.publicArea.parameters.rsaDetail.exponent =3D 0;
> > -      break;
> > -
> > -    case TPM_ALG_ECC:
> > -      inPublic.publicArea.parameters.eccDetail.symmetric.algorithm =3D
> > TPM_ALG_AES;
> > - inPublic.publicArea.parameters.eccDetail.symmetric.keyBits.aes =3D 12=
8;
> > -      inPublic.publicArea.parameters.eccDetail.symmetric.mode.aes =3D
> > TPM_ALG_CFB;
> > -      inPublic.publicArea.parameters.eccDetail.scheme.scheme =3D
> > TPM_ALG_NULL;
> > -      inPublic.publicArea.parameters.eccDetail.curveID =3D
> > args->srk_type.detail.ecc_curve;
> > -      inPublic.publicArea.parameters.eccDetail.kdf.scheme =3D
> TPM_ALG_NULL;
> > -      break;
> > -
> > -    default:
> > -      return GRUB_ERR_BAD_ARGUMENT;
> > -    }
> > -
> > -  rc =3D grub_tpm2_createprimary (TPM_RH_OWNER, &authCommand,
> &inSensitive,
> > &inPublic,
> > -                               &outsideInfo, &creationPcr, &srkHandle,
> > &outPublic,
> > -                               &creationData, &creationHash,
> > &creationTicket,
> > -                               &srkName, NULL);
> > -  if (rc !=3D TPM_RC_SUCCESS)
> > +  ret =3D tpm2_protector_srk_get(args->srk_type, TPM_RH_OWNER,
> &srkHandle);
> > +  if (ret !=3D GRUB_ERR_NONE)
> >      {
> > -      fprintf (stderr, "Failed to create SRK (TPM2_CreatePrimary:
> > 0x%x).\n", rc);
> > -      return GRUB_ERR_BAD_DEVICE;
> > +      return ret;
> >      }
> >
> >    /* Persist SRK */
> > @@ -1274,6 +1229,7 @@ protect_tpm2_args_verify (protect_args_t *args)
> >         {
> >           args->srk_type.type =3D TPM_ALG_ECC;
> >           args->srk_type.detail.ecc_curve =3D TPM_ECC_NIST_P256;
> > +         args->srk_type.noDA =3D true;
> >         }
> >
> >        if (args->tpm2_bank =3D=3D TPM_ALG_ERROR)
> > --
> > 2.39.5
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000e0939106302052e1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Good idea, I will rework the patch with the few modificat=
ions that I talked about.</div><br><div class=3D"gmail_quote gmail_quote_co=
ntainer"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 12 mars 2025 =C3=A0 =
08:35, Gary Lin &lt;<a href=3D"mailto:glin@suse.com">glin@suse.com</a>&gt; =
a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Thu, Mar 06,=
 2025 at 10:15:09PM +0100, Diorcet Yann wrote:<br>
&gt; The systemd TPM2 key protector is a module that enables the automatic<=
br>
&gt; retrieval<br>
&gt; of a fully-encrypted disk&#39;s unlocking key from a systemd token in =
luks2<br>
&gt; partition header.<br>
&gt; <br>
&gt; Inspired by the tpm2_key_protector module and the cryptsetup systemd<b=
r>
&gt; implementation.<br>
&gt; <br>
&gt; The systemd TPM2 key protector registers two commands:<br>
&gt; <br>
&gt; - systemd_tpm2_key_protector_init: Initializes the state of the TPM2 k=
ey<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 protector for =
later usage, clearing any<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 previous state=
, too, if any.<br>
&gt; <br>
&gt; - systemd_tpm2_key_protector_clear: Clears any state set by<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 systemd_=
tpm2_key_protector_init.<br>
&gt; <br>
&gt; Create the token inside LUKS2 header using TPM2 device:<br>
&gt; =C2=A0 systemd-cryptenroll /dev/sdXY --tpm2-device=3Dauto<br>
&gt; <br>
&gt; Mount the partition in GRUB2:<br>
&gt; =C2=A0 systemd_tpm2_key_protector_init --device=3DhdX,gptY<br>
&gt; =C2=A0 cryptomount hdX,gptY -P systemd-tpm2<br>
&gt; <br>
&gt; New tpm2srk module is created in order to factorize the code between<b=
r>
&gt; tpm2_key_protector and systemd_tpm2_key_protector.<br>
&gt; <br>
Instead of a new module/command, is it possible to treat the systemd key<br=
>
slot as a new key format for tpm2_key_protector? E.g. a new parameter,<br>
&#39;--device=3DhdX,gptY&#39; or &#39;-u &lt;UUID&gt;&#39; is introduced to=
 locate the partition<br>
and interpret the systemd key slot within tpm2_key_protector.<br>
<br>
Thanks,<br>
<br>
Gary Lin<br>
<br>
&gt; New base64 module is created in order to factorize the code between<br=
>
&gt; luks2 and systemd_tpm2_key_protector.<br>
&gt; <br>
&gt; Exposing some structures and functions from luks2 notably the new<br>
&gt; luks2_iterate_keyslot function and adding the token parsing code<br>
&gt; in luks2_get_keyslot.<br>
&gt; <br>
&gt; Signed-off-by: Diorcet Yann &lt;<a href=3D"mailto:diorcet.yann@gmail.c=
om" target=3D"_blank" rel=3D"noreferrer">diorcet.yann@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt; =C2=A0Makefile.util.def=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +<br>
&gt; =C2=A0grub-core/Makefile.core.def=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0 28 +-<br>
&gt; =C2=A0.../systemd_tpm2_key_protector/module.c=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 346 ++++++++++++++++++<br>
&gt; =C2=A0.../systemd_tpm2_key_protector/tpm2_luks2.c=C2=A0=C2=A0 | 238 ++=
++++++++++<br>
&gt; =C2=A0.../systemd_tpm2_key_protector/tpm2_luks2.h=C2=A0=C2=A0 |=C2=A0 =
37 ++<br>
&gt; =C2=A0.../commands/tpm2_key_protector/module.c=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 171 +--------<br>
&gt; =C2=A0.../commands/tpm2_key_protector/tpm2_args.h=C2=A0=C2=A0 |=C2=A0 =
13 +-<br>
&gt; =C2=A0grub-core/disk/luks2.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 | 252 +++++++++----<br>
&gt; =C2=A0grub-core/lib/base64.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 21 ++<br>
&gt; =C2=A0grub-core/lib/tpm2srk.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 | 191 ++++++++++<br>
&gt; =C2=A0include/grub/luks2.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 148 ++++++++<br>
&gt; =C2=A0.../grub}/tpm2.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 11 +<br>
&gt; =C2=A0include/grub/tpm2srk.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 44 +++<br>
&gt; =C2=A0util/grub-protect.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 60 +--<br>
&gt; =C2=A014 files changed, 1259 insertions(+), 302 deletions(-)<br>
&gt; =C2=A0create mode 100644 grub-core/commands/systemd_tpm2_key_protector=
/module.c<br>
&gt; =C2=A0create mode 100644<br>
&gt; grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.c<br>
&gt; =C2=A0create mode 100644<br>
&gt; grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.h<br>
&gt; =C2=A0create mode 100644 grub-core/lib/base64.c<br>
&gt; =C2=A0create mode 100644 grub-core/lib/tpm2srk.c<br>
&gt; =C2=A0create mode 100644 include/grub/luks2.h<br>
&gt; =C2=A0rename {grub-core/commands/tpm2_key_protector =3D&gt; include/gr=
ub}/tpm2.h (85%)<br>
&gt; =C2=A0create mode 100644 include/grub/tpm2srk.h<br>
&gt; <br>
&gt; diff --git a/Makefile.util.def b/Makefile.util.def<br>
&gt; index 3a80e6d28..744ff6337 100644<br>
&gt; --- a/Makefile.util.def<br>
&gt; +++ b/Makefile.util.def<br>
&gt; @@ -213,6 +213,7 @@ program =3D {<br>
&gt; <br>
&gt; =C2=A0=C2=A0 common =3D grub-core/kern/emu/argp_common.c;<br>
&gt; =C2=A0=C2=A0 common =3D grub-core/osdep/init.c;<br>
&gt; +=C2=A0 common =3D grub-core/lib/tpm2srk.c;<br>
&gt; =C2=A0=C2=A0 common =3D grub-core/lib/tss2/buffer.c;<br>
&gt; =C2=A0=C2=A0 common =3D grub-core/lib/tss2/tss2_mu.c;<br>
&gt; =C2=A0=C2=A0 common =3D grub-core/lib/tss2/tpm2_cmd.c;<br>
&gt; diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def=
<br>
&gt; index f6d312033..792460e54 100644<br>
&gt; --- a/grub-core/Makefile.core.def<br>
&gt; +++ b/grub-core/Makefile.core.def<br>
&gt; @@ -1215,6 +1215,14 @@ module =3D {<br>
&gt; =C2=A0=C2=A0 common =3D lib/json/json.c;<br>
&gt; =C2=A0};<br>
&gt; <br>
&gt; +module =3D {<br>
&gt; +=C2=A0 name =3D base64;<br>
&gt; +=C2=A0 common =3D lib/gnulib/base64.c;<br>
&gt; +=C2=A0 common =3D lib/base64.c;<br>
&gt; +=C2=A0 cflags =3D &#39;$(CFLAGS_POSIX) $(CFLAGS_GNULIB)&#39;;<br>
&gt; +=C2=A0 cppflags =3D &#39;$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB)&#39;;<b=
r>
&gt; +};<br>
&gt; +<br>
&gt; =C2=A0module =3D {<br>
&gt; =C2=A0=C2=A0 name =3D afsplitter;<br>
&gt; =C2=A0=C2=A0 common =3D disk/AFSplitter.c;<br>
&gt; @@ -1228,7 +1236,6 @@ module =3D {<br>
&gt; =C2=A0module =3D {<br>
&gt; =C2=A0=C2=A0 name =3D luks2;<br>
&gt; =C2=A0=C2=A0 common =3D disk/luks2.c;<br>
&gt; -=C2=A0 common =3D lib/gnulib/base64.c;<br>
&gt; =C2=A0=C2=A0 cflags =3D &#39;$(CFLAGS_POSIX) $(CFLAGS_GNULIB)&#39;;<br=
>
&gt; =C2=A0=C2=A0 cppflags =3D &#39;$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB) -I=
$(srcdir)/lib/json&#39;;<br>
&gt; =C2=A0};<br>
&gt; @@ -2570,6 +2577,14 @@ module =3D {<br>
&gt; =C2=A0=C2=A0 cppflags =3D &#39;-I$(srcdir)/lib/tss2&#39;;<br>
&gt; =C2=A0};<br>
&gt; <br>
&gt; +module =3D {<br>
&gt; +=C2=A0 name =3D tpm2srk;<br>
&gt; +=C2=A0 common =3D lib/tpm2srk.c;<br>
&gt; +=C2=A0 enable =3D efi;<br>
&gt; +=C2=A0 enable =3D emu;<br>
&gt; +=C2=A0 cppflags =3D &#39;-I$(srcdir)/lib/tss2&#39;;<br>
&gt; +};<br>
&gt; +<br>
&gt; =C2=A0module =3D {<br>
&gt; =C2=A0=C2=A0 name =3D tpm2_key_protector;<br>
&gt; =C2=A0=C2=A0 common =3D commands/tpm2_key_protector/args.c;<br>
&gt; @@ -2582,6 +2597,17 @@ module =3D {<br>
&gt; =C2=A0=C2=A0 cppflags =3D &#39;-I$(srcdir)/lib/tss2 -I$(srcdir)/lib/li=
btasn1-grub&#39;;<br>
&gt; =C2=A0};<br>
&gt; <br>
&gt; +module =3D {<br>
&gt; +=C2=A0 name =3D systemd_tpm2_key_protector;<br>
&gt; +=C2=A0 common =3D commands/systemd_tpm2_key_protector/tpm2_luks2.c;<b=
r>
&gt; +=C2=A0 common =3D commands/systemd_tpm2_key_protector/module.c;<br>
&gt; +=C2=A0 /* The plaform support of systemd_tpm2_key_protector depends o=
n the tcg2<br>
&gt; implementation in tss2. */<br>
&gt; +=C2=A0 enable =3D efi;<br>
&gt; +=C2=A0 enable =3D emu;<br>
&gt; +=C2=A0 cflags =3D &#39;$(CFLAGS_POSIX) $(CFLAGS_GNULIB)&#39;;<br>
&gt; +=C2=A0 cppflags =3D &#39;$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB) -I$(src=
dir)/lib/json<br>
&gt; -I$(srcdir)/lib/tss2&#39;;<br>
&gt; +};<br>
&gt; +<br>
&gt; =C2=A0module =3D {<br>
&gt; =C2=A0=C2=A0 name =3D tr;<br>
&gt; =C2=A0=C2=A0 common =3D commands/tr.c;<br>
&gt; diff --git a/grub-core/commands/systemd_tpm2_key_protector/module.c<br=
>
&gt; b/grub-core/commands/systemd_tpm2_key_protector/module.c<br>
&gt; new file mode 100644<br>
&gt; index 000000000..827e93c04<br>
&gt; --- /dev/null<br>
&gt; +++ b/grub-core/commands/systemd_tpm2_key_protector/module.c<br>
&gt; @@ -0,0 +1,346 @@<br>
&gt; +/*<br>
&gt; + *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
&gt; + *=C2=A0 Copyright (C) 2024 Free Software Foundation, Inc.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is free software: you can redistribute it and/or modify=
<br>
&gt; + *=C2=A0 it under the terms of the GNU General Public License as publ=
ished by<br>
&gt; + *=C2=A0 the Free Software Foundation, either version 3 of the Licens=
e, or<br>
&gt; + *=C2=A0 (at your option) any later version.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
&gt; + *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty =
of<br>
&gt; + *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 S=
ee the<br>
&gt; + *=C2=A0 GNU General Public License for more details.<br>
&gt; + *<br>
&gt; + *=C2=A0 You should have received a copy of the GNU General Public Li=
cense<br>
&gt; + *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www=
.gnu.org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://=
www.gnu.org/licenses/</a>&gt;.<br>
&gt; + */<br>
&gt; +<br>
&gt; +#include &lt;grub/dl.h&gt;<br>
&gt; +#include &lt;grub/extcmd.h&gt;<br>
&gt; +#include &lt;grub/file.h&gt;<br>
&gt; +#include &lt;grub/list.h&gt;<br>
&gt; +#include &lt;grub/misc.h&gt;<br>
&gt; +#include &lt;grub/err.h&gt;<br>
&gt; +#include &lt;grub/mm.h&gt;<br>
&gt; +#include &lt;grub/key_protector.h&gt;<br>
&gt; +<br>
&gt; +#include &lt;base64.h&gt;<br>
&gt; +<br>
&gt; +#include &lt;grub/luks2.h&gt;<br>
&gt; +<br>
&gt; +#include &quot;tpm2_luks2.h&quot;<br>
&gt; +<br>
&gt; +GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt; +<br>
&gt; +typedef enum systemd_tpm2_protector_device<br>
&gt; +{<br>
&gt; +=C2=A0 SYSTEMD_TPM2_PROTECTOR_DEVICE_UNSET,<br>
&gt; +=C2=A0 SYSTEMD_TPM2_PROTECTOR_DEVICE_SET,<br>
&gt; +} systemd_tpm2_protector_device_t;<br>
&gt; +<br>
&gt; +typedef enum tpm2_protector_options<br>
&gt; +{<br>
&gt; +=C2=A0 OPTION_DEVICE,<br>
&gt; +} systemd_tpm2_protector_options_t;<br>
&gt; +<br>
&gt; +typedef struct systemd_tpm2_protector_context<br>
&gt; +{<br>
&gt; +=C2=A0 systemd_tpm2_protector_device_t mode;<br>
&gt; +=C2=A0 grub_luks2_token_t token;<br>
&gt; +} systemd_tpm2_protector_context_t;<br>
&gt; +<br>
&gt; +static const struct grub_arg_option<br>
&gt; systemd_tpm2_protector_init_cmd_options[] =3D<br>
&gt; +=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .longarg=C2=A0 =3D &quot;device&quot;,=
<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .shortarg =3D &#39;d&#39;,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .flags=C2=A0=C2=A0=C2=A0 =3D 0,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .arg=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =3D=
 NULL,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .type=C2=A0=C2=A0=C2=A0=C2=A0 =3D ARG_=
TYPE_STRING,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .doc=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =3D=
 N_(&quot;Set LUKS partition to use&quot;),<br>
&gt; +=C2=A0=C2=A0=C2=A0 },<br>
&gt; +=C2=A0=C2=A0=C2=A0 /* End of list */<br>
&gt; +=C2=A0=C2=A0=C2=A0 {0, 0, 0, 0, 0, 0}<br>
&gt; +=C2=A0 };<br>
&gt; +<br>
&gt; +static grub_extcmd_t systemd_tpm2_protector_init_cmd;<br>
&gt; +static grub_extcmd_t systemd_tpm2_protector_clear_cmd;<br>
&gt; +static systemd_tpm2_protector_context_t systemd_tpm2_protector_ctx =
=3D {0};<br>
&gt; +<br>
&gt; +static inline int<br>
&gt; +hex2val (char hex)<br>
&gt; +{<br>
&gt; +=C2=A0 if (&#39;0&#39; &lt;=3D hex &amp;&amp; hex &lt;=3D &#39;9&#39;=
)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return hex - &#39;0&#39;;<br>
&gt; +=C2=A0 if (&#39;a&#39; &lt;=3D hex &amp;&amp; hex &lt;=3D &#39;f&#39;=
)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return hex - &#39;a&#39; + 10;<br>
&gt; +=C2=A0 if (&#39;A&#39; &lt;=3D hex &amp;&amp; hex &lt;=3D &#39;F&#39;=
)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return hex - &#39;A&#39; + 10;<br>
&gt; +=C2=A0 return -1;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static grub_err_t<br>
&gt; +unhex_hash (const char *p, idx_t l, void **ret, idx_t *ret_len) {<br>
&gt; +=C2=A0 char *buf =3D NULL;<br>
&gt; +=C2=A0 idx_t buf_size;<br>
&gt; +=C2=A0 char *z;<br>
&gt; +=C2=A0 int r =3D GRUB_ERR_NONE;<br>
&gt; +<br>
&gt; +=C2=A0 if (p =3D=3D NULL || l =3D=3D 0 || ret =3D=3D NULL || ret_len =
=3D=3D NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return GRUB_ERR_BAD_ARGUMENT;<br>
&gt; +<br>
&gt; +=C2=A0 if (l =3D=3D SIZE_MAX)<br>
&gt; +=C2=A0=C2=A0=C2=A0 l =3D grub_strlen(p);<br>
&gt; +<br>
&gt; +=C2=A0 /* Note that the calculation of memory size is an upper bounda=
ry,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0 as we ignore whitespace while decoding */<br=
>
&gt; +=C2=A0 buf_size =3D (l + 1) / 2 + 1;<br>
&gt; +=C2=A0 buf =3D z =3D grub_malloc(buf_size);<br>
&gt; +=C2=A0 if (!buf)<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return GRUB_ER=
R_OUT_OF_MEMORY;<br>
&gt; +<br>
&gt; +=C2=A0 while (p[0] !=3D 0)<br>
&gt; +=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0 int high, low;<br>
&gt; +<br>
&gt; +=C2=A0=C2=A0=C2=A0 /* Remove spaces before first hex character */<br>
&gt; +=C2=A0=C2=A0=C2=A0 while (p[0] !=3D 0 &amp;&amp; grub_isspace (p[0]))=
<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 p++;<br>
&gt; +<br>
&gt; +=C2=A0=C2=A0=C2=A0 /* End of the string */<br>
&gt; +=C2=A0=C2=A0=C2=A0 if (p[0] =3D=3D 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 break;<br>
&gt; +<br>
&gt; +=C2=A0=C2=A0=C2=A0 /* First hex character */<br>
&gt; +=C2=A0=C2=A0=C2=A0 high =3D hex2val (*p++);<br>
&gt; +<br>
&gt; +=C2=A0=C2=A0=C2=A0 /* Remove spaces after first hex character */<br>
&gt; +=C2=A0=C2=A0=C2=A0 while (p[0] !=3D 0 &amp;&amp; grub_isspace (p[0]))=
<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 p++;<br>
&gt; +=C2=A0=C2=A0=C2=A0 if (p[0] =3D=3D 0 || high &lt; 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_error (GRUB_ERR_BAD_ARGUMENT, &qu=
ot;invalid hex string&quot;);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto on_failure;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0=C2=A0=C2=A0 /* Second hex character */<br>
&gt; +=C2=A0=C2=A0=C2=A0 low =3D hex2val (*p++);<br>
&gt; +=C2=A0=C2=A0=C2=A0 if (low &lt; 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_error (GRUB_ERR_BAD_ARGUMENT, &qu=
ot;invalid hex string&quot;);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto on_failure;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0=C2=A0=C2=A0 *z++ =3D (high &lt;&lt; 4) | low;<br>
&gt; +=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 *z =3D 0;<br>
&gt; +<br>
&gt; +=C2=A0 *ret_len =3D (size_t) (z - buf);<br>
&gt; +=C2=A0 *ret =3D buf;<br>
&gt; +<br>
&gt; +=C2=A0 return r;<br>
&gt; +<br>
&gt; +on_failure:<br>
&gt; +=C2=A0 grub_free(buf);<br>
&gt; +=C2=A0 *ret =3D NULL;<br>
&gt; +=C2=A0 *ret_len =3D 0;<br>
&gt; +<br>
&gt; +=C2=A0 return r;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static grub_err_t<br>
&gt; +systemd_tpm2_protector_recover_key (grub_uint8_t **key, grub_size_t<b=
r>
&gt; *key_size)<br>
&gt; +{<br>
&gt; +=C2=A0 const char *base64_blob;<br>
&gt; +=C2=A0 char *blob;<br>
&gt; +=C2=A0 idx_t blob_size;<br>
&gt; +=C2=A0 void *decrypted_key;<br>
&gt; +=C2=A0 grub_size_t decrypted_key_size;<br>
&gt; +=C2=A0 char *base64_encode;<br>
&gt; +=C2=A0 idx_t base64_encode_size;<br>
&gt; +<br>
&gt; +=C2=A0 const char *hex_hash;<br>
&gt; +=C2=A0 char *policy_hash;<br>
&gt; +=C2=A0 idx_t policy_hash_size;<br>
&gt; +=C2=A0 grub_err_t ret =3D GRUB_ERR_NONE;<br>
&gt; +<br>
&gt; +=C2=A0 /* Expect a call to systemd_tpm2_protector_init before anybody=
 tries to<br>
&gt; use us */<br>
&gt; +=C2=A0 if (systemd_tpm2_protector_ctx.mode =3D=3D<br>
&gt; SYSTEMD_TPM2_PROTECTOR_DEVICE_UNSET)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_INVALID_COMMAND, N_(&q=
uot;cannot use systemd<br>
&gt; TPM2 key protector without initializing it, call systemd_tpm2_protecto=
r_init<br>
&gt; first&quot;));<br>
&gt; +<br>
&gt; +=C2=A0 if (key =3D=3D NULL || key_size =3D=3D NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return GRUB_ERR_BAD_ARGUMENT;<br>
&gt; +<br>
&gt; +=C2=A0 base64_blob =3D<br>
&gt; systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob;<br>
&gt; +=C2=A0 if(base64_decode_alloc(base64_blob, grub_strlen (base64_blob),=
 &amp;blob,<br>
&gt; &amp;blob_size) =3D=3D 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUME=
NT, N_(&quot;Can&#39;t decode base64<br>
&gt; blob&quot;));<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 hex_hash =3D<br>
&gt; systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_hash;<br>
&gt; +=C2=A0 ret =3D unhex_hash(hex_hash, grub_strlen (hex_hash), (void*)&a=
mp;policy_hash,<br>
&gt; &amp;policy_hash_size);<br>
&gt; +=C2=A0 if(ret !=3D GRUB_ERR_NONE)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D grub_error (GRUB_ERR_BAD_ARGUM=
ENT, N_(&quot;Can&#39;t unhex policy<br>
&gt; hash&quot;));<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto exit1;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 ret =3D tpm2_luks2_acquire_luks2_key(<br>
&gt; +=C2=A0=C2=A0=C2=A0 systemd_tpm2_protector_ctx.token.u.systemd_tpm2.pc=
r_mask,<br>
&gt; +=C2=A0=C2=A0=C2=A0 systemd_tpm2_protector_ctx.token.u.systemd_tpm2.pc=
r_bank,<br>
&gt; +=C2=A0=C2=A0=C2=A0 systemd_tpm2_protector_ctx.token.u.systemd_tpm2.pr=
imary_alg,<br>
&gt; +=C2=A0=C2=A0=C2=A0 blob,<br>
&gt; +=C2=A0=C2=A0=C2=A0 blob_size,<br>
&gt; +=C2=A0=C2=A0=C2=A0 policy_hash,<br>
&gt; +=C2=A0=C2=A0=C2=A0 policy_hash_size,<br>
&gt; +=C2=A0=C2=A0=C2=A0 &amp;decrypted_key,<br>
&gt; +=C2=A0=C2=A0=C2=A0 &amp;decrypted_key_size);<br>
&gt; +<br>
&gt; +=C2=A0 if (ret !=3D GRUB_ERR_NONE)<br>
&gt; +=C2=A0=C2=A0=C2=A0 goto exit2;<br>
&gt; +<br>
&gt; +=C2=A0 /* Before using this key as passphrase we base64 encode it, fo=
r compat<br>
&gt; with homed */<br>
&gt; +=C2=A0 base64_encode_size =3D base64_encode_alloc(decrypted_key,<br>
&gt; decrypted_key_size, &amp;base64_encode);<br>
&gt; +=C2=A0 if (base64_encode_size &lt;=3D 0)<br>
&gt; +=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot=
;Can&#39;t encode<br>
&gt; passphrase&quot;));<br>
&gt; +=C2=A0=C2=A0=C2=A0 goto exit3;<br>
&gt; +=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 *key =3D (grub_uint8_t *) base64_encode;<br>
&gt; +=C2=A0 *key_size =3D grub_strlen(base64_encode);<br>
&gt; +<br>
&gt; +exit3:<br>
&gt; +=C2=A0 grub_free(decrypted_key);<br>
&gt; +exit2:<br>
&gt; +=C2=A0 grub_free(policy_hash);<br>
&gt; +exit1:<br>
&gt; +=C2=A0 grub_free(blob);<br>
&gt; +<br>
&gt; +=C2=A0 return ret;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static grub_err_t<br>
&gt; +tpm2_protector_parse_device (const char *value, const char **file)<br=
>
&gt; +{<br>
&gt; +=C2=A0 if (grub_strlen (value) =3D=3D 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return GRUB_ERR_BAD_ARGUMENT;<br>
&gt; +<br>
&gt; +=C2=A0 *file =3D value;<br>
&gt; +<br>
&gt; +=C2=A0 return GRUB_ERR_NONE;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void<br>
&gt; +luks2_iterate_fct(grub_luks2_keyslot_t *k __attribute__ ((unused)),<b=
r>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_luks2_digest_t *d __attribute__ ((un=
used)),<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_luks2_segment_t *s __attribute__ ((u=
nused)),<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_luks2_token_t *t)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_memcpy(&amp;systemd_tpm2_protector_ctx.token, t,<br>
&gt; sizeof(grub_luks2_token_t));<br>
&gt; +=C2=A0 systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob =
=3D<br>
&gt; + grub_strdup(systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_b=
lob);<br>
&gt; +=C2=A0 systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_has=
h =3D<br>
&gt; +<br>
&gt; grub_strdup(systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy=
_hash);<br>
&gt; +}<br>
&gt; +<br>
&gt; +static grub_err_t<br>
&gt; +systemd_tpm2_protector_init_cmd_handler (grub_extcmd_context_t ctxt, =
int<br>
&gt; argc,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 char **args __attribute__<br>
&gt; ((unused)))<br>
&gt; +{<br>
&gt; +=C2=A0 grub_err_t err;<br>
&gt; +=C2=A0 struct grub_arg_list *state =3D ctxt-&gt;state;<br>
&gt; +=C2=A0 const char *device =3D NULL;<br>
&gt; +<br>
&gt; +=C2=A0 if (systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blo=
b !=3D NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_free((void<br>
&gt; *)systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob);<br>
&gt; +=C2=A0 if (systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy=
_hash !=3D<br>
&gt; NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_free((void<br>
&gt; *)systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_hash);<br=
>
&gt; +=C2=A0 grub_memset (&amp;systemd_tpm2_protector_ctx, 0, sizeof<br>
&gt; (systemd_tpm2_protector_ctx));<br>
&gt; +<br>
&gt; +=C2=A0 if (argc !=3D 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT,<br>
&gt; N_(&quot;systemd_tpm2_key_protector_init accepts no arguments&quot;));=
<br>
&gt; +<br>
&gt; +=C2=A0 if (state[OPTION_DEVICE].set)=C2=A0 /* device */<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D tpm2_protector_parse_device (s=
tate[OPTION_DEVICE].arg,<br>
&gt; &amp;device);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return err;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (device =3D=3D NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT,<br>
&gt; N_(&quot;systemd_tpm2_key_protector_init: no device provided&quot;));<=
br>
&gt; +<br>
&gt; +=C2=A0 /* Open disk.=C2=A0 */<br>
&gt; +=C2=A0 grub_disk_t disk =3D grub_disk_open (device);<br>
&gt; +=C2=A0 if (! disk)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D=C2=A0 grub_error (GRUB_ERR_BAD=
_ARGUMENT,<br>
&gt; N_(&quot;systemd_tpm2_key_protector_init: can&#39;t open device %s&quo=
t;), device);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto error;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 luks2_iterate_keyslot(disk, LUKS2_ITERATE_FLAGS_WITH_TOKEN,<br=
>
&gt; luks2_iterate_fct);<br>
&gt; +<br>
&gt; +=C2=A0 if (systemd_tpm2_protector_ctx.token.type !=3D<br>
&gt; LUKS2_TOKEN_TYPE_SYSTEMD_TPM2)<br>
&gt; +=C2=A0=C2=A0=C2=A0 err =3D=C2=A0 grub_error (GRUB_ERR_BAD_ARGUMENT,<b=
r>
&gt; N_(&quot;systemd_tpm2_key_protector_init: no systemd-tpm2 token found =
on %s&quot;),<br>
&gt; device);<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0=C2=A0=C2=A0 systemd_tpm2_protector_ctx.mode =3D SYSTEMD_TPM2_P=
ROTECTOR_DEVICE_SET;<br>
&gt; +<br>
&gt; +=C2=A0 grub_disk_close(disk);<br>
&gt; +<br>
&gt; +error:<br>
&gt; +=C2=A0 return err;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static grub_err_t<br>
&gt; +systemd_tpm2_protector_clear_cmd_handler (grub_extcmd_context_t ctxt<=
br>
&gt; __attribute__ ((unused)),<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int argc, char **args __at=
tribute__<br>
&gt; ((unused)))<br>
&gt; +{<br>
&gt; +=C2=A0 if (argc !=3D 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT,<br>
&gt; N_(&quot;systemd_tpm2_key_protector_clear accepts no arguments&quot;))=
;<br>
&gt; +<br>
&gt; +=C2=A0 if (systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blo=
b !=3D NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_free((void<br>
&gt; *)systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob);<br>
&gt; +=C2=A0 if (systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy=
_hash !=3D<br>
&gt; NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_free((void<br>
&gt; *)systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_hash);<br=
>
&gt; +=C2=A0 grub_memset (&amp;systemd_tpm2_protector_ctx, 0, sizeof<br>
&gt; (systemd_tpm2_protector_ctx));<br>
&gt; +<br>
&gt; +=C2=A0 return GRUB_ERR_NONE;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static struct grub_key_protector systemd_tpm2_key_protector =3D<br>
&gt; +=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0 .name =3D &quot;systemd-tpm2&quot;,<br>
&gt; +=C2=A0=C2=A0=C2=A0 .recover_key =3D systemd_tpm2_protector_recover_ke=
y<br>
&gt; +=C2=A0 };<br>
&gt; +<br>
&gt; +GRUB_MOD_INIT (systemd_tpm2_key_protector)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_memset (&amp;systemd_tpm2_protector_ctx, 0, sizeof<br>
&gt; (systemd_tpm2_protector_ctx));<br>
&gt; +=C2=A0 systemd_tpm2_protector_init_cmd =3D<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_register_extcmd (&quot;systemd_tpm2_key_prote=
ctor_init&quot;,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 systemd_tpm2_protector_init_cmd_handler, 0,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 N_(&quot;device &quot;),<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 N_(&quot;Initialize the systemd TPM2 key protector.&quot;),<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 systemd_tpm2_protector_init_cmd_options);<br>
&gt; +=C2=A0 systemd_tpm2_protector_clear_cmd =3D<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_register_extcmd (&quot;systemd_tpm2_key_prote=
ctor_clear&quot;,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 systemd_tpm2_protector_clear_cmd_handler, 0, NULL,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 N_(&quot;Clear the systemd TPM2 key protector if<br>
&gt; previously initialized.&quot;),<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 NULL);<br>
&gt; +=C2=A0 grub_key_protector_register (&amp;systemd_tpm2_key_protector);=
<br>
&gt; +<br>
&gt; +}<br>
&gt; +<br>
&gt; +GRUB_MOD_FINI (systemd_tpm2_key_protector)<br>
&gt; +{<br>
&gt; +=C2=A0 if (systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blo=
b !=3D NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_free((void<br>
&gt; *)systemd_tpm2_protector_ctx.token.u.systemd_tpm2.base64_blob);<br>
&gt; +=C2=A0 if (systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy=
_hash !=3D<br>
&gt; NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_free((void<br>
&gt; *)systemd_tpm2_protector_ctx.token.u.systemd_tpm2.hex_policy_hash);<br=
>
&gt; +=C2=A0 grub_key_protector_unregister (&amp;systemd_tpm2_key_protector=
);<br>
&gt; +=C2=A0 grub_unregister_extcmd (systemd_tpm2_protector_clear_cmd);<br>
&gt; +=C2=A0 grub_unregister_extcmd (systemd_tpm2_protector_init_cmd);<br>
&gt; +}<br>
&gt; diff --git a/grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.=
c<br>
&gt; b/grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.c<br>
&gt; new file mode 100644<br>
&gt; index 000000000..d07344a38<br>
&gt; --- /dev/null<br>
&gt; +++ b/grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.c<br>
&gt; @@ -0,0 +1,238 @@<br>
&gt; +/*<br>
&gt; + *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
&gt; + *=C2=A0 Copyright (C) 2024 Free Software Foundation, Inc.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is free software: you can redistribute it and/or modify=
<br>
&gt; + *=C2=A0 it under the terms of the GNU General Public License as publ=
ished by<br>
&gt; + *=C2=A0 the Free Software Foundation, either version 3 of the Licens=
e, or<br>
&gt; + *=C2=A0 (at your option) any later version.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
&gt; + *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty =
of<br>
&gt; + *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 S=
ee the<br>
&gt; + *=C2=A0 GNU General Public License for more details.<br>
&gt; + *<br>
&gt; + *=C2=A0 You should have received a copy of the GNU General Public Li=
cense<br>
&gt; + *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www=
.gnu.org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://=
www.gnu.org/licenses/</a>&gt;.<br>
&gt; + */<br>
&gt; +<br>
&gt; +#include &quot;tpm2_luks2.h&quot;<br>
&gt; +<br>
&gt; +#include &lt;grub/list.h&gt;<br>
&gt; +#include &lt;grub/misc.h&gt;<br>
&gt; +#include &lt;grub/mm.h&gt;<br>
&gt; +#include &lt;grub/luks2.h&gt;<br>
&gt; +#include &lt;grub/tpm2.h&gt;<br>
&gt; +#include &lt;grub/tpm2srk.h&gt;<br>
&gt; +<br>
&gt; +#include &lt;tss2_buffer.h&gt;<br>
&gt; +#include &lt;tss2_mu.h&gt;<br>
&gt; +<br>
&gt; +static grub_err_t<br>
&gt; +tpm2_luks2_unmarshal_raw (const void *sealed_key,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 grub_size_t sealed_key_size,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 tpm2_sealed_key_t *sk)<br>
&gt; +{<br>
&gt; +=C2=A0 struct grub_tpm2_buffer buf;<br>
&gt; +<br>
&gt; +=C2=A0 grub_tpm2_buffer_init (&amp;buf);<br>
&gt; +=C2=A0 if (sealed_key_size &gt; buf.cap)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot=
;sealed key larger than<br>
&gt; %llu bytes&quot;), (unsigned long long)buf.cap);<br>
&gt; +<br>
&gt; +=C2=A0 grub_memcpy (buf.data, sealed_key, sealed_key_size);<br>
&gt; +=C2=A0 buf.size =3D sealed_key_size;<br>
&gt; +<br>
&gt; +=C2=A0 grub_Tss2_MU_TPM2B_PRIVATE_Unmarshal (&amp;buf, &amp;sk-&gt;pr=
ivate);<br>
&gt; +=C2=A0 grub_Tss2_MU_TPM2B_PUBLIC_Unmarshal (&amp;buf, &amp;sk-&gt;pub=
lic);<br>
&gt; +<br>
&gt; +=C2=A0 if (buf.error !=3D 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot=
;malformed TPM wire key<br>
&gt; file&quot;));<br>
&gt; +<br>
&gt; +=C2=A0 return GRUB_ERR_NONE;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static grub_err_t<br>
&gt; +tpm2_luks2_make_pcr_session(TPMI_SH_AUTH_SESSION_t session, grub_uint=
32_t<br>
&gt; pcr_mask, grub_uint16_t pcr_bank, TPM2B_DIGEST_t *digest)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_uint16_t i;<br>
&gt; +<br>
&gt; +=C2=A0 TPM_RC_t rc;<br>
&gt; +=C2=A0 TPM2B_DIGEST_t pcr_digest =3D {0};<br>
&gt; +=C2=A0 TPM2B_DIGEST_t policy_digest =3D {0};<br>
&gt; +=C2=A0 TPML_PCR_SELECTION_t pcr_sel =3D {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .count =3D 1,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .pcrSelections =3D {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 .hash =3D 0,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 .sizeOfSelect =3D 3,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 .pcrSelect =3D {0}<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 },<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }<br>
&gt; +=C2=A0 };<br>
&gt; +<br>
&gt; +=C2=A0 /* Specify the bank */<br>
&gt; +=C2=A0 if (pcr_bank =3D=3D LUKS2_TOKEN_SYSTEMD_TPM2_PCR_BANK_TYPE_SHA=
256)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pcr_sel.pcrSelections[0].hash =3D TPM_=
ALG_SHA256;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +=C2=A0 else if (LUKS2_TOKEN_SYSTEMD_TPM2_PCR_BANK_TYPE_SHA1)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pcr_sel.pcrSelections[0].hash =3D TPM_=
ALG_SHA1;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return GRUB_ERR_BAD_ARGUMENT;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 /*=C2=A0 Convert PCR mask to PCR selection */<br>
&gt; +=C2=A0 for(i =3D 0; i &lt; TPM_MAX_PCRS; ++i)<br>
&gt; +=C2=A0=C2=A0=C2=A0 if ((pcr_mask &amp; (1 &lt;&lt; i)) !=3D 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 TPMS_PCR_SELECTION_SelectPCR (&amp;pcr=
_sel.pcrSelections[0], i);<br>
&gt; +<br>
&gt; +=C2=A0 /* PCR Policy */<br>
&gt; +=C2=A0 rc =3D grub_tpm2_policypcr (session, NULL, &amp;pcr_digest, &a=
mp;pcr_sel, NULL);<br>
&gt; +=C2=A0 if (rc !=3D TPM_RC_SUCCESS)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ER=
R_BAD_DEVICE, &quot;Failed to submit PCR<br>
&gt; policy (TPM2_PolicyPCR: 0x%x).&quot;, rc);<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 /* Retrieve Policy Digest */<br>
&gt; +=C2=A0 rc =3D grub_tpm2_policygetdigest (session, NULL, &amp;policy_d=
igest, NULL);<br>
&gt; +=C2=A0 if (rc !=3D TPM_RC_SUCCESS)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_DEVICE=
, &quot;failed to get policy digest<br>
&gt; (TPM2_PolicyGetDigest: 0x%x).&quot;, rc);<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 *digest =3D policy_digest;<br>
&gt; +=C2=A0 return GRUB_ERR_NONE;<br>
&gt; +}<br>
&gt; +<br>
&gt; +grub_err_t<br>
&gt; +tpm2_luks2_acquire_luks2_key(<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 grub_uint32_t pcr_mask,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 grub_uint16_t pcr_bank,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 grub_uint16_t primary_alg,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 const void *key_data,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 grub_size_t key_data_size,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 const void *policy_hash,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 grub_size_t policy_hash_size,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 void **ret_decrypted_key,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 grub_size_t *ret_decrypted_key_size) {<br>
&gt; +<br>
&gt; +=C2=A0 tpm2_sealed_key_t sk;<br>
&gt; +=C2=A0 grub_srk_type_t srk_type;<br>
&gt; +<br>
&gt; +=C2=A0 grub_err_t err;<br>
&gt; +=C2=A0 grub_uint8_t *key_out;<br>
&gt; +<br>
&gt; +=C2=A0 TPM_HANDLE_t parent_handle =3D 0;<br>
&gt; +=C2=A0 TPM_HANDLE_t sealed_handle =3D 0;<br>
&gt; +=C2=A0 TPM_HANDLE_t srk_handle =3D 0;<br>
&gt; +=C2=A0 TPMS_AUTH_COMMAND_t authCmd =3D {0};<br>
&gt; +=C2=A0 TPM2B_NONCE_t nonceCaller =3D {0};<br>
&gt; +=C2=A0 TPMT_SYM_DEF_t symmetric =3D {0};<br>
&gt; +=C2=A0 TPM2B_DIGEST_t pcr_digest =3D {0};<br>
&gt; +=C2=A0 TPM_RC_t rc;<br>
&gt; +=C2=A0 TPMI_SH_AUTH_SESSION_t session;<br>
&gt; +=C2=A0 TPM2B_SENSITIVE_DATA_t data;<br>
&gt; +<br>
&gt; +=C2=A0 if (ret_decrypted_key =3D=3D NULL || ret_decrypted_key_size =
=3D=3D NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return GRUB_ERR_BAD_ARGUMENT;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 /* Decode blob: PRIVATE + PUBLIC */<br>
&gt; +=C2=A0 err =3D tpm2_luks2_unmarshal_raw(key_data, key_data_size, &amp=
;sk);<br>
&gt; +=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUME=
NT, &quot;Can&#39;t unmarshal blob&quot;);<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 /* Use specified algo */<br>
&gt; +=C2=A0 if (primary_alg =3D=3D LUKS2_TOKEN_SYSTEMD_TPM2_ALGO_TYPE_ECC)=
<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 srk_type.noDA =3D false;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 srk_type.type =3D TPM_ALG_ECC;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 srk_type.detail.ecc_curve =3D TPM_ECC_=
NIST_P256;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +=C2=A0 else if (LUKS2_TOKEN_SYSTEMD_TPM2_ALGO_TYPE_RSA)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 srk_type.noDA =3D false;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 srk_type.type =3D TPM_ALG_RSA;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 srk_type.detail.rsa_bits =3D 2048;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return GRUB_ERR_BAD_ARGUMENT;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 parent_handle =3D TPM_RH_OWNER;<br>
&gt; +=C2=A0 if (TPM_HT_IS_PERSISTENT (parent_handle))<br>
&gt; +=C2=A0=C2=A0=C2=A0 srk_handle =3D parent_handle;<br>
&gt; +<br>
&gt; +=C2=A0 /* Load SRK and sealed and get handles */<br>
&gt; +=C2=A0 err =3D tpm2_protector_srk_load(srk_type, &amp;sk, parent_hand=
le,<br>
&gt; &amp;sealed_handle, &amp;srk_handle);<br>
&gt; +=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_print_error ();<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUME=
NT, &quot;Can&#39;t load srk&quot;);<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 /* Start Auth Session */<br>
&gt; +=C2=A0 nonceCaller.size =3D TPM_SHA256_DIGEST_SIZE;<br>
&gt; +=C2=A0 symmetric.algorithm =3D TPM_ALG_NULL;<br>
&gt; +=C2=A0 rc =3D grub_tpm2_startauthsession (TPM_RH_NULL, TPM_RH_NULL, N=
ULL,<br>
&gt; &amp;nonceCaller, NULL,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 TPM_SE_POLICY, &amp;=
symmetric,<br>
&gt; TPM_ALG_SHA256,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;session, NULL, =
NULL);<br>
&gt; +=C2=A0 if (rc !=3D TPM_RC_SUCCESS)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D grub_error (GRUB_ERR_BAD_DEVIC=
E, &quot;failed to start auth session<br>
&gt; (TPM2_StartAuthSession: 0x%x)&quot;, rc);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto exit1;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 /* Create PCR digest from the given setting */<br>
&gt; +=C2=A0 err =3D tpm2_luks2_make_pcr_session(session, pcr_mask, pcr_ban=
k,<br>
&gt; &amp;pcr_digest);<br>
&gt; +=C2=A0 if(err !=3D GRUB_ERR_NONE)<br>
&gt; +=C2=A0=C2=A0=C2=A0 goto exit2;<br>
&gt; +<br>
&gt; +=C2=A0 /* Compare the computed digest with the joined one */<br>
&gt; +=C2=A0 if (policy_hash_size &gt; 0 &amp;&amp; ( policy_hash_size !=3D=
 pcr_digest.size ||<br>
&gt; grub_memcmp(pcr_digest.buffer, policy_hash, policy_hash_size)))<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D grub_error (GRUB_ERR_BAD_DEVIC=
E, &quot;Current policy digest does<br>
&gt; not match stored policy digest, cancelling TPM2 authentication attempt=
.&quot;);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto exit2;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 /* Unseal Sealed Key */<br>
&gt; +=C2=A0 authCmd.sessionHandle =3D session;<br>
&gt; +=C2=A0 rc =3D grub_tpm2_unseal (sealed_handle, &amp;authCmd, &amp;dat=
a, NULL);<br>
&gt; +=C2=A0 if (rc !=3D TPM_RC_SUCCESS)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D grub_error (GRUB_ERR_BAD_DEVIC=
E, &quot;failed to unseal sealed key<br>
&gt; (TPM2_Unseal: 0x%x)&quot;, rc);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto exit2;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 /* Epilogue */<br>
&gt; +=C2=A0 key_out =3D grub_malloc (data.size);<br>
&gt; +=C2=A0 if (key_out =3D=3D NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D grub_error (GRUB_ERR_OUT_OF_ME=
MORY, N_(&quot;no memory left to<br>
&gt; allocate unlock key buffer&quot;));<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto exit2;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 grub_memcpy (key_out, data.buffer, data.size);<br>
&gt; +<br>
&gt; +=C2=A0 *ret_decrypted_key =3D key_out;<br>
&gt; +=C2=A0 *ret_decrypted_key_size =3D data.size;<br>
&gt; +<br>
&gt; +=C2=A0 err =3D GRUB_ERR_NONE;<br>
&gt; +<br>
&gt; + exit2:<br>
&gt; +=C2=A0 grub_tpm2_flushcontext (session);<br>
&gt; + exit1:<br>
&gt; +=C2=A0 grub_tpm2_flushcontext (sealed_handle);<br>
&gt; +<br>
&gt; +=C2=A0 if (!TPM_HT_IS_PERSISTENT (srk_handle))<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_tpm2_flushcontext (srk_handle);<br>
&gt; +<br>
&gt; +=C2=A0 return err;<br>
&gt; +}<br>
&gt; \ No newline at end of file<br>
&gt; diff --git a/grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.=
h<br>
&gt; b/grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.h<br>
&gt; new file mode 100644<br>
&gt; index 000000000..b00c42868<br>
&gt; --- /dev/null<br>
&gt; +++ b/grub-core/commands/systemd_tpm2_key_protector/tpm2_luks2.h<br>
&gt; @@ -0,0 +1,37 @@<br>
&gt; +/*<br>
&gt; + *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
&gt; + *=C2=A0 Copyright (C) 2024 Free Software Foundation, Inc.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is free software: you can redistribute it and/or modify=
<br>
&gt; + *=C2=A0 it under the terms of the GNU General Public License as publ=
ished by<br>
&gt; + *=C2=A0 the Free Software Foundation, either version 3 of the Licens=
e, or<br>
&gt; + *=C2=A0 (at your option) any later version.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
&gt; + *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty =
of<br>
&gt; + *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 S=
ee the<br>
&gt; + *=C2=A0 GNU General Public License for more details.<br>
&gt; + *<br>
&gt; + *=C2=A0 You should have received a copy of the GNU General Public Li=
cense<br>
&gt; + *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www=
.gnu.org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://=
www.gnu.org/licenses/</a>&gt;.<br>
&gt; + */<br>
&gt; +<br>
&gt; +#ifndef GRUB_SYSTEMD_TPM2_LUKS2_TPM2_HEADER<br>
&gt; +#define GRUB_SYSTEMD_TPM2_LUKS2_TPM2_HEADER 1<br>
&gt; +<br>
&gt; +#include &lt;grub/types.h&gt;<br>
&gt; +#include &lt;grub/err.h&gt;<br>
&gt; +<br>
&gt; +extern grub_err_t<br>
&gt; +tpm2_luks2_acquire_luks2_key(<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 grub_uint32_t pcr_mask,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 grub_uint16_t pcr_bank,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 grub_uint16_t primary_alg,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 const void *key_data,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 grub_size_t key_data_size,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 const void *policy_hash,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 grub_size_t policy_hash_size,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 void **ret_decrypted_key,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 grub_size_t *ret_decrypted_key_size);<br>
&gt; +<br>
&gt; +#endif /* GRUB_SYSTEMD_TPM2_LUKS2_TPM2_HEADER */<br>
&gt; diff --git a/grub-core/commands/tpm2_key_protector/module.c<br>
&gt; b/grub-core/commands/tpm2_key_protector/module.c<br>
&gt; index 857f3753f..553538861 100644<br>
&gt; --- a/grub-core/commands/tpm2_key_protector/module.c<br>
&gt; +++ b/grub-core/commands/tpm2_key_protector/module.c<br>
&gt; @@ -24,13 +24,14 @@<br>
&gt; =C2=A0#include &lt;grub/misc.h&gt;<br>
&gt; =C2=A0#include &lt;grub/mm.h&gt;<br>
&gt; =C2=A0#include &lt;grub/key_protector.h&gt;<br>
&gt; +#include &lt;grub/tpm2.h&gt;<br>
&gt; +#include &lt;grub/tpm2srk.h&gt;<br>
&gt; <br>
&gt; =C2=A0#include &lt;tss2_buffer.h&gt;<br>
&gt; =C2=A0#include &lt;tss2_types.h&gt;<br>
&gt; =C2=A0#include &lt;tss2_mu.h&gt;<br>
&gt; <br>
&gt; =C2=A0#include &quot;tpm2_args.h&quot;<br>
&gt; -#include &quot;tpm2.h&quot;<br>
&gt; =C2=A0#include &quot;tpm2key.h&quot;<br>
&gt; <br>
&gt; =C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt; @@ -400,170 +401,6 @@ tpm2_protector_unmarshal_tpm2key (void *sealed_k=
ey,<br>
&gt; =C2=A0=C2=A0 return err;<br>
&gt; =C2=A0}<br>
&gt; <br>
&gt; -/* Check if the SRK exists in the specified handle */<br>
&gt; -static grub_err_t<br>
&gt; -tpm2_protector_srk_check (const TPM_HANDLE_t srk_handle)<br>
&gt; -{<br>
&gt; -=C2=A0 TPM_RC_t rc;<br>
&gt; -=C2=A0 TPM2B_PUBLIC_t public;<br>
&gt; -<br>
&gt; -=C2=A0 /* Find SRK */<br>
&gt; -=C2=A0 rc =3D grub_tpm2_readpublic (srk_handle, NULL, &amp;public);<b=
r>
&gt; -=C2=A0 if (rc =3D=3D TPM_RC_SUCCESS)<br>
&gt; -=C2=A0=C2=A0=C2=A0 return GRUB_ERR_NONE;<br>
&gt; -<br>
&gt; -=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;failed to retr=
ieve SRK from<br>
&gt; 0x%x (TPM2_ReadPublic: 0x%x)&quot;, srk_handle, rc);<br>
&gt; -}<br>
&gt; -<br>
&gt; -/* Get the SRK with the template */<br>
&gt; -static grub_err_t<br>
&gt; -tpm2_protector_srk_get (const grub_srk_type_t srk_type,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const TPM_H=
ANDLE_t parent,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 TPM_HANDLE_=
t *srk_handle)<br>
&gt; -{<br>
&gt; -=C2=A0 TPM_RC_t rc;<br>
&gt; -=C2=A0 TPMT_PUBLIC_PARMS_t parms =3D {0};<br>
&gt; -=C2=A0 TPMS_AUTH_COMMAND_t authCommand =3D {0};<br>
&gt; -=C2=A0 TPM2B_SENSITIVE_CREATE_t inSensitive =3D {0};<br>
&gt; -=C2=A0 TPM2B_PUBLIC_t inPublic =3D {0};<br>
&gt; -=C2=A0 TPM2B_DATA_t outsideInfo =3D {0};<br>
&gt; -=C2=A0 TPML_PCR_SELECTION_t creationPcr =3D {0};<br>
&gt; -=C2=A0 TPM2B_PUBLIC_t outPublic =3D {0};<br>
&gt; -=C2=A0 TPM2B_CREATION_DATA_t creationData =3D {0};<br>
&gt; -=C2=A0 TPM2B_DIGEST_t creationHash =3D {0};<br>
&gt; -=C2=A0 TPMT_TK_CREATION_t creationTicket =3D {0};<br>
&gt; -=C2=A0 TPM2B_NAME_t srkName =3D {0};<br>
&gt; -=C2=A0 TPM_HANDLE_t tmp_handle =3D 0;<br>
&gt; -<br>
&gt; -=C2=A0 inPublic.publicArea.type =3D srk_type.type;<br>
&gt; -=C2=A0 inPublic.publicArea.nameAlg =3D TPM_ALG_SHA256;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.restricted =3D 1;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.userWithAuth =3D 1;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.decrypt =3D 1;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.fixedTPM =3D 1;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.fixedParent =3D 1;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.sensitiveDataOrigin =3D 1=
;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.noDA =3D 1;<br>
&gt; -<br>
&gt; -=C2=A0 if (srk_type.type =3D=3D TPM_ALG_RSA)<br>
&gt; -=C2=A0=C2=A0=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.symmetric.algorithm =3D<br>
&gt; TPM_ALG_AES;<br>
&gt; - inPublic.publicArea.parameters.rsaDetail.symmetric.keyBits.aes =3D 1=
28;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.symmetric.mode.aes =3D<br>
&gt; TPM_ALG_CFB;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.scheme.scheme =3D<br>
&gt; TPM_ALG_NULL;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.keyBits =3D<br>
&gt; srk_type.detail.rsa_bits;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.exponent =3D 0;<br>
&gt; -=C2=A0=C2=A0=C2=A0 }<br>
&gt; -=C2=A0 else if (srk_type.type =3D=3D TPM_ALG_ECC)<br>
&gt; -=C2=A0=C2=A0=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.symmetric.algorithm =3D<br>
&gt; TPM_ALG_AES;<br>
&gt; - inPublic.publicArea.parameters.eccDetail.symmetric.keyBits.aes =3D 1=
28;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.symmetric.mode.aes =3D<br>
&gt; TPM_ALG_CFB;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.scheme.scheme =3D<br>
&gt; TPM_ALG_NULL;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.curveID =3D<br>
&gt; srk_type.detail.ecc_curve;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.kdf.scheme =3D TPM_ALG_NULL;<br>
&gt; -=C2=A0=C2=A0=C2=A0 }<br>
&gt; -=C2=A0 else<br>
&gt; -=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;un=
known SRK algorithm&quot;);<br>
&gt; -<br>
&gt; -=C2=A0 /* Test the parameters before SRK generation */<br>
&gt; -=C2=A0 parms.type =3D srk_type.type;<br>
&gt; -=C2=A0 grub_memcpy (&amp;parms.parameters, &amp;inPublic.publicArea.p=
arameters,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 sizeof (TPMU_PUBLIC_PARMS_t));<br>
&gt; -<br>
&gt; -=C2=A0 rc =3D grub_tpm2_testparms (&amp;parms, NULL);<br>
&gt; -=C2=A0 if (rc !=3D TPM_RC_SUCCESS)<br>
&gt; -=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;un=
supported SRK template<br>
&gt; (TPM2_TestParms: 0x%x)&quot;, rc);<br>
&gt; -<br>
&gt; -=C2=A0 /* Create SRK */<br>
&gt; -=C2=A0 authCommand.sessionHandle =3D TPM_RS_PW;<br>
&gt; -=C2=A0 rc =3D grub_tpm2_createprimary (parent, &amp;authCommand, &amp=
;inSensitive,<br>
&gt; &amp;inPublic,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;outsideInfo, &amp;creationPcr, &a=
mp;tmp_handle,<br>
&gt; &amp;outPublic,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;creationData, &amp;creationHash,<=
br>
&gt; &amp;creationTicket,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;srkName, NULL);<br>
&gt; -=C2=A0 if (rc !=3D TPM_RC_SUCCESS)<br>
&gt; -=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_DEVICE, &quot;coul=
d not create SRK<br>
&gt; (TPM2_CreatePrimary: 0x%x)&quot;, rc);<br>
&gt; -<br>
&gt; -=C2=A0 *srk_handle =3D tmp_handle;<br>
&gt; -<br>
&gt; -=C2=A0 return GRUB_ERR_NONE;<br>
&gt; -}<br>
&gt; -<br>
&gt; -/*<br>
&gt; - * Load the SRK from the persistent handle or create one with a given=
 type<br>
&gt; of<br>
&gt; - * template, and then associate the sealed key with the SRK<br>
&gt; - * Return values:<br>
&gt; - * - GRUB_ERR_NONE: Everything is fine.<br>
&gt; - * - GRUB_ERR_BAD_ARGUMENT: The SRK doesn&#39;t match. Try another on=
e.<br>
&gt; - * - Other: Something went wrong.<br>
&gt; - */<br>
&gt; -static grub_err_t<br>
&gt; -tpm2_protector_srk_load (const grub_srk_type_t srk_type,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const=
 tpm2_sealed_key_t *sealed_key,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const=
 TPM_HANDLE_t parent,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 TPM_H=
ANDLE_t *sealed_handle,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 TPM_H=
ANDLE_t *srk_handle)<br>
&gt; -{<br>
&gt; -=C2=A0 TPMS_AUTH_COMMAND_t authCmd =3D {0};<br>
&gt; -=C2=A0 TPM2B_NAME_t name =3D {0};<br>
&gt; -=C2=A0 TPM_RC_t rc;<br>
&gt; -=C2=A0 grub_err_t err;<br>
&gt; -<br>
&gt; -=C2=A0 if (srk_handle =3D=3D NULL)<br>
&gt; -=C2=A0=C2=A0=C2=A0 return GRUB_ERR_BUG;<br>
&gt; -<br>
&gt; -=C2=A0 if (*srk_handle !=3D 0)<br>
&gt; -=C2=A0=C2=A0=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D tpm2_protector_srk_check (*srk=
_handle);<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return err;<br>
&gt; -=C2=A0=C2=A0=C2=A0 }<br>
&gt; -=C2=A0 else<br>
&gt; -=C2=A0=C2=A0=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D tpm2_protector_srk_get (srk_ty=
pe, parent, srk_handle);<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return err;<br>
&gt; -=C2=A0=C2=A0=C2=A0 }<br>
&gt; -<br>
&gt; -=C2=A0 /* Load the sealed key and associate it with the SRK */<br>
&gt; -=C2=A0 authCmd.sessionHandle =3D TPM_RS_PW;<br>
&gt; -=C2=A0 rc =3D grub_tpm2_load (*srk_handle, &amp;authCmd, &amp;sealed_=
key-&gt;private,<br>
&gt; &amp;sealed_key-&gt;public,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sealed_handle, &a=
mp;name, NULL);<br>
&gt; -=C2=A0 /*<br>
&gt; -=C2=A0=C2=A0 * If TPM2_Load returns (TPM_RC_INTEGRITY | TPM_RC_P | TP=
M_RC_1), then it<br>
&gt; -=C2=A0=C2=A0 * implies the wrong SRK is used.<br>
&gt; -=C2=A0=C2=A0 */<br>
&gt; -=C2=A0 if (rc =3D=3D (TPM_RC_INTEGRITY | TPM_RC_P | TPM_RC_1))<br>
&gt; -=C2=A0=C2=A0=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D grub_error (GRUB_ERR_BAD_ARGUM=
ENT, &quot;SRK not matched&quot;);<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto error;<br>
&gt; -=C2=A0=C2=A0=C2=A0 }<br>
&gt; -=C2=A0 else if (rc !=3D TPM_RC_SUCCESS)<br>
&gt; -=C2=A0=C2=A0=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D grub_error (GRUB_ERR_BAD_DEVIC=
E, &quot;failed to load sealed key<br>
&gt; (TPM2_Load: 0x%x)&quot;, rc);<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto error;<br>
&gt; -=C2=A0=C2=A0=C2=A0 }<br>
&gt; -<br>
&gt; -=C2=A0 return GRUB_ERR_NONE;<br>
&gt; -<br>
&gt; - error:<br>
&gt; -=C2=A0 if (!TPM_HT_IS_PERSISTENT (*srk_handle))<br>
&gt; -=C2=A0=C2=A0=C2=A0 grub_tpm2_flushcontext (*srk_handle);<br>
&gt; -<br>
&gt; -=C2=A0 return err;<br>
&gt; -}<br>
&gt; -<br>
&gt; -static const char *<br>
&gt; -srk_type_to_name (grub_srk_type_t srk_type)<br>
&gt; -{<br>
&gt; -=C2=A0 if (srk_type.type =3D=3D TPM_ALG_ECC &amp;&amp; srk_type.detai=
l.ecc_curve =3D=3D<br>
&gt; TPM_ECC_NIST_P256)<br>
&gt; -=C2=A0=C2=A0=C2=A0 return &quot;ECC_NIST_P256&quot;;<br>
&gt; -=C2=A0 else if (srk_type.type =3D=3D TPM_ALG_RSA &amp;&amp; srk_type.=
detail.rsa_bits =3D=3D<br>
&gt; 2048)<br>
&gt; -=C2=A0=C2=A0=C2=A0 return &quot;RSA2048&quot;;<br>
&gt; -<br>
&gt; -=C2=A0 return &quot;Unknown&quot;;<br>
&gt; -}<br>
&gt; -<br>
&gt; =C2=A0static grub_err_t<br>
&gt; =C2=A0tpm2_protector_load_key (const tpm2_protector_context_t *ctx,<br=
>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 const tpm2_sealed_key_t *sealed_key,<br>
&gt; @@ -577,10 +414,12 @@ tpm2_protector_load_key (const<br>
&gt; tpm2_protector_context_t *ctx,<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .type =3D TPM_ALG_ECC,<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .detail.ecc_curve =3D TPM_ECC_NIS=
T_P256,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .noDA =3D true,<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0 },<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .type =3D TPM_ALG_RSA,<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .detail.rsa_bits =3D 2048,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .noDA =3D true,<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0 },<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .type =3D TPM_ALG_ERROR,<br>
&gt; @@ -1022,6 +861,7 @@ tpm2_protector_key_from_buffer (const<br>
&gt; tpm2_protector_context_t *ctx,<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ctx_w =3D (tpm2=
_protector_context_t *)ctx;<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ctx_w-&gt;srk_t=
ype.type =3D TPM_ALG_RSA;<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ctx_w-&gt;srk_t=
ype.detail.rsa_bits =3D 2048;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ctx_w-&gt;srk_type.n=
oDA =3D true;<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0 }<br>
&gt; =C2=A0=C2=A0 else<br>
&gt; @@ -1289,6 +1129,7 @@ tpm2_protector_check_args (tpm2_protector_contex=
t_t<br>
&gt; *ctx)<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ctx-&gt;srk_type.type =3D TPM_ALG=
_ECC;<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ctx-&gt;srk_type.detail.ecc_curve=
 =3D TPM_ECC_NIST_P256;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ctx-&gt;srk_type.noDA =3D true;<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0 }<br>
&gt; <br>
&gt; =C2=A0=C2=A0 return GRUB_ERR_NONE;<br>
&gt; diff --git a/grub-core/commands/tpm2_key_protector/tpm2_args.h<br>
&gt; b/grub-core/commands/tpm2_key_protector/tpm2_args.h<br>
&gt; index bdbf9f373..805e293f0 100644<br>
&gt; --- a/grub-core/commands/tpm2_key_protector/tpm2_args.h<br>
&gt; +++ b/grub-core/commands/tpm2_key_protector/tpm2_args.h<br>
&gt; @@ -21,18 +21,7 @@<br>
&gt; =C2=A0#define GRUB_TPM2_INTERNAL_ARGS_HEADER 1<br>
&gt; <br>
&gt; =C2=A0#include &lt;grub/err.h&gt;<br>
&gt; -<br>
&gt; -#include &quot;tpm2.h&quot;<br>
&gt; -<br>
&gt; -struct grub_srk_type<br>
&gt; -{<br>
&gt; -=C2=A0 TPMI_ALG_PUBLIC_t type;<br>
&gt; -=C2=A0 union {<br>
&gt; -=C2=A0=C2=A0=C2=A0 TPM_KEY_BITS_t rsa_bits;<br>
&gt; -=C2=A0=C2=A0=C2=A0 TPM_ECC_CURVE_t ecc_curve;<br>
&gt; -=C2=A0 } detail;<br>
&gt; -};<br>
&gt; -typedef struct grub_srk_type grub_srk_type_t;<br>
&gt; +#include &lt;grub/tpm2.h&gt;<br>
&gt; <br>
&gt; =C2=A0extern grub_err_t<br>
&gt; =C2=A0grub_tpm2_protector_parse_pcrs (char *value, grub_uint8_t *pcrs,=
<br>
&gt; grub_uint8_t *pcr_count);<br>
&gt; diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c<br>
&gt; index 8036d76ff..3e0894320 100644<br>
&gt; --- a/grub-core/disk/luks2.c<br>
&gt; +++ b/grub-core/disk/luks2.c<br>
&gt; @@ -28,6 +28,8 @@<br>
&gt; =C2=A0#include &lt;grub/i18n.h&gt;<br>
&gt; =C2=A0#include &lt;grub/safemath.h&gt;<br>
&gt; <br>
&gt; +#include &lt;grub/luks2.h&gt;<br>
&gt; +<br>
&gt; =C2=A0#include &lt;base64.h&gt;<br>
&gt; =C2=A0#include &lt;json.h&gt;<br>
&gt; <br>
&gt; @@ -36,12 +38,8 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt; =C2=A0#define LUKS_MAGIC_1ST &quot;LUKS\xBA\xBE&quot;<br>
&gt; =C2=A0#define LUKS_MAGIC_2ND &quot;SKUL\xBA\xBE&quot;<br>
&gt; <br>
&gt; -enum grub_luks2_kdf_type<br>
&gt; -{<br>
&gt; -=C2=A0 LUKS2_KDF_TYPE_ARGON2I,<br>
&gt; -=C2=A0 LUKS2_KDF_TYPE_PBKDF2<br>
&gt; -};<br>
&gt; -typedef enum grub_luks2_kdf_type grub_luks2_kdf_type_t;<br>
&gt; +/* From tss2_types.h */<br>
&gt; +#define TPM_MAX_PCRS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 24<br>
&gt; <br>
&gt; =C2=A0/* On disk LUKS header */<br>
&gt; =C2=A0struct grub_luks2_header<br>
&gt; @@ -62,69 +60,6 @@ struct grub_luks2_header<br>
&gt; =C2=A0} GRUB_PACKED;<br>
&gt; =C2=A0typedef struct grub_luks2_header grub_luks2_header_t;<br>
&gt; <br>
&gt; -struct grub_luks2_keyslot<br>
&gt; -{<br>
&gt; -=C2=A0 /* The integer key to the associative array of keyslots. */<br=
>
&gt; -=C2=A0 grub_uint64_t idx;<br>
&gt; -=C2=A0 grub_int64_t key_size;<br>
&gt; -=C2=A0 grub_int64_t priority;<br>
&gt; -=C2=A0 struct<br>
&gt; -=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0 const char=C2=A0=C2=A0 *encryption;<br>
&gt; -=C2=A0=C2=A0=C2=A0 grub_uint64_t offset;<br>
&gt; -=C2=A0=C2=A0=C2=A0 grub_uint64_t size;<br>
&gt; -=C2=A0=C2=A0=C2=A0 grub_int64_t=C2=A0 key_size;<br>
&gt; -=C2=A0 } area;<br>
&gt; -=C2=A0 struct<br>
&gt; -=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0 const char=C2=A0 *hash;<br>
&gt; -=C2=A0=C2=A0=C2=A0 grub_int64_t stripes;<br>
&gt; -=C2=A0 } af;<br>
&gt; -=C2=A0 struct<br>
&gt; -=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0 grub_luks2_kdf_type_t type;<br>
&gt; -=C2=A0=C2=A0=C2=A0 const char=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 *salt;<br>
&gt; -=C2=A0=C2=A0=C2=A0 union<br>
&gt; -=C2=A0=C2=A0=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_int64_t time;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_int64_t memory;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_int64_t cpus;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 } argon2i;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char=C2=A0=C2=A0 *hash;<br=
>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_int64_t iterations;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 } pbkdf2;<br>
&gt; -=C2=A0=C2=A0=C2=A0 } u;<br>
&gt; -=C2=A0 } kdf;<br>
&gt; -};<br>
&gt; -typedef struct grub_luks2_keyslot grub_luks2_keyslot_t;<br>
&gt; -<br>
&gt; -struct grub_luks2_segment<br>
&gt; -{<br>
&gt; -=C2=A0 grub_uint64_t idx;<br>
&gt; -=C2=A0 grub_uint64_t offset;<br>
&gt; -=C2=A0 const char=C2=A0=C2=A0 *size;<br>
&gt; -=C2=A0 const char=C2=A0=C2=A0 *encryption;<br>
&gt; -=C2=A0 grub_int64_t sector_size;<br>
&gt; -};<br>
&gt; -typedef struct grub_luks2_segment grub_luks2_segment_t;<br>
&gt; -<br>
&gt; -struct grub_luks2_digest<br>
&gt; -{<br>
&gt; -=C2=A0 grub_uint64_t idx;<br>
&gt; -=C2=A0 /* Both keyslots and segments are interpreted as bitfields her=
e */<br>
&gt; -=C2=A0 grub_uint64_t=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 keyslo=
ts;<br>
&gt; -=C2=A0 grub_uint64_t=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 segmen=
ts;<br>
&gt; -=C2=A0 const char=C2=A0=C2=A0 *salt;<br>
&gt; -=C2=A0 const char=C2=A0=C2=A0 *digest;<br>
&gt; -=C2=A0 const char=C2=A0=C2=A0 *hash;<br>
&gt; -=C2=A0 grub_int64_t iterations;<br>
&gt; -};<br>
&gt; -typedef struct grub_luks2_digest grub_luks2_digest_t;<br>
&gt; -<br>
&gt; =C2=A0gcry_err_code_t AF_merge (const gcry_md_spec_t * hash, grub_uint=
8_t * src,<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 grub_uint8_t * dst, grub_size_t blocksize,<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 grub_size_t blocknumbers);<br>
&gt; @@ -258,11 +193,78 @@ luks2_parse_digest (grub_luks2_digest_t *out, co=
nst<br>
&gt; grub_json_t *digest)<br>
&gt; =C2=A0=C2=A0 return GRUB_ERR_NONE;<br>
&gt; =C2=A0}<br>
&gt; <br>
&gt; +static grub_err_t<br>
&gt; +luks2_parse_token (grub_luks2_token_t *out, const grub_json_t *token)=
<br>
&gt; +{<br>
&gt; +=C2=A0 grub_json_t keyslots, pcrs, o;<br>
&gt; +=C2=A0 grub_size_t i, size;<br>
&gt; +=C2=A0 grub_uint64_t bit;<br>
&gt; +=C2=A0 const char *type;<br>
&gt; +=C2=A0 const char *pcr_bank;<br>
&gt; +=C2=A0 const char *alg;<br>
&gt; +<br>
&gt; +=C2=A0 if (grub_json_getstring (&amp;type, token, &quot;type&quot;))<=
br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;In=
valid digest type&quot;);<br>
&gt; +=C2=A0 else if (grub_strcmp (type, &quot;systemd-tpm2&quot;))<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;Un=
supported digest type %s&quot;,<br>
&gt; type);<br>
&gt; +=C2=A0 out-&gt;type =3D LUKS2_TOKEN_TYPE_SYSTEMD_TPM2;<br>
&gt; +<br>
&gt; +=C2=A0 if (grub_json_getvalue (&amp;keyslots, token, &quot;keyslots&q=
uot;) ||<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_json_getvalue (&amp;pcrs, token, =
&quot;tpm2-pcrs&quot;) ||<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_json_getstring (&amp;pcr_bank, to=
ken, &quot;tpm2-pcr-bank&quot;) ||<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_json_getstring (&amp;alg, token, =
&quot;tpm2-primary-alg&quot;) ||<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_json_getstring (&amp;out-&gt;u.sy=
stemd_tpm2.base64_blob, token,<br>
&gt; &quot;tpm2-blob&quot;) ||<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_json_getstring (&amp;out-&gt;u.sy=
stemd_tpm2.hex_policy_hash, token,<br>
&gt; &quot;tpm2-policy-hash&quot;))<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;Mi=
ssing token parameters&quot;);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (grub_json_getsize (&amp;size, &amp;pcrs))<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;to=
ken references no pcrs&quot;);<br>
&gt; +<br>
&gt; +=C2=A0 out-&gt;u.systemd_tpm2.pcr_mask =3D 0;<br>
&gt; +=C2=A0 for (i =3D 0; i &lt; size; i++)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (grub_json_getchild (&amp;o, &amp;p=
crs, i) ||<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_json_getu=
int64 (&amp;bit, &amp;o, NULL) || bit &gt;=3D TPM_MAX_PCRS)<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ER=
R_BAD_ARGUMENT, &quot;Invalid pcr&quot;);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 out-&gt;u.systemd_tpm2.pcr_mask |=3D (=
1 &lt;&lt; bit);<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (grub_strcmp (pcr_bank, &quot;sha256&quot;) =3D=3D 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0 out-&gt;u.systemd_tpm2.pcr_bank =3D<br>
&gt; LUKS2_TOKEN_SYSTEMD_TPM2_PCR_BANK_TYPE_SHA256;<br>
&gt; +=C2=A0 else if (grub_strcmp (pcr_bank, &quot;sha1&quot;) =3D=3D 0)<br=
>
&gt; +=C2=A0=C2=A0=C2=A0 out-&gt;u.systemd_tpm2.pcr_bank =3D<br>
&gt; LUKS2_TOKEN_SYSTEMD_TPM2_PCR_BANK_TYPE_SHA1;<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;Un=
supported pcr-bank type<br>
&gt; %s&quot;, pcr_bank);<br>
&gt; +<br>
&gt; +=C2=A0 if (grub_strcmp (alg, &quot;ecc&quot;) =3D=3D 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0 out-&gt;u.systemd_tpm2.primary_alg =3D<br>
&gt; LUKS2_TOKEN_SYSTEMD_TPM2_ALGO_TYPE_ECC;<br>
&gt; +=C2=A0 else if (grub_strcmp (alg, &quot;rsa&quot;) =3D=3D 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0 out-&gt;u.systemd_tpm2.primary_alg =3D<br>
&gt; LUKS2_TOKEN_SYSTEMD_TPM2_ALGO_TYPE_RSA;<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;Un=
supported algo type %s&quot;,<br>
&gt; alg);<br>
&gt; +<br>
&gt; +=C2=A0 if (grub_json_getsize (&amp;size, &amp;keyslots))<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;to=
ken references no<br>
&gt; keyslots&quot;);<br>
&gt; +<br>
&gt; +=C2=A0 out-&gt;keyslots =3D 0;<br>
&gt; +=C2=A0 for (i =3D 0; i &lt; size; i++)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (grub_json_getchild (&amp;o, &amp;k=
eyslots, i) ||<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 grub_json_getuint64 (&amp;bit, &amp;o, NULL))<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;Invalid keyslot&quot;);=
<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 out-&gt;keyslots |=3D (1 &lt;&lt; bit)=
;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 return GRUB_ERR_NONE;<br>
&gt; +}<br>
&gt; +<br>
&gt; =C2=A0static grub_err_t<br>
&gt; =C2=A0luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks2_digest_t =
*d,<br>
&gt; grub_luks2_segment_t *s,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const grub_json_t *root, grub_size_t keys=
lot_json_idx)<br>
&gt; +=C2=A0 grub_luks2_token_t *t, const grub_json_t *root, grub_size_t<br=
>
&gt; keyslot_json_idx)<br>
&gt; =C2=A0{<br>
&gt; -=C2=A0 grub_json_t keyslots, keyslot, digests, digest, segments, segm=
ent;<br>
&gt; +=C2=A0 grub_json_t keyslots, keyslot, digests, digest, segments, segm=
ent,<br>
&gt; tokens, token;<br>
&gt; =C2=A0=C2=A0 grub_size_t json_idx, size;<br>
&gt; <br>
&gt; =C2=A0=C2=A0 /* Get nth keyslot */<br>
&gt; @@ -309,6 +311,27 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k,<br>
&gt; grub_luks2_digest_t *d, grub_luks2_s<br>
&gt; =C2=A0=C2=A0 if (json_idx =3D=3D size)<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_FILE_NOT_FOUND, &=
quot;No segment for digest \&quot;%&quot;<br>
&gt; PRIuGRUB_UINT64_T &quot;\&quot;&quot;, d-&gt;idx);<br>
&gt; <br>
&gt; +=C2=A0 if (t =3D=3D NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return GRUB_ERR_NONE;<br>
&gt; +<br>
&gt; +=C2=A0=C2=A0=C2=A0 /* Get token that matches the keyslot. */<br>
&gt; +=C2=A0 if (grub_json_getvalue (&amp;tokens, root, &quot;tokens&quot;)=
 ||<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_json_getsize (&amp;size, &amp;tok=
ens))<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;Co=
uld not get tokens&quot;);<br>
&gt; +=C2=A0 for (json_idx =3D 0; json_idx &lt; size; json_idx++)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (grub_json_getchild (&amp;token, &a=
mp;tokens, json_idx) ||<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_json_getuint64 =
(&amp;t-&gt;idx, &amp;token, NULL) ||<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_json_getchild (=
&amp;token, &amp;token, 0) ||<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 luks2_parse_token (t=
, &amp;token))<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_=
ARGUMENT, &quot;Could not parse token<br>
&gt; index %&quot; PRIuGRUB_SIZE, json_idx);<br>
&gt; +<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if ((t-&gt;keyslots &amp; (1 &lt;&lt; =
k-&gt;idx)))<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 break;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +=C2=A0 if (json_idx =3D=3D size)<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_FILE_NOT_F=
OUND, &quot;No token for keyslot<br>
&gt; \&quot;%&quot; PRIuGRUB_UINT64_T &quot;\&quot;&quot;, k-&gt;idx);<br>
&gt; +<br>
&gt; =C2=A0=C2=A0 return GRUB_ERR_NONE;<br>
&gt; =C2=A0}<br>
&gt; <br>
&gt; @@ -555,6 +578,91 @@ luks2_decrypt_key (grub_uint8_t *out_key,<br>
&gt; =C2=A0=C2=A0 return ret;<br>
&gt; =C2=A0}<br>
&gt; <br>
&gt; +extern grub_err_t<br>
&gt; +luks2_iterate_keyslot(grub_disk_t source, grub_uint32_t flags,<br>
&gt; luks2_iterate_fct_t fct)<br>
&gt; +{<br>
&gt; +=C2=A0 char *json_header =3D NULL, *ptr;<br>
&gt; +=C2=A0 grub_size_t json_idx, size;<br>
&gt; +=C2=A0 grub_luks2_header_t header;<br>
&gt; +=C2=A0 grub_luks2_keyslot_t keyslot;<br>
&gt; +=C2=A0 grub_luks2_digest_t digest;<br>
&gt; +=C2=A0 grub_luks2_segment_t segment;<br>
&gt; +=C2=A0 grub_luks2_token_t token;<br>
&gt; +=C2=A0 grub_json_t *json =3D NULL, keyslots;<br>
&gt; +=C2=A0 grub_err_t ret;<br>
&gt; +=C2=A0 grub_size_t sz;<br>
&gt; +<br>
&gt; +=C2=A0 ret =3D luks2_read_header (source, &amp;header);<br>
&gt; +=C2=A0 if (ret)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return ret;<br>
&gt; +<br>
&gt; +=C2=A0 if (grub_sub (grub_be_to_cpu64 (header.hdr_size), sizeof (head=
er), &amp;sz))<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_OUT_OF_RANGE, &quot;un=
derflow detected while<br>
&gt; calculating json header size&quot;);<br>
&gt; +<br>
&gt; +=C2=A0 json_header =3D grub_zalloc (sz);<br>
&gt; +=C2=A0 if (!json_header)<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return GRUB_ERR_OUT_OF_MEMORY;<br>
&gt; +<br>
&gt; +=C2=A0 /* Read the JSON area. */<br>
&gt; +=C2=A0 ret =3D grub_disk_read (source, 0, grub_be_to_cpu64 (header.hd=
r_offset) +<br>
&gt; sizeof (header),<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_be_to_=
cpu64 (header.hdr_size) - sizeof<br>
&gt; (header), json_header);<br>
&gt; +=C2=A0 if (ret)<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto err;<br>
&gt; +<br>
&gt; +=C2=A0 ptr =3D grub_memchr (json_header, 0, grub_be_to_cpu64 (header.=
hdr_size) -<br>
&gt; sizeof (header));<br>
&gt; +=C2=A0 if (!ptr)<br>
&gt; +=C2=A0=C2=A0=C2=A0 goto err;<br>
&gt; +<br>
&gt; +=C2=A0 ret =3D grub_json_parse (&amp;json, json_header, grub_be_to_cp=
u64<br>
&gt; (header.hdr_size));<br>
&gt; +=C2=A0 if (ret)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D grub_error (GRUB_ERR_BAD_ARGUM=
ENT, &quot;Invalid LUKS2 JSON<br>
&gt; header&quot;);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto err;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (grub_json_getvalue (&amp;keyslots, json, &quot;keyslots&qu=
ot;) ||<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_json_getsize (&amp;size, &amp;key=
slots))<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D grub_error (GRUB_ERR_BAD_ARGUM=
ENT, &quot;Could not get keyslots&quot;);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto err;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (grub_disk_native_sectors (source) =3D=3D GRUB_DISK_SIZE_UN=
KNOWN)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* FIXME: Allow use of source disk, an=
d maybe cause errors in read.<br>
&gt; */<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_dprintf (&quot;luks2&quot;, &quot=
;Source disk %s has an unknown size, &quot;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 &quot;conservatively returning error\n&quot;,<br>
&gt; source-&gt;name);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D grub_error (GRUB_ERR_BUG, &quo=
t;Unknown size of luks2 source<br>
&gt; device&quot;);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto err;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 /* Try all keyslot */<br>
&gt; +=C2=A0 for (json_idx =3D 0; json_idx &lt; size; json_idx++)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D luks2_get_keyslot (&amp;keyslo=
t, &amp;digest, &amp;segment, (flags &amp;<br>
&gt; LUKS2_ITERATE_FLAGS_WITH_TOKEN) ? &amp;token: NULL, json, json_idx);<b=
r>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (ret)<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * luks2_get_ke=
yslot() can fail for a variety of reasons that do<br>
&gt; not<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * necessarily =
mean the next keyslot should not be tried (e.g. a<br>
&gt; new<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * kdf type). S=
o always try the next slot.<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_dprintf (&quot;=
luks2&quot;, &quot;Failed to get keyslot %&quot; PRIuGRUB_UINT64_T<br>
&gt; &quot;\n&quot;, keyslot.idx);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 continue;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (grub_errno !=3D GRUB_ERR_NONE)<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_dprintf (&quot;=
luks2&quot;, &quot;Ignoring unhandled error %d from<br>
&gt; luks2_get_keyslot\n&quot;, grub_errno);<br>
&gt; +<br>
&gt; +<br>
&gt; +=C2=A0=C2=A0=C2=A0 fct(&amp;keyslot, &amp;digest, &amp;segment, (flag=
s &amp;<br>
&gt; LUKS2_ITERATE_FLAGS_WITH_TOKEN) ? &amp;token: NULL);<br>
&gt; +=C2=A0 }<br>
&gt; +err:<br>
&gt; +=C2=A0 grub_free (json_header);<br>
&gt; +=C2=A0 grub_json_free (json);<br>
&gt; +=C2=A0 return ret;<br>
&gt; +}<br>
&gt; +<br>
&gt; =C2=A0static grub_err_t<br>
&gt; =C2=A0luks2_recover_key (grub_disk_t source,<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_cryptodisk_t crypt,<br>
&gt; @@ -626,7 +734,7 @@ luks2_recover_key (grub_disk_t source,<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 typeof (source-&gt;total_sectors)=
 max_crypt_sectors =3D 0;<br>
&gt; <br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D luks2_get_keyslot (&amp;keyslo=
t, &amp;digest, &amp;segment, json,<br>
&gt; json_idx);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D luks2_get_keyslot (&amp;keyslo=
t, &amp;digest, &amp;segment, NULL, json,<br>
&gt; json_idx);<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (ret)<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*<br>
&gt; diff --git a/grub-core/lib/base64.c b/grub-core/lib/base64.c<br>
&gt; new file mode 100644<br>
&gt; index 000000000..b12668fad<br>
&gt; --- /dev/null<br>
&gt; +++ b/grub-core/lib/base64.c<br>
&gt; @@ -0,0 +1,21 @@<br>
&gt; +/*<br>
&gt; + *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
&gt; + *=C2=A0 Copyright (C) 2024 Free Software Foundation, Inc.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is free software: you can redistribute it and/or modify=
<br>
&gt; + *=C2=A0 it under the terms of the GNU General Public License as publ=
ished by<br>
&gt; + *=C2=A0 the Free Software Foundation, either version 3 of the Licens=
e, or<br>
&gt; + *=C2=A0 (at your option) any later version.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
&gt; + *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty =
of<br>
&gt; + *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 S=
ee the<br>
&gt; + *=C2=A0 GNU General Public License for more details.<br>
&gt; + *<br>
&gt; + *=C2=A0 You should have received a copy of the GNU General Public Li=
cense<br>
&gt; + *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www=
.gnu.org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://=
www.gnu.org/licenses/</a>&gt;.<br>
&gt; + */<br>
&gt; +<br>
&gt; +#include &lt;grub/dl.h&gt;<br>
&gt; +<br>
&gt; +GRUB_MOD_LICENSE (&quot;GPLv2+&quot;);<br>
&gt; \ No newline at end of file<br>
&gt; diff --git a/grub-core/lib/tpm2srk.c b/grub-core/lib/tpm2srk.c<br>
&gt; new file mode 100644<br>
&gt; index 000000000..3c1e4f7dc<br>
&gt; --- /dev/null<br>
&gt; +++ b/grub-core/lib/tpm2srk.c<br>
&gt; @@ -0,0 +1,191 @@<br>
&gt; +/*<br>
&gt; + *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
&gt; + *=C2=A0 Copyright (C) 2022 Microsoft Corporation<br>
&gt; + *=C2=A0 Copyright (C) 2024 Free Software Foundation, Inc.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is free software: you can redistribute it and/or modify=
<br>
&gt; + *=C2=A0 it under the terms of the GNU General Public License as publ=
ished by<br>
&gt; + *=C2=A0 the Free Software Foundation, either version 3 of the Licens=
e, or<br>
&gt; + *=C2=A0 (at your option) any later version.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
&gt; + *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty =
of<br>
&gt; + *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 S=
ee the<br>
&gt; + *=C2=A0 GNU General Public License for more details.<br>
&gt; + *<br>
&gt; + *=C2=A0 You should have received a copy of the GNU General Public Li=
cense<br>
&gt; + *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www=
.gnu.org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://=
www.gnu.org/licenses/</a>&gt;.<br>
&gt; + */<br>
&gt; +<br>
&gt; +#include &lt;grub/tpm2srk.h&gt;<br>
&gt; +<br>
&gt; +#include &lt;grub/dl.h&gt;<br>
&gt; +#include &lt;grub/misc.h&gt;<br>
&gt; +#include &lt;grub/types.h&gt;<br>
&gt; +#include &lt;stddef.h&gt;<br>
&gt; +<br>
&gt; +GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt; +<br>
&gt; +/* Check if the SRK exists in the specified handle */<br>
&gt; +grub_err_t<br>
&gt; +tpm2_protector_srk_check (const TPM_HANDLE_t srk_handle)<br>
&gt; +{<br>
&gt; +=C2=A0 TPM_RC_t rc;<br>
&gt; +=C2=A0 TPM2B_PUBLIC_t public;<br>
&gt; +<br>
&gt; +=C2=A0 /* Find SRK */<br>
&gt; +=C2=A0 rc =3D grub_tpm2_readpublic (srk_handle, NULL, &amp;public);<b=
r>
&gt; +=C2=A0 if (rc =3D=3D TPM_RC_SUCCESS)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return GRUB_ERR_NONE;<br>
&gt; +<br>
&gt; +=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;failed to retr=
ieve SRK from<br>
&gt; 0x%x (TPM2_ReadPublic: 0x%x)&quot;, srk_handle, rc);<br>
&gt; +}<br>
&gt; +<br>
&gt; +/* Get the SRK with the template */<br>
&gt; +grub_err_t<br>
&gt; +tpm2_protector_srk_get (const grub_srk_type_t srk_type,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const TPM_H=
ANDLE_t parent,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 TPM_HANDLE_=
t *srk_handle)<br>
&gt; +{<br>
&gt; +=C2=A0 TPM_RC_t rc;<br>
&gt; +=C2=A0 TPMT_PUBLIC_PARMS_t parms =3D {0};<br>
&gt; +=C2=A0 TPMS_AUTH_COMMAND_t authCommand =3D {0};<br>
&gt; +=C2=A0 TPM2B_SENSITIVE_CREATE_t inSensitive =3D {0};<br>
&gt; +=C2=A0 TPM2B_PUBLIC_t inPublic =3D {0};<br>
&gt; +=C2=A0 TPM2B_DATA_t outsideInfo =3D {0};<br>
&gt; +=C2=A0 TPML_PCR_SELECTION_t creationPcr =3D {0};<br>
&gt; +=C2=A0 TPM2B_PUBLIC_t outPublic =3D {0};<br>
&gt; +=C2=A0 TPM2B_CREATION_DATA_t creationData =3D {0};<br>
&gt; +=C2=A0 TPM2B_DIGEST_t creationHash =3D {0};<br>
&gt; +=C2=A0 TPMT_TK_CREATION_t creationTicket =3D {0};<br>
&gt; +=C2=A0 TPM2B_NAME_t srkName =3D {0};<br>
&gt; +=C2=A0 TPM_HANDLE_t tmp_handle =3D 0;<br>
&gt; +<br>
&gt; +=C2=A0 inPublic.publicArea.type =3D srk_type.type;<br>
&gt; +=C2=A0 inPublic.publicArea.nameAlg =3D TPM_ALG_SHA256;<br>
&gt; +=C2=A0 inPublic.publicArea.objectAttributes.restricted =3D 1;<br>
&gt; +=C2=A0 inPublic.publicArea.objectAttributes.userWithAuth =3D 1;<br>
&gt; +=C2=A0 inPublic.publicArea.objectAttributes.decrypt =3D 1;<br>
&gt; +=C2=A0 inPublic.publicArea.objectAttributes.fixedTPM =3D 1;<br>
&gt; +=C2=A0 inPublic.publicArea.objectAttributes.fixedParent =3D 1;<br>
&gt; +=C2=A0 inPublic.publicArea.objectAttributes.sensitiveDataOrigin =3D 1=
;<br>
&gt; +=C2=A0 inPublic.publicArea.objectAttributes.noDA =3D srk_type.noDA;<b=
r>
&gt; +<br>
&gt; +=C2=A0 if (srk_type.type =3D=3D TPM_ALG_RSA)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.symmetric.algorithm =3D<br>
&gt; TPM_ALG_AES;<br>
&gt; + inPublic.publicArea.parameters.rsaDetail.symmetric.keyBits.aes =3D 1=
28;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.symmetric.mode.aes =3D<br>
&gt; TPM_ALG_CFB;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.scheme.scheme =3D<br>
&gt; TPM_ALG_NULL;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.keyBits =3D<br>
&gt; srk_type.detail.rsa_bits;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.exponent =3D 0;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +=C2=A0 else if (srk_type.type =3D=3D TPM_ALG_ECC)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.symmetric.algorithm =3D<br>
&gt; TPM_ALG_AES;<br>
&gt; + inPublic.publicArea.parameters.eccDetail.symmetric.keyBits.aes =3D 1=
28;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.symmetric.mode.aes =3D<br>
&gt; TPM_ALG_CFB;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.scheme.scheme =3D<br>
&gt; TPM_ALG_NULL;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.curveID =3D<br>
&gt; srk_type.detail.ecc_curve;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.kdf.scheme =3D TPM_ALG_NULL;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;un=
known SRK algorithm&quot;);<br>
&gt; +<br>
&gt; +=C2=A0 /* Test the parameters before SRK generation */<br>
&gt; +=C2=A0 parms.type =3D srk_type.type;<br>
&gt; +=C2=A0 grub_memcpy (&amp;parms.parameters, &amp;inPublic.publicArea.p=
arameters,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 sizeof (TPMU_PUBLIC_PARMS_t));<br>
&gt; +<br>
&gt; +=C2=A0 rc =3D grub_tpm2_testparms (&amp;parms, NULL);<br>
&gt; +=C2=A0 if (rc !=3D TPM_RC_SUCCESS)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;un=
supported SRK template<br>
&gt; (TPM2_TestParms: 0x%x)&quot;, rc);<br>
&gt; +<br>
&gt; +=C2=A0 /* Create SRK */<br>
&gt; +=C2=A0 authCommand.sessionHandle =3D TPM_RS_PW;<br>
&gt; +=C2=A0 rc =3D grub_tpm2_createprimary (parent, &amp;authCommand, &amp=
;inSensitive,<br>
&gt; &amp;inPublic,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;outsideInfo, &amp;creationPcr, &a=
mp;tmp_handle,<br>
&gt; &amp;outPublic,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;creationData, &amp;creationHash,<=
br>
&gt; &amp;creationTicket,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;srkName, NULL);<br>
&gt; +=C2=A0 if (rc !=3D TPM_RC_SUCCESS)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_BAD_DEVICE, &quot;coul=
d not create SRK<br>
&gt; (TPM2_CreatePrimary: 0x%x)&quot;, rc);<br>
&gt; +<br>
&gt; +=C2=A0 *srk_handle =3D tmp_handle;<br>
&gt; +<br>
&gt; +=C2=A0 return GRUB_ERR_NONE;<br>
&gt; +}<br>
&gt; +<br>
&gt; +/*<br>
&gt; + * Load the SRK from the persistent handle or create one with a given=
 type<br>
&gt; of<br>
&gt; + * template, and then associate the sealed key with the SRK<br>
&gt; + * Return values:<br>
&gt; + * - GRUB_ERR_NONE: Everything is fine.<br>
&gt; + * - GRUB_ERR_BAD_ARGUMENT: The SRK doesn&#39;t match. Try another on=
e.<br>
&gt; + * - Other: Something went wrong.<br>
&gt; + */<br>
&gt; +grub_err_t<br>
&gt; +tpm2_protector_srk_load (const grub_srk_type_t srk_type,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const=
 tpm2_sealed_key_t *sealed_key,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const=
 TPM_HANDLE_t parent,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 TPM_H=
ANDLE_t *sealed_handle,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 TPM_H=
ANDLE_t *srk_handle)<br>
&gt; +{<br>
&gt; +=C2=A0 TPMS_AUTH_COMMAND_t authCmd =3D {0};<br>
&gt; +=C2=A0 TPM2B_NAME_t name =3D {0};<br>
&gt; +=C2=A0 TPM_RC_t rc;<br>
&gt; +=C2=A0 grub_err_t err;<br>
&gt; +<br>
&gt; +=C2=A0 if (srk_handle =3D=3D NULL)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return GRUB_ERR_BUG;<br>
&gt; +<br>
&gt; +=C2=A0 if (*srk_handle !=3D 0)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D tpm2_protector_srk_check (*srk=
_handle);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return err;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D tpm2_protector_srk_get (srk_ty=
pe, parent, srk_handle);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return err;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 /* Load the sealed key and associate it with the SRK */<br>
&gt; +=C2=A0 authCmd.sessionHandle =3D TPM_RS_PW;<br>
&gt; +=C2=A0 rc =3D grub_tpm2_load (*srk_handle, &amp;authCmd, &amp;sealed_=
key-&gt;private,<br>
&gt; &amp;sealed_key-&gt;public,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sealed_handle, &a=
mp;name, NULL);<br>
&gt; +=C2=A0 /*<br>
&gt; +=C2=A0=C2=A0 * If TPM2_Load returns (TPM_RC_INTEGRITY | TPM_RC_P | TP=
M_RC_1), then it<br>
&gt; +=C2=A0=C2=A0 * implies the wrong SRK is used.<br>
&gt; +=C2=A0=C2=A0 */<br>
&gt; +=C2=A0 if (rc =3D=3D (TPM_RC_INTEGRITY | TPM_RC_P | TPM_RC_1))<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D grub_error (GRUB_ERR_BAD_ARGUM=
ENT, &quot;SRK not matched&quot;);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto error;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +=C2=A0 else if (rc !=3D TPM_RC_SUCCESS)<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D grub_error (GRUB_ERR_BAD_DEVIC=
E, &quot;failed to load sealed key<br>
&gt; (TPM2_Load: 0x%x)&quot;, rc);<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto error;<br>
&gt; +=C2=A0=C2=A0=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 return GRUB_ERR_NONE;<br>
&gt; +<br>
&gt; + error:<br>
&gt; +=C2=A0 if (!TPM_HT_IS_PERSISTENT (*srk_handle))<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_tpm2_flushcontext (*srk_handle);<br>
&gt; +<br>
&gt; +=C2=A0 return err;<br>
&gt; +}<br>
&gt; +<br>
&gt; +const char *<br>
&gt; +srk_type_to_name (grub_srk_type_t srk_type)<br>
&gt; +{<br>
&gt; +=C2=A0 if (srk_type.type =3D=3D TPM_ALG_ECC &amp;&amp; srk_type.detai=
l.ecc_curve =3D=3D<br>
&gt; TPM_ECC_NIST_P256)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return &quot;ECC_NIST_P256&quot;;<br>
&gt; +=C2=A0 else if (srk_type.type =3D=3D TPM_ALG_RSA &amp;&amp; srk_type.=
detail.rsa_bits =3D=3D<br>
&gt; 2048)<br>
&gt; +=C2=A0=C2=A0=C2=A0 return &quot;RSA2048&quot;;<br>
&gt; +<br>
&gt; +=C2=A0 return &quot;Unknown&quot;;<br>
&gt; +}<br>
&gt; \ No newline at end of file<br>
&gt; diff --git a/include/grub/luks2.h b/include/grub/luks2.h<br>
&gt; new file mode 100644<br>
&gt; index 000000000..494307398<br>
&gt; --- /dev/null<br>
&gt; +++ b/include/grub/luks2.h<br>
&gt; @@ -0,0 +1,148 @@<br>
&gt; +/* luks2.h - On disk structures for LUKS2. */<br>
&gt; +/*<br>
&gt; + *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
&gt; + *=C2=A0 Copyright (C) 2006,2007=C2=A0 Free Software Foundation, Inc.=
<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is free software: you can redistribute it and/or modify=
<br>
&gt; + *=C2=A0 it under the terms of the GNU General Public License as publ=
ished by<br>
&gt; + *=C2=A0 the Free Software Foundation, either version 3 of the Licens=
e, or<br>
&gt; + *=C2=A0 (at your option) any later version.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
&gt; + *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty =
of<br>
&gt; + *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 S=
ee the<br>
&gt; + *=C2=A0 GNU General Public License for more details.<br>
&gt; + *<br>
&gt; + *=C2=A0 You should have received a copy of the GNU General Public Li=
cense<br>
&gt; + *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www=
.gnu.org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://=
www.gnu.org/licenses/</a>&gt;.<br>
&gt; + */<br>
&gt; +<br>
&gt; +#ifndef GRUB_LUKS2_H<br>
&gt; +#define GRUB_LUKS2_H=C2=A0=C2=A0 1<br>
&gt; +<br>
&gt; +#include &lt;grub/disk.h&gt;<br>
&gt; +#include &lt;grub/err.h&gt;<br>
&gt; +<br>
&gt; +enum grub_luks2_kdf_type<br>
&gt; +{<br>
&gt; +=C2=A0 LUKS2_KDF_TYPE_ARGON2I,<br>
&gt; +=C2=A0 LUKS2_KDF_TYPE_PBKDF2<br>
&gt; +};<br>
&gt; +typedef enum grub_luks2_kdf_type grub_luks2_kdf_type_t;<br>
&gt; +<br>
&gt; +struct grub_luks2_keyslot<br>
&gt; +{<br>
&gt; +=C2=A0 /* The integer key to the associative array of keyslots. */<br=
>
&gt; +=C2=A0 grub_uint64_t idx;<br>
&gt; +=C2=A0 grub_int64_t key_size;<br>
&gt; +=C2=A0 grub_int64_t priority;<br>
&gt; +=C2=A0 struct<br>
&gt; +=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0 const char=C2=A0=C2=A0 *encryption;<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_uint64_t offset;<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_uint64_t size;<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_int64_t=C2=A0 key_size;<br>
&gt; +=C2=A0 } area;<br>
&gt; +=C2=A0 struct<br>
&gt; +=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0 const char=C2=A0 *hash;<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_int64_t stripes;<br>
&gt; +=C2=A0 } af;<br>
&gt; +=C2=A0 struct<br>
&gt; +=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0 grub_luks2_kdf_type_t type;<br>
&gt; +=C2=A0=C2=A0=C2=A0 const char=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 *salt;<br>
&gt; +=C2=A0=C2=A0=C2=A0 union<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_int64_t time;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_int64_t memory;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_int64_t cpus;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 } argon2i;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char=C2=A0=C2=A0 *hash;<br=
>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_int64_t iterations;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 } pbkdf2;<br>
&gt; +=C2=A0=C2=A0=C2=A0 } u;<br>
&gt; +=C2=A0 } kdf;<br>
&gt; +};<br>
&gt; +typedef struct grub_luks2_keyslot grub_luks2_keyslot_t;<br>
&gt; +<br>
&gt; +struct grub_luks2_segment<br>
&gt; +{<br>
&gt; +=C2=A0 grub_uint64_t idx;<br>
&gt; +=C2=A0 grub_uint64_t offset;<br>
&gt; +=C2=A0 const char=C2=A0=C2=A0 *size;<br>
&gt; +=C2=A0 const char=C2=A0=C2=A0 *encryption;<br>
&gt; +=C2=A0 grub_int64_t sector_size;<br>
&gt; +};<br>
&gt; +typedef struct grub_luks2_segment grub_luks2_segment_t;<br>
&gt; +<br>
&gt; +struct grub_luks2_digest<br>
&gt; +{<br>
&gt; +=C2=A0 grub_uint64_t idx;<br>
&gt; +=C2=A0 /* Both keyslots and segments are interpreted as bitfields her=
e */<br>
&gt; +=C2=A0 grub_uint64_t=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 keyslo=
ts;<br>
&gt; +=C2=A0 grub_uint64_t=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 segmen=
ts;<br>
&gt; +=C2=A0 const char=C2=A0=C2=A0 *salt;<br>
&gt; +=C2=A0 const char=C2=A0=C2=A0 *digest;<br>
&gt; +=C2=A0 const char=C2=A0=C2=A0 *hash;<br>
&gt; +=C2=A0 grub_int64_t iterations;<br>
&gt; +};<br>
&gt; +typedef struct grub_luks2_digest grub_luks2_digest_t;<br>
&gt; +<br>
&gt; +<br>
&gt; +enum grub_luks2_token_type<br>
&gt; +{<br>
&gt; +=C2=A0 LUKS2_TOKEN_TYPE_NONE,<br>
&gt; +=C2=A0 LUKS2_TOKEN_TYPE_SYSTEMD_TPM2<br>
&gt; +};<br>
&gt; +<br>
&gt; +typedef enum grub_luks2_token_type grub_luks2_token_type_t;<br>
&gt; +<br>
&gt; +enum grub_luks2_token_systemd_tpm2_algo_type<br>
&gt; +{<br>
&gt; +=C2=A0 LUKS2_TOKEN_SYSTEMD_TPM2_ALGO_TYPE_ECC,<br>
&gt; +=C2=A0 LUKS2_TOKEN_SYSTEMD_TPM2_ALGO_TYPE_RSA<br>
&gt; +};<br>
&gt; +<br>
&gt; +typedef enum grub_luks2_token_systemd_tpm2_algo_type<br>
&gt; grub_luks2_token_systemd_tpm2_algo_type_t;<br>
&gt; +<br>
&gt; +enum grub_luks2_token_systemd_tpm2_pcr_bank_type<br>
&gt; +{<br>
&gt; +=C2=A0 LUKS2_TOKEN_SYSTEMD_TPM2_PCR_BANK_TYPE_SHA256,<br>
&gt; +=C2=A0 LUKS2_TOKEN_SYSTEMD_TPM2_PCR_BANK_TYPE_SHA1<br>
&gt; +};<br>
&gt; +<br>
&gt; +typedef enum grub_luks2_token_systemd_tpm2_pcr_bank_type<br>
&gt; grub_luks2_token_systemd_tpm2_pcr_bank_type_t;<br>
&gt; +<br>
&gt; +struct grub_luks2_token<br>
&gt; +{<br>
&gt; +=C2=A0 grub_uint64_t idx;<br>
&gt; +=C2=A0 grub_luks2_token_type_t type;<br>
&gt; +=C2=A0 grub_uint64_t=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 keyslo=
ts;<br>
&gt; +=C2=A0 union<br>
&gt; +=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0 struct<br>
&gt; +=C2=A0=C2=A0=C2=A0 {<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_uint32_t pcr_mask;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_luks2_token_systemd_tpm2_pcr_bank=
_type_t pcr_bank;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_luks2_token_systemd_tpm2_algo_typ=
e_t primary_alg;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *base64_blob;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *hex_policy_hash;<br>
&gt; +=C2=A0=C2=A0=C2=A0 } systemd_tpm2;<br>
&gt; +=C2=A0 } u;<br>
&gt; +};<br>
&gt; +typedef struct grub_luks2_token grub_luks2_token_t;<br>
&gt; +<br>
&gt; +typedef void (*luks2_iterate_fct_t)(grub_luks2_keyslot_t *k,<br>
&gt; grub_luks2_digest_t *d, grub_luks2_segment_t *s, grub_luks2_token_t *t=
);<br>
&gt; +<br>
&gt; +#define LUKS2_ITERATE_FLAGS_NONE 0<br>
&gt; +#define LUKS2_ITERATE_FLAGS_WITH_TOKEN 1 &lt;&lt; 0<br>
&gt; +<br>
&gt; +extern grub_err_t<br>
&gt; +luks2_iterate_keyslot(grub_disk_t source, grub_uint32_t flags,<br>
&gt; luks2_iterate_fct_t fct);<br>
&gt; +<br>
&gt; +#endif /* ! GRUB_LUKS2_H */<br>
&gt; \ No newline at end of file<br>
&gt; diff --git a/grub-core/commands/tpm2_key_protector/tpm2.h<br>
&gt; b/include/grub/tpm2.h<br>
&gt; similarity index 85%<br>
&gt; rename from grub-core/commands/tpm2_key_protector/tpm2.h<br>
&gt; rename to include/grub/tpm2.h<br>
&gt; index 1c1d871b4..1e25a9bdd 100644<br>
&gt; --- a/grub-core/commands/tpm2_key_protector/tpm2.h<br>
&gt; +++ b/include/grub/tpm2.h<br>
&gt; @@ -33,4 +33,15 @@ struct tpm2_sealed_key {<br>
&gt; =C2=A0};<br>
&gt; =C2=A0typedef struct tpm2_sealed_key tpm2_sealed_key_t;<br>
&gt; <br>
&gt; +struct grub_srk_type<br>
&gt; +{<br>
&gt; +=C2=A0 TPMI_ALG_PUBLIC_t type;<br>
&gt; +=C2=A0 union {<br>
&gt; +=C2=A0=C2=A0=C2=A0 TPM_KEY_BITS_t rsa_bits;<br>
&gt; +=C2=A0=C2=A0=C2=A0 TPM_ECC_CURVE_t ecc_curve;<br>
&gt; +=C2=A0 } detail;<br>
&gt; +=C2=A0 bool noDA;<br>
&gt; +};<br>
&gt; +typedef struct grub_srk_type grub_srk_type_t;<br>
&gt; +<br>
&gt; =C2=A0#endif /* ! GRUB_TPM2_TPM2_HEADER */<br>
&gt; diff --git a/include/grub/tpm2srk.h b/include/grub/tpm2srk.h<br>
&gt; new file mode 100644<br>
&gt; index 000000000..684d89bba<br>
&gt; --- /dev/null<br>
&gt; +++ b/include/grub/tpm2srk.h<br>
&gt; @@ -0,0 +1,44 @@<br>
&gt; +/*<br>
&gt; + *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
&gt; + *=C2=A0 Copyright (C) 2022 Microsoft Corporation<br>
&gt; + *=C2=A0 Copyright (C) 2024 Free Software Foundation, Inc.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is free software: you can redistribute it and/or modify=
<br>
&gt; + *=C2=A0 it under the terms of the GNU General Public License as publ=
ished by<br>
&gt; + *=C2=A0 the Free Software Foundation, either version 3 of the Licens=
e, or<br>
&gt; + *=C2=A0 (at your option) any later version.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
&gt; + *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty =
of<br>
&gt; + *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 S=
ee the<br>
&gt; + *=C2=A0 GNU General Public License for more details.<br>
&gt; + *<br>
&gt; + *=C2=A0 You should have received a copy of the GNU General Public Li=
cense<br>
&gt; + *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www=
.gnu.org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://=
www.gnu.org/licenses/</a>&gt;.<br>
&gt; + */<br>
&gt; +<br>
&gt; +#ifndef GRUB_TPM2_INTERNAL_SRK_HEADER<br>
&gt; +#define GRUB_TPM2_INTERNAL_SRK_HEADER 1<br>
&gt; +<br>
&gt; +#include &lt;grub/err.h&gt;<br>
&gt; +#include &lt;grub/tpm2.h&gt;<br>
&gt; +<br>
&gt; +grub_err_t<br>
&gt; +tpm2_protector_srk_check (const TPM_HANDLE_t srk_handle);<br>
&gt; +<br>
&gt; +grub_err_t<br>
&gt; +tpm2_protector_srk_get (const grub_srk_type_t srk_type,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const TPM_H=
ANDLE_t parent,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 TPM_HANDLE_=
t *srk_handle);<br>
&gt; +<br>
&gt; +grub_err_t<br>
&gt; +tpm2_protector_srk_load (const grub_srk_type_t srk_type,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 const tpm2_sealed_key_t *sealed_key,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 const TPM_HANDLE_t parent,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 TPM_HANDLE_t *sealed_handle,<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 TPM_HANDLE_t *srk_handle);<br>
&gt; +<br>
&gt; +const char *<br>
&gt; +srk_type_to_name (grub_srk_type_t srk_type);<br>
&gt; +<br>
&gt; +#endif //GRUB_TPM2_INTERNAL_SRK_HEADER<br>
&gt; diff --git a/util/grub-protect.c b/util/grub-protect.c<br>
&gt; index 40d4a3fc5..c565daf5e 100644<br>
&gt; --- a/util/grub-protect.c<br>
&gt; +++ b/util/grub-protect.c<br>
&gt; @@ -31,12 +31,14 @@<br>
&gt; =C2=A0#include &lt;grub/emu/misc.h&gt;<br>
&gt; <br>
&gt; =C2=A0#include &lt;grub/util/misc.h&gt;<br>
&gt; +#include &lt;grub/tpm2.h&gt;<br>
&gt; +#include &lt;grub/tpm2srk.h&gt;<br>
&gt; <br>
&gt; =C2=A0#include &lt;tss2_buffer.h&gt;<br>
&gt; =C2=A0#include &lt;tss2_mu.h&gt;<br>
&gt; =C2=A0#include &lt;tcg2.h&gt;<br>
&gt; =C2=A0#include &lt;tpm2_args.h&gt;<br>
&gt; -#include &lt;tpm2.h&gt;<br>
&gt; +#include &lt;base64.h&gt;<br>
&gt; <br>
&gt; =C2=A0#pragma GCC diagnostic ignored &quot;-Wmissing-prototypes&quot;<=
br>
&gt; =C2=A0#pragma GCC diagnostic ignored &quot;-Wmissing-declarations&quot=
;<br>
&gt; @@ -534,18 +536,10 @@ protect_tpm2_get_policy_digest (protect_args_t *=
args,<br>
&gt; TPM2B_DIGEST_t *digest)<br>
&gt; =C2=A0static grub_err_t<br>
&gt; =C2=A0protect_tpm2_get_srk (protect_args_t *args, TPM_HANDLE_t *srk)<b=
r>
&gt; =C2=A0{<br>
&gt; +=C2=A0 grub_err_t ret;<br>
&gt; =C2=A0=C2=A0 TPM_RC_t rc;<br>
&gt; =C2=A0=C2=A0 TPM2B_PUBLIC_t public;<br>
&gt; =C2=A0=C2=A0 TPMS_AUTH_COMMAND_t authCommand =3D {0};<br>
&gt; -=C2=A0 TPM2B_SENSITIVE_CREATE_t inSensitive =3D {0};<br>
&gt; -=C2=A0 TPM2B_PUBLIC_t inPublic =3D {0};<br>
&gt; -=C2=A0 TPM2B_DATA_t outsideInfo =3D {0};<br>
&gt; -=C2=A0 TPML_PCR_SELECTION_t creationPcr =3D {0};<br>
&gt; -=C2=A0 TPM2B_PUBLIC_t outPublic =3D {0};<br>
&gt; -=C2=A0 TPM2B_CREATION_DATA_t creationData =3D {0};<br>
&gt; -=C2=A0 TPM2B_DIGEST_t creationHash =3D {0};<br>
&gt; -=C2=A0 TPMT_TK_CREATION_t creationTicket =3D {0};<br>
&gt; -=C2=A0 TPM2B_NAME_t srkName =3D {0};<br>
&gt; =C2=A0=C2=A0 TPM_HANDLE_t srkHandle;<br>
&gt; <br>
&gt; =C2=A0=C2=A0 if (args-&gt;tpm2_srk !=3D 0)<br>
&gt; @@ -567,50 +561,11 @@ protect_tpm2_get_srk (protect_args_t *args,<br>
&gt; TPM_HANDLE_t *srk)<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0 }<br>
&gt; <br>
&gt; -=C2=A0 /* Create SRK */<br>
&gt; =C2=A0=C2=A0 authCommand.sessionHandle =3D TPM_RS_PW;<br>
&gt; -=C2=A0 inPublic.publicArea.type =3D args-&gt;srk_type.type;<br>
&gt; -=C2=A0 inPublic.publicArea.nameAlg =3D TPM_ALG_SHA256;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.restricted =3D 1;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.userWithAuth =3D 1;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.decrypt =3D 1;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.fixedTPM =3D 1;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.fixedParent =3D 1;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.sensitiveDataOrigin =3D 1=
;<br>
&gt; -=C2=A0 inPublic.publicArea.objectAttributes.noDA =3D 1;<br>
&gt; -<br>
&gt; -=C2=A0 switch (args-&gt;srk_type.type)<br>
&gt; -=C2=A0=C2=A0=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0 case TPM_ALG_RSA:<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.symmetric.algorithm =3D<br>
&gt; TPM_ALG_AES;<br>
&gt; - inPublic.publicArea.parameters.rsaDetail.symmetric.keyBits.aes =3D 1=
28;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.symmetric.mode.aes =3D<br>
&gt; TPM_ALG_CFB;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.scheme.scheme =3D<br>
&gt; TPM_ALG_NULL;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.keyBits =3D<br>
&gt; args-&gt;srk_type.detail.rsa_bits;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.rsaDeta=
il.exponent =3D 0;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 break;<br>
&gt; -<br>
&gt; -=C2=A0=C2=A0=C2=A0 case TPM_ALG_ECC:<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.symmetric.algorithm =3D<br>
&gt; TPM_ALG_AES;<br>
&gt; - inPublic.publicArea.parameters.eccDetail.symmetric.keyBits.aes =3D 1=
28;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.symmetric.mode.aes =3D<br>
&gt; TPM_ALG_CFB;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.scheme.scheme =3D<br>
&gt; TPM_ALG_NULL;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.curveID =3D<br>
&gt; args-&gt;srk_type.detail.ecc_curve;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inPublic.publicArea.parameters.eccDeta=
il.kdf.scheme =3D TPM_ALG_NULL;<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 break;<br>
&gt; -<br>
&gt; -=C2=A0=C2=A0=C2=A0 default:<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return GRUB_ERR_BAD_ARGUMENT;<br>
&gt; -=C2=A0=C2=A0=C2=A0 }<br>
&gt; -<br>
&gt; -=C2=A0 rc =3D grub_tpm2_createprimary (TPM_RH_OWNER, &amp;authCommand=
, &amp;inSensitive,<br>
&gt; &amp;inPublic,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;outsideInfo, &amp;creationPcr, &a=
mp;srkHandle,<br>
&gt; &amp;outPublic,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;creationData, &amp;creationHash,<=
br>
&gt; &amp;creationTicket,<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &amp;srkName, NULL);<br>
&gt; -=C2=A0 if (rc !=3D TPM_RC_SUCCESS)<br>
&gt; +=C2=A0 ret =3D tpm2_protector_srk_get(args-&gt;srk_type, TPM_RH_OWNER=
, &amp;srkHandle);<br>
&gt; +=C2=A0 if (ret !=3D GRUB_ERR_NONE)<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fprintf (stderr, &quot;Failed to creat=
e SRK (TPM2_CreatePrimary:<br>
&gt; 0x%x).\n&quot;, rc);<br>
&gt; -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return GRUB_ERR_BAD_DEVICE;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return ret;<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0 }<br>
&gt; <br>
&gt; =C2=A0=C2=A0 /* Persist SRK */<br>
&gt; @@ -1274,6 +1229,7 @@ protect_tpm2_args_verify (protect_args_t *args)<=
br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 args-&gt;srk_ty=
pe.type =3D TPM_ALG_ECC;<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 args-&gt;srk_ty=
pe.detail.ecc_curve =3D TPM_ECC_NIST_P256;<br>
&gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 args-&gt;srk_type.no=
DA =3D true;<br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }<br>
&gt; <br>
&gt; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (args-&gt;tpm2_bank =3D=3D TPM=
_ALG_ERROR)<br>
&gt; --<br>
&gt; 2.39.5<br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
</blockquote></div>

--000000000000e0939106302052e1--


--===============5725575354647962972==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5725575354647962972==--

