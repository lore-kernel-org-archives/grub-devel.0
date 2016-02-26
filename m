Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZIQn-0000GR-A6
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 08:27:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36337)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZIQk-0000GC-4Z
	for grub-devel@gnu.org; Fri, 26 Feb 2016 08:27:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZIQi-00089g-Qf
	for grub-devel@gnu.org; Fri, 26 Feb 2016 08:27:38 -0500
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:38256)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZIQi-00089a-G6
	for grub-devel@gnu.org; Fri, 26 Feb 2016 08:27:36 -0500
Received: by mail-wm0-x234.google.com with SMTP id a4so69939934wme.1
	for <grub-devel@gnu.org>; Fri, 26 Feb 2016 05:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=aRXHTde0Z7tXrBVAWkbdTzQyRN6NWFClUJWPrhrE0Ro=;
	b=DMZ6pzdwd9g+0gwaCcQhiGeBTaNZRZtr8oCOvgaLQK45q3e6xmsJNGpocz7920qlpt
	ENwqoQMkUUjR0d/fZKQfbYPDzBO9/3n3RwB2aXtlcXxKR/ou1n3PHaYIJffwqebaSMkw
	ZtaWk5WNwKbuvKjcxhQQ/+F147dLSNN/yrvmZm0P1spLHFQFvMmiA+o58+nVXN86r3x2
	08IGxcFP1PKjTE5HENNGD/jcA2ppyYEwSNSFBz28OSwCXyLrlacbnDrnC2vRrgSqDU94
	k+SnNQz6yN21TMhpyarQUMq9EFOq3Tj74hEBoZATySmVpGQF/1LMHQd3yC1TRf6y4BL/
	XhcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=aRXHTde0Z7tXrBVAWkbdTzQyRN6NWFClUJWPrhrE0Ro=;
	b=huc5iWbufypqSK2C6ObU1qOWTgpCyVq0NDGUovc8oKizX1RtBtCGJFSHp3I30DxLJf
	M5tZK6nBJSNdB1xxs5CEmFiswcqy+9zHWUczVRkoddm8fK4CLnjz8YWZydanfP+n3eBs
	Y7DYFnswMe4bYkwXn2Ym1bIEl7PQH/rbZ4LjbC0OB95ZZHhaNx2RX1tLirIc1QRDrnqW
	k3sUr9tyYzOKPN0Lv7+MLbzc0VhJNIftmzii8KtNyDnNO8NwESnv0G7EKm5fag8vzkK0
	ZaoFNdKGParkhFQhmcNEbPlrYlA5AbxzDupeu3YrJpgqwBYB05Educ3VlVLzGHUL5bW9
	386w==
X-Gm-Message-State: AD7BkJI1K22nJW9Vwzn8vpMU7J7EKe6/8ffOkWnbr1H1OLws75azzmqCXROleDd0jfz5jju812mXyLaq1+ffbg==
X-Received: by 10.194.121.136 with SMTP id lk8mr1950464wjb.92.1456493255433;
	Fri, 26 Feb 2016 05:27:35 -0800 (PST)
MIME-Version: 1.0
References: <1455898714-25127-1-git-send-email-leif.lindholm@linaro.org>
	<1455898714-25127-2-git-send-email-leif.lindholm@linaro.org>
	<56CABF64.7020003@gmail.com> <20160222140255.GO1159@bivouac.eciton.net>
	<56CB3DB9.4050102@gmail.com> <20160224115921.GU1159@bivouac.eciton.net>
	<CAA91j0XqTGQ1jGB7AhJ7GKyn2EumdzYR+-SBty+uF3wz+oCj8Q@mail.gmail.com>
	<20160224135738.GV1159@bivouac.eciton.net> <56CDEB27.6060606@gmail.com>
	<56CDFEB2.5010104@gmail.com>
In-Reply-To: <56CDFEB2.5010104@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 26 Feb 2016 13:27:25 +0000
Message-ID: <CAEaD8JPZv1mj7wV14zW0uNR_=8CrrrDgYnY0uzwxcNXRZ9s+AQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] disk: Add support for device-specific malloc function
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e01227f421ba248052cac43ce
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::234
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 Feb 2016 13:27:39 -0000

--089e01227f421ba248052cac43ce
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Andrei, your patch is pretty complicated and would be a subject to putting
into next branch because of its breakage potential. Issue at hand affects
x86 as well. Can we split the solution from radical rework of disk.c with
optimisations?

Le mer. 24 f=C3=A9vr. 2016 20:04, Andrei Borzenkov <arvidjaar@gmail.com> a
=C3=A9crit :

> 24.02.2016 20:40, Andrei Borzenkov =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > 24.02.2016 16:57, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >> On Wed, Feb 24, 2016 at 03:09:13PM +0300, Andrei Borzenkov wrote:
> >>>>> Could you test attached patch with your alignment fixes on top. Thi=
s
> >>>>> implements my idea of using shared buffers. Seems to work in naive
> testing.
> >>>>
> >>>> Testing this with a grub-mkstandalone image, I get:
> >>>>
> >>>> kern/dl.c:556: flushing 0x10f1 bytes at 0x9ffb5ac20
> >>>> kern/dl.c:649: module name: tar
> >>>> kern/dl.c:650: init function: 0x9ffb5b220
> >>>> kern/disk.c:217: Opening `memdisk'...
> >>>> kern/fs.c:56: Detecting tarfs...
> >>>>
> >>>> And then spectacular crash in UEFI due to an EL2 translation fault.
> >>>
> >>> To be sure - is it with my patch alone or with your patches? If some
> >>> more patches are used - could you send exact diff to trunk to avoid
> >>> misunderstanding?
> >>
> >> Double checked with only your patch on top of
> >> 1b782e902e69516f82158203674d4951a40c82d4 (previously running with
> >> _only_ my alignment fixup in efidisk.c). Same behaviour.
> >
> > I cannot reproduce it on x86_64 (also with mm-debug enabled) and I do
> > not know how to load standalone image on ppc; is it possible to use QEM=
U
> > to run ARM64 (I assume you have it)? If not what are options to test it=
?
> >
> > Anyway, there was one problem I fixed later (although I did not get any
> > issue before as well), I attach updated version. Thank you for testing!
> >
>
> I still cannot reproduce it with either patch version using current GIT
> QEMU + binary QEMU_EFI.fd from
>
> http://snapshots.linaro.org/components/kernel/leg-virt-tianocore-edk2-ups=
tream/554/QEMU-AARCH64/RELEASE_GCC49/QEMU_EFI.fd
> ;
> I run it as
>
> aarch64-softmmu/qemu-system-aarch64  -m 1024 -cpu cortex-a57 -M virt
> -bios ~/vm/QEMU_EFI.fd -cdrom /tmp/grub.iso -serial stdio
>
> Where grub.iso is built
>
> pkgdatadir=3D$PWD ./grub-mkstandalone -d grub-core -O arm64-efi -o
> /tmp/grub.efi
> pkgdatadir=3D$PWD ./grub-mkrescue -d grub-core -o /tmp/grub.iso
> /grub.efi=3D/tmp/grub.efi
>
> and I do
>
> chainloader /grub.efi
> boot
>
> after that.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e01227f421ba248052cac43ce
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Andrei, your patch is pretty complicated and would be a subject to putting =
into next branch because of its breakage potential. Issue at hand affects x=
86 as well. Can we split the solution from radical rework of disk.c with op=
timisations?<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le mer. 24 =
f=C3=A9vr. 2016 20:04, Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gma=
il.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">24.02.2016 20:40, Andrei Borzenkov =D0=BF=D0=B8=D1=88=
=D0=B5=D1=82:<br>
&gt; 24.02.2016 16:57, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;&gt; On Wed, Feb 24, 2016 at 03:09:13PM +0300, Andrei Borzenkov wrote:<=
br>
&gt;&gt;&gt;&gt;&gt; Could you test attached patch with your alignment fixe=
s on top. This<br>
&gt;&gt;&gt;&gt;&gt; implements my idea of using shared buffers. Seems to w=
ork in naive testing.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; Testing this with a grub-mkstandalone image, I get:<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; kern/dl.c:556: flushing 0x10f1 bytes at 0x9ffb5ac20<br>
&gt;&gt;&gt;&gt; kern/dl.c:649: module name: tar<br>
&gt;&gt;&gt;&gt; kern/dl.c:650: init function: 0x9ffb5b220<br>
&gt;&gt;&gt;&gt; kern/disk.c:217: Opening `memdisk&#39;...<br>
&gt;&gt;&gt;&gt; kern/fs.c:56: Detecting tarfs...<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; And then spectacular crash in UEFI due to an EL2 translati=
on fault.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; To be sure - is it with my patch alone or with your patches? I=
f some<br>
&gt;&gt;&gt; more patches are used - could you send exact diff to trunk to =
avoid<br>
&gt;&gt;&gt; misunderstanding?<br>
&gt;&gt;<br>
&gt;&gt; Double checked with only your patch on top of<br>
&gt;&gt; 1b782e902e69516f82158203674d4951a40c82d4 (previously running with<=
br>
&gt;&gt; _only_ my alignment fixup in efidisk.c). Same behaviour.<br>
&gt;<br>
&gt; I cannot reproduce it on x86_64 (also with mm-debug enabled) and I do<=
br>
&gt; not know how to load standalone image on ppc; is it possible to use QE=
MU<br>
&gt; to run ARM64 (I assume you have it)? If not what are options to test i=
t?<br>
&gt;<br>
&gt; Anyway, there was one problem I fixed later (although I did not get an=
y<br>
&gt; issue before as well), I attach updated version. Thank you for testing=
!<br>
&gt;<br>
<br>
I still cannot reproduce it with either patch version using current GIT<br>
QEMU + binary QEMU_EFI.fd from<br>
<a href=3D"http://snapshots.linaro.org/components/kernel/leg-virt-tianocore=
-edk2-upstream/554/QEMU-AARCH64/RELEASE_GCC49/QEMU_EFI.fd" rel=3D"noreferre=
r" target=3D"_blank">http://snapshots.linaro.org/components/kernel/leg-virt=
-tianocore-edk2-upstream/554/QEMU-AARCH64/RELEASE_GCC49/QEMU_EFI.fd</a>;<br=
>
I run it as<br>
<br>
aarch64-softmmu/qemu-system-aarch64=C2=A0 -m 1024 -cpu cortex-a57 -M virt<b=
r>
-bios ~/vm/QEMU_EFI.fd -cdrom /tmp/grub.iso -serial stdio<br>
<br>
Where grub.iso is built<br>
<br>
pkgdatadir=3D$PWD ./grub-mkstandalone -d grub-core -O arm64-efi -o<br>
/tmp/grub.efi<br>
pkgdatadir=3D$PWD ./grub-mkrescue -d grub-core -o /tmp/grub.iso<br>
/grub.efi=3D/tmp/grub.efi<br>
<br>
and I do<br>
<br>
chainloader /grub.efi<br>
boot<br>
<br>
after that.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--089e01227f421ba248052cac43ce--

