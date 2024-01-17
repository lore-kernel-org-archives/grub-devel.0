Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8A9BC47077
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 02:30:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPvhG-0004Ii-Fb; Tue, 16 Jan 2024 21:30:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPvhF-0004IZ-9e
 for grub-devel@gnu.org; Tue, 16 Jan 2024 21:30:29 -0500
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPvhD-0000mx-3t
 for grub-devel@gnu.org; Tue, 16 Jan 2024 21:30:28 -0500
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-2cdc1af60b2so33881891fa.1
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 18:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1705458625; x=1706063425; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=a3KZN7zNPb+HmAs/NEtDP/axPCiYgswoRlK5Hj2YJRs=;
 b=MY8CGinojcinijygU/KIUJNcxe8j78Pndbk07qson9TrQeu/K9jeFhuwQ6Lrq7brna
 r5UfVhX8RTeEKILgT0uaHrPL0nq0u6mmohOgNflWZ1M7j4wMCb7B5ObP2eIVTRzRiduO
 K2PQkJy+BXeVA8IelUF4aLuenHUc7VhPvuJYkvMHxWY04SZAnIw1XKio3chGzMv+QpRu
 0M6W4/zhyQQt2U67eylZl2hZkIixqUTwmXXtNSVZSOwKtY8J7ixPI3Y8nTKd9MlkvQ4k
 93MReaYy4AFzUr4hV6IQH2z3uwcJLMNITa+bsaRsTa4oS6RK0VYdX3UMlxksZqnFuf3Y
 DMpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705458625; x=1706063425;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=a3KZN7zNPb+HmAs/NEtDP/axPCiYgswoRlK5Hj2YJRs=;
 b=Da6FbbCPWnjIqavHoe2VMeoyRMwb9RLY2zOhpaGjIGKRltYNT2T4GmsFWLBgZXYdH1
 vpGdTCvM9G1Othp2wQW1+7QYd3sFZfqfpwJguw8n1/zOFvoawo16ehfH92/ZWGuB7C+6
 zAotI8p7NE0/BWHNI7XyKf5SyM/uJk5HPKWjgTk8/644EQQD0rQlG/+eOZFNdRrxL3Rr
 LqhQ0BSRHmb87hUb81RGtXnyYynjvN8ZrA8WoSogi/TUSQisZd9EyjKABsOAJ8p1s+ZA
 qAZ2Ds2wClWQYigsABeDkK8OI3E3jJlJhom/Jo1TzDhNRvxWAVaTXrYD1cFFz5qHEdLa
 /ZQA==
X-Gm-Message-State: AOJu0Yw3V7tMt1kgZY/geUp6XYCLW+Hj/Rr5wlN1uwkYyav6TEhqUpNS
 mXDlqTr7Ikq8QQomB4HKv7wHBuhldvGlOsNE8dEsUzCWr16t4WBB
X-Google-Smtp-Source: AGHT+IHeNmHOTRfpt27oYXK1QzqeNPNykGGLLRVaRePM4RJZHh2bEKXmiLtOrl+tU3MEPU9wJugUI60FhUqP/0ZjqS0=
X-Received: by 2002:a2e:9189:0:b0:2cd:39ec:c325 with SMTP id
 f9-20020a2e9189000000b002cd39ecc325mr4014545ljg.73.1705458624583; Tue, 16 Jan
 2024 18:30:24 -0800 (PST)
MIME-Version: 1.0
References: <20240116092100.1221-1-glin@suse.com>
 <20240116092100.1221-6-glin@suse.com>
In-Reply-To: <20240116092100.1221-6-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 17 Jan 2024 05:30:15 +0300
Message-ID: <CAEaD8JM5GSRrEyLD9JSFdVkQ47Fbv=wy+74B23TurU+sLrL9hg@mail.gmail.com>
Subject: Re: [PATCH v8 05/22] libtasn1: compile into asn1 module
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>, 
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, 
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com, 
 daniel.mihai@microsoft.com, jaredz@redhat.com, 
 Glenn Washburn <development@efficientek.com>, jejb@linux.ibm.com, 
 Michael Chang <mchang@suse.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5786963679612175532=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5786963679612175532==
Content-Type: multipart/alternative; boundary="0000000000007f5dac060f1b070e"

--0000000000007f5dac060f1b070e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM
Reviewed-by: Vladimir Serbinenko <phcoder@gmail.com>

Le mar. 16 janv. 2024, 12:22, Gary Lin via Grub-devel <grub-devel@gnu.org>
a =C3=A9crit :

> From: Daniel Axtens <dja@axtens.net>
>
> Create a wrapper file that specifies the module license.
> Set up the makefile so it is built.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>
> Signed-off-by: Gary Lin <glin@suse.com>
> ---
>  grub-core/Makefile.core.def        | 15 +++++++++++++++
>  grub-core/lib/libtasn1_wrap/wrap.c | 26 ++++++++++++++++++++++++++
>  2 files changed, 41 insertions(+)
>  create mode 100644 grub-core/lib/libtasn1_wrap/wrap.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 1571421d7..b1294e0f7 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -2595,3 +2595,18 @@ module =3D {
>    efi =3D commands/bli.c;
>    enable =3D efi;
>  };
> +
> +module =3D {
> +  name =3D asn1;
> +  common =3D lib/libtasn1/lib/decoding.c;
> +  common =3D lib/libtasn1/lib/coding.c;
> +  common =3D lib/libtasn1/lib/element.c;
> +  common =3D lib/libtasn1/lib/structure.c;
> +  common =3D lib/libtasn1/lib/parser_aux.c;
> +  common =3D lib/libtasn1/lib/gstr.c;
> +  common =3D lib/libtasn1/lib/errors.c;
> +  common =3D lib/libtasn1_wrap/wrap.c;
> +  cflags =3D '$(CFLAGS_POSIX) $(CFLAGS_GNULIB)';
> +  // -Wno-type-limits comes from libtasn1's configure.ac
> +  cppflags =3D '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB)
> -I$(srcdir)/lib/libtasn1/lib -Wno-type-limits';
> +};
> diff --git a/grub-core/lib/libtasn1_wrap/wrap.c
> b/grub-core/lib/libtasn1_wrap/wrap.c
> new file mode 100644
> index 000000000..622ba942e
> --- /dev/null
> +++ b/grub-core/lib/libtasn1_wrap/wrap.c
> @@ -0,0 +1,26 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2020 IBM Corporation
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/dl.h>
> +
> +/*
> + * libtasn1 is provided under LGPL2.1+, which is compatible
> + * with GPL3+. As Grub as a whole is under GPL3+, this module
> + * is therefore under GPL3+ also.
> + */
> +GRUB_MOD_LICENSE ("GPLv3+");
> --
> 2.35.3
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000007f5dac060f1b070e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">LGTM<div dir=3D"auto">Reviewed-by: Vladimir Serbinenko &l=
t;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</div></div=
><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le ma=
r. 16 janv. 2024, 12:22, Gary Lin via Grub-devel &lt;<a href=3D"mailto:grub=
-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">From: Daniel Axtens &lt;<a href=3D"mailto:dja@a=
xtens.net" target=3D"_blank" rel=3D"noreferrer">dja@axtens.net</a>&gt;<br>
<br>
Create a wrapper file that specifies the module license.<br>
Set up the makefile so it is built.<br>
<br>
Signed-off-by: Daniel Axtens &lt;<a href=3D"mailto:dja@axtens.net" target=
=3D"_blank" rel=3D"noreferrer">dja@axtens.net</a>&gt;<br>
Signed-off-by: Gary Lin &lt;<a href=3D"mailto:glin@suse.com" target=3D"_bla=
nk" rel=3D"noreferrer">glin@suse.com</a>&gt;<br>
---<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 15 +++++++++=
++++++<br>
=C2=A0grub-core/lib/libtasn1_wrap/wrap.c | 26 ++++++++++++++++++++++++++<br=
>
=C2=A02 files changed, 41 insertions(+)<br>
=C2=A0create mode 100644 grub-core/lib/libtasn1_wrap/wrap.c<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 1571421d7..b1294e0f7 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -2595,3 +2595,18 @@ module =3D {<br>
=C2=A0 =C2=A0efi =3D commands/bli.c;<br>
=C2=A0 =C2=A0enable =3D efi;<br>
=C2=A0};<br>
+<br>
+module =3D {<br>
+=C2=A0 name =3D asn1;<br>
+=C2=A0 common =3D lib/libtasn1/lib/decoding.c;<br>
+=C2=A0 common =3D lib/libtasn1/lib/coding.c;<br>
+=C2=A0 common =3D lib/libtasn1/lib/element.c;<br>
+=C2=A0 common =3D lib/libtasn1/lib/structure.c;<br>
+=C2=A0 common =3D lib/libtasn1/lib/parser_aux.c;<br>
+=C2=A0 common =3D lib/libtasn1/lib/gstr.c;<br>
+=C2=A0 common =3D lib/libtasn1/lib/errors.c;<br>
+=C2=A0 common =3D lib/libtasn1_wrap/wrap.c;<br>
+=C2=A0 cflags =3D &#39;$(CFLAGS_POSIX) $(CFLAGS_GNULIB)&#39;;<br>
+=C2=A0 // -Wno-type-limits comes from libtasn1&#39;s <a href=3D"http://con=
figure.ac" rel=3D"noreferrer noreferrer" target=3D"_blank">configure.ac</a>=
<br>
+=C2=A0 cppflags =3D &#39;$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB) -I$(srcdir)/=
lib/libtasn1/lib -Wno-type-limits&#39;;<br>
+};<br>
diff --git a/grub-core/lib/libtasn1_wrap/wrap.c b/grub-core/lib/libtasn1_wr=
ap/wrap.c<br>
new file mode 100644<br>
index 000000000..622ba942e<br>
--- /dev/null<br>
+++ b/grub-core/lib/libtasn1_wrap/wrap.c<br>
@@ -0,0 +1,26 @@<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2020 IBM Corporation<br>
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
+#include &lt;grub/dl.h&gt;<br>
+<br>
+/*<br>
+ * libtasn1 is provided under LGPL2.1+, which is compatible<br>
+ * with GPL3+. As Grub as a whole is under GPL3+, this module<br>
+ * is therefore under GPL3+ also.<br>
+ */<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
-- <br>
2.35.3<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000007f5dac060f1b070e--


--===============5786963679612175532==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5786963679612175532==--

