Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1orrKA-0001xK-RT
	for mharc-grub-devel@gnu.org; Sun, 06 Nov 2022 20:53:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <imitomx1978@gmail.com>)
 id 1orrK9-0001x7-Qj
 for grub-devel@gnu.org; Sun, 06 Nov 2022 20:53:17 -0500
Received: from mail-io1-xd31.google.com ([2607:f8b0:4864:20::d31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <imitomx1978@gmail.com>)
 id 1orrK7-0001AQ-HR
 for grub-devel@gnu.org; Sun, 06 Nov 2022 20:53:17 -0500
Received: by mail-io1-xd31.google.com with SMTP id q21so4922029iod.4
 for <grub-devel@gnu.org>; Sun, 06 Nov 2022 17:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=9wehBBKQBAH2w1OtFB4R8zG8QpbUUbbs7IUL5M37sfI=;
 b=cU2+LW8bQyed9Ae8BeZEmSgp9fmTo8nrpGRI4i+9JV6IiMSHCCQE4ziQfv/lLe/rRs
 i7abhxJGN0gEJgiuUi4iMoBAdr10TD0XoTGRSGW0Z/1WKi5QlWKjU+s3EoqYRrlC6UPP
 nBVWLtQR9R5Obe+2pwfxnS/7eZLFQJcmFtVdE+OE/gYQ8lX5NkZaxGH2uGqzXt1TDKKM
 KmIfPu70shrE2af2zr0MxYqdERlMkeUIii3QEDH4PsS5+CDJPvC023E4JWLQvwoLlU65
 w0oQ5iZnUcFFsVUpMY1s96+PUzZA+zVBUgvy5ezm875onT6y6XsbSQ56QiFev7YeKTs8
 yrfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=9wehBBKQBAH2w1OtFB4R8zG8QpbUUbbs7IUL5M37sfI=;
 b=Njf0LzCqTFH1VJPl9NJoUmvGChsjr3Oz50YQoJ0ucudhJCMCN7Hp3JNcCXoU5KueqW
 jyelbc5NWT4CCXm/McOek17wm/i3x+GcT2I9qQ602qWcNXx/tWvbebFhEAeeqATSoFhr
 nTfQL80u69z44rMJU/4Nszc9NZxQGO0lyS67eNy0XvhwNnV9rfUBtSgdM8DrzgEjxUmz
 5G2xuGMpOrmTj+vFSYQi6PML/B+NN22YNPzfeeOwM0581oCDJN7vsygjPMEF8qFc5U2C
 9wMOUXMb+i0O86xeclrtLEPvMoTKhT1GNQEzQxUIFWRHUuC470J5A0tlc0H6J0K3KKZg
 HhJA==
X-Gm-Message-State: ACrzQf1pzDo05JeBxL4kiFyiiyVTVXARh7gOWSZKoouEKCuMI3GU4fgB
 sE1wQ7mBJPqGL0hGp9G90LjBcEIu5IRfPu94AI7cLl3xCrBFAQ==
X-Google-Smtp-Source: AMsMyM60enl8SsfbIJ/k90eqNmvSGHE0OhZZ4Cc4DOfrniep+t31fqg42834RSs3UZuuG52Xzw6W8gpEXfNigkU8594=
X-Received: by 2002:a05:6602:2d04:b0:6d5:e06a:30e4 with SMTP id
 c4-20020a0566022d0400b006d5e06a30e4mr12726546iow.189.1667785993878; Sun, 06
 Nov 2022 17:53:13 -0800 (PST)
MIME-Version: 1.0
References: <CA+NG-u489OmWGOfjt8gJs+v4KnV2-8i7JPfAK_ZfPjoesj_vrQ@mail.gmail.com>
 <CAEaD8JM+F4BivGOShb-ujCv0W2ZvLo-hN_HOsWnoKcxoFA6U_Q@mail.gmail.com>
In-Reply-To: <CAEaD8JM+F4BivGOShb-ujCv0W2ZvLo-hN_HOsWnoKcxoFA6U_Q@mail.gmail.com>
From: James Wabi <imitomx1978@gmail.com>
Date: Sun, 6 Nov 2022 22:53:03 -0300
Message-ID: <CA+NG-u64wQY4c97NKgpS+sXGcs8Gv1uOeF9V4C5iyoASt5k=Gg@mail.gmail.com>
Subject: Re: Grub saved my Laptop, and made it usable. so i wanted to say
 thanks to everybody that worked on it.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000ba005f05ecd7af32"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d31;
 envelope-from=imitomx1978@gmail.com; helo=mail-io1-xd31.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 07 Nov 2022 01:53:18 -0000

--000000000000ba005f05ecd7af32
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Vladimir
thank you for your response,

I managed to follow this guide from start to end, and i have a bootable USB
flash drive with grub and also with the ubuntu.iso in it, just like you
explained.
tutorial:
https://www.pendrivelinux.com/install-grub2-on-usb-from-ubuntu-linux/

*Inside my usb flash drive, the contents on the boot/grub/grub.cfg are*:
*--------------*










*# This Menu entry brought to you courtesy of
https://www.pendrivelinux.com/install-grub2-on-usb-from-ubuntu-linux/
<https://www.pendrivelinux.com/install-grub2-on-usb-from-ubuntu-linux/>set
timeout=3D10set default=3D0menuentry "Run Ubuntu Live ISO" { loopback loop
/ubuntu.iso linux (loop)/casper/vmlinuz boot=3Dcasper
iso-scan/filename=3D/ubuntu.iso splash -- initrd (loop)/casper/initrd}*
*--------------*
Now my quesiton is, where should i add this line?:
*memmap=3D8K\\\$0x00000005A00C000,4K\\\$0x00000005A00E000,8K\\\$0x00000005C=
00C000,4K\\\$0x00000005C00E000*


That line above is the fix for my memory in grub.cfg but i don=C2=B4t know =
where
to put it.

On a pc where linux has already been installed into the hard drive, the
line would look something similar to this:

*GRUB_CMDLINE_LINUX_DEFAULT=3D"quiet splash
memmap=3D8K\\\$0x00000005A00C000,4K\\\$0x00000005A00E000,8K\\\$0x00000005C0=
0C000,4K\\\$0x00000005C00E000"*


*But on bootable live flashdrive in boot/grub/grub.cfg im not sure how i am
supposed to add it.*


*do you know?*
*thanks*


On Sun, Nov 6, 2022 at 6:09 PM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Thank you a lot for this feedback. For LiveUSB: put original iso as a
> file then install GRUB on the USB and put in boot/grub/grub.cfg:
> memmap ...
>
> menuentry "My Live USB" {
>   iso_path=3D<My ISO>
>   export iso_path
>   loopback loop $iso_path
>   root=3Dloop
>   configfile /boog/grub/loopback.cfg
> }
>
> The config is of the top of my head, might need some corrections. If
> so please let me know and post them back for others
>
> On Sun, Nov 6, 2022 at 9:58 PM James Wabi <imitomx1978@gmail.com> wrote:
> >
> > Hi.
> >
> > Thanks you all developers that workd on Grub. With grub and the Badram
> and Memmap command i was able to fix my Laptop with bad/broken soldered r=
am
> memory in the motherboard.
> > Actually "memmap" was the one that worked, which reserved specific
> memory address making the OS bootable and stable.
> >
> > The catch was to install linux on a good working PC and edit the cfg
> /etc/default/grub  to include some specific memmap lines for the memory
> addresses that needed to be blocked, then transfer the hard drive to the
> broken memory laptop. This fixed everything. and the laptop has been
> running perfectly.
> >
> > I have not found a way, and there is no information online, if this is
> possible to do with a LIVE linux USB flash drive. As soon as you boot fro=
m
> a live USB flashdrive, the machine starts to use bad broken soldered
> memory. And i wish there was a way to edit the live usb boot flash drive =
so
> it has edited GRUB memmap commands  in order to boot with the USB live
> linux and blocking that memory address.
> >
> > I have read i should prepare the live-usb flashdrive with rufus, but th=
e
> files are completely different from what you do with a linux that is
> already installed on a hard drive  and changing /etc/default/grub cfg
> >
> > If this can be done in the future it would really help, to most of us
> that have bad soldered memory on the motherboard. Would be nice to live
> boot a linux and block some memory addresses.
> >
> > thanks!
> >
> >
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
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000ba005f05ecd7af32
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">Hi Vladimir<br>thank you for your respons=
e, <br><br>I managed to follow this guide from start to end, and i have a b=
ootable USB flash drive with grub and also with the ubuntu.iso in it, just =
like you explained.<br>tutorial: =C2=A0<a href=3D"https://www.pendrivelinux=
.com/install-grub2-on-usb-from-ubuntu-linux/">https://www.pendrivelinux.com=
/install-grub2-on-usb-from-ubuntu-linux/</a><br><br><b><i>Inside my usb fla=
sh drive, the contents on the boot/grub/grub.cfg are</i></b>:<br><b>-------=
-------</b></div><div dir=3D"ltr"><b><br></b></div><div dir=3D"ltr"><b># Th=
is Menu entry brought to you courtesy of <a href=3D"https://www.pendrivelin=
ux.com/install-grub2-on-usb-from-ubuntu-linux/">https://www.pendrivelinux.c=
om/install-grub2-on-usb-from-ubuntu-linux/</a><br>set timeout=3D10<br>set d=
efault=3D0<br><br>menuentry &quot;Run Ubuntu Live ISO&quot; {<br>=C2=A0loop=
back loop /ubuntu.iso<br>=C2=A0linux (loop)/casper/vmlinuz boot=3Dcasper is=
o-scan/filename=3D/ubuntu.iso splash --<br>=C2=A0initrd (loop)/casper/initr=
d<br>}<br></b><br>
<b>--------------</b>

<br>Now my quesiton is, where should i add this line?:=C2=A0 <br></div><div=
 dir=3D"ltr"><i><b>memmap=3D8K\\\$0x00000005A00C000,4K\\\$0x00000005A00E000=
,8K\\\$0x00000005C00C000,4K\\\$0x00000005C00E000</b></i></div><div dir=3D"l=
tr"><b><br></b></div><div dir=3D"ltr"><b><br></b></div><div>That line above=
 is the fix for my memory in grub.cfg but i don=C2=B4t know where to put it=
.</div><div><br></div><div>On a pc where linux has already been installed i=
nto the hard drive, the line would look something similar to this:<pre><b><=
code>GRUB_CMDLINE_LINUX_DEFAULT=3D&quot;quiet splash memmap=3D8K\\\$0x00000=
005A00C000,4K\\\$0x00000005A00E000,8K\\\$0x00000005C00C000,4K\\\$0x00000005=
C00E000&quot;</code></b></pre><b>

</b></div><div dir=3D"ltr"><b>
<i><br></i></b></div><div dir=3D"ltr"><b><i>But on bootable live flashdrive=
 in boot/grub/grub.cfg im not sure how i am supposed to add it.</i></b></di=
v><div dir=3D"ltr"><b><i><br></i></b></div><div><i>do you know?<br></i></di=
v><div><i>thanks</i><b><i><br></i></b>

</div><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote"><div dir=3D=
"ltr" class=3D"gmail_attr">On Sun, Nov 6, 2022 at 6:09 PM Vladimir &#39;phc=
oder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail=
.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1=
ex">Thank you a lot for this feedback. For LiveUSB: put original iso as a<b=
r>
file then install GRUB on the USB and put in boot/grub/grub.cfg:<br>
memmap ...<br>
<br>
menuentry &quot;My Live USB&quot; {<br>
=C2=A0 iso_path=3D&lt;My ISO&gt;<br>
=C2=A0 export iso_path<br>
=C2=A0 loopback loop $iso_path<br>
=C2=A0 root=3Dloop<br>
=C2=A0 configfile /boog/grub/loopback.cfg<br>
}<br>
<br>
The config is of the top of my head, might need some corrections. If<br>
so please let me know and post them back for others<br>
<br>
On Sun, Nov 6, 2022 at 9:58 PM James Wabi &lt;<a href=3D"mailto:imitomx1978=
@gmail.com" target=3D"_blank">imitomx1978@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Hi.<br>
&gt;<br>
&gt; Thanks you all developers that workd on Grub. With grub and the Badram=
 and Memmap command i was able to fix my Laptop with bad/broken soldered ra=
m memory in the motherboard.<br>
&gt; Actually &quot;memmap&quot; was the one that worked, which reserved sp=
ecific memory address making the OS bootable and stable.<br>
&gt;<br>
&gt; The catch was to install linux on a good working PC and edit the cfg /=
etc/default/grub=C2=A0 to include some specific memmap lines for the memory=
 addresses that needed to be blocked, then transfer the hard drive to the b=
roken memory laptop. This fixed everything. and the laptop has been running=
 perfectly.<br>
&gt;<br>
&gt; I have not found a way, and there is no information online, if this is=
 possible to do with a LIVE linux USB flash drive. As soon as you boot from=
 a live USB flashdrive, the machine starts to use bad broken soldered memor=
y. And i wish there was a way to edit the live usb boot flash drive so it h=
as edited GRUB memmap commands=C2=A0 in order to boot with the USB live lin=
ux and blocking that memory address.<br>
&gt;<br>
&gt; I have read i should prepare the live-usb flashdrive with rufus, but t=
he files are completely different from what you do with a linux that is alr=
eady installed on a hard drive=C2=A0 and changing /etc/default/grub cfg<br>
&gt;<br>
&gt; If this can be done in the future it would really help, to most of us =
that have bad soldered memory on the motherboard. Would be nice to live boo=
t a linux and block some memory addresses.<br>
&gt;<br>
&gt; thanks!<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
<br>
<br>
<br>
-- <br>
Regards<br>
Vladimir &#39;phcoder&#39; Serbinenko<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--000000000000ba005f05ecd7af32--

