Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8NW0-0004px-2L
	for mharc-grub-devel@gnu.org; Wed, 10 May 2017 05:02:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52442)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d8NVw-0004pm-VD
	for grub-devel@gnu.org; Wed, 10 May 2017 05:02:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d8NVr-0004na-Rr
	for grub-devel@gnu.org; Wed, 10 May 2017 05:02:33 -0400
Received: from mail-yw0-x229.google.com ([2607:f8b0:4002:c05::229]:33842)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d8NVr-0004mE-Kv
	for grub-devel@gnu.org; Wed, 10 May 2017 05:02:27 -0400
Received: by mail-yw0-x229.google.com with SMTP id l14so12364388ywk.1
	for <grub-devel@gnu.org>; Wed, 10 May 2017 02:02:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=hkq257I74azRwS1W9tkkreNQhjEvca99FQVDtkIA1z8=;
	b=vRnFDF5TiCUXka9C5gkr/SuYH/CKMg0a+ewB/ZC4E6WE+op0HtVSOxP+FTaI+sE5Xs
	w1pkREbw7iPOCWLQRjaQFZcCu9IbfWVi0GAEqHZqmALqPymcDJ8S6JslhQa08a5TkkOq
	jSzxZ5BWXWlvUw6fzyIaztj4Q0Fte+PoCz1FmXm51j+9E4nfHrtJAaAJrOlFbuOZQJjK
	bZSxnuLlmxMhfg48KJMq2iw33iGGa9UMCOF8mabSDk7qCVI3J0d2vJPkBFPjMIUQ7Vcr
	wcnxKYrCXZF6G2ExdwCHmDCeIT+KSDV++i66qKejzUmyDyP/KMf55nQcC9ZEsbLxFkHj
	t1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=hkq257I74azRwS1W9tkkreNQhjEvca99FQVDtkIA1z8=;
	b=eS4SN0QZhJp+DdqeZN005n/Vtzpx/2iiTKklCZJgih6lmhB84ukKVbOMNvO0z29FMn
	itCzZ0hEYgMRqdV+I9JPvlFQiwzPhgTRtwhlSTnfHYdmmurOlEFn8a9Q1XGz1RmoMXvb
	z/+pOCK5loVliPXeFNuwDkYCWJO6xH4oVixutcR8YZGyMxtU2xmIqj7hKQKCU9MuUpxI
	7zobOmXEnenr7aw8nolkyHFA3//aoU+NMkJHYn2dlSAIxh8qDrl8S/gvDkrcyjqy+jE9
	MIL27pK6jX+Ofn53cneuA03yQB+BMt9UJSMtzy5CP+fgaVxDLpfVZOjv1xuF7VJOA42r
	Y3Eg==
X-Gm-Message-State: AODbwcBVUp8pgDlETU15ZV6rit8Lf2tTQZwIKGJC9UAmN1kzWC5f2WD7
	E3qyqsa0momBlFDJK29WxTxE4RJKxYm+
X-Received: by 10.129.1.215 with SMTP id 206mr3978530ywb.315.1494406946583;
	Wed, 10 May 2017 02:02:26 -0700 (PDT)
MIME-Version: 1.0
References: <1494314932.2064.27.camel@users.sourceforge.net>
In-Reply-To: <1494314932.2064.27.camel@users.sourceforge.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 10 May 2017 09:02:15 +0000
Message-ID: <CAEaD8JPrfCd5TMJmz7BMjGnY_=chPxoPecLoxmvKuod+MD6xXw@mail.gmail.com>
Subject: Re: How to build GRUB for `arm_coreboot`?
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1142933e33920c054f27bb2f
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::229
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 10 May 2017 09:02:34 -0000

--001a1142933e33920c054f27bb2f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, May 9, 2017, 09:29 Paul Menzel <paulepanter@users.sourceforge.net>
wrote:

> Dear GRUB folks,
>
>
> After the GRUB 2.02 release, =CF=86-coder=E2=80=99s work to get GRUB work=
ing on ARM
> is now in the master branch.
>
> I like to try GRUB with the coreboot =E2=80=9Cboard=E2=80=9D *emulation/q=
emu-armv7
> (QEMU ARMv7)*, and did the following under Debian Sid/unstable
>
> ```
> $ git log --oneline -1
> d11ced1e1 arm_coreboot: Support EHCI.
> $ ./autogen.sh
> [=E2=80=A6]
> $ ./configure --target=3Darm --with-platform=3Dcoreboot
> TARGET_CC=3Darm-linux-gnueabi-gcc-6
> TARGET_OBJCOPY=3D"arm-linux-gnueabi-objcopy"
> TARGET_STRIP=3D"arm-linux-gnueabi-strip" TARGET_NM=3D"arm-linux-gnueabi-n=
m"
> TARGET_RANLIB=3D"arm-linux-gnueabi-ranlib"
> [=E2=80=A6]
> $ make -j
> [=E2=80=A6]
> if /usr/bin/makeinfo   -I . \
>  -o grub.info grub.texi; \
> then \
>   rc=3D0; \
>   CDPATH=3D"${ZSH_VERSION+.}:" && cd .; \
> else \
>   rc=3D$?; \
>   CDPATH=3D"${ZSH_VERSION+.}:" && cd . && \
>   $restore $backupdir/* `echo "./grub.info" | sed 's|[^/]*$||'`; \
> fi; \
> rm -rf $backupdir; exit $rc
> make[2]: Verzeichnis =E2=80=9E/dev/shm/grub/docs=E2=80=9C wird verlassen
> Making all in util/bash-completion.d
> make[2]: Verzeichnis =E2=80=9E/dev/shm/grub/util/bash-completion.d=E2=80=
=9C wird betreten
> ../../config.status --file=3Dgrub:grub-completion.bash.in
> config.status: creating grub
> make[2]: Verzeichnis =E2=80=9E/dev/shm/grub/util/bash-completion.d=E2=80=
=9C wird verlassen
> make[1]: Verzeichnis =E2=80=9E/dev/shm/grub=E2=80=9C wird verlassen
> $ LANG=3DC make default_payload.elf
> make: *** No rule to make target 'default_payload.elf'.  Stop.
> ```
>
> I failed to adapt the command in the Makefile for arm_coreboot.
>
> ```
> default_payload.elf: grub-mkstandalone grub-mkimage FORCE
>         test -f $@ && rm $@ || true
>         pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkimag=
e -O
> i386-coreboot -o $@ --modules=3D'ahci pata ehci uhci ohci usb_keyboard us=
bms
> part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
> --install-modules=3D'ls linux search configfile normal cbtime cbls memrw =
iorw
> minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi cha=
in
> test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu
> all_video $(shell cat grub-core/fs.lst) password_pbkdf2
> $(EXTRA_PAYLOAD_MODULES)' --fonts=3D --themes=3D --locales=3D -d grub-cor=
e/
> /boot/grub/grub.cfg=3D$(srcdir)/coreboot.cfg
> ```
>
> Passing `arm-coreboot` and `arm_coreboot` to the switch `-O` gives back
> an error, for example:
>
> ```
> unknown target format arm_coreboot
>
arm-coreboot-vexpress
You will also need to supply a dtb with --dtb=3DDTB

> ```
>
> Could you please tell me how to create the payload file?
>
>
> Thanks,
>
> Paul_______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1142933e33920c054f27bb2f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, May 9, 2017, 09=
:29 Paul Menzel &lt;<a href=3D"mailto:paulepanter@users.sourceforge.net">pa=
ulepanter@users.sourceforge.net</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">Dear GRUB folks,<br>
<br>
<br>
After the GRUB 2.02 release, =CF=86-coder=E2=80=99s work to get GRUB workin=
g on ARM<br>
is now in the master branch.<br>
<br>
I like to try GRUB with the coreboot =E2=80=9Cboard=E2=80=9D *emulation/qem=
u-armv7<br>
(QEMU ARMv7)*, and did the following under Debian Sid/unstable<br>
<br>
```<br>
$ git log --oneline -1<br>
d11ced1e1 arm_coreboot: Support EHCI.<br>
$ ./autogen.sh<br>
[=E2=80=A6]<br>
$ ./configure --target=3Darm --with-platform=3Dcoreboot TARGET_CC=3Darm-lin=
ux-gnueabi-gcc-6 TARGET_OBJCOPY=3D&quot;arm-linux-gnueabi-objcopy&quot; TAR=
GET_STRIP=3D&quot;arm-linux-gnueabi-strip&quot; TARGET_NM=3D&quot;arm-linux=
-gnueabi-nm&quot; TARGET_RANLIB=3D&quot;arm-linux-gnueabi-ranlib&quot;<br>
[=E2=80=A6]<br>
$ make -j<br>
[=E2=80=A6]<br>
if /usr/bin/makeinfo=C2=A0 =C2=A0-I . \<br>
=C2=A0-o <a href=3D"http://grub.info" rel=3D"noreferrer" target=3D"_blank">=
grub.info</a> grub.texi; \<br>
then \<br>
=C2=A0 rc=3D0; \<br>
=C2=A0 CDPATH=3D&quot;${ZSH_VERSION+.}:&quot; &amp;&amp; cd .; \<br>
else \<br>
=C2=A0 rc=3D$?; \<br>
=C2=A0 CDPATH=3D&quot;${ZSH_VERSION+.}:&quot; &amp;&amp; cd . &amp;&amp; \<=
br>
=C2=A0 $restore $backupdir/* `echo &quot;./<a href=3D"http://grub.info" rel=
=3D"noreferrer" target=3D"_blank">grub.info</a>&quot; | sed &#39;s|[^/]*$||=
&#39;`; \<br>
fi; \<br>
rm -rf $backupdir; exit $rc<br>
make[2]: Verzeichnis =E2=80=9E/dev/shm/grub/docs=E2=80=9C wird verlassen<br=
>
Making all in util/bash-completion.d<br>
make[2]: Verzeichnis =E2=80=9E/dev/shm/grub/util/bash-completion.d=E2=80=9C=
 wird betreten<br>
../../config.status --file=3Dgrub:<a href=3D"http://grub-completion.bash.in=
" rel=3D"noreferrer" target=3D"_blank">grub-completion.bash.in</a><br>
config.status: creating grub<br>
make[2]: Verzeichnis =E2=80=9E/dev/shm/grub/util/bash-completion.d=E2=80=9C=
 wird verlassen<br>
make[1]: Verzeichnis =E2=80=9E/dev/shm/grub=E2=80=9C wird verlassen<br>
$ LANG=3DC make default_payload.elf<br>
make: *** No rule to make target &#39;default_payload.elf&#39;.=C2=A0 Stop.=
<br>
```<br>
<br>
I failed to adapt the command in the Makefile for arm_coreboot.<br>
<br>
```<br>
default_payload.elf: grub-mkstandalone grub-mkimage FORCE<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 test -f $@ &amp;&amp; rm $@ || true<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 pkgdatadir=3D. ./grub-mkstandalone --grub-mkima=
ge=3D./grub-mkimage -O i386-coreboot -o $@ --modules=3D&#39;ahci pata ehci =
uhci ohci usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gpt usbse=
rial_usbdebug cbfs&#39; --install-modules=3D&#39;ls linux search configfile=
 normal cbtime cbls memrw iorw minicmd lsmmap lspci halt reboot hexdump pci=
dump regexp setpci lsacpi chain test serial multiboot cbmemc linux16 gzio e=
cho help syslinuxcfg xnu all_video $(shell cat grub-core/fs.lst) password_p=
bkdf2 $(EXTRA_PAYLOAD_MODULES)&#39; --fonts=3D --themes=3D --locales=3D -d =
grub-core/ /boot/grub/grub.cfg=3D$(srcdir)/coreboot.cfg<br>
```<br>
<br>
Passing `arm-coreboot` and `arm_coreboot` to the switch `-O` gives back<br>
an error, for example:<br>
<br>
```<br>
unknown target format arm_coreboot<br></blockquote></div><div>arm-coreboot-=
vexpress</div><div>You will also need to supply a dtb with --dtb=3DDTB</div=
><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
```<br>
<br>
Could you please tell me how to create the payload file?<br>
<br>
<br>
Thanks,<br>
<br>
Paul_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1142933e33920c054f27bb2f--

