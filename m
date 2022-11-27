Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oz3ZJ-0002W9-3b
	for mharc-grub-devel@gnu.org; Sat, 26 Nov 2022 17:22:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <imitomx1978@gmail.com>)
 id 1oz3Z9-0002Vm-3D
 for grub-devel@gnu.org; Sat, 26 Nov 2022 17:22:32 -0500
Received: from mail-io1-xd35.google.com ([2607:f8b0:4864:20::d35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <imitomx1978@gmail.com>)
 id 1oz3Z7-0004lh-1a
 for grub-devel@gnu.org; Sat, 26 Nov 2022 17:22:30 -0500
Received: by mail-io1-xd35.google.com with SMTP id z3so5238271iof.3
 for <grub-devel@gnu.org>; Sat, 26 Nov 2022 14:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=yww20uTT8DEaR7GBCO9EcFl3xcYUvn8ROEnCAtMSWxM=;
 b=cdJLASS8CZmjHaXERO3jMHu7AROTmZ/BkkhKF1ADWf4zu6wGXjbRH6zFnws60TFgl4
 6OOa3xKljjOjkRv6zdbjNSAF8wysc1lAkHWcLcS/RlZhiXcMNqtRP37lxcm211NDMoFi
 aExreNFwMQlTokqzxPw+VdXii3fQFawBzJoJG6PR/Fm4Ec3inv8Ig+2+mXW6c9YKks7u
 xA4ijdBbKUlhpgK2EtXiS/fBKwlP7FBTJANRm2bGO0YuT4smRZPERJLdeLuFuORrsLhQ
 bzoJ/x4V2ZAzyzzK8C/LFVzEPjp6FLuo7/jAwB+vSQU2wEE33GOo5VvL+Ka1SUHqMbhg
 Dwug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=yww20uTT8DEaR7GBCO9EcFl3xcYUvn8ROEnCAtMSWxM=;
 b=1oeU4+ILBcpC2NXnIre1g+8M6jXTW1w8rphNfezSGHw+bqkf8H33FVzvgewozFz9qS
 21ydQnw34ply18Mx5P4IPOmKMVx4f0c3sk98aQ1TAmAfHEd9SZ5P3tXsiRldiT9o2M01
 GKaGz0cfhl/knxpjX+xqGjOuZ5+l/hOC4VM4YOUEYILwP7ChSHG7lajtnH8Px1JJta3L
 K2Eu5i8l7LcZXgCfylmqtl39ptJT4mM0DgpQhjPti7c1q+dykf+M9ATgcNdu7yFDHHtL
 fvbFivvMGz0W36ARaKtK2nHZwSz4uwF3OUKpvHUpEI+MDi29J088kSFke4Kjz5WMuKL7
 0Hdw==
X-Gm-Message-State: ANoB5plUdV3N8KAoP3VkXPy6owOM+rlrAj2RaexqnsuGjZvlLfh9bN85
 /JlhhtMK4gRq7NaWkSUJamNEBZU1N+CdJw+AkWk/plfF/YtgXQ==
X-Google-Smtp-Source: AA0mqf6LV8mKIKgHe9+Y4lnTkvc1p/NH5+vtieDQ6CW1rj7bz0/YyGpRpQkbR9LwFgjhZAbQO6RLbNJedxd95+O/Sng=
X-Received: by 2002:a5d:8b96:0:b0:6ce:ec71:4b96 with SMTP id
 p22-20020a5d8b96000000b006ceec714b96mr13463792iol.69.1669501344562; Sat, 26
 Nov 2022 14:22:24 -0800 (PST)
MIME-Version: 1.0
References: <CA+NG-u489OmWGOfjt8gJs+v4KnV2-8i7JPfAK_ZfPjoesj_vrQ@mail.gmail.com>
 <CAEaD8JM+F4BivGOShb-ujCv0W2ZvLo-hN_HOsWnoKcxoFA6U_Q@mail.gmail.com>
 <CA+NG-u64wQY4c97NKgpS+sXGcs8Gv1uOeF9V4C5iyoASt5k=Gg@mail.gmail.com>
 <CAEaD8JNpfGTcHFHArjWTWsybpXsXJ7GKcB2R0V+VzQNHTBENaw@mail.gmail.com>
 <CA+NG-u5066=eCLRgbZXvQNX2rp4+h9W+uBVa3z8LqTiFct9jog@mail.gmail.com>
 <CA+nQ+YHcOfpWmyLV1XTR3fTXaXHWj=W1JJXjXiCZO91jrKgARw@mail.gmail.com>
In-Reply-To: <CA+nQ+YHcOfpWmyLV1XTR3fTXaXHWj=W1JJXjXiCZO91jrKgARw@mail.gmail.com>
From: James Wabi <imitomx1978@gmail.com>
Date: Sat, 26 Nov 2022 22:22:14 -0300
Message-ID: <CA+NG-u5qtznH0LZyRu4vou=N+Tc6F0XsJ94Y6_stfVqL-VUxgA@mail.gmail.com>
Subject: Re: Grub saved my Laptop, and made it usable. so i wanted to say
 thanks to everybody that worked on it.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000098443a05ee6712af"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d35;
 envelope-from=imitomx1978@gmail.com; helo=mail-io1-xd35.google.com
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
X-List-Received-Date: Sat, 26 Nov 2022 22:22:33 -0000

--00000000000098443a05ee6712af
Content-Type: text/plain; charset="UTF-8"

Thank you Glenn !
Your answer was very helpful, the Cutmem i think worked, but the other one
did not.

*From a machine that had already usuntu installed and running, i knew that
if the modifications worked, then if i run in terminal sudo Dmesg , i
should see something like this:*

*[    0.000000] reserve setup_data: [mem
0x00000000b4018000-0x00000000b401cfff] reserved[    0.000000] reserve
setup_data: [mem 0x00000000b2018000-0x00000000b201cfff] reserved*

1) So, I started from scratch with an ubuntu iso and rufus. and modified
boot/grub/grug.cfg like you said.






*menuentry "Ubuntu (safe graphics)" { set gfxpayload=keep linux
/casper/vmlinuz nomodeset file=/cdrom/preseed/ubuntu.seed maybe-ubiquity
quiet splash ---
memmap=16K\$0x0000000B4018000,16K\$0x0000000B2018000,4K\$0x0000000B401C000,4K\$0x0000000B201C000
initrd /casper/initrd}*

I was able to boot ubuntu from liveusb, and did sudo Dmesg, i could not
find any address for b4018000 nor b2018000
so pretty much for me it means it failed, and if i run any program later on
there is a high chance that it will crash because of bad memory.


2) So i went back to boot/grub/grug.cfg and added as the first lines the
one you told me:




*cutmem 2949216K 2949232K  cutmem 2916448K 2916464K  cutmem 2949232K
2949236Kcutmem 2916464K 2916468K*

booted ubuntu live usb, did sudo dmesg ,and i found some "unusable"
addresses for bios-e820 that matched b4018000 and b2018000
[    0.000000] BIOS-e820: [mem 0x00000000b2018000-0x00000000b201cfff]
unusable
[    0.000000] BIOS-e820: [mem 0x00000000b4018000-0x00000000b401cfff]
unusable


so pretty much i think the cutmem worked! just need to test for many hours
that there are no crashes using live usb.
At least now i might be able to boot many different linux distros from live
USB too! which is what i was looking for!!

thanks!






On Sat, Nov 26, 2022 at 1:52 AM Project Development <
development@efficientek.com> wrote:

> On Mon, Nov 7, 2022 at 9:50 AM James Wabi <imitomx1978@gmail.com> wrote:
> >
> > Thanks vladimir, sadly it did not work. What i did was to include the
> memmap line like this on boot/grub/grub.cfg
> >
> >
> > # This Menu entry brought to you courtesy of
> https://www.pendrivelinux.com/install-grub2-on-usb-from-ubuntu-linux/
> > set timeout=10
> > set default=0
> >
> > menuentry "Run Ubuntu Live ISO" {
> >  loopback loop /ubuntu.iso
> >  linux (loop)/casper/vmlinuz boot=casper iso-scan/filename=/ubuntu.iso
> splash --
> memmap=16K\\\$0x0000000B4018000,16K\\\$0x0000000B2018000,4K\\\$0x0000000B401C000,4K\\\$0x0000000B201C000
>
> I bet your problem here is one too many levels of escaping being done. Try:
>
>   linux (loop)/casper/vmlinuz boot=casper
> iso-scan/filename=/ubuntu.iso splash --
>
> memmap=16K\$0x0000000B4018000,16K\$0x0000000B2018000,4K\$0x0000000B401C000,4K\$0x0000000B201C000
>
> A little more generic, and not linux specific way would be to use
> GRUB's cutmem command[1]. Based on the documentation, I think you
> could have the following lines at the top of the grub config:
>
>  cutmem 2949216K 2949232K
>  cutmem 2916448K 2916464K
>  cutmem 2949232K 2949236K
>  cutmem 2916464K 2916468K
>
> Glenn
>
> [1] https://www.gnu.org/software/grub/manual/grub/html_node/cutmem.html
>
> >
> >  initrd (loop)/casper/initrd
> > }
> >
> > Then i booted ubuntu from live usb, and i wanted to double check if
> those areas in the memory were reserved. So i opened terminal, and executed
> :  dmesg
> > A long list of reserved things were displayed but nothing related to
> those specific memory addresses.
> >
> > regards!
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000098443a05ee6712af
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Thank you Glenn !</div>Your answer was very helpful, =
the Cutmem i think worked, but the other one did not.<div><br><u>From a mac=
hine that had already usuntu installed and running, i knew that if the modi=
fications worked, then if i run in terminal sudo Dmesg , i should see somet=
hing like this:</u><br><i><b>[ =C2=A0 =C2=A00.000000] reserve setup_data: [=
mem 0x00000000b4018000-0x00000000b401cfff] reserved<br>[ =C2=A0 =C2=A00.000=
000] reserve setup_data: [mem 0x00000000b2018000-0x00000000b201cfff] reserv=
ed</b></i><br><br><span style=3D"color:rgb(0,0,255)">1) So, I started from =
scratch with an ubuntu iso and rufus. and modified boot/grub/grug.cfg like =
you said.</span><br><br><b><i>menuentry &quot;Ubuntu (safe graphics)&quot; =
{<br>	set gfxpayload=3Dkeep<br>	linux	/casper/vmlinuz nomodeset file=3D/cdr=
om/preseed/ubuntu.seed maybe-ubiquity quiet splash --- <br>memmap=3D16K\$0x=
0000000B4018000,16K\$0x0000000B2018000,4K\$0x0000000B401C000,4K\$0x0000000B=
201C000<br>	initrd	/casper/initrd<br>}</i></b><br><br><span style=3D"color:=
rgb(0,0,255)">I was able to boot ubuntu from liveusb, and did sudo Dmesg, i=
 could not find any address for b4018000 nor b2018000<br>so pretty much for=
 me it means it failed, and if i run any program later on there is a high c=
hance that it will crash because of bad memory.</span><br><br><br><span sty=
le=3D"color:rgb(0,0,255)">2) So i went back to boot/grub/grug.cfg and added=
 as the first lines the one you told me:</span><br><br><i><b>cutmem 2949216=
K 2949232K =C2=A0<br>cutmem 2916448K 2916464K =C2=A0<br>cutmem 2949232K 294=
9236K<br>cutmem 2916464K 2916468K</b></i><br><br><span style=3D"color:rgb(0=
,0,255)">booted ubuntu live usb, did sudo dmesg ,and i found some &quot;unu=
sable&quot; addresses for bios-e820 that matched b4018000 and b2018000</spa=
n><br>[ =C2=A0 =C2=A00.000000] BIOS-e820: [mem 0x00000000b2018000-0x0000000=
0b201cfff] unusable<br>[ =C2=A0 =C2=A00.000000] BIOS-e820: [mem 0x00000000b=
4018000-0x00000000b401cfff] unusable<br></div><div><br></div><div><br>so pr=
etty much i think the cutmem worked! just need to test for many hours that =
there are no crashes using live usb.<br>At least now i might be able to boo=
t many different linux distros from live USB too! which is what i was looki=
ng for!!</div><div><br></div><div>thanks!<br></div><div><br><br><br><br><br=
></div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail=
_attr">On Sat, Nov 26, 2022 at 1:52 AM Project Development &lt;<a href=3D"m=
ailto:development@efficientek.com">development@efficientek.com</a>&gt; wrot=
e:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Mon, Nov 7=
, 2022 at 9:50 AM James Wabi &lt;<a href=3D"mailto:imitomx1978@gmail.com" t=
arget=3D"_blank">imitomx1978@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Thanks vladimir, sadly it did not work. What i did was to include the =
memmap line like this on boot/grub/grub.cfg<br>
&gt;<br>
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
buntu.iso splash -- memmap=3D16K\\\$0x0000000B4018000,16K\\\$0x0000000B2018=
000,4K\\\$0x0000000B401C000,4K\\\$0x0000000B201C000<br>
<br>
I bet your problem here is one too many levels of escaping being done. Try:=
<br>
<br>
=C2=A0 linux (loop)/casper/vmlinuz boot=3Dcasper<br>
iso-scan/filename=3D/ubuntu.iso splash --<br>
memmap=3D16K\$0x0000000B4018000,16K\$0x0000000B2018000,4K\$0x0000000B401C00=
0,4K\$0x0000000B201C000<br>
<br>
A little more generic, and not linux specific way would be to use<br>
GRUB&#39;s cutmem command[1]. Based on the documentation, I think you<br>
could have the following lines at the top of the grub config:<br>
<br>
=C2=A0cutmem 2949216K 2949232K<br>
=C2=A0cutmem 2916448K 2916464K<br>
=C2=A0cutmem 2949232K 2949236K<br>
=C2=A0cutmem 2916464K 2916468K<br>
<br>
Glenn<br>
<br>
[1] <a href=3D"https://www.gnu.org/software/grub/manual/grub/html_node/cutm=
em.html" rel=3D"noreferrer" target=3D"_blank">https://www.gnu.org/software/=
grub/manual/grub/html_node/cutmem.html</a><br>
<br>
&gt;<br>
&gt;=C2=A0 initrd (loop)/casper/initrd<br>
&gt; }<br>
&gt;<br>
&gt; Then i booted ubuntu from live usb, and i wanted to double check if th=
ose areas in the memory were reserved. So i opened terminal, and executed :=
=C2=A0 dmesg<br>
&gt; A long list of reserved things were displayed but nothing related to t=
hose specific memory addresses.<br>
&gt;<br>
&gt; regards!<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--00000000000098443a05ee6712af--

