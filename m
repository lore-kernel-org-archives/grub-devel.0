Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A9B5CEB2E2
	for <grub-devel@archiver.kernel.org>; Wed,  2 Oct 2024 18:16:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sw3tL-0002oH-4a; Wed, 02 Oct 2024 14:16:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sw3tI-0002o2-OU
 for grub-devel@gnu.org; Wed, 02 Oct 2024 14:16:00 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sw3tB-0000k0-Jn
 for grub-devel@gnu.org; Wed, 02 Oct 2024 14:16:00 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1727892950;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=bv+8/xMEAXuOsv1wNgC1MKJ3v5TYACi+Z37haKNjz4g=;
 b=HyTITXkAt4q0M1mtx9MDl7U0FAY6RyTGBoFdsoDejIxxGyf6pmOQ8N/b6C78o1Yzgq9CR6
 FZ0pXz/tDk+8RETpmVzgbn0nZGGTVIG339gkzRYwp7t9DNnvcCLFgHHOovSF/bgj+c944f
 b/8PKf56M54Yp9EKKjg3PvXsDTNPoqk=
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-562-aB1nxuOsOnGq5F8NVvCA1Q-1; Wed, 02 Oct 2024 14:15:47 -0400
X-MC-Unique: aB1nxuOsOnGq5F8NVvCA1Q-1
Received: by mail-vk1-f200.google.com with SMTP id
 71dfb90a1353d-508b3ca5a6fso18133e0c.2
 for <grub-devel@gnu.org>; Wed, 02 Oct 2024 11:15:47 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727892947; x=1728497747;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=bv+8/xMEAXuOsv1wNgC1MKJ3v5TYACi+Z37haKNjz4g=;
 b=Xr2UXMZGZTM2x3vB/dCDHmAOtB8LvOX99oFIqk32Jh3qiZ0Kuo3WWbA/T+Tc5Q87Hw
 7zNAkgEQtCTH9d7z3GR8CuyUPrcdzX2Qsj/xNHGQtj0ZQkknnAQzq39VzVZv0MJEpdsK
 j9ZkZQdap56IrSlpQJOlxuT8Bxpz68S1dzovj5GqGblnTHhoR51aAqYqZSrQ9xFOahGC
 eTxvH8uVshT0Cl/ZRj/uus5uJg8QJOpICnEo5u6scEnWzxA7bOXDwuUlKd8d/dKnebJJ
 B/mQP+R/E+wpx/p5EvcXAUgMya24twztyfWQ5TdPXuE3543KRqL2o2dFWQ1Wh+TAFkqg
 fIrw==
X-Gm-Message-State: AOJu0YyCT3NggG/N3ev+usrvbstQpAyVVUX8SQjRKemoM1ppKMXS15DQ
 qUXAfUCV5eJ3/DwgjTiIVjJ2Zkqjo9PuNShwe4t+vOfCvDvESFqkky89Np84j9QyWvshchuOBqd
 BJiWq30z4XIgTv+OEiy+WsL+Jc45+SvuECOB9jeOIvO8i/QtpIM1oX055JtTiDG+u4ZRxuMxQUx
 q42++sguKX6yUe8PeTFglx1gONyanK5jkTHA==
X-Received: by 2002:a05:6122:3d01:b0:50a:ba7b:5a23 with SMTP id
 71dfb90a1353d-50c58164689mr3503352e0c.6.1727892946726; 
 Wed, 02 Oct 2024 11:15:46 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IG3FW/3pdOzttzjvuKvBDcGk2YKi4iS/fT2BpIlTXxtidKhZkFRX2wmoUHUmdsjy6dPEEoygviU2XnrYu3IhGs=
X-Received: by 2002:a05:6122:3d01:b0:50a:ba7b:5a23 with SMTP id
 71dfb90a1353d-50c58164689mr3503278e0c.6.1727892945901; Wed, 02 Oct 2024
 11:15:45 -0700 (PDT)
MIME-Version: 1.0
References: <20240930174349.1295414-1-lsandova@redhat.com>
 <20240930174349.1295414-12-lsandova@redhat.com>
 <CAEaD8JOPaiyDJU1_QhoSP6j7DaQh-vXPYp94QL=e0dB07BsKJw@mail.gmail.com>
In-Reply-To: <CAEaD8JOPaiyDJU1_QhoSP6j7DaQh-vXPYp94QL=e0dB07BsKJw@mail.gmail.com>
From: Leo Sandoval <lsandova@redhat.com>
Date: Wed, 2 Oct 2024 12:15:35 -0600
Message-ID: <CACF7NTiCzhRf5SwDs_KKD+Aix0LULEhsmzC1Tox4s7Dk0c2POQ@mail.gmail.com>
Subject: Re: [PATCH 11/20] blscfg: add blscfg module to parse Boot Loader
 Specification snippets
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.144,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============4712625796260550196=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4712625796260550196==
Content-Type: multipart/alternative; boundary="0000000000004035560623826de7"

--0000000000004035560623826de7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Sep 30, 2024 at 1:09=E2=80=AFPM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> This is already being reviewed in separate thread
>

I did not see a similar patch being reviewed before sending the series, so
I will drop it. if possible, can you send the grub-devel archive link? I
could not find it through google nor search string field at
https://lists.gnu.org/archive/html/grub-devel/



>
> Le lun. 30 sept. 2024, 20:46, Leo Sandoval <lsandova@redhat.com> a =C3=A9=
crit :
>
>> From: Peter Jones <pjones@redhat.com>
>>
>> The BootLoaderSpec (BLS) defines a scheme where different bootloaders ca=
n
>> share a format for boot items and a configuration directory that accepts
>> these common configurations as drop-in files.
>>
>> Signed-off-by: Peter Jones <pjones@redhat.com>
>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>> [wjt: some cleanups and fixes]
>> Signed-off-by: Will Thompson <wjt@endlessm.com>
>> ---
>>  grub-core/Makefile.core.def    |   11 +
>>  grub-core/commands/blscfg.c    | 1177 ++++++++++++++++++++++++++++++++
>>  grub-core/commands/legacycfg.c |    5 +-
>>  grub-core/commands/loadenv.c   |   77 +--
>>  grub-core/commands/loadenv.h   |   93 +++
>>  grub-core/commands/menuentry.c |   20 +-
>>  grub-core/normal/main.c        |    6 +
>>  include/grub/compiler.h        |    2 +
>>  include/grub/menu.h            |   13 +
>>  include/grub/normal.h          |    2 +-
>>  10 files changed, 1324 insertions(+), 82 deletions(-)
>>  create mode 100644 grub-core/commands/blscfg.c
>>  create mode 100644 grub-core/commands/loadenv.h
>>
>> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
>> index 0bffbfea9..47c0fc755 100644
>> --- a/grub-core/Makefile.core.def
>> +++ b/grub-core/Makefile.core.def
>> @@ -842,6 +842,16 @@ module =3D {
>>    common =3D commands/blocklist.c;
>>  };
>>
>> +module =3D {
>> +  name =3D blscfg;
>> +  common =3D commands/blscfg.c;
>> +  common =3D commands/loadenv.h;
>> +  enable =3D powerpc_ieee1275;
>> +  enable =3D efi;
>> +  enable =3D i386_pc;
>> +  enable =3D emu;
>> +};
>> +
>>  module =3D {
>>    name =3D boot;
>>    common =3D commands/boot.c;
>> @@ -1009,6 +1019,7 @@ module =3D {
>>  module =3D {
>>    name =3D loadenv;
>>    common =3D commands/loadenv.c;
>> +  common =3D commands/loadenv.h;
>>    common =3D lib/envblk.c;
>>  };
>>
>> diff --git a/grub-core/commands/blscfg.c b/grub-core/commands/blscfg.c
>> new file mode 100644
>> index 000000000..e907a6a5d
>> --- /dev/null
>> +++ b/grub-core/commands/blscfg.c
>> @@ -0,0 +1,1177 @@
>> +/*-*- Mode: C; c-basic-offset: 2; indent-tabs-mode: t -*-*/
>> +
>> +/* bls.c - implementation of the boot loader spec */
>> +
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as published b=
y
>> + *  the Free Software Foundation, either version 3 of the License, or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#include <grub/list.h>
>> +#include <grub/types.h>
>> +#include <grub/misc.h>
>> +#include <grub/mm.h>
>> +#include <grub/err.h>
>> +#include <grub/dl.h>
>> +#include <grub/extcmd.h>
>> +#include <grub/i18n.h>
>> +#include <grub/fs.h>
>> +#include <grub/env.h>
>> +#include <grub/file.h>
>> +#include <grub/normal.h>
>> +#include <grub/lib/envblk.h>
>> +
>> +#include <stdbool.h>
>> +
>> +GRUB_MOD_LICENSE ("GPLv3+");
>> +
>> +#include "loadenv.h"
>> +
>> +#define GRUB_BLS_CONFIG_PATH "/loader/entries/"
>> +#ifdef GRUB_MACHINE_EMU
>> +#define GRUB_BOOT_DEVICE "/boot"
>> +#else
>> +#define GRUB_BOOT_DEVICE "($root)"
>> +#endif
>> +
>> +struct keyval
>> +{
>> +  const char *key;
>> +  char *val;
>> +};
>> +
>> +static struct bls_entry *entries =3D NULL;
>> +
>> +#define FOR_BLS_ENTRIES(var) FOR_LIST_ELEMENTS (var, entries)
>> +
>> +static int bls_add_keyval(struct bls_entry *entry, char *key, char *val=
)
>> +{
>> +  char *k, *v;
>> +  struct keyval **kvs, *kv;
>> +  int new_n =3D entry->nkeyvals + 1;
>> +
>> +  kvs =3D grub_realloc (entry->keyvals, new_n * sizeof (struct keyval *=
));
>> +  if (!kvs)
>> +    return grub_error (GRUB_ERR_OUT_OF_MEMORY,
>> +                      "couldn't find space for BLS entry");
>> +  entry->keyvals =3D kvs;
>> +
>> +  kv =3D grub_malloc (sizeof (struct keyval));
>> +  if (!kv)
>> +    return grub_error (GRUB_ERR_OUT_OF_MEMORY,
>> +                      "couldn't find space for BLS entry");
>> +
>> +  k =3D grub_strdup (key);
>> +  if (!k)
>> +    {
>> +      grub_free (kv);
>> +      return grub_error (GRUB_ERR_OUT_OF_MEMORY,
>> +                        "couldn't find space for BLS entry");
>> +    }
>> +
>> +  v =3D grub_strdup (val);
>> +  if (!v)
>> +    {
>> +      grub_free (k);
>> +      grub_free (kv);
>> +      return grub_error (GRUB_ERR_OUT_OF_MEMORY,
>> +                        "couldn't find space for BLS entry");
>> +    }
>> +
>> +  kv->key =3D k;
>> +  kv->val =3D v;
>> +
>> +  entry->keyvals[entry->nkeyvals] =3D kv;
>> +  grub_dprintf("blscfg", "new keyval at %p:%s:%s\n",
>> entry->keyvals[entry->nkeyvals], k, v);
>> +  entry->nkeyvals =3D new_n;
>> +
>> +  return 0;
>> +}
>> +
>> +/* Find they value of the key named by keyname.  If there are allowed t=
o
>> be
>> + * more than one, pass a pointer to an int set to -1 the first time, an=
d
>> pass
>> + * the same pointer through each time after, and it'll return them in
>> sorted
>> + * order as defined in the BLS fragment file */
>> +static char *bls_get_val(struct bls_entry *entry, const char *keyname,
>> int *last)
>> +{
>> +  int idx, start =3D 0;
>> +  struct keyval *kv =3D NULL;
>> +
>> +  if (last)
>> +    start =3D *last + 1;
>> +
>> +  for (idx =3D start; idx < entry->nkeyvals; idx++) {
>> +    kv =3D entry->keyvals[idx];
>> +
>> +    if (!grub_strcmp (keyname, kv->key))
>> +      break;
>> +  }
>> +
>> +  if (idx =3D=3D entry->nkeyvals) {
>> +    if (last)
>> +      *last =3D -1;
>> +    return NULL;
>> +  }
>> +
>> +  if (last)
>> +    *last =3D idx;
>> +
>> +  return kv->val;
>> +}
>> +
>> +#define goto_return(x) ({ ret =3D (x); goto finish; })
>> +
>> +/* compare alpha and numeric segments of two versions */
>> +/* return 1: a is newer than b */
>> +/*        0: a and b are the same version */
>> +/*       -1: b is newer than a */
>> +static int vercmp(const char * a, const char * b)
>> +{
>> +    char oldch1, oldch2;
>> +    char *abuf, *bbuf;
>> +    char *str1, *str2;
>> +    char * one, * two;
>> +    int rc;
>> +    int isnum;
>> +    int ret =3D 0;
>> +
>> +    grub_dprintf("blscfg", "%s comparing %s and %s\n", __func__, a, b);
>> +    if (!grub_strcmp(a, b))
>> +           return 0;
>> +
>> +    abuf =3D grub_malloc(grub_strlen(a) + 1);
>> +    bbuf =3D grub_malloc(grub_strlen(b) + 1);
>> +    str1 =3D abuf;
>> +    str2 =3D bbuf;
>> +    grub_strcpy(str1, a);
>> +    grub_strcpy(str2, b);
>> +
>> +    one =3D str1;
>> +    two =3D str2;
>> +
>> +    /* loop through each version segment of str1 and str2 and compare
>> them */
>> +    while (*one || *two) {
>> +       while (*one && !grub_isalnum(*one) && *one !=3D '~' && *one !=3D=
 '+')
>> one++;
>> +       while (*two && !grub_isalnum(*two) && *two !=3D '~' && *two !=3D=
 '+')
>> two++;
>> +
>> +       /* handle the tilde separator, it sorts before everything else *=
/
>> +       if (*one =3D=3D '~' || *two =3D=3D '~') {
>> +           if (*one !=3D '~') goto_return (1);
>> +           if (*two !=3D '~') goto_return (-1);
>> +           one++;
>> +           two++;
>> +           continue;
>> +       }
>> +
>> +       /*
>> +        * Handle plus separator. Concept is the same as tilde,
>> +        * except that if one of the strings ends (base version),
>> +        * the other is considered as higher version.
>> +        */
>> +       if (*one =3D=3D '+' || *two =3D=3D '+') {
>> +           if (!*one) return -1;
>> +           if (!*two) return 1;
>> +           if (*one !=3D '+') goto_return (1);
>> +           if (*two !=3D '+') goto_return (-1);
>> +           one++;
>> +           two++;
>> +           continue;
>> +       }
>> +
>> +       /* If we ran to the end of either, we are finished with the loop
>> */
>> +       if (!(*one && *two)) break;
>> +
>> +       str1 =3D one;
>> +       str2 =3D two;
>> +
>> +       /* grab first completely alpha or completely numeric segment */
>> +       /* leave one and two pointing to the start of the alpha or
>> numeric */
>> +       /* segment and walk str1 and str2 to end of segment */
>> +       if (grub_isdigit(*str1)) {
>> +           while (*str1 && grub_isdigit(*str1)) str1++;
>> +           while (*str2 && grub_isdigit(*str2)) str2++;
>> +           isnum =3D 1;
>> +       } else {
>> +           while (*str1 && grub_isalpha(*str1)) str1++;
>> +           while (*str2 && grub_isalpha(*str2)) str2++;
>> +           isnum =3D 0;
>> +       }
>> +
>> +       /* save character at the end of the alpha or numeric segment */
>> +       /* so that they can be restored after the comparison */
>> +       oldch1 =3D *str1;
>> +       *str1 =3D '\0';
>> +       oldch2 =3D *str2;
>> +       *str2 =3D '\0';
>> +
>> +       /* this cannot happen, as we previously tested to make sure that
>> */
>> +       /* the first string has a non-null segment */
>> +       if (one =3D=3D str1) goto_return(-1);       /* arbitrary */
>> +
>> +       /* take care of the case where the two version segments are */
>> +       /* different types: one numeric, the other alpha (i.e. empty) */
>> +       /* numeric segments are always newer than alpha segments */
>> +       /* XXX See patch #60884 (and details) from bugzilla #50977. */
>> +       if (two =3D=3D str2) goto_return (isnum ? 1 : -1);
>> +
>> +       if (isnum) {
>> +           grub_size_t onelen, twolen;
>> +           /* this used to be done by converting the digit segments */
>> +           /* to ints using atoi() - it's changed because long  */
>> +           /* digit segments can overflow an int - this should fix that=
.
>> */
>> +
>> +           /* throw away any leading zeros - it's a number, right? */
>> +           while (*one =3D=3D '0') one++;
>> +           while (*two =3D=3D '0') two++;
>> +
>> +           /* whichever number has more digits wins */
>> +           onelen =3D grub_strlen(one);
>> +           twolen =3D grub_strlen(two);
>> +           if (onelen > twolen) goto_return (1);
>> +           if (twolen > onelen) goto_return (-1);
>> +       }
>> +
>> +       /* grub_strcmp will return which one is greater - even if the tw=
o
>> */
>> +       /* segments are alpha or if they are numeric.  don't return  */
>> +       /* if they are equal because there might be more segments to */
>> +       /* compare */
>> +       rc =3D grub_strcmp(one, two);
>> +       if (rc) goto_return (rc < 1 ? -1 : 1);
>> +
>> +       /* restore character that was replaced by null above */
>> +       *str1 =3D oldch1;
>> +       one =3D str1;
>> +       *str2 =3D oldch2;
>> +       two =3D str2;
>> +    }
>> +
>> +    /* this catches the case where all numeric and alpha segments have =
*/
>> +    /* compared identically but the segment sepparating characters were
>> */
>> +    /* different */
>> +    if ((!*one) && (!*two)) goto_return (0);
>> +
>> +    /* whichever version still has characters left over wins */
>> +    if (!*one) goto_return (-1); else goto_return (1);
>> +
>> +finish:
>> +    grub_free (abuf);
>> +    grub_free (bbuf);
>> +    return ret;
>> +}
>> +
>> +/* returns name/version/release */
>> +/* NULL string pointer returned if nothing found */
>> +static void
>> +split_package_string (char *package_string, char **name,
>> +                     char **version, char **release)
>> +{
>> +  char *package_version, *package_release;
>> +
>> +  /* Release */
>> +  package_release =3D grub_strrchr (package_string, '-');
>> +
>> +  if (package_release !=3D NULL)
>> +      *package_release++ =3D '\0';
>> +
>> +  *release =3D package_release;
>> +
>> +  if (name =3D=3D NULL)
>> +    {
>> +      *version =3D package_string;
>> +    }
>> +  else
>> +    {
>> +      /* Version */
>> +      package_version =3D grub_strrchr(package_string, '-');
>> +
>> +      if (package_version !=3D NULL)
>> +       *package_version++ =3D '\0';
>> +
>> +      *version =3D package_version;
>> +      /* Name */
>> +      *name =3D package_string;
>> +    }
>> +
>> +  /* Bubble up non-null values from release to name */
>> +  if (name !=3D NULL && *name =3D=3D NULL)
>> +    {
>> +      *name =3D (*version =3D=3D NULL ? *release : *version);
>> +      *version =3D *release;
>> +      *release =3D NULL;
>> +    }
>> +  if (*version =3D=3D NULL)
>> +    {
>> +      *version =3D *release;
>> +      *release =3D NULL;
>> +    }
>> +}
>> +
>> +static int
>> +split_cmp(char *nvr0, char *nvr1, int has_name)
>> +{
>> +  int ret =3D 0;
>> +  char *name0, *version0, *release0;
>> +  char *name1, *version1, *release1;
>> +
>> +  split_package_string(nvr0, has_name ? &name0 : NULL, &version0,
>> &release0);
>> +  split_package_string(nvr1, has_name ? &name1 : NULL, &version1,
>> &release1);
>> +
>> +  if (has_name)
>> +    {
>> +      ret =3D vercmp(name0 =3D=3D NULL ? "" : name0,
>> +                  name1 =3D=3D NULL ? "" : name1);
>> +      if (ret !=3D 0)
>> +       return ret;
>> +    }
>> +
>> +  ret =3D vercmp(version0 =3D=3D NULL ? "" : version0,
>> +              version1 =3D=3D NULL ? "" : version1);
>> +  if (ret !=3D 0)
>> +    return ret;
>> +
>> +  ret =3D vercmp(release0 =3D=3D NULL ? "" : release0,
>> +              release1 =3D=3D NULL ? "" : release1);
>> +  return ret;
>> +}
>> +
>> +/* return 1: e0 is newer than e1 */
>> +/*        0: e0 and e1 are the same version */
>> +/*       -1: e1 is newer than e0 */
>> +static int bls_cmp(const struct bls_entry *e0, const struct bls_entry
>> *e1)
>> +{
>> +  char *id0, *id1;
>> +  int r;
>> +
>> +  id0 =3D grub_strdup(e0->filename);
>> +  id1 =3D grub_strdup(e1->filename);
>> +
>> +  r =3D split_cmp(id0, id1, 1);
>> +
>> +  grub_free(id0);
>> +  grub_free(id1);
>> +
>> +  return r;
>> +}
>> +
>> +static void list_add_tail(struct bls_entry *head, struct bls_entry *ite=
m)
>> +{
>> +  item->next =3D head;
>> +  if (head->prev)
>> +    head->prev->next =3D item;
>> +  item->prev =3D head->prev;
>> +  head->prev =3D item;
>> +}
>> +
>> +static int bls_add_entry(struct bls_entry *entry)
>> +{
>> +  struct bls_entry *e, *last =3D NULL;
>> +  int rc;
>> +
>> +  if (!entries) {
>> +    grub_dprintf ("blscfg", "Add entry with id \"%s\"\n",
>> entry->filename);
>> +    entries =3D entry;
>> +    return 0;
>> +  }
>> +
>> +  FOR_BLS_ENTRIES(e) {
>> +    rc =3D bls_cmp(entry, e);
>> +
>> +    if (!rc)
>> +      return GRUB_ERR_BAD_ARGUMENT;
>> +
>> +    if (rc =3D=3D 1) {
>> +      grub_dprintf ("blscfg", "Add entry with id \"%s\"\n",
>> entry->filename);
>> +      list_add_tail (e, entry);
>> +      if (e =3D=3D entries) {
>> +       entries =3D entry;
>> +       entry->prev =3D NULL;
>> +      }
>> +      return 0;
>> +    }
>> +    last =3D e;
>> +  }
>> +
>> +  if (last) {
>> +    grub_dprintf ("blscfg", "Add entry with id \"%s\"\n",
>> entry->filename);
>> +    last->next =3D entry;
>> +    entry->prev =3D last;
>> +  }
>> +
>> +  return 0;
>> +}
>> +
>> +struct read_entry_info {
>> +  const char *devid;
>> +  const char *dirname;
>> +  grub_file_t file;
>> +};
>> +
>> +static int read_entry (
>> +    const char *filename,
>> +    const struct grub_dirhook_info *dirhook_info UNUSED,
>> +    void *data)
>> +{
>> +  grub_size_t m =3D 0, n, clip =3D 0;
>> +  int rc =3D 0;
>> +  char *p =3D NULL;
>> +  grub_file_t f =3D NULL;
>> +  struct bls_entry *entry;
>> +  struct read_entry_info *info =3D (struct read_entry_info *)data;
>> +
>> +  grub_dprintf ("blscfg", "filename: \"%s\"\n", filename);
>> +
>> +  n =3D grub_strlen (filename);
>> +
>> +  if (info->file)
>> +    {
>> +      f =3D info->file;
>> +    }
>> +  else
>> +    {
>> +      if (filename[0] =3D=3D '.')
>> +       return 0;
>> +
>> +      if (n <=3D 5)
>> +       return 0;
>> +
>> +      if (grub_strcmp (filename + n - 5, ".conf") !=3D 0)
>> +       return 0;
>> +
>> +      p =3D grub_xasprintf ("(%s)%s/%s", info->devid, info->dirname,
>> filename);
>> +
>> +      f =3D grub_file_open (p, GRUB_FILE_TYPE_CONFIG);
>> +      if (!f)
>> +       goto finish;
>> +    }
>> +
>> +  entry =3D grub_zalloc (sizeof (*entry));
>> +  if (!entry)
>> +    goto finish;
>> +
>> +  if (info->file)
>> +    {
>> +      char *slash;
>> +
>> +      if (n > 5 && !grub_strcmp (filename + n - 5, ".conf") =3D=3D 0)
>> +       clip =3D 5;
>> +
>> +      slash =3D grub_strrchr (filename, '/');
>> +      if (!slash)
>> +       slash =3D grub_strrchr (filename, '\\');
>> +
>> +      while (*slash =3D=3D '/' || *slash =3D=3D '\\')
>> +       slash++;
>> +
>> +      m =3D slash ? slash - filename : 0;
>> +    }
>> +  else
>> +    {
>> +      m =3D 0;
>> +      clip =3D 5;
>> +    }
>> +  n -=3D m;
>> +
>> +  entry->filename =3D grub_strndup(filename + m, n - clip);
>> +  if (!entry->filename)
>> +    goto finish;
>> +
>> +  entry->filename[n - 5] =3D '\0';
>> +
>> +  for (;;)
>> +    {
>> +      char *buf;
>> +      char *separator;
>> +
>> +      buf =3D grub_file_getline (f);
>> +      if (!buf)
>> +       break;
>> +
>> +      while (buf && buf[0] && (buf[0] =3D=3D ' ' || buf[0] =3D=3D '\t')=
)
>> +       buf++;
>> +      if (buf[0] =3D=3D '#')
>> +       continue;
>> +
>> +      separator =3D grub_strchr (buf, ' ');
>> +
>> +      if (!separator)
>> +       separator =3D grub_strchr (buf, '\t');
>> +
>> +      if (!separator || separator[1] =3D=3D '\0')
>> +       {
>> +         grub_free (buf);
>> +         break;
>> +       }
>> +
>> +      separator[0] =3D '\0';
>> +
>> +      do {
>> +       separator++;
>> +      } while (*separator =3D=3D ' ' || *separator =3D=3D '\t');
>> +
>> +      rc =3D bls_add_keyval (entry, buf, separator);
>> +      grub_free (buf);
>> +      if (rc < 0)
>> +       break;
>> +    }
>> +
>> +    if (!rc)
>> +      bls_add_entry(entry);
>> +
>> +finish:
>> +  if (p)
>> +    grub_free (p);
>> +
>> +  if (f)
>> +    grub_file_close (f);
>> +
>> +  return 0;
>> +}
>> +
>> +static grub_envblk_t saved_env =3D NULL;
>> +
>> +static int UNUSED
>> +save_var (const char *name, const char *value, void *whitelist UNUSED)
>> +{
>> +  const char *val =3D grub_env_get (name);
>> +  grub_dprintf("blscfg", "saving \"%s\"\n", name);
>> +
>> +  if (val)
>> +    grub_envblk_set (saved_env, name, value);
>> +
>> +  return 0;
>> +}
>> +
>> +static int UNUSED
>> +unset_var (const char *name, const char *value UNUSED, void *whitelist)
>> +{
>> +  grub_dprintf("blscfg", "restoring \"%s\"\n", name);
>> +  if (! whitelist)
>> +    {
>> +      grub_env_unset (name);
>> +      return 0;
>> +    }
>> +
>> +  if (test_whitelist_membership (name,
>> +                                (const grub_env_whitelist_t *)
>> whitelist))
>> +    grub_env_unset (name);
>> +
>> +  return 0;
>> +}
>> +
>> +static char **bls_make_list (struct bls_entry *entry, const char *key,
>> int *num)
>> +{
>> +  int last =3D -1;
>> +  char *val;
>> +
>> +  int nlist =3D 0;
>> +  char **list =3D NULL;
>> +
>> +  list =3D grub_malloc (sizeof (char *));
>> +  if (!list)
>> +    return NULL;
>> +  list[0] =3D NULL;
>> +
>> +  while (1)
>> +    {
>> +      char **new;
>> +
>> +      val =3D bls_get_val (entry, key, &last);
>> +      if (!val)
>> +       break;
>> +
>> +      new =3D grub_realloc (list, (nlist + 2) * sizeof (char *));
>> +      if (!new)
>> +       break;
>> +
>> +      list =3D new;
>> +      list[nlist++] =3D val;
>> +      list[nlist] =3D NULL;
>> +  }
>> +
>> +  if (!nlist)
>> +    {
>> +      grub_free (list);
>> +      return NULL;
>> +    }
>> +
>> +  if (num)
>> +    *num =3D nlist;
>> +
>> +  return list;
>> +}
>> +
>> +static char *field_append(bool is_var, char *buffer, const char *start,
>> const char *end)
>> +{
>> +  char *tmp =3D grub_strndup(start, end - start + 1);
>> +  const char *field =3D tmp;
>> +  int term =3D is_var ? 2 : 1;
>> +
>> +  if (is_var) {
>> +    field =3D grub_env_get (tmp);
>> +    if (!field)
>> +      return buffer;
>> +  }
>> +
>> +  if (!buffer)
>> +    buffer =3D grub_zalloc (grub_strlen(field) + term);
>> +  else
>> +    buffer =3D grub_realloc (buffer, grub_strlen(buffer) +
>> grub_strlen(field) + term);
>> +
>> +  if (!buffer)
>> +    return NULL;
>> +
>> +  tmp =3D buffer + grub_strlen(buffer);
>> +  tmp =3D grub_stpcpy (tmp, field);
>> +
>> +  if (is_var)
>> +      tmp =3D grub_stpcpy (tmp, " ");
>> +
>> +  return buffer;
>> +}
>> +
>> +static char *expand_val(const char *value)
>> +{
>> +  char *buffer =3D NULL;
>> +  const char *start =3D value;
>> +  const char *end =3D value;
>> +  bool is_var =3D false;
>> +
>> +  if (!value)
>> +    return NULL;
>> +
>> +  while (*value) {
>> +    if (*value =3D=3D '$') {
>> +      if (start !=3D end) {
>> +       buffer =3D field_append(is_var, buffer, start, end);
>> +       if (!buffer)
>> +         return NULL;
>> +      }
>> +
>> +      is_var =3D true;
>> +      start =3D value + 1;
>> +    } else if (is_var) {
>> +      if (!grub_isalnum(*value) && *value !=3D '_') {
>> +       buffer =3D field_append(is_var, buffer, start, end);
>> +       is_var =3D false;
>> +       start =3D value;
>> +       if (*start =3D=3D ' ')
>> +         start++;
>> +      }
>> +    }
>> +
>> +    end =3D value;
>> +    value++;
>> +  }
>> +
>> +  if (start !=3D end) {
>> +    buffer =3D field_append(is_var, buffer, start, end);
>> +    if (!buffer)
>> +      return NULL;
>> +  }
>> +
>> +  return buffer;
>> +}
>> +
>> +static char **early_initrd_list (const char *initrd)
>> +{
>> +  int nlist =3D 0;
>> +  char **list =3D NULL;
>> +  char *separator;
>> +
>> +  while ((separator =3D grub_strchr (initrd, ' ')))
>> +    {
>> +      list =3D grub_realloc (list, (nlist + 2) * sizeof (char *));
>> +      if (!list)
>> +        return NULL;
>> +
>> +      list[nlist++] =3D grub_strndup(initrd, separator - initrd);
>> +      list[nlist] =3D NULL;
>> +      initrd =3D separator + 1;
>> +  }
>> +
>> +  list =3D grub_realloc (list, (nlist + 2) * sizeof (char *));
>> +  if (!list)
>> +    return NULL;
>> +
>> +  list[nlist++] =3D grub_strndup(initrd, grub_strlen(initrd));
>> +  list[nlist] =3D NULL;
>> +
>> +  return list;
>> +}
>> +
>> +static void create_entry (struct bls_entry *entry)
>> +{
>> +  int argc =3D 0;
>> +  const char **argv =3D NULL;
>> +
>> +  char *title =3D NULL;
>> +  char *clinux =3D NULL;
>> +  char *options =3D NULL;
>> +  char **initrds =3D NULL;
>> +  char *initrd =3D NULL;
>> +  const char *early_initrd =3D NULL;
>> +  char **early_initrds =3D NULL;
>> +  char *initrd_prefix =3D NULL;
>> +  char *devicetree =3D NULL;
>> +  char *dt =3D NULL;
>> +  char *id =3D entry->filename;
>> +  char *dotconf =3D id;
>> +  char *hotkey =3D NULL;
>> +
>> +  char *users =3D NULL;
>> +  char **classes =3D NULL;
>> +
>> +  char **args =3D NULL;
>> +
>> +  char *src =3D NULL;
>> +  int i, index;
>> +  bool add_dt_prefix =3D false;
>> +
>> +  grub_dprintf("blscfg", "%s got here\n", __func__);
>> +  clinux =3D bls_get_val (entry, "linux", NULL);
>> +  if (!clinux)
>> +    {
>> +      grub_dprintf ("blscfg", "Skipping file %s with no 'linux' key.\n"=
,
>> entry->filename);
>> +      goto finish;
>> +    }
>> +
>> +  /*
>> +   * strip the ".conf" off the end before we make it our "id" field.
>> +   */
>> +  do
>> +    {
>> +      dotconf =3D grub_strstr(dotconf, ".conf");
>> +    } while (dotconf !=3D NULL && dotconf[5] !=3D '\0');
>> +  if (dotconf)
>> +    dotconf[0] =3D '\0';
>> +
>> +  title =3D bls_get_val (entry, "title", NULL);
>> +  options =3D expand_val (bls_get_val (entry, "options", NULL));
>> +
>> +  if (!options)
>> +    options =3D expand_val (grub_env_get("default_kernelopts"));
>> +
>> +  initrds =3D bls_make_list (entry, "initrd", NULL);
>> +
>> +  devicetree =3D expand_val (bls_get_val (entry, "devicetree", NULL));
>> +
>> +  if (!devicetree)
>> +    {
>> +      devicetree =3D expand_val (grub_env_get("devicetree"));
>> +      add_dt_prefix =3D true;
>> +    }
>> +
>> +  hotkey =3D bls_get_val (entry, "grub_hotkey", NULL);
>> +  users =3D expand_val (bls_get_val (entry, "grub_users", NULL));
>> +  classes =3D bls_make_list (entry, "grub_class", NULL);
>> +  args =3D bls_make_list (entry, "grub_arg", &argc);
>> +
>> +  argc +=3D 1;
>> +  argv =3D grub_malloc ((argc + 1) * sizeof (char *));
>> +  argv[0] =3D title ? title : clinux;
>> +  for (i =3D 1; i < argc; i++)
>> +    argv[i] =3D args[i-1];
>> +  argv[argc] =3D NULL;
>> +
>> +  early_initrd =3D grub_env_get("early_initrd");
>> +
>> +  grub_dprintf ("blscfg", "adding menu entry for \"%s\" with id
>> \"%s\"\n",
>> +               title, id);
>> +  if (early_initrd)
>> +    {
>> +      early_initrds =3D early_initrd_list(early_initrd);
>> +      if (!early_initrds)
>> +      {
>> +       grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
>> +       goto finish;
>> +      }
>> +
>> +      if (initrds !=3D NULL && initrds[0] !=3D NULL)
>> +       {
>> +         initrd_prefix =3D grub_strrchr (initrds[0], '/');
>> +         initrd_prefix =3D grub_strndup(initrds[0], initrd_prefix -
>> initrds[0] + 1);
>> +       }
>> +      else
>> +       {
>> +         initrd_prefix =3D grub_strrchr (clinux, '/');
>> +         initrd_prefix =3D grub_strndup(clinux, initrd_prefix - clinux =
+
>> 1);
>> +       }
>> +
>> +      if (!initrd_prefix)
>> +       {
>> +         grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
>> +         goto finish;
>> +       }
>> +    }
>> +
>> +  if (early_initrds || initrds)
>> +    {
>> +      int initrd_size =3D sizeof ("initrd");
>> +      char *tmp;
>> +
>> +      for (i =3D 0; early_initrds !=3D NULL && early_initrds[i] !=3D NU=
LL; i++)
>> +       initrd_size +=3D sizeof (" " GRUB_BOOT_DEVICE) \
>> +                      + grub_strlen(initrd_prefix)  \
>> +                      + grub_strlen (early_initrds[i]) + 1;
>> +
>> +      for (i =3D 0; initrds !=3D NULL && initrds[i] !=3D NULL; i++)
>> +       initrd_size +=3D sizeof (" " GRUB_BOOT_DEVICE) \
>> +                      + grub_strlen (initrds[i]) + 1;
>> +      initrd_size +=3D 1;
>> +
>> +      initrd =3D grub_malloc (initrd_size);
>> +      if (!initrd)
>> +       {
>> +         grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
>> +         goto finish;
>> +       }
>> +
>> +      tmp =3D grub_stpcpy(initrd, "initrd");
>> +      for (i =3D 0; early_initrds !=3D NULL && early_initrds[i] !=3D NU=
LL; i++)
>> +       {
>> +         grub_dprintf ("blscfg", "adding early initrd %s\n",
>> early_initrds[i]);
>> +         tmp =3D grub_stpcpy (tmp, " " GRUB_BOOT_DEVICE);
>> +         tmp =3D grub_stpcpy (tmp, initrd_prefix);
>> +         tmp =3D grub_stpcpy (tmp, early_initrds[i]);
>> +         grub_free(early_initrds[i]);
>> +       }
>> +
>> +      for (i =3D 0; initrds !=3D NULL && initrds[i] !=3D NULL; i++)
>> +       {
>> +         grub_dprintf ("blscfg", "adding initrd %s\n", initrds[i]);
>> +         tmp =3D grub_stpcpy (tmp, " " GRUB_BOOT_DEVICE);
>> +         tmp =3D grub_stpcpy (tmp, initrds[i]);
>> +       }
>> +      tmp =3D grub_stpcpy (tmp, "\n");
>> +    }
>> +
>> +  if (devicetree)
>> +    {
>> +      char *prefix =3D NULL;
>> +      int dt_size;
>> +
>> +      if (add_dt_prefix)
>> +       {
>> +         prefix =3D grub_strrchr (clinux, '/');
>> +         prefix =3D grub_strndup(clinux, prefix - clinux + 1);
>> +         if (!prefix)
>> +           {
>> +             grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
>> +             goto finish;
>> +           }
>> +       }
>> +
>> +      dt_size =3D sizeof("devicetree " GRUB_BOOT_DEVICE) +
>> grub_strlen(devicetree) + 1;
>> +
>> +      if (add_dt_prefix)
>> +       {
>> +         dt_size +=3D grub_strlen(prefix);
>> +       }
>> +
>> +      dt =3D grub_malloc (dt_size);
>> +      if (!dt)
>> +        {
>> +          grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
>> +        goto finish;
>> +        }
>> +      char *tmp =3D dt;
>> +      tmp =3D grub_stpcpy (dt, "devicetree");
>> +      tmp =3D grub_stpcpy (tmp, " " GRUB_BOOT_DEVICE);
>> +      if (add_dt_prefix)
>> +        tmp =3D grub_stpcpy (tmp, prefix);
>> +      tmp =3D grub_stpcpy (tmp, devicetree);
>> +      tmp =3D grub_stpcpy (tmp, "\n");
>> +
>> +      grub_free(prefix);
>> +    }
>> +
>> +  grub_dprintf ("blscfg2", "devicetree %s for id:\"%s\"\n", dt, id);
>> +
>> +  const char *sdval =3D grub_env_get("save_default");
>> +  bool savedefault =3D ((NULL !=3D sdval) && (grub_strcmp(sdval, "true"=
) =3D=3D
>> 0));
>> +  src =3D grub_xasprintf ("%sload_video\n"
>> +                       "set gfxpayload=3Dkeep\n"
>> +                       "insmod gzio\n"
>> +                       "linux %s%s%s%s\n"
>> +                       "%s%s",
>> +                       savedefault ? "savedefault\n" : "",
>> +                       GRUB_BOOT_DEVICE, clinux, options ? " " : "",
>> options ? options : "",
>> +                       initrd ? initrd : "", dt ? dt : "");
>> +
>> +  grub_normal_add_menu_entry (argc, argv, classes, id, users, hotkey,
>> NULL, src, 0, &index, entry);
>> +  grub_dprintf ("blscfg", "Added entry %d id:\"%s\"\n", index, id);
>> +
>> +finish:
>> +  grub_free (dt);
>> +  grub_free (initrd);
>> +  grub_free (initrd_prefix);
>> +  grub_free (early_initrds);
>> +  grub_free (devicetree);
>> +  grub_free (initrds);
>> +  grub_free (options);
>> +  grub_free (classes);
>> +  grub_free (args);
>> +  grub_free (argv);
>> +  grub_free (src);
>> +}
>> +
>> +struct find_entry_info {
>> +       const char *dirname;
>> +       const char *devid;
>> +       grub_device_t dev;
>> +       grub_fs_t fs;
>> +};
>> +
>> +/*
>> + * info: the filesystem object the file is on.
>> + */
>> +static int find_entry (struct find_entry_info *info)
>> +{
>> +  struct read_entry_info read_entry_info;
>> +  grub_fs_t blsdir_fs =3D NULL;
>> +  grub_device_t blsdir_dev =3D NULL;
>> +  const char *blsdir =3D info->dirname;
>> +  int fallback =3D 0;
>> +  int r =3D 0;
>> +
>> +  if (!blsdir) {
>> +    blsdir =3D grub_env_get ("blsdir");
>> +    if (!blsdir)
>> +      blsdir =3D GRUB_BLS_CONFIG_PATH;
>> +  }
>> +
>> +  read_entry_info.file =3D NULL;
>> +  read_entry_info.dirname =3D blsdir;
>> +
>> +  grub_dprintf ("blscfg", "scanning blsdir: %s\n", blsdir);
>> +
>> +  blsdir_dev =3D info->dev;
>> +  blsdir_fs =3D info->fs;
>> +  read_entry_info.devid =3D info->devid;
>> +
>> +read_fallback:
>> +  r =3D blsdir_fs->fs_dir (blsdir_dev, read_entry_info.dirname, read_en=
try,
>> +                        &read_entry_info);
>> +  if (r !=3D 0) {
>> +      grub_dprintf ("blscfg", "read_entry returned error\n");
>> +      grub_err_t e;
>> +      do
>> +       {
>> +         e =3D grub_error_pop();
>> +       } while (e);
>> +  }
>> +
>> +  if (r && !info->dirname && !fallback) {
>> +    read_entry_info.dirname =3D "/boot" GRUB_BLS_CONFIG_PATH;
>> +    grub_dprintf ("blscfg", "Entries weren't found in %s, fallback to
>> %s\n",
>> +                 blsdir, read_entry_info.dirname);
>> +    fallback =3D 1;
>> +    goto read_fallback;
>> +  }
>> +
>> +  return 0;
>> +}
>> +
>> +static grub_err_t
>> +bls_load_entries (const char *path)
>> +{
>> +  grub_size_t len;
>> +  grub_fs_t fs;
>> +  grub_device_t dev;
>> +  static grub_err_t r;
>> +  const char *devid =3D NULL;
>> +  char *blsdir =3D NULL;
>> +  struct find_entry_info info =3D {
>> +      .dev =3D NULL,
>> +      .fs =3D NULL,
>> +      .dirname =3D NULL,
>> +  };
>> +  struct read_entry_info rei =3D {
>> +      .devid =3D NULL,
>> +      .dirname =3D NULL,
>> +  };
>> +
>> +  if (path) {
>> +    len =3D grub_strlen (path);
>> +    if (grub_strcmp (path + len - 5, ".conf") =3D=3D 0) {
>> +      rei.file =3D grub_file_open (path, GRUB_FILE_TYPE_CONFIG);
>> +      if (!rei.file)
>> +       return grub_errno;
>> +      /*
>> +       * read_entry() closes the file
>> +       */
>> +      return read_entry(path, NULL, &rei);
>> +    } else if (path[0] =3D=3D '(') {
>> +      devid =3D path + 1;
>> +
>> +      blsdir =3D grub_strchr (path, ')');
>> +      if (!blsdir)
>> +       return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Filepath isn't
>> correct"));
>> +
>> +      *blsdir =3D '\0';
>> +      blsdir =3D blsdir + 1;
>> +    }
>> +  }
>> +
>> +  if (!devid) {
>> +#ifdef GRUB_MACHINE_EMU
>> +    devid =3D "host";
>> +#else
>> +    devid =3D grub_env_get ("root");
>> +#endif
>> +    if (!devid)
>> +      return grub_error (GRUB_ERR_FILE_NOT_FOUND,
>> +                        N_("variable `%s' isn't set"), "root");
>> +  }
>> +
>> +  grub_dprintf ("blscfg", "opening %s\n", devid);
>> +  dev =3D grub_device_open (devid);
>> +  if (!dev)
>> +    return grub_errno;
>> +
>> +  grub_dprintf ("blscfg", "probing fs\n");
>> +  fs =3D grub_fs_probe (dev);
>> +  if (!fs)
>> +    {
>> +      r =3D grub_errno;
>> +      goto finish;
>> +    }
>> +
>> +  info.dirname =3D blsdir;
>> +  info.devid =3D devid;
>> +  info.dev =3D dev;
>> +  info.fs =3D fs;
>> +  find_entry(&info);
>> +
>> +finish:
>> +  if (dev)
>> +    grub_device_close (dev);
>> +
>> +  return r;
>> +}
>> +
>> +static bool
>> +is_default_entry(const char *def_entry, struct bls_entry *entry, int id=
x)
>> +{
>> +  const char *title;
>> +  int def_idx;
>> +
>> +  if (!def_entry)
>> +    return false;
>> +
>> +  if (grub_strcmp(def_entry, entry->filename) =3D=3D 0)
>> +    return true;
>> +
>> +  title =3D bls_get_val(entry, "title", NULL);
>> +
>> +  if (title && grub_strcmp(def_entry, title) =3D=3D 0)
>> +    return true;
>> +
>> +  def_idx =3D (int)grub_strtol(def_entry, NULL, 0);
>> +  if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER) {
>> +    grub_errno =3D GRUB_ERR_NONE;
>> +    return false;
>> +  }
>> +
>> +  if (def_idx =3D=3D idx)
>> +    return true;
>> +
>> +  return false;
>> +}
>> +
>> +static grub_err_t
>> +bls_create_entries (bool show_default, bool show_non_default, char
>> *entry_id)
>> +{
>> +  const char *def_entry =3D NULL;
>> +  struct bls_entry *entry =3D NULL;
>> +  int idx =3D 0;
>> +
>> +  def_entry =3D grub_env_get("default");
>> +
>> +  grub_dprintf ("blscfg", "%s Creating entries from bls\n", __func__);
>> +  FOR_BLS_ENTRIES(entry) {
>> +    if (entry->visible) {
>> +      idx++;
>> +      continue;
>> +    }
>> +
>> +    if ((show_default && is_default_entry(def_entry, entry, idx)) ||
>> +       (show_non_default && !is_default_entry(def_entry, entry, idx)) |=
|
>> +       (entry_id && grub_strcmp(entry_id, entry->filename) =3D=3D 0)) {
>> +      create_entry(entry);
>> +      entry->visible =3D 1;
>> +    }
>> +    idx++;
>> +  }
>> +
>> +  return GRUB_ERR_NONE;
>> +}
>> +
>> +static grub_err_t
>> +grub_cmd_blscfg (grub_extcmd_context_t ctxt UNUSED,
>> +                int argc, char **args)
>> +{
>> +  grub_err_t r;
>> +  char *path =3D NULL;
>> +  char *entry_id =3D NULL;
>> +  bool show_default =3D true;
>> +  bool show_non_default =3D true;
>> +
>> +  if (argc =3D=3D 1) {
>> +    if (grub_strcmp (args[0], "default") =3D=3D 0) {
>> +      show_non_default =3D false;
>> +    } else if (grub_strcmp (args[0], "non-default") =3D=3D 0) {
>> +      show_default =3D false;
>> +    } else if (args[0][0] =3D=3D '(') {
>> +      path =3D args[0];
>> +    } else {
>> +      entry_id =3D args[0];
>> +      show_default =3D false;
>> +      show_non_default =3D false;
>> +    }
>> +  }
>> +
>> +  r =3D bls_load_entries(path);
>> +  if (r)
>> +    return r;
>> +
>> +  return bls_create_entries(show_default, show_non_default, entry_id);
>> +}
>> +
>> +static grub_extcmd_t cmd;
>> +static grub_extcmd_t oldcmd;
>> +
>> +GRUB_MOD_INIT(blscfg)
>> +{
>> +  grub_dprintf("blscfg", "%s got here\n", __func__);
>> +  cmd =3D grub_register_extcmd ("blscfg",
>> +                             grub_cmd_blscfg,
>> +                             0,
>> +                             NULL,
>> +                             N_("Import Boot Loader Specification
>> snippets."),
>> +                             NULL);
>> +  oldcmd =3D grub_register_extcmd ("bls_import",
>> +                                grub_cmd_blscfg,
>> +                                0,
>> +                                NULL,
>> +                                N_("Import Boot Loader Specification
>> snippets."),
>> +                                NULL);
>> +}
>> +
>> +GRUB_MOD_FINI(blscfg)
>> +{
>> +  grub_unregister_extcmd (cmd);
>> +  grub_unregister_extcmd (oldcmd);
>> +}
>> diff --git a/grub-core/commands/legacycfg.c
>> b/grub-core/commands/legacycfg.c
>> index e9e9d94ef..2c5d1a0ef 100644
>> --- a/grub-core/commands/legacycfg.c
>> +++ b/grub-core/commands/legacycfg.c
>> @@ -143,7 +143,7 @@ legacy_file (const char *filename)
>>             args[0] =3D oldname;
>>             grub_normal_add_menu_entry (1, args, NULL, NULL, "legacy",
>>                                         NULL, NULL,
>> -                                       entrysrc, 0);
>> +                                       entrysrc, 0, NULL, NULL);
>>             grub_free (args);
>>             entrysrc[0] =3D 0;
>>             grub_free (oldname);
>> @@ -205,7 +205,8 @@ legacy_file (const char *filename)
>>         }
>>        args[0] =3D entryname;
>>        grub_normal_add_menu_entry (1, args, NULL, NULL, NULL,
>> -                                 NULL, NULL, entrysrc, 0);
>> +                                 NULL, NULL, entrysrc, 0, NULL,
>> +                                 NULL);
>>        grub_free (args);
>>      }
>>
>> diff --git a/grub-core/commands/loadenv.c b/grub-core/commands/loadenv.c
>> index 166445849..dfcb19e0f 100644
>> --- a/grub-core/commands/loadenv.c
>> +++ b/grub-core/commands/loadenv.c
>> @@ -28,6 +28,8 @@
>>  #include <grub/extcmd.h>
>>  #include <grub/i18n.h>
>>
>> +#include "loadenv.h"
>> +
>>  GRUB_MOD_LICENSE ("GPLv3+");
>>
>>  static const struct grub_arg_option options[] =3D
>> @@ -79,81 +81,6 @@ open_envblk_file (char *filename,
>>    return file;
>>  }
>>
>> -static grub_envblk_t
>> -read_envblk_file (grub_file_t file)
>> -{
>> -  grub_off_t offset =3D 0;
>> -  char *buf;
>> -  grub_size_t size =3D grub_file_size (file);
>> -  grub_envblk_t envblk;
>> -
>> -  buf =3D grub_malloc (size);
>> -  if (! buf)
>> -    return 0;
>> -
>> -  while (size > 0)
>> -    {
>> -      grub_ssize_t ret;
>> -
>> -      ret =3D grub_file_read (file, buf + offset, size);
>> -      if (ret <=3D 0)
>> -        {
>> -          grub_free (buf);
>> -          return 0;
>> -        }
>> -
>> -      size -=3D ret;
>> -      offset +=3D ret;
>> -    }
>> -
>> -  envblk =3D grub_envblk_open (buf, offset);
>> -  if (! envblk)
>> -    {
>> -      grub_free (buf);
>> -      grub_error (GRUB_ERR_BAD_FILE_TYPE, "invalid environment block");
>> -      return 0;
>> -    }
>> -
>> -  return envblk;
>> -}
>> -
>> -struct grub_env_whitelist
>> -{
>> -  grub_size_t len;
>> -  char **list;
>> -};
>> -typedef struct grub_env_whitelist grub_env_whitelist_t;
>> -
>> -static int
>> -test_whitelist_membership (const char* name,
>> -                           const grub_env_whitelist_t* whitelist)
>> -{
>> -  grub_size_t i;
>> -
>> -  for (i =3D 0; i < whitelist->len; i++)
>> -    if (grub_strcmp (name, whitelist->list[i]) =3D=3D 0)
>> -      return 1;  /* found it */
>> -
>> -  return 0;  /* not found */
>> -}
>> -
>> -/* Helper for grub_cmd_load_env.  */
>> -static int
>> -set_var (const char *name, const char *value, void *whitelist)
>> -{
>> -  if (! whitelist)
>> -    {
>> -      grub_env_set (name, value);
>> -      return 0;
>> -    }
>> -
>> -  if (test_whitelist_membership (name,
>> -                                (const grub_env_whitelist_t *)
>> whitelist))
>> -    grub_env_set (name, value);
>> -
>> -  return 0;
>> -}
>> -
>>  static grub_err_t
>>  grub_cmd_load_env (grub_extcmd_context_t ctxt, int argc, char **args)
>>  {
>> diff --git a/grub-core/commands/loadenv.h b/grub-core/commands/loadenv.h
>> new file mode 100644
>> index 000000000..952f46121
>> --- /dev/null
>> +++ b/grub-core/commands/loadenv.h
>> @@ -0,0 +1,93 @@
>> +/* loadenv.c - command to load/save environment variable.  */
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2008,2009,2010  Free Software Foundation, Inc.
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as published b=
y
>> + *  the Free Software Foundation, either version 3 of the License, or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +static grub_envblk_t UNUSED
>> +read_envblk_file (grub_file_t file)
>> +{
>> +  grub_off_t offset =3D 0;
>> +  char *buf;
>> +  grub_size_t size =3D grub_file_size (file);
>> +  grub_envblk_t envblk;
>> +
>> +  buf =3D grub_malloc (size);
>> +  if (! buf)
>> +    return 0;
>> +
>> +  while (size > 0)
>> +    {
>> +      grub_ssize_t ret;
>> +
>> +      ret =3D grub_file_read (file, buf + offset, size);
>> +      if (ret <=3D 0)
>> +        {
>> +          grub_free (buf);
>> +          return 0;
>> +        }
>> +
>> +      size -=3D ret;
>> +      offset +=3D ret;
>> +    }
>> +
>> +  envblk =3D grub_envblk_open (buf, offset);
>> +  if (! envblk)
>> +    {
>> +      grub_free (buf);
>> +      grub_error (GRUB_ERR_BAD_FILE_TYPE, "invalid environment block");
>> +      return 0;
>> +    }
>> +
>> +  return envblk;
>> +}
>> +
>> +struct grub_env_whitelist
>> +{
>> +  grub_size_t len;
>> +  char **list;
>> +};
>> +typedef struct grub_env_whitelist grub_env_whitelist_t;
>> +
>> +static int UNUSED
>> +test_whitelist_membership (const char* name,
>> +                           const grub_env_whitelist_t* whitelist)
>> +{
>> +  grub_size_t i;
>> +
>> +  for (i =3D 0; i < whitelist->len; i++)
>> +    if (grub_strcmp (name, whitelist->list[i]) =3D=3D 0)
>> +      return 1;  /* found it */
>> +
>> +  return 0;  /* not found */
>> +}
>> +
>> +/* Helper for grub_cmd_load_env.  */
>> +static int UNUSED
>> +set_var (const char *name, const char *value, void *whitelist)
>> +{
>> +  if (! whitelist)
>> +    {
>> +      grub_env_set (name, value);
>> +      return 0;
>> +    }
>> +
>> +  if (test_whitelist_membership (name,
>> +                                (const grub_env_whitelist_t *)
>> whitelist))
>> +    grub_env_set (name, value);
>> +
>> +  return 0;
>> +}
>> diff --git a/grub-core/commands/menuentry.c
>> b/grub-core/commands/menuentry.c
>> index 720e6d8ea..b194123eb 100644
>> --- a/grub-core/commands/menuentry.c
>> +++ b/grub-core/commands/menuentry.c
>> @@ -78,7 +78,7 @@ grub_normal_add_menu_entry (int argc, const char **arg=
s,
>>                             char **classes, const char *id,
>>                             const char *users, const char *hotkey,
>>                             const char *prefix, const char *sourcecode,
>> -                           int submenu)
>> +                           int submenu, int *index, struct bls_entry
>> *bls)
>>  {
>>    int menu_hotkey =3D 0;
>>    char **menu_args =3D NULL;
>> @@ -149,9 +149,12 @@ grub_normal_add_menu_entry (int argc, const char
>> **args,
>>    if (! menu_title)
>>      goto fail;
>>
>> +  grub_dprintf ("menu", "id:\"%s\"\n", id);
>> +  grub_dprintf ("menu", "title:\"%s\"\n", menu_title);
>>    menu_id =3D grub_strdup (id ? : menu_title);
>>    if (! menu_id)
>>      goto fail;
>> +  grub_dprintf ("menu", "menu_id:\"%s\"\n", menu_id);
>>
>>    /* Save argc, args to pass as parameters to block arg later. */
>>    menu_args =3D grub_calloc (argc + 1, sizeof (char *));
>> @@ -170,8 +173,12 @@ grub_normal_add_menu_entry (int argc, const char
>> **args,
>>    }
>>
>>    /* Add the menu entry at the end of the list.  */
>> +  int ind=3D0;
>>    while (*last)
>> -    last =3D &(*last)->next;
>> +    {
>> +      ind++;
>> +      last =3D &(*last)->next;
>> +    }
>>
>>    *last =3D grub_zalloc (sizeof (**last));
>>    if (! *last)
>> @@ -188,8 +195,11 @@ grub_normal_add_menu_entry (int argc, const char
>> **args,
>>    (*last)->args =3D menu_args;
>>    (*last)->sourcecode =3D menu_sourcecode;
>>    (*last)->submenu =3D submenu;
>> +  (*last)->bls =3D bls;
>>
>>    menu->size++;
>> +  if (index)
>> +    *index =3D ind;
>>    return GRUB_ERR_NONE;
>>
>>   fail:
>> @@ -286,7 +296,8 @@ grub_cmd_menuentry (grub_extcmd_context_t ctxt, int
>> argc, char **args)
>>                                        users,
>>                                        ctxt->state[2].arg, 0,
>>                                        ctxt->state[3].arg,
>> -                                      ctxt->extcmd->cmd->name[0] =3D=3D=
 's');
>> +                                      ctxt->extcmd->cmd->name[0] =3D=3D=
 's',
>> +                                      NULL, NULL);
>>
>>    src =3D args[argc - 1];
>>    args[argc - 1] =3D NULL;
>> @@ -303,7 +314,8 @@ grub_cmd_menuentry (grub_extcmd_context_t ctxt, int
>> argc, char **args)
>>                                   ctxt->state[0].args, ctxt->state[4].ar=
g,
>>                                   users,
>>                                   ctxt->state[2].arg, prefix, src + 1,
>> -                                 ctxt->extcmd->cmd->name[0] =3D=3D 's')=
;
>> +                                 ctxt->extcmd->cmd->name[0] =3D=3D 's',=
 NULL,
>> +                                 NULL);
>>
>>    src[len - 1] =3D ch;
>>    args[argc - 1] =3D src;
>> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
>> index 08f48c71d..1317279c0 100644
>> --- a/grub-core/normal/main.c
>> +++ b/grub-core/normal/main.c
>> @@ -21,6 +21,7 @@
>>  #include <grub/net.h>
>>  #include <grub/normal.h>
>>  #include <grub/dl.h>
>> +#include <grub/menu.h>
>>  #include <grub/misc.h>
>>  #include <grub/file.h>
>>  #include <grub/mm.h>
>> @@ -70,6 +71,11 @@ grub_normal_free_menu (grub_menu_t menu)
>>           grub_free (entry->args);
>>         }
>>
>> +      if (entry->bls)
>> +       {
>> +         entry->bls->visible =3D 0;
>> +       }
>> +
>>        grub_free ((void *) entry->id);
>>        grub_free ((void *) entry->users);
>>        grub_free ((void *) entry->title);
>> diff --git a/include/grub/compiler.h b/include/grub/compiler.h
>> index 0c5519387..441a9eca0 100644
>> --- a/include/grub/compiler.h
>> +++ b/include/grub/compiler.h
>> @@ -56,4 +56,6 @@
>>  #  define CLANG_PREREQ(maj,min) 0
>>  #endif
>>
>> +#define UNUSED __attribute__((__unused__))
>> +
>>  #endif /* ! GRUB_COMPILER_HEADER */
>> diff --git a/include/grub/menu.h b/include/grub/menu.h
>> index ee2b5e910..0acdc2aa6 100644
>> --- a/include/grub/menu.h
>> +++ b/include/grub/menu.h
>> @@ -20,6 +20,16 @@
>>  #ifndef GRUB_MENU_HEADER
>>  #define GRUB_MENU_HEADER 1
>>
>> +struct bls_entry
>> +{
>> +  struct bls_entry *next;
>> +  struct bls_entry *prev;
>> +  struct keyval **keyvals;
>> +  int nkeyvals;
>> +  char *filename;
>> +  int visible;
>> +};
>> +
>>  struct grub_menu_entry_class
>>  {
>>    char *name;
>> @@ -60,6 +70,9 @@ struct grub_menu_entry
>>
>>    /* The next element.  */
>>    struct grub_menu_entry *next;
>> +
>> +  /* BLS used to populate the entry */
>> +  struct bls_entry *bls;
>>  };
>>  typedef struct grub_menu_entry *grub_menu_entry_t;
>>
>> diff --git a/include/grub/normal.h b/include/grub/normal.h
>> index 218cbabcc..8839ad85a 100644
>> --- a/include/grub/normal.h
>> +++ b/include/grub/normal.h
>> @@ -145,7 +145,7 @@ grub_normal_add_menu_entry (int argc, const char
>> **args, char **classes,
>>                             const char *id,
>>                             const char *users, const char *hotkey,
>>                             const char *prefix, const char *sourcecode,
>> -                           int submenu);
>> +                           int submenu, int *index, struct bls_entry
>> *bls);
>>
>>  grub_err_t
>>  grub_normal_set_password (const char *user, const char *password);
>> --
>> 2.46.1
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000004035560623826de7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Mon, Sep 30, 2024 at 1:09=E2=80=AF=
PM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmai=
l.com">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex"><div dir=3D"auto">This is already being reviewed in=
 separate thread</div></blockquote><div><br></div><div>I did not see a simi=
lar patch being reviewed before sending the series, so I will drop it. if p=
ossible, can you send the grub-devel archive link? I could not find it thro=
ugh=C2=A0google nor search string field at=C2=A0<a href=3D"https://lists.gn=
u.org/archive/html/grub-devel/">https://lists.gnu.org/archive/html/grub-dev=
el/</a></div><div><br></div><div>=C2=A0<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex"><br><div class=3D"gmail_quote"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">Le lun. 30 sept. 2024, 20:46, Leo Sandoval &lt;<a href=3D=
"mailto:lsandova@redhat.com" target=3D"_blank">lsandova@redhat.com</a>&gt; =
a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1=
ex">From: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" rel=3D"noref=
errer" target=3D"_blank">pjones@redhat.com</a>&gt;<br>
<br>
The BootLoaderSpec (BLS) defines a scheme where different bootloaders can<b=
r>
share a format for boot items and a configuration directory that accepts<br=
>
these common configurations as drop-in files.<br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" rel=3D"=
noreferrer" target=3D"_blank">pjones@redhat.com</a>&gt;<br>
Signed-off-by: Javier Martinez Canillas &lt;<a href=3D"mailto:javierm@redha=
t.com" rel=3D"noreferrer" target=3D"_blank">javierm@redhat.com</a>&gt;<br>
[wjt: some cleanups and fixes]<br>
Signed-off-by: Will Thompson &lt;<a href=3D"mailto:wjt@endlessm.com" rel=3D=
"noreferrer" target=3D"_blank">wjt@endlessm.com</a>&gt;<br>
---<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 |=C2=A0 =C2=A011 +<br>
=C2=A0grub-core/commands/blscfg.c=C2=A0 =C2=A0 | 1177 +++++++++++++++++++++=
+++++++++++<br>
=C2=A0grub-core/commands/legacycfg.c |=C2=A0 =C2=A0 5 +-<br>
=C2=A0grub-core/commands/loadenv.c=C2=A0 =C2=A0|=C2=A0 =C2=A077 +--<br>
=C2=A0grub-core/commands/loadenv.h=C2=A0 =C2=A0|=C2=A0 =C2=A093 +++<br>
=C2=A0grub-core/commands/menuentry.c |=C2=A0 =C2=A020 +-<br>
=C2=A0grub-core/normal/main.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 6 +=
<br>
=C2=A0include/grub/compiler.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 2 +=
<br>
=C2=A0include/grub/menu.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A013 +<br>
=C2=A0include/grub/normal.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=
=A0 2 +-<br>
=C2=A010 files changed, 1324 insertions(+), 82 deletions(-)<br>
=C2=A0create mode 100644 grub-core/commands/blscfg.c<br>
=C2=A0create mode 100644 grub-core/commands/loadenv.h<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 0bffbfea9..47c0fc755 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -842,6 +842,16 @@ module =3D {<br>
=C2=A0 =C2=A0common =3D commands/blocklist.c;<br>
=C2=A0};<br>
<br>
+module =3D {<br>
+=C2=A0 name =3D blscfg;<br>
+=C2=A0 common =3D commands/blscfg.c;<br>
+=C2=A0 common =3D commands/loadenv.h;<br>
+=C2=A0 enable =3D powerpc_ieee1275;<br>
+=C2=A0 enable =3D efi;<br>
+=C2=A0 enable =3D i386_pc;<br>
+=C2=A0 enable =3D emu;<br>
+};<br>
+<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D boot;<br>
=C2=A0 =C2=A0common =3D commands/boot.c;<br>
@@ -1009,6 +1019,7 @@ module =3D {<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D loadenv;<br>
=C2=A0 =C2=A0common =3D commands/loadenv.c;<br>
+=C2=A0 common =3D commands/loadenv.h;<br>
=C2=A0 =C2=A0common =3D lib/envblk.c;<br>
=C2=A0};<br>
<br>
diff --git a/grub-core/commands/blscfg.c b/grub-core/commands/blscfg.c<br>
new file mode 100644<br>
index 000000000..e907a6a5d<br>
--- /dev/null<br>
+++ b/grub-core/commands/blscfg.c<br>
@@ -0,0 +1,1177 @@<br>
+/*-*- Mode: C; c-basic-offset: 2; indent-tabs-mode: t -*-*/<br>
+<br>
+/* bls.c - implementation of the boot loader spec */<br>
+<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *<br>
+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
+ *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
+ *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
+ *=C2=A0 (at your option) any later version.<br>
+ *<br>
+ *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
+ *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
+ *=C2=A0 GNU General Public License for more details.<br>
+ *<br>
+ *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
+ *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
+ */<br>
+<br>
+#include &lt;grub/list.h&gt;<br>
+#include &lt;grub/types.h&gt;<br>
+#include &lt;grub/misc.h&gt;<br>
+#include &lt;grub/mm.h&gt;<br>
+#include &lt;grub/err.h&gt;<br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/extcmd.h&gt;<br>
+#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/fs.h&gt;<br>
+#include &lt;grub/env.h&gt;<br>
+#include &lt;grub/file.h&gt;<br>
+#include &lt;grub/normal.h&gt;<br>
+#include &lt;grub/lib/envblk.h&gt;<br>
+<br>
+#include &lt;stdbool.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+<br>
+#include &quot;loadenv.h&quot;<br>
+<br>
+#define GRUB_BLS_CONFIG_PATH &quot;/loader/entries/&quot;<br>
+#ifdef GRUB_MACHINE_EMU<br>
+#define GRUB_BOOT_DEVICE &quot;/boot&quot;<br>
+#else<br>
+#define GRUB_BOOT_DEVICE &quot;($root)&quot;<br>
+#endif<br>
+<br>
+struct keyval<br>
+{<br>
+=C2=A0 const char *key;<br>
+=C2=A0 char *val;<br>
+};<br>
+<br>
+static struct bls_entry *entries =3D NULL;<br>
+<br>
+#define FOR_BLS_ENTRIES(var) FOR_LIST_ELEMENTS (var, entries)<br>
+<br>
+static int bls_add_keyval(struct bls_entry *entry, char *key, char *val)<b=
r>
+{<br>
+=C2=A0 char *k, *v;<br>
+=C2=A0 struct keyval **kvs, *kv;<br>
+=C2=A0 int new_n =3D entry-&gt;nkeyvals + 1;<br>
+<br>
+=C2=A0 kvs =3D grub_realloc (entry-&gt;keyvals, new_n * sizeof (struct key=
val *));<br>
+=C2=A0 if (!kvs)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_OUT_OF_MEMORY,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;couldn&#39;t find space for BLS entry&quot;);<br>
+=C2=A0 entry-&gt;keyvals =3D kvs;<br>
+<br>
+=C2=A0 kv =3D grub_malloc (sizeof (struct keyval));<br>
+=C2=A0 if (!kv)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_OUT_OF_MEMORY,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;couldn&#39;t find space for BLS entry&quot;);<br>
+<br>
+=C2=A0 k =3D grub_strdup (key);<br>
+=C2=A0 if (!k)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (kv);<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_OUT_OF_MEMORY,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;couldn&#39;t find space for BLS entry&quot;);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 v =3D grub_strdup (val);<br>
+=C2=A0 if (!v)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (k);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (kv);<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_OUT_OF_MEMORY,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;couldn&#39;t find space for BLS entry&quot;);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 kv-&gt;key =3D k;<br>
+=C2=A0 kv-&gt;val =3D v;<br>
+<br>
+=C2=A0 entry-&gt;keyvals[entry-&gt;nkeyvals] =3D kv;<br>
+=C2=A0 grub_dprintf(&quot;blscfg&quot;, &quot;new keyval at %p:%s:%s\n&quo=
t;, entry-&gt;keyvals[entry-&gt;nkeyvals], k, v);<br>
+=C2=A0 entry-&gt;nkeyvals =3D new_n;<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+/* Find they value of the key named by keyname.=C2=A0 If there are allowed=
 to be<br>
+ * more than one, pass a pointer to an int set to -1 the first time, and p=
ass<br>
+ * the same pointer through each time after, and it&#39;ll return them in =
sorted<br>
+ * order as defined in the BLS fragment file */<br>
+static char *bls_get_val(struct bls_entry *entry, const char *keyname, int=
 *last)<br>
+{<br>
+=C2=A0 int idx, start =3D 0;<br>
+=C2=A0 struct keyval *kv =3D NULL;<br>
+<br>
+=C2=A0 if (last)<br>
+=C2=A0 =C2=A0 start =3D *last + 1;<br>
+<br>
+=C2=A0 for (idx =3D start; idx &lt; entry-&gt;nkeyvals; idx++) {<br>
+=C2=A0 =C2=A0 kv =3D entry-&gt;keyvals[idx];<br>
+<br>
+=C2=A0 =C2=A0 if (!grub_strcmp (keyname, kv-&gt;key))<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 if (idx =3D=3D entry-&gt;nkeyvals) {<br>
+=C2=A0 =C2=A0 if (last)<br>
+=C2=A0 =C2=A0 =C2=A0 *last =3D -1;<br>
+=C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 if (last)<br>
+=C2=A0 =C2=A0 *last =3D idx;<br>
+<br>
+=C2=A0 return kv-&gt;val;<br>
+}<br>
+<br>
+#define goto_return(x) ({ ret =3D (x); goto finish; })<br>
+<br>
+/* compare alpha and numeric segments of two versions */<br>
+/* return 1: a is newer than b */<br>
+/*=C2=A0 =C2=A0 =C2=A0 =C2=A0 0: a and b are the same version */<br>
+/*=C2=A0 =C2=A0 =C2=A0 =C2=A0-1: b is newer than a */<br>
+static int vercmp(const char * a, const char * b)<br>
+{<br>
+=C2=A0 =C2=A0 char oldch1, oldch2;<br>
+=C2=A0 =C2=A0 char *abuf, *bbuf;<br>
+=C2=A0 =C2=A0 char *str1, *str2;<br>
+=C2=A0 =C2=A0 char * one, * two;<br>
+=C2=A0 =C2=A0 int rc;<br>
+=C2=A0 =C2=A0 int isnum;<br>
+=C2=A0 =C2=A0 int ret =3D 0;<br>
+<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;blscfg&quot;, &quot;%s comparing %s and %=
s\n&quot;, __func__, a, b);<br>
+=C2=A0 =C2=A0 if (!grub_strcmp(a, b))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+<br>
+=C2=A0 =C2=A0 abuf =3D grub_malloc(grub_strlen(a) + 1);<br>
+=C2=A0 =C2=A0 bbuf =3D grub_malloc(grub_strlen(b) + 1);<br>
+=C2=A0 =C2=A0 str1 =3D abuf;<br>
+=C2=A0 =C2=A0 str2 =3D bbuf;<br>
+=C2=A0 =C2=A0 grub_strcpy(str1, a);<br>
+=C2=A0 =C2=A0 grub_strcpy(str2, b);<br>
+<br>
+=C2=A0 =C2=A0 one =3D str1;<br>
+=C2=A0 =C2=A0 two =3D str2;<br>
+<br>
+=C2=A0 =C2=A0 /* loop through each version segment of str1 and str2 and co=
mpare them */<br>
+=C2=A0 =C2=A0 while (*one || *two) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0while (*one &amp;&amp; !grub_isalnum(*one) &amp=
;&amp; *one !=3D &#39;~&#39; &amp;&amp; *one !=3D &#39;+&#39;) one++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0while (*two &amp;&amp; !grub_isalnum(*two) &amp=
;&amp; *two !=3D &#39;~&#39; &amp;&amp; *two !=3D &#39;+&#39;) two++;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* handle the tilde separator, it sorts before =
everything else */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*one =3D=3D &#39;~&#39; || *two =3D=3D &#39=
;~&#39;) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (*one !=3D &#39;~&#39;) goto_r=
eturn (1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (*two !=3D &#39;~&#39;) goto_r=
eturn (-1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0one++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0two++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Handle plus separator. Concept is the same a=
s tilde,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * except that if one of the strings ends (base=
 version),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * the other is considered as higher version.<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*one =3D=3D &#39;+&#39; || *two =3D=3D &#39=
;+&#39;) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!*one) return -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!*two) return 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (*one !=3D &#39;+&#39;) goto_r=
eturn (1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (*two !=3D &#39;+&#39;) goto_r=
eturn (-1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0one++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0two++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* If we ran to the end of either, we are finis=
hed with the loop */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!(*one &amp;&amp; *two)) break;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0str1 =3D one;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0str2 =3D two;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* grab first completely alpha or completely nu=
meric segment */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* leave one and two pointing to the start of t=
he alpha or numeric */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* segment and walk str1 and str2 to end of seg=
ment */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_isdigit(*str1)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (*str1 &amp;&amp; grub_isdi=
git(*str1)) str1++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (*str2 &amp;&amp; grub_isdi=
git(*str2)) str2++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0isnum =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (*str1 &amp;&amp; grub_isal=
pha(*str1)) str1++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (*str2 &amp;&amp; grub_isal=
pha(*str2)) str2++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0isnum =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* save character at the end of the alpha or nu=
meric segment */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* so that they can be restored after the compa=
rison */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0oldch1 =3D *str1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*str1 =3D &#39;\0&#39;;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0oldch2 =3D *str2;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*str2 =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* this cannot happen, as we previously tested =
to make sure that */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* the first string has a non-null segment */<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (one =3D=3D str1) goto_return(-1);=C2=A0 =C2=
=A0 =C2=A0 =C2=A0/* arbitrary */<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* take care of the case where the two version =
segments are */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* different types: one numeric, the other alph=
a (i.e. empty) */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* numeric segments are always newer than alpha=
 segments */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* XXX See patch #60884 (and details) from bugz=
illa #50977. */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (two =3D=3D str2) goto_return (isnum ? 1 : -=
1);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (isnum) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_size_t onelen, twolen;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* this used to be done by conver=
ting the digit segments */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* to ints using atoi() - it&#39;=
s changed because long=C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* digit segments can overflow an=
 int - this should fix that. */<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* throw away any leading zeros -=
 it&#39;s a number, right? */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (*one =3D=3D &#39;0&#39;) o=
ne++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (*two =3D=3D &#39;0&#39;) t=
wo++;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* whichever number has more digi=
ts wins */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0onelen =3D grub_strlen(one);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0twolen =3D grub_strlen(two);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (onelen &gt; twolen) goto_retu=
rn (1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (twolen &gt; onelen) goto_retu=
rn (-1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* grub_strcmp will return which one is greater=
 - even if the two */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* segments are alpha or if they are numeric.=
=C2=A0 don&#39;t return=C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* if they are equal because there might be mor=
e segments to */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* compare */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0rc =3D grub_strcmp(one, two);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rc) goto_return (rc &lt; 1 ? -1 : 1);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* restore character that was replaced by null =
above */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*str1 =3D oldch1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0one =3D str1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*str2 =3D oldch2;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0two =3D str2;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 /* this catches the case where all numeric and alpha segment=
s have */<br>
+=C2=A0 =C2=A0 /* compared identically but the segment sepparating characte=
rs were */<br>
+=C2=A0 =C2=A0 /* different */<br>
+=C2=A0 =C2=A0 if ((!*one) &amp;&amp; (!*two)) goto_return (0);<br>
+<br>
+=C2=A0 =C2=A0 /* whichever version still has characters left over wins */<=
br>
+=C2=A0 =C2=A0 if (!*one) goto_return (-1); else goto_return (1);<br>
+<br>
+finish:<br>
+=C2=A0 =C2=A0 grub_free (abuf);<br>
+=C2=A0 =C2=A0 grub_free (bbuf);<br>
+=C2=A0 =C2=A0 return ret;<br>
+}<br>
+<br>
+/* returns name/version/release */<br>
+/* NULL string pointer returned if nothing found */<br>
+static void<br>
+split_package_string (char *package_string, char **name,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0char **version, char **release)<br>
+{<br>
+=C2=A0 char *package_version, *package_release;<br>
+<br>
+=C2=A0 /* Release */<br>
+=C2=A0 package_release =3D grub_strrchr (package_string, &#39;-&#39;);<br>
+<br>
+=C2=A0 if (package_release !=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 *package_release++ =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 *release =3D package_release;<br>
+<br>
+=C2=A0 if (name =3D=3D NULL)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 *version =3D package_string;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* Version */<br>
+=C2=A0 =C2=A0 =C2=A0 package_version =3D grub_strrchr(package_string, &#39=
;-&#39;);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (package_version !=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*package_version++ =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 *version =3D package_version;<br>
+=C2=A0 =C2=A0 =C2=A0 /* Name */<br>
+=C2=A0 =C2=A0 =C2=A0 *name =3D package_string;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /* Bubble up non-null values from release to name */<br>
+=C2=A0 if (name !=3D NULL &amp;&amp; *name =3D=3D NULL)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 *name =3D (*version =3D=3D NULL ? *release : *version=
);<br>
+=C2=A0 =C2=A0 =C2=A0 *version =3D *release;<br>
+=C2=A0 =C2=A0 =C2=A0 *release =3D NULL;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 if (*version =3D=3D NULL)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 *version =3D *release;<br>
+=C2=A0 =C2=A0 =C2=A0 *release =3D NULL;<br>
+=C2=A0 =C2=A0 }<br>
+}<br>
+<br>
+static int<br>
+split_cmp(char *nvr0, char *nvr1, int has_name)<br>
+{<br>
+=C2=A0 int ret =3D 0;<br>
+=C2=A0 char *name0, *version0, *release0;<br>
+=C2=A0 char *name1, *version1, *release1;<br>
+<br>
+=C2=A0 split_package_string(nvr0, has_name ? &amp;name0 : NULL, &amp;versi=
on0, &amp;release0);<br>
+=C2=A0 split_package_string(nvr1, has_name ? &amp;name1 : NULL, &amp;versi=
on1, &amp;release1);<br>
+<br>
+=C2=A0 if (has_name)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 ret =3D vercmp(name0 =3D=3D NULL ? &quot;&quot; : nam=
e0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 name1 =3D=
=3D NULL ? &quot;&quot; : name1);<br>
+=C2=A0 =C2=A0 =C2=A0 if (ret !=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return ret;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 ret =3D vercmp(version0 =3D=3D NULL ? &quot;&quot; : version0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 version1 =3D=3D NULL ? &q=
uot;&quot; : version1);<br>
+=C2=A0 if (ret !=3D 0)<br>
+=C2=A0 =C2=A0 return ret;<br>
+<br>
+=C2=A0 ret =3D vercmp(release0 =3D=3D NULL ? &quot;&quot; : release0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 release1 =3D=3D NULL ? &q=
uot;&quot; : release1);<br>
+=C2=A0 return ret;<br>
+}<br>
+<br>
+/* return 1: e0 is newer than e1 */<br>
+/*=C2=A0 =C2=A0 =C2=A0 =C2=A0 0: e0 and e1 are the same version */<br>
+/*=C2=A0 =C2=A0 =C2=A0 =C2=A0-1: e1 is newer than e0 */<br>
+static int bls_cmp(const struct bls_entry *e0, const struct bls_entry *e1)=
<br>
+{<br>
+=C2=A0 char *id0, *id1;<br>
+=C2=A0 int r;<br>
+<br>
+=C2=A0 id0 =3D grub_strdup(e0-&gt;filename);<br>
+=C2=A0 id1 =3D grub_strdup(e1-&gt;filename);<br>
+<br>
+=C2=A0 r =3D split_cmp(id0, id1, 1);<br>
+<br>
+=C2=A0 grub_free(id0);<br>
+=C2=A0 grub_free(id1);<br>
+<br>
+=C2=A0 return r;<br>
+}<br>
+<br>
+static void list_add_tail(struct bls_entry *head, struct bls_entry *item)<=
br>
+{<br>
+=C2=A0 item-&gt;next =3D head;<br>
+=C2=A0 if (head-&gt;prev)<br>
+=C2=A0 =C2=A0 head-&gt;prev-&gt;next =3D item;<br>
+=C2=A0 item-&gt;prev =3D head-&gt;prev;<br>
+=C2=A0 head-&gt;prev =3D item;<br>
+}<br>
+<br>
+static int bls_add_entry(struct bls_entry *entry)<br>
+{<br>
+=C2=A0 struct bls_entry *e, *last =3D NULL;<br>
+=C2=A0 int rc;<br>
+<br>
+=C2=A0 if (!entries) {<br>
+=C2=A0 =C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;Add entry with id \&=
quot;%s\&quot;\n&quot;, entry-&gt;filename);<br>
+=C2=A0 =C2=A0 entries =3D entry;<br>
+=C2=A0 =C2=A0 return 0;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 FOR_BLS_ENTRIES(e) {<br>
+=C2=A0 =C2=A0 rc =3D bls_cmp(entry, e);<br>
+<br>
+=C2=A0 =C2=A0 if (!rc)<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_BAD_ARGUMENT;<br>
+<br>
+=C2=A0 =C2=A0 if (rc =3D=3D 1) {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;Add entry wit=
h id \&quot;%s\&quot;\n&quot;, entry-&gt;filename);<br>
+=C2=A0 =C2=A0 =C2=A0 list_add_tail (e, entry);<br>
+=C2=A0 =C2=A0 =C2=A0 if (e =3D=3D entries) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0entries =3D entry;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0entry-&gt;prev =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 last =3D e;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 if (last) {<br>
+=C2=A0 =C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;Add entry with id \&=
quot;%s\&quot;\n&quot;, entry-&gt;filename);<br>
+=C2=A0 =C2=A0 last-&gt;next =3D entry;<br>
+=C2=A0 =C2=A0 entry-&gt;prev =3D last;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+struct read_entry_info {<br>
+=C2=A0 const char *devid;<br>
+=C2=A0 const char *dirname;<br>
+=C2=A0 grub_file_t file;<br>
+};<br>
+<br>
+static int read_entry (<br>
+=C2=A0 =C2=A0 const char *filename,<br>
+=C2=A0 =C2=A0 const struct grub_dirhook_info *dirhook_info UNUSED,<br>
+=C2=A0 =C2=A0 void *data)<br>
+{<br>
+=C2=A0 grub_size_t m =3D 0, n, clip =3D 0;<br>
+=C2=A0 int rc =3D 0;<br>
+=C2=A0 char *p =3D NULL;<br>
+=C2=A0 grub_file_t f =3D NULL;<br>
+=C2=A0 struct bls_entry *entry;<br>
+=C2=A0 struct read_entry_info *info =3D (struct read_entry_info *)data;<br=
>
+<br>
+=C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;filename: \&quot;%s\&quot;\=
n&quot;, filename);<br>
+<br>
+=C2=A0 n =3D grub_strlen (filename);<br>
+<br>
+=C2=A0 if (info-&gt;file)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 f =3D info-&gt;file;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (filename[0] =3D=3D &#39;.&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (n &lt;=3D 5)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_strcmp (filename + n - 5, &quot;.conf&quot;)=
 !=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 p =3D grub_xasprintf (&quot;(%s)%s/%s&quot;, info-&gt=
;devid, info-&gt;dirname, filename);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 f =3D grub_file_open (p, GRUB_FILE_TYPE_CONFIG);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!f)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0goto finish;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 entry =3D grub_zalloc (sizeof (*entry));<br>
+=C2=A0 if (!entry)<br>
+=C2=A0 =C2=A0 goto finish;<br>
+<br>
+=C2=A0 if (info-&gt;file)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 char *slash;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (n &gt; 5 &amp;&amp; !grub_strcmp (filename + n - =
5, &quot;.conf&quot;) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0clip =3D 5;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 slash =3D grub_strrchr (filename, &#39;/&#39;);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!slash)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0slash =3D grub_strrchr (filename, &#39;\\&#39;)=
;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 while (*slash =3D=3D &#39;/&#39; || *slash =3D=3D &#3=
9;\\&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0slash++;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 m =3D slash ? slash - filename : 0;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 m =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 clip =3D 5;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 n -=3D m;<br>
+<br>
+=C2=A0 entry-&gt;filename =3D grub_strndup(filename + m, n - clip);<br>
+=C2=A0 if (!entry-&gt;filename)<br>
+=C2=A0 =C2=A0 goto finish;<br>
+<br>
+=C2=A0 entry-&gt;filename[n - 5] =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 for (;;)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 char *buf;<br>
+=C2=A0 =C2=A0 =C2=A0 char *separator;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 buf =3D grub_file_getline (f);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!buf)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 while (buf &amp;&amp; buf[0] &amp;&amp; (buf[0] =3D=
=3D &#39; &#39; || buf[0] =3D=3D &#39;\t&#39;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0buf++;<br>
+=C2=A0 =C2=A0 =C2=A0 if (buf[0] =3D=3D &#39;#&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 separator =3D grub_strchr (buf, &#39; &#39;);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (!separator)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0separator =3D grub_strchr (buf, &#39;\t&#39;);<=
br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (!separator || separator[1] =3D=3D &#39;\0&#39;)<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (buf);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 separator[0] =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 do {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0separator++;<br>
+=C2=A0 =C2=A0 =C2=A0 } while (*separator =3D=3D &#39; &#39; || *separator =
=3D=3D &#39;\t&#39;);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 rc =3D bls_add_keyval (entry, buf, separator);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (buf);<br>
+=C2=A0 =C2=A0 =C2=A0 if (rc &lt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 if (!rc)<br>
+=C2=A0 =C2=A0 =C2=A0 bls_add_entry(entry);<br>
+<br>
+finish:<br>
+=C2=A0 if (p)<br>
+=C2=A0 =C2=A0 grub_free (p);<br>
+<br>
+=C2=A0 if (f)<br>
+=C2=A0 =C2=A0 grub_file_close (f);<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static grub_envblk_t saved_env =3D NULL;<br>
+<br>
+static int UNUSED<br>
+save_var (const char *name, const char *value, void *whitelist UNUSED)<br>
+{<br>
+=C2=A0 const char *val =3D grub_env_get (name);<br>
+=C2=A0 grub_dprintf(&quot;blscfg&quot;, &quot;saving \&quot;%s\&quot;\n&qu=
ot;, name);<br>
+<br>
+=C2=A0 if (val)<br>
+=C2=A0 =C2=A0 grub_envblk_set (saved_env, name, value);<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static int UNUSED<br>
+unset_var (const char *name, const char *value UNUSED, void *whitelist)<br=
>
+{<br>
+=C2=A0 grub_dprintf(&quot;blscfg&quot;, &quot;restoring \&quot;%s\&quot;\n=
&quot;, name);<br>
+=C2=A0 if (! whitelist)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_env_unset (name);<br>
+=C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (test_whitelist_membership (name,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (const grub_env_whitelist_t *) white=
list))<br>
+=C2=A0 =C2=A0 grub_env_unset (name);<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static char **bls_make_list (struct bls_entry *entry, const char *key, int=
 *num)<br>
+{<br>
+=C2=A0 int last =3D -1;<br>
+=C2=A0 char *val;<br>
+<br>
+=C2=A0 int nlist =3D 0;<br>
+=C2=A0 char **list =3D NULL;<br>
+<br>
+=C2=A0 list =3D grub_malloc (sizeof (char *));<br>
+=C2=A0 if (!list)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 list[0] =3D NULL;<br>
+<br>
+=C2=A0 while (1)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 char **new;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 val =3D bls_get_val (entry, key, &amp;last);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!val)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 new =3D grub_realloc (list, (nlist + 2) * sizeof (cha=
r *));<br>
+=C2=A0 =C2=A0 =C2=A0 if (!new)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 list =3D new;<br>
+=C2=A0 =C2=A0 =C2=A0 list[nlist++] =3D val;<br>
+=C2=A0 =C2=A0 =C2=A0 list[nlist] =3D NULL;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 if (!nlist)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (list);<br>
+=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (num)<br>
+=C2=A0 =C2=A0 *num =3D nlist;<br>
+<br>
+=C2=A0 return list;<br>
+}<br>
+<br>
+static char *field_append(bool is_var, char *buffer, const char *start, co=
nst char *end)<br>
+{<br>
+=C2=A0 char *tmp =3D grub_strndup(start, end - start + 1);<br>
+=C2=A0 const char *field =3D tmp;<br>
+=C2=A0 int term =3D is_var ? 2 : 1;<br>
+<br>
+=C2=A0 if (is_var) {<br>
+=C2=A0 =C2=A0 field =3D grub_env_get (tmp);<br>
+=C2=A0 =C2=A0 if (!field)<br>
+=C2=A0 =C2=A0 =C2=A0 return buffer;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 if (!buffer)<br>
+=C2=A0 =C2=A0 buffer =3D grub_zalloc (grub_strlen(field) + term);<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 buffer =3D grub_realloc (buffer, grub_strlen(buffer) + grub_=
strlen(field) + term);<br>
+<br>
+=C2=A0 if (!buffer)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 tmp =3D buffer + grub_strlen(buffer);<br>
+=C2=A0 tmp =3D grub_stpcpy (tmp, field);<br>
+<br>
+=C2=A0 if (is_var)<br>
+=C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy (tmp, &quot; &quot;);<br>
+<br>
+=C2=A0 return buffer;<br>
+}<br>
+<br>
+static char *expand_val(const char *value)<br>
+{<br>
+=C2=A0 char *buffer =3D NULL;<br>
+=C2=A0 const char *start =3D value;<br>
+=C2=A0 const char *end =3D value;<br>
+=C2=A0 bool is_var =3D false;<br>
+<br>
+=C2=A0 if (!value)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 while (*value) {<br>
+=C2=A0 =C2=A0 if (*value =3D=3D &#39;$&#39;) {<br>
+=C2=A0 =C2=A0 =C2=A0 if (start !=3D end) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0buffer =3D field_append(is_var, buffer, start, =
end);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!buffer)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 is_var =3D true;<br>
+=C2=A0 =C2=A0 =C2=A0 start =3D value + 1;<br>
+=C2=A0 =C2=A0 } else if (is_var) {<br>
+=C2=A0 =C2=A0 =C2=A0 if (!grub_isalnum(*value) &amp;&amp; *value !=3D &#39=
;_&#39;) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0buffer =3D field_append(is_var, buffer, start, =
end);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0is_var =3D false;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0start =3D value;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*start =3D=3D &#39; &#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0start++;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 end =3D value;<br>
+=C2=A0 =C2=A0 value++;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 if (start !=3D end) {<br>
+=C2=A0 =C2=A0 buffer =3D field_append(is_var, buffer, start, end);<br>
+=C2=A0 =C2=A0 if (!buffer)<br>
+=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 return buffer;<br>
+}<br>
+<br>
+static char **early_initrd_list (const char *initrd)<br>
+{<br>
+=C2=A0 int nlist =3D 0;<br>
+=C2=A0 char **list =3D NULL;<br>
+=C2=A0 char *separator;<br>
+<br>
+=C2=A0 while ((separator =3D grub_strchr (initrd, &#39; &#39;)))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 list =3D grub_realloc (list, (nlist + 2) * sizeof (ch=
ar *));<br>
+=C2=A0 =C2=A0 =C2=A0 if (!list)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 list[nlist++] =3D grub_strndup(initrd, separator - in=
itrd);<br>
+=C2=A0 =C2=A0 =C2=A0 list[nlist] =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 initrd =3D separator + 1;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 list =3D grub_realloc (list, (nlist + 2) * sizeof (char *));<br>
+=C2=A0 if (!list)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 list[nlist++] =3D grub_strndup(initrd, grub_strlen(initrd));<br>
+=C2=A0 list[nlist] =3D NULL;<br>
+<br>
+=C2=A0 return list;<br>
+}<br>
+<br>
+static void create_entry (struct bls_entry *entry)<br>
+{<br>
+=C2=A0 int argc =3D 0;<br>
+=C2=A0 const char **argv =3D NULL;<br>
+<br>
+=C2=A0 char *title =3D NULL;<br>
+=C2=A0 char *clinux =3D NULL;<br>
+=C2=A0 char *options =3D NULL;<br>
+=C2=A0 char **initrds =3D NULL;<br>
+=C2=A0 char *initrd =3D NULL;<br>
+=C2=A0 const char *early_initrd =3D NULL;<br>
+=C2=A0 char **early_initrds =3D NULL;<br>
+=C2=A0 char *initrd_prefix =3D NULL;<br>
+=C2=A0 char *devicetree =3D NULL;<br>
+=C2=A0 char *dt =3D NULL;<br>
+=C2=A0 char *id =3D entry-&gt;filename;<br>
+=C2=A0 char *dotconf =3D id;<br>
+=C2=A0 char *hotkey =3D NULL;<br>
+<br>
+=C2=A0 char *users =3D NULL;<br>
+=C2=A0 char **classes =3D NULL;<br>
+<br>
+=C2=A0 char **args =3D NULL;<br>
+<br>
+=C2=A0 char *src =3D NULL;<br>
+=C2=A0 int i, index;<br>
+=C2=A0 bool add_dt_prefix =3D false;<br>
+<br>
+=C2=A0 grub_dprintf(&quot;blscfg&quot;, &quot;%s got here\n&quot;, __func_=
_);<br>
+=C2=A0 clinux =3D bls_get_val (entry, &quot;linux&quot;, NULL);<br>
+=C2=A0 if (!clinux)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;Skipping file=
 %s with no &#39;linux&#39; key.\n&quot;, entry-&gt;filename);<br>
+=C2=A0 =C2=A0 =C2=A0 goto finish;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /*<br>
+=C2=A0 =C2=A0* strip the &quot;.conf&quot; off the end before we make it o=
ur &quot;id&quot; field.<br>
+=C2=A0 =C2=A0*/<br>
+=C2=A0 do<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 dotconf =3D grub_strstr(dotconf, &quot;.conf&quot;);<=
br>
+=C2=A0 =C2=A0 } while (dotconf !=3D NULL &amp;&amp; dotconf[5] !=3D &#39;\=
0&#39;);<br>
+=C2=A0 if (dotconf)<br>
+=C2=A0 =C2=A0 dotconf[0] =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 title =3D bls_get_val (entry, &quot;title&quot;, NULL);<br>
+=C2=A0 options =3D expand_val (bls_get_val (entry, &quot;options&quot;, NU=
LL));<br>
+<br>
+=C2=A0 if (!options)<br>
+=C2=A0 =C2=A0 options =3D expand_val (grub_env_get(&quot;default_kernelopt=
s&quot;));<br>
+<br>
+=C2=A0 initrds =3D bls_make_list (entry, &quot;initrd&quot;, NULL);<br>
+<br>
+=C2=A0 devicetree =3D expand_val (bls_get_val (entry, &quot;devicetree&quo=
t;, NULL));<br>
+<br>
+=C2=A0 if (!devicetree)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 devicetree =3D expand_val (grub_env_get(&quot;devicet=
ree&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 add_dt_prefix =3D true;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 hotkey =3D bls_get_val (entry, &quot;grub_hotkey&quot;, NULL);<br>
+=C2=A0 users =3D expand_val (bls_get_val (entry, &quot;grub_users&quot;, N=
ULL));<br>
+=C2=A0 classes =3D bls_make_list (entry, &quot;grub_class&quot;, NULL);<br=
>
+=C2=A0 args =3D bls_make_list (entry, &quot;grub_arg&quot;, &amp;argc);<br=
>
+<br>
+=C2=A0 argc +=3D 1;<br>
+=C2=A0 argv =3D grub_malloc ((argc + 1) * sizeof (char *));<br>
+=C2=A0 argv[0] =3D title ? title : clinux;<br>
+=C2=A0 for (i =3D 1; i &lt; argc; i++)<br>
+=C2=A0 =C2=A0 argv[i] =3D args[i-1];<br>
+=C2=A0 argv[argc] =3D NULL;<br>
+<br>
+=C2=A0 early_initrd =3D grub_env_get(&quot;early_initrd&quot;);<br>
+<br>
+=C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;adding menu entry for \&quo=
t;%s\&quot; with id \&quot;%s\&quot;\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0title, id);<br>
+=C2=A0 if (early_initrd)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 early_initrds =3D early_initrd_list(early_initrd);<br=
>
+=C2=A0 =C2=A0 =C2=A0 if (!early_initrds)<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(&quot;ou=
t of memory&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0goto finish;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (initrds !=3D NULL &amp;&amp; initrds[0] !=3D NULL=
)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0initrd_prefix =3D grub_strrchr (initrds[=
0], &#39;/&#39;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0initrd_prefix =3D grub_strndup(initrds[0=
], initrd_prefix - initrds[0] + 1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0initrd_prefix =3D grub_strrchr (clinux, =
&#39;/&#39;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0initrd_prefix =3D grub_strndup(clinux, i=
nitrd_prefix - clinux + 1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (!initrd_prefix)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(&=
quot;out of memory&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto finish;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (early_initrds || initrds)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 int initrd_size =3D sizeof (&quot;initrd&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 char *tmp;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; early_initrds !=3D NULL &amp;&amp; earl=
y_initrds[i] !=3D NULL; i++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0initrd_size +=3D sizeof (&quot; &quot; GRUB_BOO=
T_DEVICE) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 + grub_strlen(initrd_prefix)=C2=A0 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 + grub_strlen (early_initrds[i]) + 1;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; initrds !=3D NULL &amp;&amp; initrds[i]=
 !=3D NULL; i++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0initrd_size +=3D sizeof (&quot; &quot; GRUB_BOO=
T_DEVICE) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 + grub_strlen (initrds[i]) + 1;<br>
+=C2=A0 =C2=A0 =C2=A0 initrd_size +=3D 1;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 initrd =3D grub_malloc (initrd_size);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!initrd)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(&=
quot;out of memory&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto finish;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy(initrd, &quot;initrd&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; early_initrds !=3D NULL &amp;&amp; earl=
y_initrds[i] !=3D NULL; i++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;blscfg&quot;, &quot;=
adding early initrd %s\n&quot;, early_initrds[i]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D grub_stpcpy (tmp, &quot; &quot; =
GRUB_BOOT_DEVICE);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D grub_stpcpy (tmp, initrd_prefix)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D grub_stpcpy (tmp, early_initrds[=
i]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free(early_initrds[i]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; initrds !=3D NULL &amp;&amp; initrds[i]=
 !=3D NULL; i++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;blscfg&quot;, &quot;=
adding initrd %s\n&quot;, initrds[i]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D grub_stpcpy (tmp, &quot; &quot; =
GRUB_BOOT_DEVICE);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D grub_stpcpy (tmp, initrds[i]);<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy (tmp, &quot;\n&quot;);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (devicetree)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 char *prefix =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 int dt_size;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (add_dt_prefix)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0prefix =3D grub_strrchr (clinux, &#39;/&=
#39;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0prefix =3D grub_strndup(clinux, prefix -=
 clinux + 1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!prefix)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_OUT_O=
F_MEMORY, N_(&quot;out of memory&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto finish;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 dt_size =3D sizeof(&quot;devicetree &quot; GRUB_BOOT_=
DEVICE) + grub_strlen(devicetree) + 1;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (add_dt_prefix)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dt_size +=3D grub_strlen(prefix);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 dt =3D grub_malloc (dt_size);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!dt)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(=
&quot;out of memory&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 goto finish;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 char *tmp =3D dt;<br>
+=C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy (dt, &quot;devicetree&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy (tmp, &quot; &quot; GRUB_BOOT_DEV=
ICE);<br>
+=C2=A0 =C2=A0 =C2=A0 if (add_dt_prefix)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy (tmp, prefix);<br>
+=C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy (tmp, devicetree);<br>
+=C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy (tmp, &quot;\n&quot;);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free(prefix);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_dprintf (&quot;blscfg2&quot;, &quot;devicetree %s for id:\&quo=
t;%s\&quot;\n&quot;, dt, id);<br>
+<br>
+=C2=A0 const char *sdval =3D grub_env_get(&quot;save_default&quot;);<br>
+=C2=A0 bool savedefault =3D ((NULL !=3D sdval) &amp;&amp; (grub_strcmp(sdv=
al, &quot;true&quot;) =3D=3D 0));<br>
+=C2=A0 src =3D grub_xasprintf (&quot;%sload_video\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;set gfxpayload=3Dkeep\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;insmod gzio\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;linux %s%s%s%s\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;%s%s&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0savedefault ? &quot;savedefault\n&quot; : &quot;&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0GRUB_BOOT_DEVICE, clinux, options ? &quot; &quot; : &quot;&quot;,=
 options ? options : &quot;&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0initrd ? initrd : &quot;&quot;, dt ? dt : &quot;&quot;);<br>
+<br>
+=C2=A0 grub_normal_add_menu_entry (argc, argv, classes, id, users, hotkey,=
 NULL, src, 0, &amp;index, entry);<br>
+=C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;Added entry %d id:\&quot;%s=
\&quot;\n&quot;, index, id);<br>
+<br>
+finish:<br>
+=C2=A0 grub_free (dt);<br>
+=C2=A0 grub_free (initrd);<br>
+=C2=A0 grub_free (initrd_prefix);<br>
+=C2=A0 grub_free (early_initrds);<br>
+=C2=A0 grub_free (devicetree);<br>
+=C2=A0 grub_free (initrds);<br>
+=C2=A0 grub_free (options);<br>
+=C2=A0 grub_free (classes);<br>
+=C2=A0 grub_free (args);<br>
+=C2=A0 grub_free (argv);<br>
+=C2=A0 grub_free (src);<br>
+}<br>
+<br>
+struct find_entry_info {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0const char *dirname;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0const char *devid;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_device_t dev;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_fs_t fs;<br>
+};<br>
+<br>
+/*<br>
+ * info: the filesystem object the file is on.<br>
+ */<br>
+static int find_entry (struct find_entry_info *info)<br>
+{<br>
+=C2=A0 struct read_entry_info read_entry_info;<br>
+=C2=A0 grub_fs_t blsdir_fs =3D NULL;<br>
+=C2=A0 grub_device_t blsdir_dev =3D NULL;<br>
+=C2=A0 const char *blsdir =3D info-&gt;dirname;<br>
+=C2=A0 int fallback =3D 0;<br>
+=C2=A0 int r =3D 0;<br>
+<br>
+=C2=A0 if (!blsdir) {<br>
+=C2=A0 =C2=A0 blsdir =3D grub_env_get (&quot;blsdir&quot;);<br>
+=C2=A0 =C2=A0 if (!blsdir)<br>
+=C2=A0 =C2=A0 =C2=A0 blsdir =3D GRUB_BLS_CONFIG_PATH;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 read_entry_info.file =3D NULL;<br>
+=C2=A0 read_entry_info.dirname =3D blsdir;<br>
+<br>
+=C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;scanning blsdir: %s\n&quot;=
, blsdir);<br>
+<br>
+=C2=A0 blsdir_dev =3D info-&gt;dev;<br>
+=C2=A0 blsdir_fs =3D info-&gt;fs;<br>
+=C2=A0 read_entry_info.devid =3D info-&gt;devid;<br>
+<br>
+read_fallback:<br>
+=C2=A0 r =3D blsdir_fs-&gt;fs_dir (blsdir_dev, read_entry_info.dirname, re=
ad_entry,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &amp;read_entry_info);<br>
+=C2=A0 if (r !=3D 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;read_entry re=
turned error\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_err_t e;<br>
+=C2=A0 =C2=A0 =C2=A0 do<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e =3D grub_error_pop();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0} while (e);<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 if (r &amp;&amp; !info-&gt;dirname &amp;&amp; !fallback) {<br>
+=C2=A0 =C2=A0 read_entry_info.dirname =3D &quot;/boot&quot; GRUB_BLS_CONFI=
G_PATH;<br>
+=C2=A0 =C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;Entries weren&#39;t =
found in %s, fallback to %s\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0blsdir, read=
_entry_info.dirname);<br>
+=C2=A0 =C2=A0 fallback =3D 1;<br>
+=C2=A0 =C2=A0 goto read_fallback;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static grub_err_t<br>
+bls_load_entries (const char *path)<br>
+{<br>
+=C2=A0 grub_size_t len;<br>
+=C2=A0 grub_fs_t fs;<br>
+=C2=A0 grub_device_t dev;<br>
+=C2=A0 static grub_err_t r;<br>
+=C2=A0 const char *devid =3D NULL;<br>
+=C2=A0 char *blsdir =3D NULL;<br>
+=C2=A0 struct find_entry_info info =3D {<br>
+=C2=A0 =C2=A0 =C2=A0 .dev =3D NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 .fs =3D NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 .dirname =3D NULL,<br>
+=C2=A0 };<br>
+=C2=A0 struct read_entry_info rei =3D {<br>
+=C2=A0 =C2=A0 =C2=A0 .devid =3D NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 .dirname =3D NULL,<br>
+=C2=A0 };<br>
+<br>
+=C2=A0 if (path) {<br>
+=C2=A0 =C2=A0 len =3D grub_strlen (path);<br>
+=C2=A0 =C2=A0 if (grub_strcmp (path + len - 5, &quot;.conf&quot;) =3D=3D 0=
) {<br>
+=C2=A0 =C2=A0 =C2=A0 rei.file =3D grub_file_open (path, GRUB_FILE_TYPE_CON=
FIG);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!rei.file)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 /*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* read_entry() closes the file<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
+=C2=A0 =C2=A0 =C2=A0 return read_entry(path, NULL, &amp;rei);<br>
+=C2=A0 =C2=A0 } else if (path[0] =3D=3D &#39;(&#39;) {<br>
+=C2=A0 =C2=A0 =C2=A0 devid =3D path + 1;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 blsdir =3D grub_strchr (path, &#39;)&#39;);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!blsdir)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&q=
uot;Filepath isn&#39;t correct&quot;));<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 *blsdir =3D &#39;\0&#39;;<br>
+=C2=A0 =C2=A0 =C2=A0 blsdir =3D blsdir + 1;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 if (!devid) {<br>
+#ifdef GRUB_MACHINE_EMU<br>
+=C2=A0 =C2=A0 devid =3D &quot;host&quot;;<br>
+#else<br>
+=C2=A0 =C2=A0 devid =3D grub_env_get (&quot;root&quot;);<br>
+#endif<br>
+=C2=A0 =C2=A0 if (!devid)<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_FILE_NOT_FOUND,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 N_(&quot;variable `%s&#39; isn&#39;t set&quot;), &quot;root&quot=
;);<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;opening %s\n&quot;, devid);=
<br>
+=C2=A0 dev =3D grub_device_open (devid);<br>
+=C2=A0 if (!dev)<br>
+=C2=A0 =C2=A0 return grub_errno;<br>
+<br>
+=C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;probing fs\n&quot;);<br>
+=C2=A0 fs =3D grub_fs_probe (dev);<br>
+=C2=A0 if (!fs)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 r =3D grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 goto finish;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 info.dirname =3D blsdir;<br>
+=C2=A0 info.devid =3D devid;<br>
+=C2=A0 <a href=3D"http://info.dev" rel=3D"noreferrer noreferrer" target=3D=
"_blank">info.dev</a> =3D dev;<br>
+=C2=A0 info.fs =3D fs;<br>
+=C2=A0 find_entry(&amp;info);<br>
+<br>
+finish:<br>
+=C2=A0 if (dev)<br>
+=C2=A0 =C2=A0 grub_device_close (dev);<br>
+<br>
+=C2=A0 return r;<br>
+}<br>
+<br>
+static bool<br>
+is_default_entry(const char *def_entry, struct bls_entry *entry, int idx)<=
br>
+{<br>
+=C2=A0 const char *title;<br>
+=C2=A0 int def_idx;<br>
+<br>
+=C2=A0 if (!def_entry)<br>
+=C2=A0 =C2=A0 return false;<br>
+<br>
+=C2=A0 if (grub_strcmp(def_entry, entry-&gt;filename) =3D=3D 0)<br>
+=C2=A0 =C2=A0 return true;<br>
+<br>
+=C2=A0 title =3D bls_get_val(entry, &quot;title&quot;, NULL);<br>
+<br>
+=C2=A0 if (title &amp;&amp; grub_strcmp(def_entry, title) =3D=3D 0)<br>
+=C2=A0 =C2=A0 return true;<br>
+<br>
+=C2=A0 def_idx =3D (int)grub_strtol(def_entry, NULL, 0);<br>
+=C2=A0 if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER) {<br>
+=C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 return false;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 if (def_idx =3D=3D idx)<br>
+=C2=A0 =C2=A0 return true;<br>
+<br>
+=C2=A0 return false;<br>
+}<br>
+<br>
+static grub_err_t<br>
+bls_create_entries (bool show_default, bool show_non_default, char *entry_=
id)<br>
+{<br>
+=C2=A0 const char *def_entry =3D NULL;<br>
+=C2=A0 struct bls_entry *entry =3D NULL;<br>
+=C2=A0 int idx =3D 0;<br>
+<br>
+=C2=A0 def_entry =3D grub_env_get(&quot;default&quot;);<br>
+<br>
+=C2=A0 grub_dprintf (&quot;blscfg&quot;, &quot;%s Creating entries from bl=
s\n&quot;, __func__);<br>
+=C2=A0 FOR_BLS_ENTRIES(entry) {<br>
+=C2=A0 =C2=A0 if (entry-&gt;visible) {<br>
+=C2=A0 =C2=A0 =C2=A0 idx++;<br>
+=C2=A0 =C2=A0 =C2=A0 continue;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 if ((show_default &amp;&amp; is_default_entry(def_entry, ent=
ry, idx)) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0(show_non_default &amp;&amp; !is_default_entry(=
def_entry, entry, idx)) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0(entry_id &amp;&amp; grub_strcmp(entry_id, entr=
y-&gt;filename) =3D=3D 0)) {<br>
+=C2=A0 =C2=A0 =C2=A0 create_entry(entry);<br>
+=C2=A0 =C2=A0 =C2=A0 entry-&gt;visible =3D 1;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 idx++;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_cmd_blscfg (grub_extcmd_context_t ctxt UNUSED,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int argc, char **a=
rgs)<br>
+{<br>
+=C2=A0 grub_err_t r;<br>
+=C2=A0 char *path =3D NULL;<br>
+=C2=A0 char *entry_id =3D NULL;<br>
+=C2=A0 bool show_default =3D true;<br>
+=C2=A0 bool show_non_default =3D true;<br>
+<br>
+=C2=A0 if (argc =3D=3D 1) {<br>
+=C2=A0 =C2=A0 if (grub_strcmp (args[0], &quot;default&quot;) =3D=3D 0) {<b=
r>
+=C2=A0 =C2=A0 =C2=A0 show_non_default =3D false;<br>
+=C2=A0 =C2=A0 } else if (grub_strcmp (args[0], &quot;non-default&quot;) =
=3D=3D 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 show_default =3D false;<br>
+=C2=A0 =C2=A0 } else if (args[0][0] =3D=3D &#39;(&#39;) {<br>
+=C2=A0 =C2=A0 =C2=A0 path =3D args[0];<br>
+=C2=A0 =C2=A0 } else {<br>
+=C2=A0 =C2=A0 =C2=A0 entry_id =3D args[0];<br>
+=C2=A0 =C2=A0 =C2=A0 show_default =3D false;<br>
+=C2=A0 =C2=A0 =C2=A0 show_non_default =3D false;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 r =3D bls_load_entries(path);<br>
+=C2=A0 if (r)<br>
+=C2=A0 =C2=A0 return r;<br>
+<br>
+=C2=A0 return bls_create_entries(show_default, show_non_default, entry_id)=
;<br>
+}<br>
+<br>
+static grub_extcmd_t cmd;<br>
+static grub_extcmd_t oldcmd;<br>
+<br>
+GRUB_MOD_INIT(blscfg)<br>
+{<br>
+=C2=A0 grub_dprintf(&quot;blscfg&quot;, &quot;%s got here\n&quot;, __func_=
_);<br>
+=C2=A0 cmd =3D grub_register_extcmd (&quot;blscfg&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_cmd_blscfg,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;Import Boot Loader Specification sn=
ippets.&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL);<br>
+=C2=A0 oldcmd =3D grub_register_extcmd (&quot;bls_import&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cmd_blscfg,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Import Boot Loader Specific=
ation snippets.&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 NULL);<br>
+}<br>
+<br>
+GRUB_MOD_FINI(blscfg)<br>
+{<br>
+=C2=A0 grub_unregister_extcmd (cmd);<br>
+=C2=A0 grub_unregister_extcmd (oldcmd);<br>
+}<br>
diff --git a/grub-core/commands/legacycfg.c b/grub-core/commands/legacycfg.=
c<br>
index e9e9d94ef..2c5d1a0ef 100644<br>
--- a/grub-core/commands/legacycfg.c<br>
+++ b/grub-core/commands/legacycfg.c<br>
@@ -143,7 +143,7 @@ legacy_file (const char *filename)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 args[0] =3D oldname;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_normal_add_menu_entry (1, ar=
gs, NULL, NULL, &quot;legacy&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 NULL, NU=
LL,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0entrysrc,=
 0);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0entrysrc,=
 0, NULL, NULL);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (args);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 entrysrc[0] =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (oldname);<br>
@@ -205,7 +205,8 @@ legacy_file (const char *filename)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0args[0] =3D entryname;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_normal_add_menu_entry (1, args, NULL, NULL,=
 NULL,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL, NULL, entrysrc, 0);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL, NULL, entrysrc, 0, NULL,=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (args);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
diff --git a/grub-core/commands/loadenv.c b/grub-core/commands/loadenv.c<br=
>
index 166445849..dfcb19e0f 100644<br>
--- a/grub-core/commands/loadenv.c<br>
+++ b/grub-core/commands/loadenv.c<br>
@@ -28,6 +28,8 @@<br>
=C2=A0#include &lt;grub/extcmd.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
<br>
+#include &quot;loadenv.h&quot;<br>
+<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
=C2=A0static const struct grub_arg_option options[] =3D<br>
@@ -79,81 +81,6 @@ open_envblk_file (char *filename,<br>
=C2=A0 =C2=A0return file;<br>
=C2=A0}<br>
<br>
-static grub_envblk_t<br>
-read_envblk_file (grub_file_t file)<br>
-{<br>
-=C2=A0 grub_off_t offset =3D 0;<br>
-=C2=A0 char *buf;<br>
-=C2=A0 grub_size_t size =3D grub_file_size (file);<br>
-=C2=A0 grub_envblk_t envblk;<br>
-<br>
-=C2=A0 buf =3D grub_malloc (size);<br>
-=C2=A0 if (! buf)<br>
-=C2=A0 =C2=A0 return 0;<br>
-<br>
-=C2=A0 while (size &gt; 0)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_ssize_t ret;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 ret =3D grub_file_read (file, buf + offset, size);<br=
>
-=C2=A0 =C2=A0 =C2=A0 if (ret &lt;=3D 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (buf);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 size -=3D ret;<br>
-=C2=A0 =C2=A0 =C2=A0 offset +=3D ret;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 envblk =3D grub_envblk_open (buf, offset);<br>
-=C2=A0 if (! envblk)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_free (buf);<br>
-=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_FILE_TYPE, &quot;invalid env=
ironment block&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 return 0;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 return envblk;<br>
-}<br>
-<br>
-struct grub_env_whitelist<br>
-{<br>
-=C2=A0 grub_size_t len;<br>
-=C2=A0 char **list;<br>
-};<br>
-typedef struct grub_env_whitelist grub_env_whitelist_t;<br>
-<br>
-static int<br>
-test_whitelist_membership (const char* name,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0const grub_env_whitelist_t* whitelist)<br>
-{<br>
-=C2=A0 grub_size_t i;<br>
-<br>
-=C2=A0 for (i =3D 0; i &lt; whitelist-&gt;len; i++)<br>
-=C2=A0 =C2=A0 if (grub_strcmp (name, whitelist-&gt;list[i]) =3D=3D 0)<br>
-=C2=A0 =C2=A0 =C2=A0 return 1;=C2=A0 /* found it */<br>
-<br>
-=C2=A0 return 0;=C2=A0 /* not found */<br>
-}<br>
-<br>
-/* Helper for grub_cmd_load_env.=C2=A0 */<br>
-static int<br>
-set_var (const char *name, const char *value, void *whitelist)<br>
-{<br>
-=C2=A0 if (! whitelist)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_env_set (name, value);<br>
-=C2=A0 =C2=A0 =C2=A0 return 0;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 if (test_whitelist_membership (name,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (const grub_env_whitelist_t *) white=
list))<br>
-=C2=A0 =C2=A0 grub_env_set (name, value);<br>
-<br>
-=C2=A0 return 0;<br>
-}<br>
-<br>
=C2=A0static grub_err_t<br>
=C2=A0grub_cmd_load_env (grub_extcmd_context_t ctxt, int argc, char **args)=
<br>
=C2=A0{<br>
diff --git a/grub-core/commands/loadenv.h b/grub-core/commands/loadenv.h<br=
>
new file mode 100644<br>
index 000000000..952f46121<br>
--- /dev/null<br>
+++ b/grub-core/commands/loadenv.h<br>
@@ -0,0 +1,93 @@<br>
+/* loadenv.c - command to load/save environment variable.=C2=A0 */<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2008,2009,2010=C2=A0 Free Software Foundation, Inc.=
<br>
+ *<br>
+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
+ *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
+ *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
+ *=C2=A0 (at your option) any later version.<br>
+ *<br>
+ *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
+ *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
+ *=C2=A0 GNU General Public License for more details.<br>
+ *<br>
+ *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
+ *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
+ */<br>
+<br>
+static grub_envblk_t UNUSED<br>
+read_envblk_file (grub_file_t file)<br>
+{<br>
+=C2=A0 grub_off_t offset =3D 0;<br>
+=C2=A0 char *buf;<br>
+=C2=A0 grub_size_t size =3D grub_file_size (file);<br>
+=C2=A0 grub_envblk_t envblk;<br>
+<br>
+=C2=A0 buf =3D grub_malloc (size);<br>
+=C2=A0 if (! buf)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 while (size &gt; 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_ssize_t ret;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 ret =3D grub_file_read (file, buf + offset, size);<br=
>
+=C2=A0 =C2=A0 =C2=A0 if (ret &lt;=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (buf);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 size -=3D ret;<br>
+=C2=A0 =C2=A0 =C2=A0 offset +=3D ret;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 envblk =3D grub_envblk_open (buf, offset);<br>
+=C2=A0 if (! envblk)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (buf);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_FILE_TYPE, &quot;invalid env=
ironment block&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return envblk;<br>
+}<br>
+<br>
+struct grub_env_whitelist<br>
+{<br>
+=C2=A0 grub_size_t len;<br>
+=C2=A0 char **list;<br>
+};<br>
+typedef struct grub_env_whitelist grub_env_whitelist_t;<br>
+<br>
+static int UNUSED<br>
+test_whitelist_membership (const char* name,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0const grub_env_whitelist_t* whitelist)<br>
+{<br>
+=C2=A0 grub_size_t i;<br>
+<br>
+=C2=A0 for (i =3D 0; i &lt; whitelist-&gt;len; i++)<br>
+=C2=A0 =C2=A0 if (grub_strcmp (name, whitelist-&gt;list[i]) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 return 1;=C2=A0 /* found it */<br>
+<br>
+=C2=A0 return 0;=C2=A0 /* not found */<br>
+}<br>
+<br>
+/* Helper for grub_cmd_load_env.=C2=A0 */<br>
+static int UNUSED<br>
+set_var (const char *name, const char *value, void *whitelist)<br>
+{<br>
+=C2=A0 if (! whitelist)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_env_set (name, value);<br>
+=C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (test_whitelist_membership (name,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (const grub_env_whitelist_t *) white=
list))<br>
+=C2=A0 =C2=A0 grub_env_set (name, value);<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
diff --git a/grub-core/commands/menuentry.c b/grub-core/commands/menuentry.=
c<br>
index 720e6d8ea..b194123eb 100644<br>
--- a/grub-core/commands/menuentry.c<br>
+++ b/grub-core/commands/menuentry.c<br>
@@ -78,7 +78,7 @@ grub_normal_add_menu_entry (int argc, const char **args,<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 char **classes, const char *id,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *users, const char *hotkey,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *prefix, const char *sourcecode,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0int submenu)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0int submenu, int *index, struct bls_entry *bls)<br>
=C2=A0{<br>
=C2=A0 =C2=A0int menu_hotkey =3D 0;<br>
=C2=A0 =C2=A0char **menu_args =3D NULL;<br>
@@ -149,9 +149,12 @@ grub_normal_add_menu_entry (int argc, const char **arg=
s,<br>
=C2=A0 =C2=A0if (! menu_title)<br>
=C2=A0 =C2=A0 =C2=A0goto fail;<br>
<br>
+=C2=A0 grub_dprintf (&quot;menu&quot;, &quot;id:\&quot;%s\&quot;\n&quot;, =
id);<br>
+=C2=A0 grub_dprintf (&quot;menu&quot;, &quot;title:\&quot;%s\&quot;\n&quot=
;, menu_title);<br>
=C2=A0 =C2=A0menu_id =3D grub_strdup (id ? : menu_title);<br>
=C2=A0 =C2=A0if (! menu_id)<br>
=C2=A0 =C2=A0 =C2=A0goto fail;<br>
+=C2=A0 grub_dprintf (&quot;menu&quot;, &quot;menu_id:\&quot;%s\&quot;\n&qu=
ot;, menu_id);<br>
<br>
=C2=A0 =C2=A0/* Save argc, args to pass as parameters to block arg later. *=
/<br>
=C2=A0 =C2=A0menu_args =3D grub_calloc (argc + 1, sizeof (char *));<br>
@@ -170,8 +173,12 @@ grub_normal_add_menu_entry (int argc, const char **arg=
s,<br>
=C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0/* Add the menu entry at the end of the list.=C2=A0 */<br>
+=C2=A0 int ind=3D0;<br>
=C2=A0 =C2=A0while (*last)<br>
-=C2=A0 =C2=A0 last =3D &amp;(*last)-&gt;next;<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 ind++;<br>
+=C2=A0 =C2=A0 =C2=A0 last =3D &amp;(*last)-&gt;next;<br>
+=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0*last =3D grub_zalloc (sizeof (**last));<br>
=C2=A0 =C2=A0if (! *last)<br>
@@ -188,8 +195,11 @@ grub_normal_add_menu_entry (int argc, const char **arg=
s,<br>
=C2=A0 =C2=A0(*last)-&gt;args =3D menu_args;<br>
=C2=A0 =C2=A0(*last)-&gt;sourcecode =3D menu_sourcecode;<br>
=C2=A0 =C2=A0(*last)-&gt;submenu =3D submenu;<br>
+=C2=A0 (*last)-&gt;bls =3D bls;<br>
<br>
=C2=A0 =C2=A0menu-&gt;size++;<br>
+=C2=A0 if (index)<br>
+=C2=A0 =C2=A0 *index =3D ind;<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
<br>
=C2=A0 fail:<br>
@@ -286,7 +296,8 @@ grub_cmd_menuentry (grub_extcmd_context_t ctxt, int arg=
c, char **args)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0users,<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ctxt-&gt;=
state[2].arg, 0,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ctxt-&gt;=
state[3].arg,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ctxt-&gt;extcmd=
-&gt;cmd-&gt;name[0] =3D=3D &#39;s&#39;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ctxt-&gt;extcmd=
-&gt;cmd-&gt;name[0] =3D=3D &#39;s&#39;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 NULL, NULL);<br=
>
<br>
=C2=A0 =C2=A0src =3D args[argc - 1];<br>
=C2=A0 =C2=A0args[argc - 1] =3D NULL;<br>
@@ -303,7 +314,8 @@ grub_cmd_menuentry (grub_extcmd_context_t ctxt, int arg=
c, char **args)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ctxt-&gt;state[0].args, ctxt-=
&gt;state[4].arg,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 users,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ctxt-&gt;state[2].arg, prefix=
, src + 1,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ctxt-&gt;extcmd-&gt;cmd-&gt;na=
me[0] =3D=3D &#39;s&#39;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ctxt-&gt;extcmd-&gt;cmd-&gt;na=
me[0] =3D=3D &#39;s&#39;, NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL);<br>
<br>
=C2=A0 =C2=A0src[len - 1] =3D ch;<br>
=C2=A0 =C2=A0args[argc - 1] =3D src;<br>
diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c<br>
index 08f48c71d..1317279c0 100644<br>
--- a/grub-core/normal/main.c<br>
+++ b/grub-core/normal/main.c<br>
@@ -21,6 +21,7 @@<br>
=C2=A0#include &lt;grub/net.h&gt;<br>
=C2=A0#include &lt;grub/normal.h&gt;<br>
=C2=A0#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/menu.h&gt;<br>
=C2=A0#include &lt;grub/misc.h&gt;<br>
=C2=A0#include &lt;grub/file.h&gt;<br>
=C2=A0#include &lt;grub/mm.h&gt;<br>
@@ -70,6 +71,11 @@ grub_normal_free_menu (grub_menu_t menu)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (entry-&gt;args);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 if (entry-&gt;bls)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0entry-&gt;bls-&gt;visible =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free ((void *) entry-&gt;id);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free ((void *) entry-&gt;users);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free ((void *) entry-&gt;title);<br>
diff --git a/include/grub/compiler.h b/include/grub/compiler.h<br>
index 0c5519387..441a9eca0 100644<br>
--- a/include/grub/compiler.h<br>
+++ b/include/grub/compiler.h<br>
@@ -56,4 +56,6 @@<br>
=C2=A0#=C2=A0 define CLANG_PREREQ(maj,min) 0<br>
=C2=A0#endif<br>
<br>
+#define UNUSED __attribute__((__unused__))<br>
+<br>
=C2=A0#endif /* ! GRUB_COMPILER_HEADER */<br>
diff --git a/include/grub/menu.h b/include/grub/menu.h<br>
index ee2b5e910..0acdc2aa6 100644<br>
--- a/include/grub/menu.h<br>
+++ b/include/grub/menu.h<br>
@@ -20,6 +20,16 @@<br>
=C2=A0#ifndef GRUB_MENU_HEADER<br>
=C2=A0#define GRUB_MENU_HEADER 1<br>
<br>
+struct bls_entry<br>
+{<br>
+=C2=A0 struct bls_entry *next;<br>
+=C2=A0 struct bls_entry *prev;<br>
+=C2=A0 struct keyval **keyvals;<br>
+=C2=A0 int nkeyvals;<br>
+=C2=A0 char *filename;<br>
+=C2=A0 int visible;<br>
+};<br>
+<br>
=C2=A0struct grub_menu_entry_class<br>
=C2=A0{<br>
=C2=A0 =C2=A0char *name;<br>
@@ -60,6 +70,9 @@ struct grub_menu_entry<br>
<br>
=C2=A0 =C2=A0/* The next element.=C2=A0 */<br>
=C2=A0 =C2=A0struct grub_menu_entry *next;<br>
+<br>
+=C2=A0 /* BLS used to populate the entry */<br>
+=C2=A0 struct bls_entry *bls;<br>
=C2=A0};<br>
=C2=A0typedef struct grub_menu_entry *grub_menu_entry_t;<br>
<br>
diff --git a/include/grub/normal.h b/include/grub/normal.h<br>
index 218cbabcc..8839ad85a 100644<br>
--- a/include/grub/normal.h<br>
+++ b/include/grub/normal.h<br>
@@ -145,7 +145,7 @@ grub_normal_add_menu_entry (int argc, const char **args=
, char **classes,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *id,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *users, const char *hotkey,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *prefix, const char *sourcecode,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0int submenu);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0int submenu, int *index, struct bls_entry *bls);<br=
>
<br>
=C2=A0grub_err_t<br>
=C2=A0grub_normal_set_password (const char *user, const char *password);<br=
>
-- <br>
2.46.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer" target=3D"_blank">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--0000000000004035560623826de7--



--===============4712625796260550196==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4712625796260550196==--


