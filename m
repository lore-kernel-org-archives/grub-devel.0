Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pnKC0-0000DZ-Tr
	for mharc-grub-devel@gnu.org; Fri, 14 Apr 2023 10:14:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pnKBx-0000DL-H9
 for grub-devel@gnu.org; Fri, 14 Apr 2023 10:14:22 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pnKBs-00082Y-6c
 for grub-devel@gnu.org; Fri, 14 Apr 2023 10:14:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1681481653;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=yeJ0gAp2lXJjybHVNBt3lP6jEHyikFw2oy2pFsV+Me4=;
 b=JRgbkYbSxWbFGVUsAr322fHioi41JU0aGdHw7B86g/kxyOE1CNHdlPbJCW898OEbQYLw4F
 ANrvAw+b9p7T7ygAqBxoelxsXQSylDEZG/fWHaKjjIzLJyOsdgk6rcS+fQC5Ulaadh1bbw
 lLfuAGVsVP4Yr2Jz4r2WX789NrdT/PA=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-101-vSuPXm12PP6X0el7UlYwSQ-1; Fri, 14 Apr 2023 10:14:11 -0400
X-MC-Unique: vSuPXm12PP6X0el7UlYwSQ-1
Received: by mail-lf1-f69.google.com with SMTP id
 g28-20020a19e05c000000b004edaf554a64so1632946lfj.20
 for <grub-devel@gnu.org>; Fri, 14 Apr 2023 07:14:11 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1681481650; x=1684073650;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=yeJ0gAp2lXJjybHVNBt3lP6jEHyikFw2oy2pFsV+Me4=;
 b=mFGULNCDA4hVERgDbug5jDq8m43Q5BQZWTSUr2fzotO2abWSdMs/pR6h2RA6Bn1OHH
 O+IR51+4fZGfebwoU+8DgI1KTO7fXYIKF6BY8qYwE03kETIoGfCAN0tAdXaLD2K55H0u
 xBJvqZvw2gbozTZek44Ihc1dKZbjOvderWskEUAmGgoV8d8GqhbhXzATED1ZLgUSHjnW
 TRKkb8zqNuP2lLatbwbtg6LO8ZEx8kBkrn8dEOIZa8nd69eexv35szcJBRWFcLB/2AfV
 yTNjC8MuYBFs63/5DrvkADf1Q5SnlpJndjH56LX7WPxVkm8UervnI9thSGY/R82LWkIb
 Mb+Q==
X-Gm-Message-State: AAQBX9cWX0qqktSrodp4sENfdKfUHD+whwlNpqeLuT51S31tzQSiYhhy
 SVN4EgKrmqqNoYZiaSmITj8h+XXgM6/74UgErRCzcnF5pu22/Klt1S3mz534wu90HlzgHH8Ed02
 DZJRGr8eAFF36UsVdtFJkT+dSPZiRfG4F5GkHQw==
X-Received: by 2002:a05:6512:388c:b0:4ec:7967:9e92 with SMTP id
 n12-20020a056512388c00b004ec79679e92mr1900400lft.3.1681481649775; 
 Fri, 14 Apr 2023 07:14:09 -0700 (PDT)
X-Google-Smtp-Source: AKy350YXZg//3uhij3aMPjCIjG/TQWbbEW98PhxcckElywtHOgUtQWO+XxJ/wK1uAjXf5j1wOTZJFOnwudH+jmunmy4=
X-Received: by 2002:a05:6512:388c:b0:4ec:7967:9e92 with SMTP id
 n12-20020a056512388c00b004ec79679e92mr1900392lft.3.1681481649353; Fri, 14 Apr
 2023 07:14:09 -0700 (PDT)
MIME-Version: 1.0
References: <20230330111813.480628-1-osteffen@redhat.com>
 <20230330111813.480628-9-osteffen@redhat.com>
 <20230405155653.szbw647g2i3g4mul@tomti.i.net-space.pl>
 <CA+bRGFpLiZOf7g+KL7Pv4KCFonTHzPGxAfg-akYe2+Zc2Y-Qcw@mail.gmail.com>
 <CA+bRGFrgYhQfdOmzeQoq3GsvzLiuBLU2F+GYgMfrRVUp08s-3w@mail.gmail.com>
 <20230414140004.5d7nnivpmt6zqmwi@tomti.i.net-space.pl>
In-Reply-To: <20230414140004.5d7nnivpmt6zqmwi@tomti.i.net-space.pl>
From: Oliver Steffen <osteffen@redhat.com>
Date: Fri, 14 Apr 2023 16:13:58 +0200
Message-ID: <CA+bRGFr4k=8uOWJyc-AoRExW6D59tiO9xDix9TNsojhf0tTVGg@mail.gmail.com>
Subject: Re: [PATCH v5 8/8] util/grub.d: Activate bli module on EFI
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gerd Hoffmann <kraxel@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>, 
 Glenn Washburn <development@efficientek.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/alternative; boundary="00000000000068165805f94c748d"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 14 Apr 2023 14:14:22 -0000

--00000000000068165805f94c748d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Apr 14, 2023 at 4:01=E2=80=AFPM Daniel Kiper <dkiper@net-space.pl> =
wrote:

> On Tue, Apr 11, 2023 at 05:51:42PM +0200, Oliver Steffen wrote:
> > On Tue, Apr 11, 2023 at 4:10=E2=80=AFPM Oliver Steffen <osteffen@redhat=
.com>
> wrote:
> >      On Wed, Apr 5, 2023 at 5:57=E2=80=AFPM Daniel Kiper <dkiper@net-sp=
ace.pl>
> >      wrote:
> >           On Thu, Mar 30, 2023 at 01:18:13PM +0200, Oliver Steffen
> >           wrote:
> >           > Add a new configuration drop-in file that loads the bli
> >           module and runs
> >           > the command if booting on the EFI platform.
> >           >
> >           > Signed-off-by: Oliver Steffen <osteffen@redhat.com>
> >           > ---
> >           >  Makefile.util.def     |  6 ++++++
> >           >  util/grub.d/25_bli.in | 25 +++++++++++++++++++++++++
> >           >  2 files changed, 31 insertions(+)
> >           >  create mode 100644 util/grub.d/25_bli.in
> >           >
> >           > diff --git a/Makefile.util.def b/Makefile.util.def
> >           > index beaef1168..d90e59b94 100644
> >           > --- a/Makefile.util.def
> >           > +++ b/Makefile.util.def
> >           > @@ -510,6 +510,12 @@ script =3D {
> >           >    condition =3D COND_HOST_LINUX;
> >           >  };
> >           >
> >           > +script =3D {
> >           > +  name =3D '25_bli';
> >           > +  common =3D util/grub.d/25_bli.in;
> >           > +  installdir =3D grubconf;
> >           > +};
> >           > +
> >           >  script =3D {
> >           >    name =3D '30_os-prober';
> >           >    common =3D util/grub.d/30_os-prober.in;
> >           > diff --git a/util/grub.d/25_bli.in b/util/grub.d/
> >           25_bli.in
> >           > new file mode 100644
> >           > index 000000000..ba0f466f0
> >           > --- /dev/null
> >           > +++ b/util/grub.d/25_bli.in
> >           > @@ -0,0 +1,25 @@
> >           > +#!/usr/bin/sh
> >           > +set -e
> >           > +
> >           > +# grub-mkconfig helper script.
> >           > +# Copyright (C) 2023  Free Software Foundation, Inc.
> >           > +#
> >           > +# GRUB is free software: you can redistribute it and/or
> >           modify
> >           > +# it under the terms of the GNU General Public License
> >           as published by
> >           > +# the Free Software Foundation, either version 3 of the
> >           License, or
> >           > +# (at your option) any later version.
> >           > +#
> >           > +# GRUB is distributed in the hope that it will be
> >           useful,
> >           > +# but WITHOUT ANY WARRANTY; without even the implied
> >           warranty of
> >           > +# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
> >           See the
> >           > +# GNU General Public License for more details.
> >           > +#
> >           > +# You should have received a copy of the GNU General
> >           Public License
> >           > +# along with GRUB.  If not, see <http://www.gnu.org/
> >           licenses/>.
> >           > +
> >           > +cat << EOF
> >           > +if [ "\$grub_platform" =3D "efi" ]; then
> >           > +  insmod bli
> >           > +  bli
> >
> >           When I see this I question myself: do we really need a bli
> >           command?
> >           Why do not simplify things and do what is needed when
> >           module is loaded?
> >
> >
> >      We could do everything from the module init function.  But then th=
is
> >      module
> >      does not provide a command anymore and probably should not live in
> >      grub-core/commands.  Where should this go?
>
> We do not have separate place for such modules. Everything goes to the
> grub-core/commands. E.g. the tpm module does not provide any commands
> and is in the grub-core/commands directory.
>
Ok.


> > Same for the documentation for it.  The manual does not have a "modules=
"
> > section.
>
> It does not need to be a part of "commands" section. I would just create
> a separate section for bli module. I expect it will be expanded in the
> future.
>

Right now there is section "16 The list of available commands".  I could
just add a section right after that "17 (The?) list of available modules"
and
then below that an entry for bli, explaining what it does.
Does this sound ok?
Shall we drop the "the" in the section titles (like it is in the rest of
the manual)?

I was a little too quick with the v6 of the series for these changes.. ;-)

- Oliver

> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000068165805f94c748d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote"><div dir=3D"lt=
r" class=3D"gmail_attr">On Fri, Apr 14, 2023 at 4:01=E2=80=AFPM Daniel Kipe=
r &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; wr=
ote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Tue, Apr=
 11, 2023 at 05:51:42PM +0200, Oliver Steffen wrote:<br>
&gt; On Tue, Apr 11, 2023 at 4:10=E2=80=AFPM Oliver Steffen &lt;<a href=3D"=
mailto:osteffen@redhat.com" target=3D"_blank">osteffen@redhat.com</a>&gt; w=
rote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 On Wed, Apr 5, 2023 at 5:57=E2=80=AFPM Daniel Kipe=
r &lt;<a href=3D"mailto:dkiper@net-space.pl" target=3D"_blank">dkiper@net-s=
pace.pl</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0On Thu, Mar 30, 2023 at 01:18:=
13PM +0200, Oliver Steffen<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; Add a new configuration d=
rop-in file that loads the bli<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0module and runs<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; the command if booting on=
 the EFI platform.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; Signed-off-by: Oliver Ste=
ffen &lt;<a href=3D"mailto:osteffen@redhat.com" target=3D"_blank">osteffen@=
redhat.com</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; ---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 Makefile.util.def=
=C2=A0 =C2=A0 =C2=A0|=C2=A0 6 ++++++<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 util/grub.d/<a href=
=3D"http://25_bli.in" rel=3D"noreferrer" target=3D"_blank">25_bli.in</a> | =
25 +++++++++++++++++++++++++<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 2 files changed, 31=
 insertions(+)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 create mode 100644 =
util/grub.d/<a href=3D"http://25_bli.in" rel=3D"noreferrer" target=3D"_blan=
k">25_bli.in</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; diff --git a/Makefile.uti=
l.def b/Makefile.util.def<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; index beaef1168..d90e59b9=
4 100644<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; --- a/Makefile.util.def<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +++ b/Makefile.util.def<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; @@ -510,6 +510,12 @@ scri=
pt =3D {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 condition =
=3D COND_HOST_LINUX;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 };<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +script =3D {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +=C2=A0 name =3D &#39;25_=
bli&#39;;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +=C2=A0 common =3D util/g=
rub.d/<a href=3D"http://25_bli.in" rel=3D"noreferrer" target=3D"_blank">25_=
bli.in</a>;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +=C2=A0 installdir =3D gr=
ubconf;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +};<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 script =3D {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 name =3D &#3=
9;30_os-prober&#39;;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 common =3D u=
til/grub.d/<a href=3D"http://30_os-prober.in" rel=3D"noreferrer" target=3D"=
_blank">30_os-prober.in</a>;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; diff --git a/util/grub.d/=
<a href=3D"http://25_bli.in" rel=3D"noreferrer" target=3D"_blank">25_bli.in=
</a> b/util/grub.d/<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0<a href=3D"http://25_bli.in" r=
el=3D"noreferrer" target=3D"_blank">25_bli.in</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; new file mode 100644<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; index 000000000..ba0f466f=
0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; --- /dev/null<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +++ b/util/grub.d/<a href=
=3D"http://25_bli.in" rel=3D"noreferrer" target=3D"_blank">25_bli.in</a><br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; @@ -0,0 +1,25 @@<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +#!/usr/bin/sh<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +set -e<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +# grub-mkconfig helper s=
cript.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +# Copyright (C) 2023=C2=
=A0 Free Software Foundation, Inc.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +#<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +# GRUB is free software:=
 you can redistribute it and/or<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0modify<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +# it under the terms of =
the GNU General Public License<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0as published by<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +# the Free Software Foun=
dation, either version 3 of the<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0License, or<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +# (at your option) any l=
ater version.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +#<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +# GRUB is distributed in=
 the hope that it will be<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0useful,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +# but WITHOUT ANY WARRAN=
TY; without even the implied<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0warranty of<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +# MERCHANTABILITY or FIT=
NESS FOR A PARTICULAR PURPOSE.=C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0See the<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +# GNU General Public Lic=
ense for more details.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +#<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +# You should have receiv=
ed a copy of the GNU General<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Public License<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +# along with GRUB.=C2=A0=
 If not, see &lt;<a href=3D"http://www.gnu.org/" rel=3D"noreferrer" target=
=3D"_blank">http://www.gnu.org/</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0licenses/&gt;.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +cat &lt;&lt; EOF<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +if [ &quot;\$grub_platfo=
rm&quot; =3D &quot;efi&quot; ]; then<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +=C2=A0 insmod bli<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; +=C2=A0 bli<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0When I see this I question mys=
elf: do we really need a bli<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0command?<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Why do not simplify things and=
 do what is needed when<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0module is loaded?<br>
&gt;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 We could do everything from the module init functi=
on.=C2=A0 But then this<br>
&gt;=C2=A0 =C2=A0 =C2=A0 module<br>
&gt;=C2=A0 =C2=A0 =C2=A0 does not provide a command anymore and probably sh=
ould not live in<br>
&gt;=C2=A0 =C2=A0 =C2=A0 grub-core/commands.=C2=A0 Where should this go?<br=
>
<br>
We do not have separate place for such modules. Everything goes to the<br>
grub-core/commands. E.g. the tpm module does not provide any commands<br>
and is in the grub-core/commands directory.<br></blockquote><div><span clas=
s=3D"gmail_default" style=3D"font-size:small">Ok.</span></div><div><span cl=
ass=3D"gmail_default" style=3D"font-size:small"></span>=C2=A0</div><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex">
&gt; Same for the documentation for it.=C2=A0 The manual does not have a &q=
uot;modules&quot;<br>
&gt; section.<br>
<br>
It does not need to be a part of &quot;commands&quot; section. I would just=
 create<br>
a separate section for bli module. I expect it will be expanded in the<br>
future.<br></blockquote><div><br></div>Right now there is section &quot;16 =
The list of available commands&quot;.=C2=A0 I could<br>just add a section r=
ight after that &quot;17 (The?) list of available modules&quot; and<br>then=
 below that an entry for bli, explaining what it does.<br>Does this sound o=
k?</div><div class=3D"gmail_quote"><div style=3D"font-size:small" class=3D"=
gmail_default">Shall we drop the &quot;the&quot; in the section titles (lik=
e it is in the rest of the manual)?</div><br>I was a little too quick with =
the v6 of the series for these changes.. ;-)<br><br>- Oliver<br><div style=
=3D"font-size:small" class=3D"gmail_default"></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,2=
04,204);padding-left:1ex">
Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--00000000000068165805f94c748d--


