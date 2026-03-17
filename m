Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7B72AFF6E7C
	for <grub-devel@archiver.kernel.org>; Tue, 17 Mar 2026 21:05:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w2bbC-0005Qs-4s; Tue, 17 Mar 2026 17:05:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w2bbA-0005QE-GR
 for grub-devel@gnu.org; Tue, 17 Mar 2026 17:05:08 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w2bb7-0007i7-C9
 for grub-devel@gnu.org; Tue, 17 Mar 2026 17:05:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1773781504;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=bKN8WxAacIJDHD7hLX/8Y5VGPyZUmmrUTC6WQ9LwcbA=;
 b=NM6lINxjcF+s99STmJKBZbwek+mwxwm3ZDlczYkBNqaJ79/nCuB/5Dk7im8c4EFSTuwlne
 h3zi3AiG/TGnNFphimr/vwAayTiaz3wj+7h3G4Nl77jrr3VRCzyZ59EDs9c5HMCSy0fqH7
 MkkfBUlmeUdrQAw29L63cngEnUje+CA=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-618-g8I227JTNd2V8uk0DNoNSw-1; Tue, 17 Mar 2026 17:05:02 -0400
X-MC-Unique: g8I227JTNd2V8uk0DNoNSw-1
X-Mimecast-MFC-AGG-ID: g8I227JTNd2V8uk0DNoNSw_1773781502
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-89c5976a8eeso94320566d6.2
 for <grub-devel@gnu.org>; Tue, 17 Mar 2026 14:05:02 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1773781502; x=1774386302;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=bKN8WxAacIJDHD7hLX/8Y5VGPyZUmmrUTC6WQ9LwcbA=;
 b=Lh+ofs1uPe25GA5DUs3BzcJBuBtFm1WCJ06Os1gnXdH4t6O5lW0+HD7SO6RhoVhi1X
 6Agk61aBe2P3EAaa+OhLekqrK38xib3brS77B7f9OOIb6tgJ/r2v8jwlVBCZm7Xr2Qnn
 7ImNv0taPCwKbwlTbzgUAZ1lSaFLKgM0X+ce2LFhsyGo4jf03BsstSekEfHU05npz3Sq
 HZB/gxkbVHLgAELIwuh15qN4ZN4a8hsF3ApLQ0C4B3E0cgbv7nBhy56b6HDOZE4yErWK
 BGFFjwYY7fOQmq4O2P1UNW4pheLk3UZ8ZnaojSPMY53dsOZxSjLLkl3n5mPZw3bUEPn9
 6RQg==
X-Gm-Message-State: AOJu0YyJKyi+ra0AQnEkejZofakJUJI7nvCG3G3gC1hD+jkcoyOOYIUE
 UBK2aUk/ZOcymQ3GC6U57ZCXP5eplmpiNZ2g1jhtfTks9180jo6JhN8uR6WpMY1WntRagjQ8utz
 UueWQm4gc/MH+edsFpoXYvGeBK4I/aQfE0eGZ1YdVklhVUX0wrjy14kxfIh4rusFs5S08ml2qaT
 FY+pbk4+bjh1BSdZcohJpzAqEpfm5Jw/A9csgkA9OP
X-Gm-Gg: ATEYQzxyfMjkvPcBHQvrIGhJL+fC9Kc2Gw057Tr8Fp1bMgNJCDSriBcEC+vVsArDtYA
 1RhCOlXHWA4DF8ZZij1sgUNOhdB+osX1Q+eE+B6NDJPYZxfl1BqEDc8pl5BqwqdimL9hPsl6XuS
 DdpbPJpow1TFMhrXkRriMdTftc/I4t+GGO2fbwSHumu7jSgU+E8EYKl3PvCAzlnbVQUqqddEGQO
 dRy7g==
X-Received: by 2002:ad4:5764:0:b0:899:f30a:6d9e with SMTP id
 6a1803df08f44-89c6b556bf1mr17849486d6.30.1773781501912; 
 Tue, 17 Mar 2026 14:05:01 -0700 (PDT)
X-Received: by 2002:ad4:5764:0:b0:899:f30a:6d9e with SMTP id
 6a1803df08f44-89c6b556bf1mr17849086d6.30.1773781501435; Tue, 17 Mar 2026
 14:05:01 -0700 (PDT)
MIME-Version: 1.0
References: <20260303151515.98524-1-sudhakar@linux.ibm.com>
 <b6a44c91f4fd2e3a618f7d2f38b7c78ed30111de.camel@physik.fu-berlin.de>
In-Reply-To: <b6a44c91f4fd2e3a618f7d2f38b7c78ed30111de.camel@physik.fu-berlin.de>
Date: Tue, 17 Mar 2026 15:04:48 -0600
X-Gm-Features: AaiRm50bPo2plI84YDCwH5FUZW76zXShqowefAWvuHuJ4mKxwf1IoLDgtCU7Yis
Message-ID: <CACF7NTjLV5o0crOrPpGpoSZPuCELv_jtZtr9_HtOH6EvRie0sA@mail.gmail.com>
Subject: Re: [PATCH v2] appendedsig: Exclude PKS support for grub-emu
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XD0ADenJEC-6-K4ElIN1iSlOoP6HKJQgIre2NQsr4Gs_1773781502
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.819,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.903, SPF_HELO_PASS=-0.001,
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>, daniel.kiper@oracle.com,
 sridharm@linux.ibm.com, ssrish@linux.ibm.com, mlewando@redhat.com,
 phcoder@gmail.com, Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 stefanb@linux.ibm.com
Content-Type: multipart/mixed; boundary="===============1720197596990919637=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1720197596990919637==
Content-Type: multipart/alternative; boundary="0000000000004d7381064d3eb00e"

--0000000000004d7381064d3eb00e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sudhakar,

LGTM but please send the PR at freedesktop: all development has moved to
freedesktop as described
https://lists.gnu.org/archive/html/grub-devel/2026-03/msg00002.html

On Wed, Mar 4, 2026 at 2:45=E2=80=AFAM John Paul Adrian Glaubitz <
glaubitz@physik.fu-berlin.de> wrote:

> On Tue, 2026-03-03 at 20:45 +0530, Sudhakar Kuppusamy wrote:
> > Configuring the build with --with-platform=3Demu fails on 32-bit PowerP=
C
> with:
> >
> > /usr/bin/ld: appendedsig.module: in function `grub_mod_init':
> >
> /home/glaubitz/grub/grub-core/commands/appendedsig/appendedsig.c:1615:(.t=
ext+0x2ab4):
> undefined reference to `grub_pks_get_keystore'
> > /usr/bin/ld: appendedsig.module: in function `create_dbs_from_pks':
> >
> /home/glaubitz/grub/grub-core/commands/appendedsig/appendedsig.c:1400:(.t=
ext+0x2c3c):
> undefined reference to `grub_pks_free_data'
> > collect2: error: ld returned 1 exit status
> >
> > Fixing this by excluding the Platform Keystore (PKS) for grub-emu.
> >
> > Reported-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
> > Signed-off-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
> > ---
> > v1: https://lists.gnu.org/archive/html/grub-devel/2026-02/msg00094.html
> > Thank you, John Paul Adrian Glaubitz and Vladimir 'phcoder' Serbinenko,
> > for your feedback on v1.
> >
> > v2: Avoided the inclusion of the powerpc/ieee1275/platform_keystore.h a=
nd
> >     PKS support in emu.
> > ---
> >  grub-core/commands/appendedsig/appendedsig.c      | 12 ++++++++++++
> >  include/grub/powerpc/ieee1275/platform_keystore.h | 13 -------------
> >  2 files changed, 12 insertions(+), 13 deletions(-)
> >
> > diff --git a/grub-core/commands/appendedsig/appendedsig.c
> b/grub-core/commands/appendedsig/appendedsig.c
> > index 5c53f634c..65ec134c0 100644
> > --- a/grub-core/commands/appendedsig/appendedsig.c
> > +++ b/grub-core/commands/appendedsig/appendedsig.c
> > @@ -33,7 +33,9 @@
> >  #include <libtasn1.h>
> >  #include <grub/env.h>
> >  #include <grub/lockdown.h>
> > +#if !defined(GRUB_MACHINE_EMU)
> >  #include <grub/powerpc/ieee1275/platform_keystore.h>
> > +#endif
> >  #include <grub/efi/pks.h>
> >
> >  #include "appendedsig.h"
> > @@ -123,8 +125,10 @@ static bool check_sigs =3D false;
> >   */
> >  static bool append_key_mgmt =3D false;
> >
> > +#if !defined(GRUB_MACHINE_EMU)
> >  /* Platform KeyStore db and dbx. */
> >  static grub_pks_t *pks_keystore;
> > +#endif
> >
> >  /* Appended signature size. */
> >  static grub_size_t append_sig_len =3D 0;
> > @@ -344,6 +348,7 @@ add_hash (grub_uint8_t *const data, const
> grub_size_t data_size, sb_database_t *
> >    return GRUB_ERR_NONE;
> >  }
> >
> > +#if !defined(GRUB_MACHINE_EMU)
> >  static bool
> >  is_hash (const grub_packed_guid_t *guid)
> >  {
> > @@ -370,6 +375,7 @@ is_x509 (const grub_packed_guid_t *guid)
> >
> >    return false;
> >  }
> > +#endif
> >
> >  static bool
> >  is_cert_match (const grub_x509_cert_t *cert1, const grub_x509_cert_t
> *cert2)
> > @@ -1269,6 +1275,7 @@ grub_cmd_add_dbx_hash (grub_extcmd_context_t ctxt=
,
> int argc __attribute__ ((unus
> >    return rc;
> >  }
> >
> > +#if !defined(GRUB_MACHINE_EMU)
> >  /* Add the X.509 certificates/binary hash to the db list from PKS. */
> >  static grub_err_t
> >  load_pks2db (void)
> > @@ -1330,6 +1337,7 @@ load_pks2dbx (void)
> >
> >    return GRUB_ERR_NONE;
> >  }
> > +#endif
> >
> >  /*
> >   * Extract the X.509 certificates from the ELF Note header, parse it,
> and add
> > @@ -1378,6 +1386,7 @@ load_elf2db (void)
> >  static void
> >  create_dbs_from_pks (void)
> >  {
> > +#if !defined(GRUB_MACHINE_EMU)
> >    grub_err_t err;
> >
> >    err =3D load_pks2dbx ();
> > @@ -1402,6 +1411,7 @@ create_dbs_from_pks (void)
> >                  "the dbx list now has %u keys\n",
> >                  db.hash_entries + db.cert_entries,
> >                  dbx.hash_entries + dbx.cert_entries);
> > +#endif
> >  }
> >
> >  /* Free db list memory */
> > @@ -1611,10 +1621,12 @@ GRUB_MOD_INIT (appendedsig)
> >    if (grub_is_lockdown () =3D=3D GRUB_LOCKDOWN_ENABLED)
> >      check_sigs =3D true;
> >
> > +#if !defined(GRUB_MACHINE_EMU)
> >    /* If PKS keystore is available, use dynamic key management. */
> >    pks_keystore =3D grub_pks_get_keystore ();
> >    if (pks_keystore !=3D NULL)
> >      append_key_mgmt =3D true;
> > +#endif
> >
> >    /*
> >     * This is appended signature verification environment variable. It =
is
> > diff --git a/include/grub/powerpc/ieee1275/platform_keystore.h
> b/include/grub/powerpc/ieee1275/platform_keystore.h
> > index 931ada224..edb342aae 100644
> > --- a/include/grub/powerpc/ieee1275/platform_keystore.h
> > +++ b/include/grub/powerpc/ieee1275/platform_keystore.h
> > @@ -96,7 +96,6 @@ struct grub_pks
> >  };
> >  typedef struct grub_pks grub_pks_t;
> >
> > -#if defined(__powerpc__)
> >  /* Initialization of the Platform Keystore. */
> >  extern void
> >  grub_pks_keystore_init (void);
> > @@ -108,16 +107,4 @@ EXPORT_FUNC (grub_pks_get_keystore) (void);
> >  /* Free allocated memory. */
> >  extern void
> >  EXPORT_FUNC (grub_pks_free_data) (void);
> > -#else
> > -static inline grub_pks_t *
> > -grub_pks_get_keystore (void)
> > -{
> > -  return NULL;
> > -}
> > -
> > -static inline void
> > -grub_pks_free_data (void)
> > -{
> > -}
> > -#endif /* __powerpc__ */
> >  #endif
>
> This fixes the issue for me.
>
> Tested-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
>
> Thanks,
> Adrian
>
> --
>  .''`.  John Paul Adrian Glaubitz
> : :' :  Debian Developer
> `. `'   Physicist
>   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000004d7381064d3eb00e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Sudhakar,</div><div><br></div><div>LGTM but please se=
nd the PR at freedesktop: all development has moved to freedesktop as descr=
ibed <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2026-03/msg00=
002.html">https://lists.gnu.org/archive/html/grub-devel/2026-03/msg00002.ht=
ml</a></div></div><br><div class=3D"gmail_quote gmail_quote_container"><div=
 dir=3D"ltr" class=3D"gmail_attr">On Wed, Mar 4, 2026 at 2:45=E2=80=AFAM Jo=
hn Paul Adrian Glaubitz &lt;<a href=3D"mailto:glaubitz@physik.fu-berlin.de"=
>glaubitz@physik.fu-berlin.de</a>&gt; wrote:<br></div><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(20=
4,204,204);padding-left:1ex">On Tue, 2026-03-03 at 20:45 +0530, Sudhakar Ku=
ppusamy wrote:<br>
&gt; Configuring the build with --with-platform=3Demu fails on 32-bit Power=
PC with:<br>
&gt; <br>
&gt; /usr/bin/ld: appendedsig.module: in function `grub_mod_init&#39;:<br>
&gt; /home/glaubitz/grub/grub-core/commands/appendedsig/appendedsig.c:1615:=
(.text+0x2ab4): undefined reference to `grub_pks_get_keystore&#39;<br>
&gt; /usr/bin/ld: appendedsig.module: in function `create_dbs_from_pks&#39;=
:<br>
&gt; /home/glaubitz/grub/grub-core/commands/appendedsig/appendedsig.c:1400:=
(.text+0x2c3c): undefined reference to `grub_pks_free_data&#39;<br>
&gt; collect2: error: ld returned 1 exit status<br>
&gt; <br>
&gt; Fixing this by excluding the Platform Keystore (PKS) for grub-emu.<br>
&gt; <br>
&gt; Reported-by: John Paul Adrian Glaubitz &lt;<a href=3D"mailto:glaubitz@=
physik.fu-berlin.de" target=3D"_blank">glaubitz@physik.fu-berlin.de</a>&gt;=
<br>
&gt; Signed-off-by: Sudhakar Kuppusamy &lt;<a href=3D"mailto:sudhakar@linux=
.ibm.com" target=3D"_blank">sudhakar@linux.ibm.com</a>&gt;<br>
&gt; ---<br>
&gt; v1: <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2026-02/m=
sg00094.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/ar=
chive/html/grub-devel/2026-02/msg00094.html</a><br>
&gt; Thank you, John Paul Adrian Glaubitz and Vladimir &#39;phcoder&#39; Se=
rbinenko,<br>
&gt; for your feedback on v1.<br>
&gt; <br>
&gt; v2: Avoided the inclusion of the powerpc/ieee1275/platform_keystore.h =
and<br>
&gt;=C2=A0 =C2=A0 =C2=A0PKS support in emu.<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/commands/appendedsig/appendedsig.c=C2=A0 =C2=A0 =C2=A0=
 | 12 ++++++++++++<br>
&gt;=C2=A0 include/grub/powerpc/ieee1275/platform_keystore.h | 13 ---------=
----<br>
&gt;=C2=A0 2 files changed, 12 insertions(+), 13 deletions(-)<br>
&gt; <br>
&gt; diff --git a/grub-core/commands/appendedsig/appendedsig.c b/grub-core/=
commands/appendedsig/appendedsig.c<br>
&gt; index 5c53f634c..65ec134c0 100644<br>
&gt; --- a/grub-core/commands/appendedsig/appendedsig.c<br>
&gt; +++ b/grub-core/commands/appendedsig/appendedsig.c<br>
&gt; @@ -33,7 +33,9 @@<br>
&gt;=C2=A0 #include &lt;libtasn1.h&gt;<br>
&gt;=C2=A0 #include &lt;grub/env.h&gt;<br>
&gt;=C2=A0 #include &lt;grub/lockdown.h&gt;<br>
&gt; +#if !defined(GRUB_MACHINE_EMU)<br>
&gt;=C2=A0 #include &lt;grub/powerpc/ieee1275/platform_keystore.h&gt;<br>
&gt; +#endif<br>
&gt;=C2=A0 #include &lt;grub/efi/pks.h&gt;<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 #include &quot;appendedsig.h&quot;<br>
&gt; @@ -123,8 +125,10 @@ static bool check_sigs =3D false;<br>
&gt;=C2=A0 =C2=A0*/<br>
&gt;=C2=A0 static bool append_key_mgmt =3D false;<br>
&gt;=C2=A0 <br>
&gt; +#if !defined(GRUB_MACHINE_EMU)<br>
&gt;=C2=A0 /* Platform KeyStore db and dbx. */<br>
&gt;=C2=A0 static grub_pks_t *pks_keystore;<br>
&gt; +#endif<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 /* Appended signature size. */<br>
&gt;=C2=A0 static grub_size_t append_sig_len =3D 0;<br>
&gt; @@ -344,6 +348,7 @@ add_hash (grub_uint8_t *const data, const grub_siz=
e_t data_size, sb_database_t *<br>
&gt;=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; +#if !defined(GRUB_MACHINE_EMU)<br>
&gt;=C2=A0 static bool<br>
&gt;=C2=A0 is_hash (const grub_packed_guid_t *guid)<br>
&gt;=C2=A0 {<br>
&gt; @@ -370,6 +375,7 @@ is_x509 (const grub_packed_guid_t *guid)<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 return false;<br>
&gt;=C2=A0 }<br>
&gt; +#endif<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 static bool<br>
&gt;=C2=A0 is_cert_match (const grub_x509_cert_t *cert1, const grub_x509_ce=
rt_t *cert2)<br>
&gt; @@ -1269,6 +1275,7 @@ grub_cmd_add_dbx_hash (grub_extcmd_context_t ctx=
t, int argc __attribute__ ((unus<br>
&gt;=C2=A0 =C2=A0 return rc;<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; +#if !defined(GRUB_MACHINE_EMU)<br>
&gt;=C2=A0 /* Add the X.509 certificates/binary hash to the db list from PK=
S. */<br>
&gt;=C2=A0 static grub_err_t<br>
&gt;=C2=A0 load_pks2db (void)<br>
&gt; @@ -1330,6 +1337,7 @@ load_pks2dbx (void)<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt;=C2=A0 }<br>
&gt; +#endif<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 /*<br>
&gt;=C2=A0 =C2=A0* Extract the X.509 certificates from the ELF Note header,=
 parse it, and add<br>
&gt; @@ -1378,6 +1386,7 @@ load_elf2db (void)<br>
&gt;=C2=A0 static void<br>
&gt;=C2=A0 create_dbs_from_pks (void)<br>
&gt;=C2=A0 {<br>
&gt; +#if !defined(GRUB_MACHINE_EMU)<br>
&gt;=C2=A0 =C2=A0 grub_err_t err;<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 err =3D load_pks2dbx ();<br>
&gt; @@ -1402,6 +1411,7 @@ create_dbs_from_pks (void)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;th=
e dbx list now has %u keys\n&quot;,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 db.hash_=
entries + db.cert_entries,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dbx.hash=
_entries + dbx.cert_entries);<br>
&gt; +#endif<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 /* Free db list memory */<br>
&gt; @@ -1611,10 +1621,12 @@ GRUB_MOD_INIT (appendedsig)<br>
&gt;=C2=A0 =C2=A0 if (grub_is_lockdown () =3D=3D GRUB_LOCKDOWN_ENABLED)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 check_sigs =3D true;<br>
&gt;=C2=A0 <br>
&gt; +#if !defined(GRUB_MACHINE_EMU)<br>
&gt;=C2=A0 =C2=A0 /* If PKS keystore is available, use dynamic key manageme=
nt. */<br>
&gt;=C2=A0 =C2=A0 pks_keystore =3D grub_pks_get_keystore ();<br>
&gt;=C2=A0 =C2=A0 if (pks_keystore !=3D NULL)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 append_key_mgmt =3D true;<br>
&gt; +#endif<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 /*<br>
&gt;=C2=A0 =C2=A0 =C2=A0* This is appended signature verification environme=
nt variable. It is<br>
&gt; diff --git a/include/grub/powerpc/ieee1275/platform_keystore.h b/inclu=
de/grub/powerpc/ieee1275/platform_keystore.h<br>
&gt; index 931ada224..edb342aae 100644<br>
&gt; --- a/include/grub/powerpc/ieee1275/platform_keystore.h<br>
&gt; +++ b/include/grub/powerpc/ieee1275/platform_keystore.h<br>
&gt; @@ -96,7 +96,6 @@ struct grub_pks<br>
&gt;=C2=A0 };<br>
&gt;=C2=A0 typedef struct grub_pks grub_pks_t;<br>
&gt;=C2=A0 <br>
&gt; -#if defined(__powerpc__)<br>
&gt;=C2=A0 /* Initialization of the Platform Keystore. */<br>
&gt;=C2=A0 extern void<br>
&gt;=C2=A0 grub_pks_keystore_init (void);<br>
&gt; @@ -108,16 +107,4 @@ EXPORT_FUNC (grub_pks_get_keystore) (void);<br>
&gt;=C2=A0 /* Free allocated memory. */<br>
&gt;=C2=A0 extern void<br>
&gt;=C2=A0 EXPORT_FUNC (grub_pks_free_data) (void);<br>
&gt; -#else<br>
&gt; -static inline grub_pks_t *<br>
&gt; -grub_pks_get_keystore (void)<br>
&gt; -{<br>
&gt; -=C2=A0 return NULL;<br>
&gt; -}<br>
&gt; -<br>
&gt; -static inline void<br>
&gt; -grub_pks_free_data (void)<br>
&gt; -{<br>
&gt; -}<br>
&gt; -#endif /* __powerpc__ */<br>
&gt;=C2=A0 #endif<br>
<br>
This fixes the issue for me.<br>
<br>
Tested-by: John Paul Adrian Glaubitz &lt;<a href=3D"mailto:glaubitz@physik.=
fu-berlin.de" target=3D"_blank">glaubitz@physik.fu-berlin.de</a>&gt;<br>
<br>
Thanks,<br>
Adrian<br>
<br>
-- <br>
=C2=A0.&#39;&#39;`.=C2=A0 John Paul Adrian Glaubitz<br>
: :&#39; :=C2=A0 Debian Developer<br>
`. `&#39;=C2=A0 =C2=A0Physicist<br>
=C2=A0 `-=C2=A0 =C2=A0 GPG: 62FF 8A75 84E0 2956 9546=C2=A0 0006 7426 3B37 F=
5B5 F913<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--0000000000004d7381064d3eb00e--



--===============1720197596990919637==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1720197596990919637==--


