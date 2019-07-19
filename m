Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hoLjp-00027O-0o
	for mharc-grub-devel@gnu.org; Fri, 19 Jul 2019 01:47:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34950)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <pozharovartyom@gmail.com>) id 1hoLjm-00027B-HM
 for grub-devel@gnu.org; Fri, 19 Jul 2019 01:47:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pozharovartyom@gmail.com>) id 1hoLjl-0005Ei-6o
 for grub-devel@gnu.org; Fri, 19 Jul 2019 01:47:22 -0400
Received: from mail-yb1-xb29.google.com ([2607:f8b0:4864:20::b29]:34866)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pozharovartyom@gmail.com>)
 id 1hoLjl-0005E4-0I
 for grub-devel@gnu.org; Fri, 19 Jul 2019 01:47:21 -0400
Received: by mail-yb1-xb29.google.com with SMTP id p85so5295149yba.2
 for <grub-devel@gnu.org>; Thu, 18 Jul 2019 22:47:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=tICUAIRTjYqqGrsuPM5aMJWv6bAqosYAtZ+hI5FA0dU=;
 b=TS1vm6ohsHvwsouSxsLqFBj0Vg/0Hgk6LyQcfr7eCH58t/YqxMu0uRwG/vhhKLkIX+
 ZIvxaNfQ1p7VWhgFTUiljZZ8nyqhtqriJu/d29bRO+vO51m2juieBt4x4IiIAN6/XfYo
 cKOpBWf034RnkUZQSSkMy1BT7Ru+lTIfe1pj8rL67xLtvwIaWgboKki+3+lNPXfOOTdP
 fuQFkU83rSpI8XvNHli1WuZ+3DuTSWlH1H3PSFpi2ZXIBOa9YXI2G4c/em9J9LX6h8fa
 bFQdUXF4AzvHYrsJXYtzJXsfgjvbhapqCSJXbvHMPA7FAey5faRcoh6mLWwblXl6jU0B
 JmnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=tICUAIRTjYqqGrsuPM5aMJWv6bAqosYAtZ+hI5FA0dU=;
 b=qCVn392gGfcslICEfQ8zMhEUJ8uJrBjDQTL7MgCiVse0lPCr3jobmmSoq8yutYkAC1
 G1FcoRYrM/n8nbCgBEiri13rKvVkOuY6PlgPuMsgno/JHAVM+byt5m9LJX2HdnCQWM/W
 usilpG/bu9RJG3et42yrJZKyTGCz2A1CbY+WsqM3YUoPcBbstokp1V26CdZFA1MvdqkK
 Gz00OJD0aeR1VAPMg6FZuTIJ1M5Xry7pago9Krmm3NUnzzr0h2dHxR8vvTc99zhjRlnN
 aTKF/j8uDwRIPUaWZYhBilRgwjN6BzeTA2zefnSDPdS8Z1fNdL+su5FRry8/rZyhcsrA
 n16Q==
X-Gm-Message-State: APjAAAVGxfKRhhOw4rZa8xSMK2iHq5ZkohsjQ6RBOSg/gclYi/Ihw/8z
 Y4/GETHQ5C/xRgFzKkur3ykbE0emVvlPsuumaa3t34cThDQ=
X-Google-Smtp-Source: APXvYqzSAMYCirFcyfFX2Wp64q0tiy9fvtFA7iaJi05UjaCiCQkx+yOOQ8UcrfsL2irfbt+ylm3tmtSwk/1WxWEux+w=
X-Received: by 2002:a5b:b41:: with SMTP id b1mr25697215ybr.277.1563515239461; 
 Thu, 18 Jul 2019 22:47:19 -0700 (PDT)
MIME-Version: 1.0
References: <mailman.71.1563465608.14516.grub-devel@gnu.org>
In-Reply-To: <mailman.71.1563465608.14516.grub-devel@gnu.org>
From: Artyom Pozharov <pozharovartyom@gmail.com>
Date: Fri, 19 Jul 2019 08:47:06 +0300
Message-ID: <CANrL=y_1hEZj5-j-E9Ur4aHDFgx-VVqiKj9W0Ct-FvMSuwjUsQ@mail.gmail.com>
Subject: Re: Grub-devel Digest, Vol 185, Issue 15
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="00000000000072f5af058e02424c"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::b29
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
X-List-Received-Date: Fri, 19 Jul 2019 05:47:23 -0000

--00000000000072f5af058e02424c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Why Ubuntu?  On Fedora, Debian, Deepin, Mint, Solus, etc. I have the same
problem. So problem connected with GRUB. I don't see this problem with
Chromium OS forks (FydeOS, ATB, but nit Cloudready), because GRUB is
modified there (I guess).So it's your problem.

=D1=87=D1=82, 18 =D0=B8=D1=8E=D0=BB. 2019 =D0=B3., 19:01 <grub-devel-reques=
t@gnu.org>:

> Send Grub-devel mailing list submissions to
>         grub-devel@gnu.org
>
> To subscribe or unsubscribe via the World Wide Web, visit
>         https://lists.gnu.org/mailman/listinfo/grub-devel
> or, via email, send a message with subject or body 'help' to
>         grub-devel-request@gnu.org
>
> You can reach the person managing the list at
>         grub-devel-owner@gnu.org
>
> When replying, please edit your Subject line so it is more specific
> than "Re: Contents of Grub-devel digest..."
>
>
> Today's Topics:
>
>    1. Re: GRUB bug with UEFI mode on HP 250 G6 Notebook
>       (Vladimir 'phcoder' Serbinenko)
>
>
> ----------------------------------------------------------------------
>
> Message: 1
> Date: Thu, 18 Jul 2019 14:40:21 +0200
> From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
> To: The development of GNU GRUB <grub-devel@gnu.org>
> Subject: Re: GRUB bug with UEFI mode on HP 250 G6 Notebook
> Message-ID:
>         <CAEaD8JMs=3D
> uyyF8qcAiyh1X9CmjjZz72_G67-tg4aj0J77DrbDA@mail.gmail.com>
> Content-Type: text/plain; charset=3D"UTF-8"
>
> We don't manage grub-installer. It's Ubuntu-specific wrapper
>
> On Mon, Jul 15, 2019 at 10:25 PM Artyom Pozharov
> <pozharovartyom@gmail.com> wrote:
> >
> > Hello, GRUB2 Developers. I noticed the critical error with
> GRUB-installer package. Please, take attention to it. I can't install
> GNU/Linux distributions in UEFI, because this error appears. There are no
> problems with BIOS-compability mode. Thanks in advance!
> https://bugs.launchpad.net/ubuntu/+source/grub-installer/+bug/1835664
> > Yours sincerely, Artyom!
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
>
>
> ------------------------------
>
> Subject: Digest Footer
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> ------------------------------
>
> End of Grub-devel Digest, Vol 185, Issue 15
> *******************************************
>

--00000000000072f5af058e02424c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto">Why Ubuntu?=C2=A0 On Fedora, Debian, De=
epin, Mint, Solus, etc. I have the same problem. So problem connected with =
GRUB. I don&#39;t see this problem with Chromium OS forks (FydeOS, ATB, but=
 nit Cloudready), because GRUB is modified there (I guess).So it&#39;s your=
 problem.</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gma=
il_attr">=D1=87=D1=82, 18 =D0=B8=D1=8E=D0=BB. 2019 =D0=B3., 19:01  &lt;<a h=
ref=3D"mailto:grub-devel-request@gnu.org" target=3D"_blank" rel=3D"noreferr=
er">grub-devel-request@gnu.org</a>&gt;:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">Send Grub-devel mailing list submissions to<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel@gnu.org" rel=3D"no=
referrer noreferrer" target=3D"_blank">grub-devel@gnu.org</a><br>
<br>
To subscribe or unsubscribe via the World Wide Web, visit<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"https://lists.gnu.org/mailman/listin=
fo/grub-devel" rel=3D"noreferrer noreferrer noreferrer" target=3D"_blank">h=
ttps://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
or, via email, send a message with subject or body &#39;help&#39; to<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel-request@gnu.org" r=
el=3D"noreferrer noreferrer" target=3D"_blank">grub-devel-request@gnu.org</=
a><br>
<br>
You can reach the person managing the list at<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel-owner@gnu.org" rel=
=3D"noreferrer noreferrer" target=3D"_blank">grub-devel-owner@gnu.org</a><b=
r>
<br>
When replying, please edit your Subject line so it is more specific<br>
than &quot;Re: Contents of Grub-devel digest...&quot;<br>
<br>
<br>
Today&#39;s Topics:<br>
<br>
=C2=A0 =C2=A01. Re: GRUB bug with UEFI mode on HP 250 G6 Notebook<br>
=C2=A0 =C2=A0 =C2=A0 (Vladimir &#39;phcoder&#39; Serbinenko)<br>
<br>
<br>
----------------------------------------------------------------------<br>
<br>
Message: 1<br>
Date: Thu, 18 Jul 2019 14:40:21 +0200<br>
From: &quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a href=3D"mail=
to:phcoder@gmail.com" rel=3D"noreferrer noreferrer" target=3D"_blank">phcod=
er@gmail.com</a>&gt;<br>
To: The development of GNU GRUB &lt;<a href=3D"mailto:grub-devel@gnu.org" r=
el=3D"noreferrer noreferrer" target=3D"_blank">grub-devel@gnu.org</a>&gt;<b=
r>
Subject: Re: GRUB bug with UEFI mode on HP 250 G6 Notebook<br>
Message-ID:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 &lt;CAEaD8JMs=3D<a href=3D"mailto:uyyF8qcAiyh1X=
9CmjjZz72_G67-tg4aj0J77DrbDA@mail.gmail.com" rel=3D"noreferrer noreferrer" =
target=3D"_blank">uyyF8qcAiyh1X9CmjjZz72_G67-tg4aj0J77DrbDA@mail.gmail.com<=
/a>&gt;<br>
Content-Type: text/plain; charset=3D&quot;UTF-8&quot;<br>
<br>
We don&#39;t manage grub-installer. It&#39;s Ubuntu-specific wrapper<br>
<br>
On Mon, Jul 15, 2019 at 10:25 PM Artyom Pozharov<br>
&lt;<a href=3D"mailto:pozharovartyom@gmail.com" rel=3D"noreferrer noreferre=
r" target=3D"_blank">pozharovartyom@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Hello, GRUB2 Developers. I noticed the critical error with GRUB-instal=
ler package. Please, take attention to it. I can&#39;t install GNU/Linux di=
stributions in UEFI, because this error appears. There are no problems with=
 BIOS-compability mode. Thanks in advance! <a href=3D"https://bugs.launchpa=
d.net/ubuntu/+source/grub-installer/+bug/1835664" rel=3D"noreferrer norefer=
rer noreferrer" target=3D"_blank">https://bugs.launchpad.net/ubuntu/+source=
/grub-installer/+bug/1835664</a><br>
&gt; Yours sincerely, Artyom!<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/ma=
ilman/listinfo/grub-devel</a><br>
<br>
<br>
<br>
-- <br>
Regards<br>
Vladimir &#39;phcoder&#39; Serbinenko<br>
<br>
<br>
<br>
------------------------------<br>
<br>
Subject: Digest Footer<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
<br>
<br>
------------------------------<br>
<br>
End of Grub-devel Digest, Vol 185, Issue 15<br>
*******************************************<br>
</blockquote></div></div>

--00000000000072f5af058e02424c--

