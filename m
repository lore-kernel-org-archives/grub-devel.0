Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pmGHr-0007Dy-Qr
	for mharc-grub-devel@gnu.org; Tue, 11 Apr 2023 11:52:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pmGHp-0007Dj-Cf
 for grub-devel@gnu.org; Tue, 11 Apr 2023 11:52:01 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pmGHl-0003AG-Sq
 for grub-devel@gnu.org; Tue, 11 Apr 2023 11:51:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1681228317;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=zfhNbtlR3klNmLJ2E072br9ffn/C0DQYZCiNY1ASwJQ=;
 b=ITDwCkPw8I5GapQ+p/lRBsFQ5EsImWyuKgfgCoAjrUEis8zEBqA7YAEoUUjhKhO0j1Y5Q8
 mmy5bz63JUXomB1X5L2oKcOjENs8s7ZPvsSqObr6iNb963eM61U0NbfY+lG7IeLRQ5WdiK
 vRkVYMz8na3m0ncrxB8eSR7nqx3WmZE=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-650-M_VN7CW2M8GRsbBwqw7d_A-1; Tue, 11 Apr 2023 11:51:55 -0400
X-MC-Unique: M_VN7CW2M8GRsbBwqw7d_A-1
Received: by mail-lj1-f198.google.com with SMTP id
 bf32-20020a2eaa20000000b002a3e6d1594bso1653242ljb.21
 for <grub-devel@gnu.org>; Tue, 11 Apr 2023 08:51:55 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1681228314; x=1683820314;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=zfhNbtlR3klNmLJ2E072br9ffn/C0DQYZCiNY1ASwJQ=;
 b=7FBSPblVYY2boRdd0Nlg3oDVURz/p101tCY02LBqrw1RZyr6gIRP6Hf66mq0LoZump
 HT0oo6rnbsmxlb1gDY1nAgTbMy4jc2PpjgWu8DiBKdR3qyd3a5rU7S7XPJAtB+nAcRYL
 D+syLcXdkL/sRUX3M6hFhyye219Wm12ZjlWTauzht/GFnM8diV1C6nQqVQhXvh5aZdRu
 eFELXFs1HXoP71MbiTGyBdLi5xOOi1MZVoTOXJOpoPu92eNOmXj6MHk6mV8sP75voPtX
 YSs79NPsKv6/C79UT518plxuwgdvYx1MGeyCOHjcqZkHiY7/Icaf9lF/Zsbp1uSZRwgX
 SHFQ==
X-Gm-Message-State: AAQBX9eQPNzxaoVlxZJ8wB8Sd4avGtEmmVspLVa1S1r9FOJI9SeHClkP
 p9xzEYKV264kAioQOhs50Hh+94X7Ce15uhyghvJVUlLPhKBHmx4EGC+ZIhXsVCQ1zP8Rq9CgByN
 8e+ZqOK9I4kONJ4dgFlW1Ql5SfIN+849P4WQ=
X-Received: by 2002:a2e:9d85:0:b0:29a:a76a:194b with SMTP id
 c5-20020a2e9d85000000b0029aa76a194bmr3935155ljj.3.1681228314123; 
 Tue, 11 Apr 2023 08:51:54 -0700 (PDT)
X-Google-Smtp-Source: AKy350bFPlvR/ia21SimJgmpTyXJQ+ioubh1M3BG7wtCYK8vPfxr2Zkb3Ni/WvuoIQdppNGUrZ8hqhz8W3XPAXfsma8=
X-Received: by 2002:a2e:9d85:0:b0:29a:a76a:194b with SMTP id
 c5-20020a2e9d85000000b0029aa76a194bmr3935150ljj.3.1681228313817; Tue, 11 Apr
 2023 08:51:53 -0700 (PDT)
MIME-Version: 1.0
References: <20230330111813.480628-1-osteffen@redhat.com>
 <20230330111813.480628-9-osteffen@redhat.com>
 <20230405155653.szbw647g2i3g4mul@tomti.i.net-space.pl>
 <CA+bRGFpLiZOf7g+KL7Pv4KCFonTHzPGxAfg-akYe2+Zc2Y-Qcw@mail.gmail.com>
In-Reply-To: <CA+bRGFpLiZOf7g+KL7Pv4KCFonTHzPGxAfg-akYe2+Zc2Y-Qcw@mail.gmail.com>
From: Oliver Steffen <osteffen@redhat.com>
Date: Tue, 11 Apr 2023 17:51:42 +0200
Message-ID: <CA+bRGFrgYhQfdOmzeQoq3GsvzLiuBLU2F+GYgMfrRVUp08s-3w@mail.gmail.com>
Subject: Re: [PATCH v5 8/8] util/grub.d: Activate bli module on EFI
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gerd Hoffmann <kraxel@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>, 
 Glenn Washburn <development@efficientek.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/alternative; boundary="0000000000006e899805f9117869"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 11 Apr 2023 15:52:01 -0000

--0000000000006e899805f9117869
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Apr 11, 2023 at 4:10=E2=80=AFPM Oliver Steffen <osteffen@redhat.com=
> wrote:

> On Wed, Apr 5, 2023 at 5:57=E2=80=AFPM Daniel Kiper <dkiper@net-space.pl>=
 wrote:
>
>> On Thu, Mar 30, 2023 at 01:18:13PM +0200, Oliver Steffen wrote:
>> > Add a new configuration drop-in file that loads the bli module and run=
s
>> > the command if booting on the EFI platform.
>> >
>> > Signed-off-by: Oliver Steffen <osteffen@redhat.com>
>> > ---
>> >  Makefile.util.def     |  6 ++++++
>> >  util/grub.d/25_bli.in | 25 +++++++++++++++++++++++++
>> >  2 files changed, 31 insertions(+)
>> >  create mode 100644 util/grub.d/25_bli.in
>> >
>> > diff --git a/Makefile.util.def b/Makefile.util.def
>> > index beaef1168..d90e59b94 100644
>> > --- a/Makefile.util.def
>> > +++ b/Makefile.util.def
>> > @@ -510,6 +510,12 @@ script =3D {
>> >    condition =3D COND_HOST_LINUX;
>> >  };
>> >
>> > +script =3D {
>> > +  name =3D '25_bli';
>> > +  common =3D util/grub.d/25_bli.in;
>> > +  installdir =3D grubconf;
>> > +};
>> > +
>> >  script =3D {
>> >    name =3D '30_os-prober';
>> >    common =3D util/grub.d/30_os-prober.in;
>> > diff --git a/util/grub.d/25_bli.in b/util/grub.d/25_bli.in
>> > new file mode 100644
>> > index 000000000..ba0f466f0
>> > --- /dev/null
>> > +++ b/util/grub.d/25_bli.in
>> > @@ -0,0 +1,25 @@
>> > +#!/usr/bin/sh
>> > +set -e
>> > +
>> > +# grub-mkconfig helper script.
>> > +# Copyright (C) 2023  Free Software Foundation, Inc.
>> > +#
>> > +# GRUB is free software: you can redistribute it and/or modify
>> > +# it under the terms of the GNU General Public License as published b=
y
>> > +# the Free Software Foundation, either version 3 of the License, or
>> > +# (at your option) any later version.
>> > +#
>> > +# GRUB is distributed in the hope that it will be useful,
>> > +# but WITHOUT ANY WARRANTY; without even the implied warranty of
>> > +# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> > +# GNU General Public License for more details.
>> > +#
>> > +# You should have received a copy of the GNU General Public License
>> > +# along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> > +
>> > +cat << EOF
>> > +if [ "\$grub_platform" =3D "efi" ]; then
>> > +  insmod bli
>> > +  bli
>>
>> When I see this I question myself: do we really need a bli command?
>> Why do not simplify things and do what is needed when module is loaded?
>>
>>
> We could do everything from the module init function.  But then this modu=
le
> does not provide a command anymore and probably should not live in
> grub-core/commands.  Where should this go?
>
Same for the documentation for it.  The manual does not have a "modules"
section.

-Oliver
>
>

--0000000000006e899805f9117869
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><div dir=3D"ltr"><div class=3D"gmail_quote"><=
div dir=3D"ltr" class=3D"gmail_attr">On Tue, Apr 11, 2023 at 4:10=E2=80=AFP=
M Oliver Steffen &lt;<a href=3D"mailto:osteffen@redhat.com" target=3D"_blan=
k">osteffen@redhat.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,2=
04);padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><div dir=
=3D"ltr" class=3D"gmail_attr">On Wed, Apr 5, 2023 at 5:57=E2=80=AFPM Daniel=
 Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl" target=3D"_blank">dkiper@=
net-space.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);paddin=
g-left:1ex">On Thu, Mar 30, 2023 at 01:18:13PM +0200, Oliver Steffen wrote:=
<br>
&gt; Add a new configuration drop-in file that loads the bli module and run=
s<br>
&gt; the command if booting on the EFI platform.<br>
&gt;<br>
&gt; Signed-off-by: Oliver Steffen &lt;<a href=3D"mailto:osteffen@redhat.co=
m" target=3D"_blank">osteffen@redhat.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 Makefile.util.def=C2=A0 =C2=A0 =C2=A0|=C2=A0 6 ++++++<br>
&gt;=C2=A0 util/grub.d/<a href=3D"http://25_bli.in" rel=3D"noreferrer" targ=
et=3D"_blank">25_bli.in</a> | 25 +++++++++++++++++++++++++<br>
&gt;=C2=A0 2 files changed, 31 insertions(+)<br>
&gt;=C2=A0 create mode 100644 util/grub.d/<a href=3D"http://25_bli.in" rel=
=3D"noreferrer" target=3D"_blank">25_bli.in</a><br>
&gt;<br>
&gt; diff --git a/Makefile.util.def b/Makefile.util.def<br>
&gt; index beaef1168..d90e59b94 100644<br>
&gt; --- a/Makefile.util.def<br>
&gt; +++ b/Makefile.util.def<br>
&gt; @@ -510,6 +510,12 @@ script =3D {<br>
&gt;=C2=A0 =C2=A0 condition =3D COND_HOST_LINUX;<br>
&gt;=C2=A0 };<br>
&gt;<br>
&gt; +script =3D {<br>
&gt; +=C2=A0 name =3D &#39;25_bli&#39;;<br>
&gt; +=C2=A0 common =3D util/grub.d/<a href=3D"http://25_bli.in" rel=3D"nor=
eferrer" target=3D"_blank">25_bli.in</a>;<br>
&gt; +=C2=A0 installdir =3D grubconf;<br>
&gt; +};<br>
&gt; +<br>
&gt;=C2=A0 script =3D {<br>
&gt;=C2=A0 =C2=A0 name =3D &#39;30_os-prober&#39;;<br>
&gt;=C2=A0 =C2=A0 common =3D util/grub.d/<a href=3D"http://30_os-prober.in"=
 rel=3D"noreferrer" target=3D"_blank">30_os-prober.in</a>;<br>
&gt; diff --git a/util/grub.d/<a href=3D"http://25_bli.in" rel=3D"noreferre=
r" target=3D"_blank">25_bli.in</a> b/util/grub.d/<a href=3D"http://25_bli.i=
n" rel=3D"noreferrer" target=3D"_blank">25_bli.in</a><br>
&gt; new file mode 100644<br>
&gt; index 000000000..ba0f466f0<br>
&gt; --- /dev/null<br>
&gt; +++ b/util/grub.d/<a href=3D"http://25_bli.in" rel=3D"noreferrer" targ=
et=3D"_blank">25_bli.in</a><br>
&gt; @@ -0,0 +1,25 @@<br>
&gt; +#!/usr/bin/sh<br>
&gt; +set -e<br>
&gt; +<br>
&gt; +# grub-mkconfig helper script.<br>
&gt; +# Copyright (C) 2023=C2=A0 Free Software Foundation, Inc.<br>
&gt; +#<br>
&gt; +# GRUB is free software: you can redistribute it and/or modify<br>
&gt; +# it under the terms of the GNU General Public License as published b=
y<br>
&gt; +# the Free Software Foundation, either version 3 of the License, or<b=
r>
&gt; +# (at your option) any later version.<br>
&gt; +#<br>
&gt; +# GRUB is distributed in the hope that it will be useful,<br>
&gt; +# but WITHOUT ANY WARRANTY; without even the implied warranty of<br>
&gt; +# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See the<=
br>
&gt; +# GNU General Public License for more details.<br>
&gt; +#<br>
&gt; +# You should have received a copy of the GNU General Public License<b=
r>
&gt; +# along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.or=
g/licenses/" rel=3D"noreferrer" target=3D"_blank">http://www.gnu.org/licens=
es/</a>&gt;.<br>
&gt; +<br>
&gt; +cat &lt;&lt; EOF<br>
&gt; +if [ &quot;\$grub_platform&quot; =3D &quot;efi&quot; ]; then<br>
&gt; +=C2=A0 insmod bli<br>
&gt; +=C2=A0 bli<br>
<br>
When I see this I question myself: do we really need a bli command?<br>
Why do not simplify things and do what is needed when module is loaded?<br>
<br></blockquote><div><br></div><div><div style=3D"font-size:small">We coul=
d do everything from the module init function.=C2=A0 But then this module</=
div><div style=3D"font-size:small">does not provide a command anymore and p=
robably should not live in</div><div style=3D"font-size:small">grub-core/co=
mmands.=C2=A0 Where should this go<span class=3D"gmail_default" style=3D"fo=
nt-size:small">?</span></div></div></div></div></blockquote><div style=3D"f=
ont-size:small"><div style=3D"font-size:small" class=3D"gmail_default"> Sam=
e for the documentation for it.=C2=A0 The manual does not have a &quot;modu=
les&quot; section.</div><br></div><div style=3D"font-size:small"><span clas=
s=3D"gmail_default" style=3D"font-size:small"></span></div><div><span class=
=3D"gmail_default" style=3D"font-size:small"></span></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote=
"><div><div style=3D"font-size:small">-Oliver<br></div><br></div></div></di=
v>
</blockquote></div></div>
</div>

--0000000000006e899805f9117869--


