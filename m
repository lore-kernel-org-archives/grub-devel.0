Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1os4NL-0006AS-EJ
	for mharc-grub-devel@gnu.org; Mon, 07 Nov 2022 10:49:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <imitomx1978@gmail.com>)
 id 1os4NI-00068q-G2
 for grub-devel@gnu.org; Mon, 07 Nov 2022 10:49:24 -0500
Received: from mail-il1-x12f.google.com ([2607:f8b0:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <imitomx1978@gmail.com>)
 id 1os4NF-0007So-Cu
 for grub-devel@gnu.org; Mon, 07 Nov 2022 10:49:24 -0500
Received: by mail-il1-x12f.google.com with SMTP id o13so6035242ilq.6
 for <grub-devel@gnu.org>; Mon, 07 Nov 2022 07:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=fdzsyaqJTZJCm/+Nk6iuixrULY6SXDVQQKeeXa+NggM=;
 b=h+nCSji6bRsHFOOnOwepRuMCk/wFV0P7KcY8F8Wczwg+cyiAM3GbEYIjsFEs8k08gc
 JC9LTidg+fh7GFVJEZC6NLdZc0F/TACLO0wW0bI6tHvBofoBzKGDRrtuBmKmLctFDVBF
 pvz11uLIEd97EJeZQuO8j3DXoYZI71s5pZMSRJ9XFlOPhC0+87i8zMfQJ1vOozP9LLf6
 +tzdlsUq+RbfPDi6TLWGW8u3hOdy1oM6n3sfuYXp+3LDjInSYUcvHZ4bbhbkPVMA6pvl
 XfhZM3jfQxLj18gQxTY7wP9ukdJWUszWx8yk8jOyELrf/BPDphGWamUsqBj71A7KE+ea
 jwrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=fdzsyaqJTZJCm/+Nk6iuixrULY6SXDVQQKeeXa+NggM=;
 b=De/Cyhx4eezTop+6UVnVm6aFWZ/eX5Gk3D3XnThEwxdeBQrlGA90ONPrp3ZC77wf2A
 wkQvSX3/rtzZUfwHj0sqRsA7hCK70RPiFWOLHTOhPCjNkYobgtu/gRxh6/d23ynZ82kK
 GBnbb6ci26fuxh+PvxOxKVRekzZgbLw77cFrokoasfLcmeuuMuFLo38/nyu2LGCgrnNr
 LOm/VscWRSuNt2hpfGymmjmq/pqZabj/xYL70FEhCU60HBJnSprOz0391LARsfvWy8uA
 caXL+diu/aQbZ7CDvDQN32SyYCQteihj6/8C8seqpdjivSMtVWws129AkvfPrqKvGHId
 tNow==
X-Gm-Message-State: ACrzQf3ldWG8A3IooKbEoN5FRB1p9WN9PdPy6h6JVgDuFLSyKKo4ffRF
 vx7mFDRpohmQaMxjeXxytHKxTa5u9efE88rLX3OC8WQq2zVlyQ==
X-Google-Smtp-Source: AMsMyM5GricbOWV+iVhqGsSkJPGscmvlE9l4/I+d/P7UBwpR/9tvJ3KQC+Dd61AXwmabdwI/WZ/fvRxfcwxfZhdR8rE=
X-Received: by 2002:a92:cc49:0:b0:300:d9d7:fe36 with SMTP id
 t9-20020a92cc49000000b00300d9d7fe36mr12091797ilq.225.1667836158854; Mon, 07
 Nov 2022 07:49:18 -0800 (PST)
MIME-Version: 1.0
References: <CA+NG-u489OmWGOfjt8gJs+v4KnV2-8i7JPfAK_ZfPjoesj_vrQ@mail.gmail.com>
 <CAEaD8JM+F4BivGOShb-ujCv0W2ZvLo-hN_HOsWnoKcxoFA6U_Q@mail.gmail.com>
 <CA+NG-u64wQY4c97NKgpS+sXGcs8Gv1uOeF9V4C5iyoASt5k=Gg@mail.gmail.com>
 <CAEaD8JNpfGTcHFHArjWTWsybpXsXJ7GKcB2R0V+VzQNHTBENaw@mail.gmail.com>
In-Reply-To: <CAEaD8JNpfGTcHFHArjWTWsybpXsXJ7GKcB2R0V+VzQNHTBENaw@mail.gmail.com>
From: James Wabi <imitomx1978@gmail.com>
Date: Mon, 7 Nov 2022 15:49:10 -0300
Message-ID: <CA+NG-u5066=eCLRgbZXvQNX2rp4+h9W+uBVa3z8LqTiFct9jog@mail.gmail.com>
Subject: Re: Grub saved my Laptop, and made it usable. so i wanted to say
 thanks to everybody that worked on it.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000caccd705ece35d26"
Received-SPF: pass client-ip=2607:f8b0:4864:20::12f;
 envelope-from=imitomx1978@gmail.com; helo=mail-il1-x12f.google.com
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
X-List-Received-Date: Mon, 07 Nov 2022 15:49:24 -0000

--000000000000caccd705ece35d26
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks vladimir, sadly it did not work. What i did was to include the
memmap line like this on* boot/grub/grub.cfg*


# This Menu entry brought to you courtesy of
https://www.pendrivelinux.com/install-grub2-on-usb-from-ubuntu-linux/
set timeout=3D10
set default=3D0

menuentry "Run Ubuntu Live ISO" {
 loopback loop /ubuntu.iso
* linux (loop)/casper/vmlinuz boot=3Dcasper iso-scan/filename=3D/ubuntu.iso
splash --
memmap=3D16K\\\$0x0000000B4018000,16K\\\$0x0000000B2018000,4K\\\$0x0000000B=
401C000,4K\\\$0x0000000B201C000*
 initrd (loop)/casper/initrd
}

Then i booted ubuntu from live usb, and i wanted to double check if those
areas in the memory were reserved. So i opened terminal, and executed :
*dmesg*
A long list of reserved things were displayed but nothing related to those
specific memory addresses.

regards!




On Mon, Nov 7, 2022 at 12:43 AM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> On Mon, Nov 7, 2022 at 2:54 AM James Wabi <imitomx1978@gmail.com> wrote:
> >
> > Hi Vladimir
> > thank you for your response,
> >
> > I managed to follow this guide from start to end, and i have a bootable
> USB flash drive with grub and also with the ubuntu.iso in it, just like y=
ou
> explained.
> > tutorial:
> https://www.pendrivelinux.com/install-grub2-on-usb-from-ubuntu-linux/
> >
> > Inside my usb flash drive, the contents on the boot/grub/grub.cfg are:
> > --------------
> >
> > # This Menu entry brought to you courtesy of
> https://www.pendrivelinux.com/install-grub2-on-usb-from-ubuntu-linux/
> > set timeout=3D10
> > set default=3D0
> >
> > menuentry "Run Ubuntu Live ISO" {
> >  loopback loop /ubuntu.iso
> >  linux (loop)/casper/vmlinuz boot=3Dcasper iso-scan/filename=3D/ubuntu.=
iso
> splash --
> >  initrd (loop)/casper/initrd
> > }
> >
> > --------------
> > Now my quesiton is, where should i add this line?:
> >
> memmap=3D8K\\\$0x00000005A00C000,4K\\\$0x00000005A00E000,8K\\\$0x00000005=
C00C000,4K\\\$0x00000005C00E000
> >
> >
> > That line above is the fix for my memory in grub.cfg but i don=C2=B4t k=
now
> where to put it.
> >
> > On a pc where linux has already been installed into the hard drive, the
> line would look something similar to this:
> >
> > GRUB_CMDLINE_LINUX_DEFAULT=3D"quiet splash
> memmap=3D8K\\\$0x00000005A00C000,4K\\\$0x00000005A00E000,8K\\\$0x00000005=
C00C000,4K\\\$0x00000005C00E000"
> >
>
> Well this option is not a GRUB command at all and has nothing to do
> with similarly named GRUB facility that can be used to achieve the
> same result.
>
> This is a linux option that you need to add to the end of linux line
> >
> > But on bootable live flashdrive in boot/grub/grub.cfg im not sure how i
> am supposed to add it.
> >
> > do you know?
> > thanks
> >
> >
> > On Sun, Nov 6, 2022 at 6:09 PM Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
> >>
> >> Thank you a lot for this feedback. For LiveUSB: put original iso as a
> >> file then install GRUB on the USB and put in boot/grub/grub.cfg:
> >> memmap ...
> >>
> >> menuentry "My Live USB" {
> >>   iso_path=3D<My ISO>
> >>   export iso_path
> >>   loopback loop $iso_path
> >>   root=3Dloop
> >>   configfile /boog/grub/loopback.cfg
> >> }
> >>
> >> The config is of the top of my head, might need some corrections. If
> >> so please let me know and post them back for others
> >>
> >> On Sun, Nov 6, 2022 at 9:58 PM James Wabi <imitomx1978@gmail.com>
> wrote:
> >> >
> >> > Hi.
> >> >
> >> > Thanks you all developers that workd on Grub. With grub and the
> Badram and Memmap command i was able to fix my Laptop with bad/broken
> soldered ram memory in the motherboard.
> >> > Actually "memmap" was the one that worked, which reserved specific
> memory address making the OS bootable and stable.
> >> >
> >> > The catch was to install linux on a good working PC and edit the cfg
> /etc/default/grub  to include some specific memmap lines for the memory
> addresses that needed to be blocked, then transfer the hard drive to the
> broken memory laptop. This fixed everything. and the laptop has been
> running perfectly.
> >> >
> >> > I have not found a way, and there is no information online, if this
> is possible to do with a LIVE linux USB flash drive. As soon as you boot
> from a live USB flashdrive, the machine starts to use bad broken soldered
> memory. And i wish there was a way to edit the live usb boot flash drive =
so
> it has edited GRUB memmap commands  in order to boot with the USB live
> linux and blocking that memory address.
> >> >
> >> > I have read i should prepare the live-usb flashdrive with rufus, but
> the files are completely different from what you do with a linux that is
> already installed on a hard drive  and changing /etc/default/grub cfg
> >> >
> >> > If this can be done in the future it would really help, to most of u=
s
> that have bad soldered memory on the motherboard. Would be nice to live
> boot a linux and block some memory addresses.
> >> >
> >> > thanks!
> >> >
> >> >
> >> > _______________________________________________
> >> > Grub-devel mailing list
> >> > Grub-devel@gnu.org
> >> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >>
> >>
> >> --
> >> Regards
> >> Vladimir 'phcoder' Serbinenko
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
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

--000000000000caccd705ece35d26
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Thanks vladimir, sadly it did not work. What i did wa=
s to include the memmap line like this on<b> boot/grub/grub.cfg</b><br><br>=
<br># This Menu entry brought to you courtesy of <a href=3D"https://www.pen=
drivelinux.com/install-grub2-on-usb-from-ubuntu-linux/">https://www.pendriv=
elinux.com/install-grub2-on-usb-from-ubuntu-linux/</a><br>set timeout=3D10<=
br>set default=3D0<br><br>menuentry &quot;Run Ubuntu Live ISO&quot; {<br>=
=C2=A0loopback loop /ubuntu.iso<br><b>=C2=A0linux (loop)/casper/vmlinuz boo=
t=3Dcasper iso-scan/filename=3D/ubuntu.iso splash -- memmap=3D16K\\\$0x0000=
000B4018000,16K\\\$0x0000000B2018000,4K\\\$0x0000000B401C000,4K\\\$0x000000=
0B201C000</b><br>=C2=A0initrd (loop)/casper/initrd<br>}<br><br>Then i boote=
d ubuntu from live usb, and i wanted to double check if those areas in the =
memory were reserved. So i opened terminal, and executed : =C2=A0<b>dmesg</=
b><br>A long list of reserved things were displayed but nothing related to =
those specific memory addresses.</div><div><br></div><div>regards! <br></di=
v><div><br><br><br></div></div><br><div class=3D"gmail_quote"><div dir=3D"l=
tr" class=3D"gmail_attr">On Mon, Nov 7, 2022 at 12:43 AM Vladimir &#39;phco=
der&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.=
com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1e=
x">On Mon, Nov 7, 2022 at 2:54 AM James Wabi &lt;<a href=3D"mailto:imitomx1=
978@gmail.com" target=3D"_blank">imitomx1978@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Hi Vladimir<br>
&gt; thank you for your response,<br>
&gt;<br>
&gt; I managed to follow this guide from start to end, and i have a bootabl=
e USB flash drive with grub and also with the ubuntu.iso in it, just like y=
ou explained.<br>
&gt; tutorial:=C2=A0 <a href=3D"https://www.pendrivelinux.com/install-grub2=
-on-usb-from-ubuntu-linux/" rel=3D"noreferrer" target=3D"_blank">https://ww=
w.pendrivelinux.com/install-grub2-on-usb-from-ubuntu-linux/</a><br>
&gt;<br>
&gt; Inside my usb flash drive, the contents on the boot/grub/grub.cfg are:=
<br>
&gt; --------------<br>
&gt;<br>
&gt; # This Menu entry brought to you courtesy of <a href=3D"https://www.pe=
ndrivelinux.com/install-grub2-on-usb-from-ubuntu-linux/" rel=3D"noreferrer"=
 target=3D"_blank">https://www.pendrivelinux.com/install-grub2-on-usb-from-=
ubuntu-linux/</a><br>
&gt; set timeout=3D10<br>
&gt; set default=3D0<br>
&gt;<br>
&gt; menuentry &quot;Run Ubuntu Live ISO&quot; {<br>
&gt;=C2=A0 loopback loop /ubuntu.iso<br>
&gt;=C2=A0 linux (loop)/casper/vmlinuz boot=3Dcasper iso-scan/filename=3D/u=
buntu.iso splash --<br>
&gt;=C2=A0 initrd (loop)/casper/initrd<br>
&gt; }<br>
&gt;<br>
&gt; --------------<br>
&gt; Now my quesiton is, where should i add this line?:<br>
&gt; memmap=3D8K\\\$0x00000005A00C000,4K\\\$0x00000005A00E000,8K\\\$0x00000=
005C00C000,4K\\\$0x00000005C00E000<br>
&gt;<br>
&gt;<br>
&gt; That line above is the fix for my memory in grub.cfg but i don=C2=B4t =
know where to put it.<br>
&gt;<br>
&gt; On a pc where linux has already been installed into the hard drive, th=
e line would look something similar to this:<br>
&gt;<br>
&gt; GRUB_CMDLINE_LINUX_DEFAULT=3D&quot;quiet splash memmap=3D8K\\\$0x00000=
005A00C000,4K\\\$0x00000005A00E000,8K\\\$0x00000005C00C000,4K\\\$0x00000005=
C00E000&quot;<br>
&gt;<br>
<br>
Well this option is not a GRUB command at all and has nothing to do<br>
with similarly named GRUB facility that can be used to achieve the<br>
same result.<br>
<br>
This is a linux option that you need to add to the end of linux line<br>
&gt;<br>
&gt; But on bootable live flashdrive in boot/grub/grub.cfg im not sure how =
i am supposed to add it.<br>
&gt;<br>
&gt; do you know?<br>
&gt; thanks<br>
&gt;<br>
&gt;<br>
&gt; On Sun, Nov 6, 2022 at 6:09 PM Vladimir &#39;phcoder&#39; Serbinenko &=
lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com=
</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; Thank you a lot for this feedback. For LiveUSB: put original iso a=
s a<br>
&gt;&gt; file then install GRUB on the USB and put in boot/grub/grub.cfg:<b=
r>
&gt;&gt; memmap ...<br>
&gt;&gt;<br>
&gt;&gt; menuentry &quot;My Live USB&quot; {<br>
&gt;&gt;=C2=A0 =C2=A0iso_path=3D&lt;My ISO&gt;<br>
&gt;&gt;=C2=A0 =C2=A0export iso_path<br>
&gt;&gt;=C2=A0 =C2=A0loopback loop $iso_path<br>
&gt;&gt;=C2=A0 =C2=A0root=3Dloop<br>
&gt;&gt;=C2=A0 =C2=A0configfile /boog/grub/loopback.cfg<br>
&gt;&gt; }<br>
&gt;&gt;<br>
&gt;&gt; The config is of the top of my head, might need some corrections. =
If<br>
&gt;&gt; so please let me know and post them back for others<br>
&gt;&gt;<br>
&gt;&gt; On Sun, Nov 6, 2022 at 9:58 PM James Wabi &lt;<a href=3D"mailto:im=
itomx1978@gmail.com" target=3D"_blank">imitomx1978@gmail.com</a>&gt; wrote:=
<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Hi.<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Thanks you all developers that workd on Grub. With grub and t=
he Badram and Memmap command i was able to fix my Laptop with bad/broken so=
ldered ram memory in the motherboard.<br>
&gt;&gt; &gt; Actually &quot;memmap&quot; was the one that worked, which re=
served specific memory address making the OS bootable and stable.<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; The catch was to install linux on a good working PC and edit =
the cfg /etc/default/grub=C2=A0 to include some specific memmap lines for t=
he memory addresses that needed to be blocked, then transfer the hard drive=
 to the broken memory laptop. This fixed everything. and the laptop has bee=
n running perfectly.<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; I have not found a way, and there is no information online, i=
f this is possible to do with a LIVE linux USB flash drive. As soon as you =
boot from a live USB flashdrive, the machine starts to use bad broken solde=
red memory. And i wish there was a way to edit the live usb boot flash driv=
e so it has edited GRUB memmap commands=C2=A0 in order to boot with the USB=
 live linux and blocking that memory address.<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; I have read i should prepare the live-usb flashdrive with ruf=
us, but the files are completely different from what you do with a linux th=
at is already installed on a hard drive=C2=A0 and changing /etc/default/gru=
b cfg<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; If this can be done in the future it would really help, to mo=
st of us that have bad soldered memory on the motherboard. Would be nice to=
 live boot a linux and block some memory addresses.<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; thanks!<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; _______________________________________________<br>
&gt;&gt; &gt; Grub-devel mailing list<br>
&gt;&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-=
devel@gnu.org</a><br>
&gt;&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel"=
 rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinf=
o/grub-devel</a><br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; --<br>
&gt;&gt; Regards<br>
&gt;&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel=
@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/gr=
ub-devel</a><br>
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
</blockquote></div>

--000000000000caccd705ece35d26--

