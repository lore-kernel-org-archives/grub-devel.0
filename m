Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZG7t-00064A-Gx
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 06:00:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56205)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZG7p-00061P-Qj
	for grub-devel@gnu.org; Fri, 26 Feb 2016 05:59:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZG7o-0004tA-F8
	for grub-devel@gnu.org; Fri, 26 Feb 2016 05:59:57 -0500
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:34518)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZG7o-0004t1-4q
	for grub-devel@gnu.org; Fri, 26 Feb 2016 05:59:56 -0500
Received: by mail-wm0-x22c.google.com with SMTP id b205so67317094wmb.1
	for <grub-devel@gnu.org>; Fri, 26 Feb 2016 02:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=lp4FbpfI6r/21BZxgYl4nbQ55G5FXerSotqhxgcziPQ=;
	b=JQ8k4jTrjOkc8L4s65lIjPtGB+JJaJLCNJe/i9B3djjgZtmPIKerd1KEtBkDGDNVtU
	T/UID/IrNkpRai0mtrMm+9NqekxHwM26B1igxTOlELKWJLKg7cWheOuqp0piQNVYO3xd
	bx0PbNH2iqTagyeMKXrAutGuGYEd2woLRV4Y/B8VokYFTJwSsLUSczxMYstriQMn2+JB
	wVxq73D72YEt9aHGb6m2wmLvP7lu0UqrYGoVY+JDfinyGQvRO97Zfpi/+mtGoXwrEpOg
	FVpSbqjHiS/8LHWEewYCU8ao65a5t56MXzMW4EwhiV47YIw/lflxMk80E3jjXHO0Xfkd
	a2gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=lp4FbpfI6r/21BZxgYl4nbQ55G5FXerSotqhxgcziPQ=;
	b=OppB1Cgnp8Hev99JgTVfYB1/vWHzBgKsL6m+2tX50mz+ZVeTIWDUGo/3KJ7QjMwEha
	XgCAj0aZF8fDjgXTEF0KtIdMvc9lEqkvUOrZJeDYPXMkjYMHnWQy3rVjttfdQok7r6Zo
	iCMBCFzKJ3d/tY7UrSQmOjzXvoE2yczFGPS/PoAb98btJEQQ6QsTJ0QV9h/tJD4qvtjV
	WwaBfW/IToSwUDrnT45b4ou0RZ11TefhZYaqx/pj7W8F3/6m+JE0XsWc+ycgRxyXMR3b
	ncATg/GSOA5JSgXqbfjJ4VNg2/rYaYg90piRmQIWqHqijkpkTzRR2U18FdvWqbZoABqd
	rYLQ==
X-Gm-Message-State: AD7BkJKCrqi/qLgFZKXijsj7VF5NsXLFtnAZqyA5TaxxdXdrXoYqha/mkjxyHYY6Gy5C4IrhiUzlJmGHk5zbIA==
X-Received: by 10.28.46.82 with SMTP id u79mr2623238wmu.67.1456484395126; Fri,
	26 Feb 2016 02:59:55 -0800 (PST)
MIME-Version: 1.0
References: <56CFA06D.6050808@dettori.io>
In-Reply-To: <56CFA06D.6050808@dettori.io>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 26 Feb 2016 10:59:45 +0000
Message-ID: <CAEaD8JNp1j0jbiHuuCeSdp8QvH_QpEgXqW3B8GpzuP0gOrLG8A@mail.gmail.com>
Subject: Re: [PATCH] coreboot: fix "make default_payload.elf"
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11424060fe17f5052caa3232
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22c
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
X-List-Received-Date: Fri, 26 Feb 2016 10:59:59 -0000

--001a11424060fe17f5052caa3232
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Reason for this RM is to avoid stale for in case of failure. I fixed RM
invocation

Le ven. 26 f=C3=A9vr. 2016 01:46, Antonello Dettori <dev@dettori.io> a =C3=
=A9crit :

> When building grub as a payload for coreboot the compiling stops at this
> line:
> "rm: cannot remove 'default_payload.elf': No such file or directory" (Ful=
l
> log <http://pastebin.com/vwjycq82>)
> It seems like it's trying to delete default_payload.elf before it is even
> created without any apparent reason or explanation.
>
> Tested, "make default_payload.elf" now works and the final executable
> works as expected.
>
> Signed-off-by: Antonello Dettori <dev@dettori.io> <dev@dettori.io>
>
> ---
>
>  Makefile.am | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/Makefile.am b/Makefile.am
> index 288e621..82154d8 100644
> --- a/Makefile.am
> +++ b/Makefile.am
> @@ -410,7 +410,6 @@ bootcheck: $(BOOTCHECKS)
>
>  if COND_i386_coreboot
>  default_payload.elf: grub-mkstandalone grub-mkimage FORCE
> -    rm $@
>      pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -=
O
> i386-coreboot -o $@ --modules=3D'ahci pata ehci uhci ohci usb_keyboard us=
bms
> part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
> --install-modules=3D'ls linux search configfile normal cbtime cbls memrw =
iorw
> minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi cha=
in
> test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu $(she=
ll
> cat grub-core/fs.lst) password_pbkdf2 $(EXTRA_PAYLOAD_MODULES)' --fonts=
=3D
> --themes=3D --locales=3D -d grub-core/
> /boot/grub/grub.cfg=3D$(srcdir)/coreboot.cfg
>  endif
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11424060fe17f5052caa3232
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Reason for this RM is to avoid stale for in case of failure. I fixed RM inv=
ocation<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le ven. 26 f=C3=
=A9vr. 2016 01:46, Antonello Dettori &lt;<a href=3D"mailto:dev@dettori.io">=
dev@dettori.io</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex">
 =20

   =20
 =20
  <div bgcolor=3D"#FFFFFF" text=3D"#000000">
    When building grub as a payload for coreboot the compiling stops at
    this line:<br>
    &quot;rm: cannot remove &#39;default_payload.elf&#39;: No such file or =
directory&quot;
    (<a href=3D"http://pastebin.com/vwjycq82" target=3D"_blank">Full log</a=
>)<br>
    It seems like it&#39;s trying to delete default_payload.elf before it i=
s
    even created without any apparent reason or explanation.<br>
    <br>
    Tested, &quot;make default_payload.elf&quot; now works and the final
    executable works as expected.<br>
    <br>
    Signed-off-by: Antonello Dettori <a href=3D"mailto:dev@dettori.io" targ=
et=3D"_blank">&lt;dev@dettori.io&gt;</a><br>
    <br>
    ---<br>
    <br>
    =C2=A0Makefile.am | 1 -<br>
    =C2=A01 file changed, 1 deletion(-)<br>
    <br>
    diff --git a/Makefile.am b/Makefile.am<br>
    index 288e621..82154d8 100644<br>
    --- a/Makefile.am<br>
    +++ b/Makefile.am<br>
    @@ -410,7 +410,6 @@ bootcheck: $(BOOTCHECKS)<br>
    =C2=A0<br>
    =C2=A0if COND_i386_coreboot<br>
    =C2=A0default_payload.elf: grub-mkstandalone grub-mkimage FORCE<br>
    -=C2=A0=C2=A0=C2=A0 rm $@<br>
    =C2=A0=C2=A0=C2=A0=C2=A0 pkgdatadir=3D. ./grub-mkstandalone --grub-mkim=
age=3D./grub-mkimage
    -O i386-coreboot -o $@ --modules=3D&#39;ahci pata ehci uhci ohci
    usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gpt
    usbserial_usbdebug cbfs&#39; --install-modules=3D&#39;ls linux search
    configfile normal cbtime cbls memrw iorw minicmd lsmmap lspci halt
    reboot hexdump pcidump regexp setpci lsacpi chain test serial
    multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu $(shell cat
    grub-core/fs.lst) password_pbkdf2 $(EXTRA_PAYLOAD_MODULES)&#39; --fonts=
=3D
    --themes=3D --locales=3D -d grub-core/
    /boot/grub/grub.cfg=3D$(srcdir)/coreboot.cfg<br>
    =C2=A0endif<br>
  </div>

_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a11424060fe17f5052caa3232--

