Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C99F0CFC5E9
	for <grub-devel@archiver.kernel.org>; Thu, 10 Oct 2024 17:52:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1syxKX-0007hK-Im; Thu, 10 Oct 2024 13:52:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1syxKT-0007h1-Br
 for grub-devel@gnu.org; Thu, 10 Oct 2024 13:52:02 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1syxKQ-00064l-Kh
 for grub-devel@gnu.org; Thu, 10 Oct 2024 13:52:01 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728582715;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=oA2lVOGf5OKFzfjtsf3fpsZgnHUt3wmuOdDcXrzwtEk=;
 b=To3AMhNPBL2v2yComxIMW+Om/0EjMqNru+VUrreDFS5BLgLblyage0VpbQmRb9ni71BzvC
 H8q5hXmgwrF2hyDAvrwSW63x34BeA8i0KdmpixFCORvkCR0d6O995+LDT4OwETjDIsgOSh
 4e3eXMajRhWrkPLXSALTrYgdlqbsKlc=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-663-yNMu-A3YP9mwdcZirtYvjQ-1; Thu, 10 Oct 2024 13:51:54 -0400
X-MC-Unique: yNMu-A3YP9mwdcZirtYvjQ-1
Received: by mail-vk1-f197.google.com with SMTP id
 71dfb90a1353d-507858fa6a3so297021e0c.0
 for <grub-devel@gnu.org>; Thu, 10 Oct 2024 10:51:54 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728582714; x=1729187514;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=oA2lVOGf5OKFzfjtsf3fpsZgnHUt3wmuOdDcXrzwtEk=;
 b=EMpndNic/4b7+0uNW2z2mT/qqjWHpDSAEXNagKsUUMgcQn9gSKXRzR07hwogey7v6t
 l5v8tGWPAHzuxUP5X4DdJiQN7+LI/pMqlNvC98buqbnUyl1A8klGZFqbNs9OFJGnq81B
 qyp33TeasuCjPjb3r+Ctm/2gcoP/KelPQRvyFCFZ2o8tgFapUjqvrIVxmPbwXndtARpH
 mZl0d/+lnlr1pqL5nvSIZXrmzdEHsOjLL/lcltOze5Pqo0F6IGm+pIbs472EM+oLwQoX
 C2CXjMV51edH8iaVrHGkGqscQQz9I/ngtkyoqrxLnS9TL+6UU787ktBTTpY2dEimV+wv
 NaAg==
X-Gm-Message-State: AOJu0YzNdviTTFqz77HcYQx/mxO4NDqxzb/+5E8+avJEkUQxGCRsZ8Eg
 swP8SqNVifYV/+vdEAC/DDmJX0iAY785xgSj1bNspssCEs9NN8LLzzmEysW8LfDC+I+fvSzvVcO
 1u6etnFlfhfIjikgIvbqHU3kxLAPAZ9dYRM4lwCz8YhFrKDJ+KIvBCfKSK58mzTT14LWfz2z2qo
 Ui9Ab493jx3Kt8hIhhKmMMwaAR9Tuoe0vvCQ==
X-Received: by 2002:a05:6122:1696:b0:50c:4707:df0 with SMTP id
 71dfb90a1353d-50cf09b3e37mr5336442e0c.5.1728582714016; 
 Thu, 10 Oct 2024 10:51:54 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEdfpN8FMznbDe3m0yEW7F0kcpDSiw9VwJbUkKVnQOf5xmaITRXSXi8nlhK/0mBMyv5rVthoOC+ovYN26hBJDM=
X-Received: by 2002:a05:6122:1696:b0:50c:4707:df0 with SMTP id
 71dfb90a1353d-50cf09b3e37mr5336421e0c.5.1728582713703; Thu, 10 Oct 2024
 10:51:53 -0700 (PDT)
MIME-Version: 1.0
References: <20241007181808.1407978-1-lsandova@redhat.com>
 <20241007181808.1407978-10-lsandova@redhat.com>
 <f66a07f9-2f1d-4f37-b499-8cbd497a3909@oracle.com>
In-Reply-To: <f66a07f9-2f1d-4f37-b499-8cbd497a3909@oracle.com>
From: Leo Sandoval <lsandova@redhat.com>
Date: Thu, 10 Oct 2024 11:51:42 -0600
Message-ID: <CACF7NThRgYQp6N7BxzmhKmfOPq8+HSMSNn9RHYXKL-g9mz-1eQ@mail.gmail.com>
Subject: Re: [PATCH v2 09/17] commands: Pass "\x[[:hex:]][[:hex:]]" straight
 through unmolested.
To: ross.philipson@oracle.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.149,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============1262581963311638858=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1262581963311638858==
Content-Type: multipart/alternative; boundary="0000000000009d9ad906242306db"

--0000000000009d9ad906242306db
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 7, 2024 at 1:05=E2=80=AFPM <ross.philipson@oracle.com> wrote:

> On 10/7/24 11:18 AM, Leo Sandoval wrote:
> > From: Peter Jones <pjones@redhat.com>
> >
> > Don't munge raw spaces when we're doing our cmdline escaping (#923374)
> >
> > Signed-off-by: Peter Jones <pjones@redhat.com>
> > ---
> >   grub-core/commands/wildcard.c | 16 ++++++++++++-
> >   grub-core/lib/cmdline.c       | 25 ++++++++++++++++++--
> >   grub-core/script/execute.c    | 43 ++++++++++++++++++++++++++++++----=
-
> >   3 files changed, 75 insertions(+), 9 deletions(-)
> >
> > diff --git a/grub-core/commands/wildcard.c
> b/grub-core/commands/wildcard.c
> > index ed6586505..5455242c3 100644
> > --- a/grub-core/commands/wildcard.c
> > +++ b/grub-core/commands/wildcard.c
> > @@ -488,6 +488,12 @@ check_file (const char *dir, const char *basename)
> >     return ctx.found;
> >   }
> >
> > +static int
> > +is_hex(char c)
> > +{
> > +  return ((c >=3D '0' && c <=3D '9') || (c >=3D 'a' && c <=3D 'f') || =
(c >=3D 'A'
> && c <=3D 'F'));
> > +}
> > +
>
> Is there a way you can inline a version of this function in some library
> header to avoid duplicating it elsewhere? Also it seems like a generally
> useful function. Just a thought.
>

Good point. I see identical definitions in other files
(grub-core/lib/cmdline.c and grub-core/script/execute.c). I believe this
would required
a separated patch to unify all these definitions into one.


>
> Thanks
> Ross
>
> >   static void
> >   unescape (char *out, const char *in, const char *end)
> >   {
> > @@ -496,7 +502,15 @@ unescape (char *out, const char *in, const char
> *end)
> >
> >     for (optr =3D out, iptr =3D in; iptr < end;)
> >       {
> > -      if (*iptr =3D=3D '\\' && iptr + 1 < end)
> > +      if (*iptr =3D=3D '\\' && iptr + 3 < end && iptr[1] =3D=3D 'x' &&
> is_hex(iptr[2]) && is_hex(iptr[3]))
> > +     {
> > +       *optr++ =3D *iptr++;
> > +       *optr++ =3D *iptr++;
> > +       *optr++ =3D *iptr++;
> > +       *optr++ =3D *iptr++;
> > +       continue;
> > +     }
> > +      else if (*iptr =3D=3D '\\' && iptr + 1 < end)
> >       {
> >         *optr++ =3D iptr[1];
> >         iptr +=3D 2;
> > diff --git a/grub-core/lib/cmdline.c b/grub-core/lib/cmdline.c
> > index ed0b149dc..8e2294d8f 100644
> > --- a/grub-core/lib/cmdline.c
> > +++ b/grub-core/lib/cmdline.c
> > @@ -20,6 +20,12 @@
> >   #include <grub/lib/cmdline.h>
> >   #include <grub/misc.h>
> >
> > +static int
> > +is_hex(char c)
> > +{
> > +  return ((c >=3D '0' && c <=3D '9') || (c >=3D 'a' && c <=3D 'f') || =
(c >=3D 'A'
> && c <=3D 'F'));
> > +}
> > +
> >   static unsigned int check_arg (char *c, int *has_space)
> >   {
> >     int space =3D 0;
> > @@ -27,7 +33,13 @@ static unsigned int check_arg (char *c, int
> *has_space)
> >
> >     while (*c)
> >       {
> > -      if (*c =3D=3D '\\' || *c =3D=3D '\'' || *c =3D=3D '"')
> > +      if (*c =3D=3D '\\' && *(c+1) =3D=3D 'x' && is_hex(*(c+2)) &&
> is_hex(*(c+3)))
> > +     {
> > +       size +=3D 4;
> > +       c +=3D 4;
> > +       continue;
> > +     }
> > +      else if (*c =3D=3D '\\' || *c =3D=3D '\'' || *c =3D=3D '"')
> >       size++;
> >         else if (*c =3D=3D ' ')
> >       space =3D 1;
> > @@ -86,7 +98,16 @@ grub_create_loader_cmdline (int argc, char *argv[],
> char *buf,
> >
> >         while (*c)
> >       {
> > -       if (*c =3D=3D '\\' || *c =3D=3D '\'' || *c =3D=3D '"')
> > +       if (*c =3D=3D '\\' && *(c+1) =3D=3D 'x' &&
> > +                is_hex(*(c+2)) && is_hex(*(c+3)))
> > +         {
> > +           *buf++ =3D *c++;
> > +           *buf++ =3D *c++;
> > +           *buf++ =3D *c++;
> > +           *buf++ =3D *c++;
> > +           continue;
> > +         }
> > +       else if (*c =3D=3D '\\' || *c =3D=3D '\'' || *c =3D=3D '"')
> >           *buf++ =3D '\\';
> >
> >         *buf++ =3D *c;
> > diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
> > index dab8fd2ae..c19b4bf70 100644
> > --- a/grub-core/script/execute.c
> > +++ b/grub-core/script/execute.c
> > @@ -56,6 +56,12 @@ static struct grub_script_scope *scope =3D 0;
> >   /* Wildcard translator for GRUB script.  */
> >   struct grub_script_wildcard_translator *grub_wildcard_translator;
> >
> > +static int
> > +is_hex(char c)
> > +{
> > +  return ((c >=3D '0' && c <=3D '9') || (c >=3D 'a' && c <=3D 'f') || =
(c >=3D 'A'
> && c <=3D 'F'));
> > +}
> > +
> >   static char*
> >   wildcard_escape (const char *s)
> >   {
> > @@ -72,7 +78,15 @@ wildcard_escape (const char *s)
> >     i =3D 0;
> >     while ((ch =3D *s++))
> >       {
> > -      if (ch =3D=3D '*' || ch =3D=3D '\\' || ch =3D=3D '?')
> > +      if (ch =3D=3D '\\' && s[0] =3D=3D 'x' && is_hex(s[1]) && is_hex(=
s[2]))
> > +     {
> > +       p[i++] =3D ch;
> > +       p[i++] =3D *s++;
> > +       p[i++] =3D *s++;
> > +       p[i++] =3D *s++;
> > +       continue;
> > +     }
> > +      else if (ch =3D=3D '*' || ch =3D=3D '\\' || ch =3D=3D '?')
> >       p[i++] =3D '\\';
> >         p[i++] =3D ch;
> >       }
> > @@ -96,7 +110,14 @@ wildcard_unescape (const char *s)
> >     i =3D 0;
> >     while ((ch =3D *s++))
> >       {
> > -      if (ch =3D=3D '\\')
> > +      if (ch =3D=3D '\\' && s[0] =3D=3D 'x' && is_hex(s[1]) && is_hex(=
s[2]))
> > +     {
> > +       p[i++] =3D '\\';
> > +       p[i++] =3D *s++;
> > +       p[i++] =3D *s++;
> > +       p[i++] =3D *s++;
> > +     }
> > +      else if (ch =3D=3D '\\')
> >       p[i++] =3D *s++;
> >         else
> >       p[i++] =3D ch;
> > @@ -398,10 +419,20 @@ parse_string (const char *str,
> >       switch (*ptr)
> >         {
> >         case '\\':
> > -     escaped =3D !escaped;
> > -     if (!escaped && put)
> > -       *(put++) =3D '\\';
> > -     ptr++;
> > +     if (!escaped && put && *(ptr+1) =3D=3D 'x' && is_hex(*(ptr+2)) &&
> is_hex(*(ptr+3)))
> > +       {
> > +         *(put++) =3D *ptr++;
> > +         *(put++) =3D *ptr++;
> > +         *(put++) =3D *ptr++;
> > +         *(put++) =3D *ptr++;
> > +       }
> > +     else
> > +       {
> > +         escaped =3D !escaped;
> > +         if (!escaped && put)
> > +           *(put++) =3D '\\';
> > +         ptr++;
> > +       }
> >       break;
> >         case '$':
> >       if (escaped)
>
>

--0000000000009d9ad906242306db
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div di=
r=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"lt=
r"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote"><div dir=3D"lt=
r" class=3D"gmail_attr">On Mon, Oct 7, 2024 at 1:05=E2=80=AFPM &lt;<a href=
=3D"mailto:ross.philipson@oracle.com">ross.philipson@oracle.com</a>&gt; wro=
te:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px =
0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On 10/7/24 1=
1:18 AM, Leo Sandoval wrote:<br>
&gt; From: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=3D"_=
blank">pjones@redhat.com</a>&gt;<br>
&gt; <br>
&gt; Don&#39;t munge raw spaces when we&#39;re doing our cmdline escaping (=
#923374)<br>
&gt; <br>
&gt; Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" ta=
rget=3D"_blank">pjones@redhat.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 =C2=A0grub-core/commands/wildcard.c | 16 ++++++++++++-<br>
&gt;=C2=A0 =C2=A0grub-core/lib/cmdline.c=C2=A0 =C2=A0 =C2=A0 =C2=A0| 25 +++=
+++++++++++++++--<br>
&gt;=C2=A0 =C2=A0grub-core/script/execute.c=C2=A0 =C2=A0 | 43 +++++++++++++=
+++++++++++++++++-----<br>
&gt;=C2=A0 =C2=A03 files changed, 75 insertions(+), 9 deletions(-)<br>
&gt; <br>
&gt; diff --git a/grub-core/commands/wildcard.c b/grub-core/commands/wildca=
rd.c<br>
&gt; index ed6586505..5455242c3 100644<br>
&gt; --- a/grub-core/commands/wildcard.c<br>
&gt; +++ b/grub-core/commands/wildcard.c<br>
&gt; @@ -488,6 +488,12 @@ check_file (const char *dir, const char *basename=
)<br>
&gt;=C2=A0 =C2=A0 =C2=A0return ctx.found;<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt; +static int<br>
&gt; +is_hex(char c)<br>
&gt; +{<br>
&gt; +=C2=A0 return ((c &gt;=3D &#39;0&#39; &amp;&amp; c &lt;=3D &#39;9&#39=
;) || (c &gt;=3D &#39;a&#39; &amp;&amp; c &lt;=3D &#39;f&#39;) || (c &gt;=
=3D &#39;A&#39; &amp;&amp; c &lt;=3D &#39;F&#39;));<br>
&gt; +}<br>
&gt; +<br>
<br>
Is there a way you can inline a version of this function in some library <b=
r>
header to avoid duplicating it elsewhere? Also it seems like a generally <b=
r>
useful function. Just a thought.<br></blockquote><div><br></div><div>Good p=
oint. I see identical definitions in other files (grub-core/lib/cmdline.c a=
nd grub-core/script/execute.c). I believe this would required</div><div>a s=
eparated patch to unify all these definitions into one.</div><div>=C2=A0</d=
iv><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bord=
er-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
Thanks<br>
Ross<br>
<br>
&gt;=C2=A0 =C2=A0static void<br>
&gt;=C2=A0 =C2=A0unescape (char *out, const char *in, const char *end)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt; @@ -496,7 +502,15 @@ unescape (char *out, const char *in, const char *=
end)<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0for (optr =3D out, iptr =3D in; iptr &lt; end;)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if (*iptr =3D=3D &#39;\\&#39; &amp;&amp; iptr + =
1 &lt; end)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (*iptr =3D=3D &#39;\\&#39; &amp;&amp; iptr + =
3 &lt; end &amp;&amp; iptr[1] =3D=3D &#39;x&#39; &amp;&amp; is_hex(iptr[2])=
 &amp;&amp; is_hex(iptr[3]))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0*optr++ =3D *iptr++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0*optr++ =3D *iptr++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0*optr++ =3D *iptr++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0*optr++ =3D *iptr++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else if (*iptr =3D=3D &#39;\\&#39; &amp;&amp; ip=
tr + 1 &lt; end)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*optr++ =3D iptr[1];<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iptr +=3D 2;<br>
&gt; diff --git a/grub-core/lib/cmdline.c b/grub-core/lib/cmdline.c<br>
&gt; index ed0b149dc..8e2294d8f 100644<br>
&gt; --- a/grub-core/lib/cmdline.c<br>
&gt; +++ b/grub-core/lib/cmdline.c<br>
&gt; @@ -20,6 +20,12 @@<br>
&gt;=C2=A0 =C2=A0#include &lt;grub/lib/cmdline.h&gt;<br>
&gt;=C2=A0 =C2=A0#include &lt;grub/misc.h&gt;<br>
&gt;=C2=A0 =C2=A0<br>
&gt; +static int<br>
&gt; +is_hex(char c)<br>
&gt; +{<br>
&gt; +=C2=A0 return ((c &gt;=3D &#39;0&#39; &amp;&amp; c &lt;=3D &#39;9&#39=
;) || (c &gt;=3D &#39;a&#39; &amp;&amp; c &lt;=3D &#39;f&#39;) || (c &gt;=
=3D &#39;A&#39; &amp;&amp; c &lt;=3D &#39;F&#39;));<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0static unsigned int check_arg (char *c, int *has_space)<br=
>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0int space =3D 0;<br>
&gt; @@ -27,7 +33,13 @@ static unsigned int check_arg (char *c, int *has_sp=
ace)<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0while (*c)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if (*c =3D=3D &#39;\\&#39; || *c =3D=3D &#39;\&#=
39;&#39; || *c =3D=3D &#39;&quot;&#39;)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (*c =3D=3D &#39;\\&#39; &amp;&amp; *(c+1) =3D=
=3D &#39;x&#39; &amp;&amp; is_hex(*(c+2)) &amp;&amp; is_hex(*(c+3)))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0size +=3D 4;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0c +=3D 4;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else if (*c =3D=3D &#39;\\&#39; || *c =3D=3D &#3=
9;\&#39;&#39; || *c =3D=3D &#39;&quot;&#39;)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0size++;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else if (*c =3D=3D &#39; &#39;)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0space =3D 1;<br>
&gt; @@ -86,7 +98,16 @@ grub_create_loader_cmdline (int argc, char *argv[],=
 char *buf,<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (*c)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*c =3D=3D &#39;\\&#39; || *c =3D=3D &#=
39;\&#39;&#39; || *c =3D=3D &#39;&quot;&#39;)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*c =3D=3D &#39;\\&#39; &amp;&amp; *(c+=
1) =3D=3D &#39;x&#39; &amp;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 is_hex(*(c+2)=
) &amp;&amp; is_hex(*(c+3)))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*buf++ =3D *c++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*buf++ =3D *c++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*buf++ =3D *c++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*buf++ =3D *c++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0else if (*c =3D=3D &#39;\\&#39; || *c =3D=
=3D &#39;\&#39;&#39; || *c =3D=3D &#39;&quot;&#39;)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*buf++ =3D &#39;\\&#39;;<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*buf++ =3D *c;<br>
&gt; diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c<b=
r>
&gt; index dab8fd2ae..c19b4bf70 100644<br>
&gt; --- a/grub-core/script/execute.c<br>
&gt; +++ b/grub-core/script/execute.c<br>
&gt; @@ -56,6 +56,12 @@ static struct grub_script_scope *scope =3D 0;<br>
&gt;=C2=A0 =C2=A0/* Wildcard translator for GRUB script.=C2=A0 */<br>
&gt;=C2=A0 =C2=A0struct grub_script_wildcard_translator *grub_wildcard_tran=
slator;<br>
&gt;=C2=A0 =C2=A0<br>
&gt; +static int<br>
&gt; +is_hex(char c)<br>
&gt; +{<br>
&gt; +=C2=A0 return ((c &gt;=3D &#39;0&#39; &amp;&amp; c &lt;=3D &#39;9&#39=
;) || (c &gt;=3D &#39;a&#39; &amp;&amp; c &lt;=3D &#39;f&#39;) || (c &gt;=
=3D &#39;A&#39; &amp;&amp; c &lt;=3D &#39;F&#39;));<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0static char*<br>
&gt;=C2=A0 =C2=A0wildcard_escape (const char *s)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt; @@ -72,7 +78,15 @@ wildcard_escape (const char *s)<br>
&gt;=C2=A0 =C2=A0 =C2=A0i =3D 0;<br>
&gt;=C2=A0 =C2=A0 =C2=A0while ((ch =3D *s++))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if (ch =3D=3D &#39;*&#39; || ch =3D=3D &#39;\\&#=
39; || ch =3D=3D &#39;?&#39;)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (ch =3D=3D &#39;\\&#39; &amp;&amp; s[0] =3D=
=3D &#39;x&#39; &amp;&amp; is_hex(s[1]) &amp;&amp; is_hex(s[2]))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0p[i++] =3D ch;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0p[i++] =3D *s++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0p[i++] =3D *s++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0p[i++] =3D *s++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else if (ch =3D=3D &#39;*&#39; || ch =3D=3D &#39=
;\\&#39; || ch =3D=3D &#39;?&#39;)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0p[i++] =3D &#39;\\&#39;;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0p[i++] =3D ch;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; @@ -96,7 +110,14 @@ wildcard_unescape (const char *s)<br>
&gt;=C2=A0 =C2=A0 =C2=A0i =3D 0;<br>
&gt;=C2=A0 =C2=A0 =C2=A0while ((ch =3D *s++))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if (ch =3D=3D &#39;\\&#39;)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (ch =3D=3D &#39;\\&#39; &amp;&amp; s[0] =3D=
=3D &#39;x&#39; &amp;&amp; is_hex(s[1]) &amp;&amp; is_hex(s[2]))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0p[i++] =3D &#39;\\&#39;;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0p[i++] =3D *s++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0p[i++] =3D *s++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0p[i++] =3D *s++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else if (ch =3D=3D &#39;\\&#39;)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0p[i++] =3D *s++;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0p[i++] =3D ch;<br>
&gt; @@ -398,10 +419,20 @@ parse_string (const char *str,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0switch (*ptr)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case &#39;\\&#39;:<br>
&gt; -=C2=A0 =C2=A0 =C2=A0escaped =3D !escaped;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0if (!escaped &amp;&amp; put)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0*(put++) =3D &#39;\\&#39;;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0ptr++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (!escaped &amp;&amp; put &amp;&amp; *(ptr+1) =
=3D=3D &#39;x&#39; &amp;&amp; is_hex(*(ptr+2)) &amp;&amp; is_hex(*(ptr+3)))=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*(put++) =3D *ptr++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*(put++) =3D *ptr++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*(put++) =3D *ptr++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*(put++) =3D *ptr++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0escaped =3D !escaped;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!escaped &amp;&amp; put)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*(put++) =3D &#39;\\&#39;;<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr++;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case &#39;$&#39;:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (escaped)<br>
<br>
</blockquote></div></div></div></div></div></div></div></div></div></div>

--0000000000009d9ad906242306db--



--===============1262581963311638858==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1262581963311638858==--


