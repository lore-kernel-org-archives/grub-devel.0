Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YDvw5-00035r-4o
	for mharc-grub-devel@gnu.org; Wed, 21 Jan 2015 09:07:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54962)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1YDvvx-0002yR-2G
	for grub-devel@gnu.org; Wed, 21 Jan 2015 09:07:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1YDvvq-0005fd-OR
	for grub-devel@gnu.org; Wed, 21 Jan 2015 09:07:00 -0500
Received: from mail-ob0-f171.google.com ([209.85.214.171]:53195)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1YDvvq-0005fM-Id
	for grub-devel@gnu.org; Wed, 21 Jan 2015 09:06:54 -0500
Received: by mail-ob0-f171.google.com with SMTP id va2so30077791obc.2
	for <grub-devel@gnu.org>; Wed, 21 Jan 2015 06:06:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=RNlnxpYtu1PRdGzgsyTTHV0x6Llp2xaIeWvZWdBcfGA=;
	b=BRqdRLzixYl2WPi1PH22eEAsnJMIrIPVXnfjRELteWRtPj2afCy7Af8DzlN/vtmcBn
	3Emx3oj3RmpNWDc/f0b1tGemdpPsiDyDzx2o28SA7f0cMIxd2+eJRWD6AtJf2c3ibagN
	CX0w2tNo7PGZaFeJfi0OkUz4yiP3xrXdU0Mec1EQ3/f0l3wiplzhpsibNEX29MOMDoRW
	SbEVF8MfeEXj57Aiq85VFBaGsXWcHhFtxon+dxLp2Zn+ddPciZEE0+CCxtU4offETORE
	d63Vw8cKnhrFHyht+MafSlQ+snI2YhZlRnY7HeYhza460TTTmXXseDlqP+1tgE7okAC6
	nBUg==
X-Gm-Message-State: ALoCoQnetIzU3jvbSIKdf3Psg3wxW/GoqTXQQd15ucBe2xuYx9/JxxyMPBEzI5Cc9WcmK42cYcMe
MIME-Version: 1.0
X-Received: by 10.60.133.4 with SMTP id oy4mr25119720oeb.28.1421849212549;
	Wed, 21 Jan 2015 06:06:52 -0800 (PST)
Received: by 10.202.106.20 with HTTP; Wed, 21 Jan 2015 06:06:52 -0800 (PST)
In-Reply-To: <1420735118.19787.111.camel@citrix.com>
References: <54931519.50905@linaro.org> <1420735118.19787.111.camel@citrix.com>
Date: Wed, 21 Jan 2015 22:06:52 +0800
Message-ID: <CADyBb7v9kyHJEGo_FMYdcaVG2i0-y-HbdHeQi+-XcSOpTZGSYQ@mail.gmail.com>
Subject: Re: [PATCH 0/5]arm64: Add multiboot support (via fdt) for Xen boot
From: Fu Wei <fu.wei@linaro.org>
To: Ian Campbell <Ian.Campbell@citrix.com>
Content-Type: multipart/alternative; boundary=047d7b471fe23d1201050d2a11b7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.214.171
Cc: Roy Franz <roy.franz@linaro.org>, grub-devel@gnu.org,
	linaro-uefi <linaro-uefi@lists.linaro.org>,
	Leif Lindholm <leif.lindholm@linaro.org>, Jon Masters <jcm@redhat.com>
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
X-List-Received-Date: Wed, 21 Jan 2015 14:07:07 -0000

--047d7b471fe23d1201050d2a11b7
Content-Type: text/plain; charset=UTF-8

Hi everybody,

any suggestion for my patchset?
if these patches look fine, can they be merged?

Any feedback is welcome! :-)
Great thanks !

On 9 January 2015 at 00:38, Ian Campbell <Ian.Campbell@citrix.com> wrote:

> On Fri, 2014-12-19 at 01:55 +0800, Fu Wei wrote:
> > Signed-off-by: Fu Wei <fu.wei@linaro.org>
> > Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
>
> I've tested the code at
> git://
> git.linaro.org/people/fu.wei/grub.git#multiboot_xen_support_upstream_v4.0
> which I believe is the same as this posting on an AMD Seattle system
> with a 40_custom containing:
>
>         menuentry 'Baremetal' {
>                 insmod gzio
>                 insmod part_msdos
>                 insmod ext2
>                 set root='hd0,msdos2'
>                 search --no-floppy --fs-uuid --set=root
> d4178d5c-96a8-46ee-a304-0d87baa545cd
>                 linux /boot/vmlinuz console=ttyAMA0,115200n8
> earlycon=pl011,0xe1010000 root=/dev/sda2 rootwait
>         }
>         menuentry 'Xen' {
>                 insmod gzio
>                 insmod part_msdos
>                 insmod ext2
>                 set root='hd0,msdos2'
>                 search --no-floppy --fs-uuid --set=root
> d4178d5c-96a8-46ee-a304-0d87baa545cd
>                 multiboot /boot/xen no-bootscrub console=dtuart
> conswitch=x dtuart=/smb/serial@e1010000 noreboot sync_console
> dom0_mem=256M dom0_max_vcpus=1
>                 module /boot/vmlinuz-xen console=hvc0
> earlycon=pl011,0xe1010000 root=/dev/sda2 rootwait
>         }
>
> (my system is too confused for 10_linux or 20_linux_xen right now, but I
> believe this is representative of what they would emit)
>
> The result was that I could boot both Baremetal and Xen via grub. So:
>
> Tested-by: Ian Campbell <ian.campbell@citrix.com>
>
> I've not looked at the code (although I did review several older
> iterations), would it be useful to the grub maintainers for me to do so?
>
> Ian.
>
>


-- 
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

--047d7b471fe23d1201050d2a11b7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi=C2=A0everybody,<div><br></div><div>any suggestion for m=
y patchset?</div><div>if these patches look fine, can they be merged?</div>=
<div><br></div><div>Any feedback is welcome! :-)</div><div>Great thanks !<b=
r><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On 9 January 20=
15 at 00:38, Ian Campbell <span dir=3D"ltr">&lt;<a href=3D"mailto:Ian.Campb=
ell@citrix.com" target=3D"_blank">Ian.Campbell@citrix.com</a>&gt;</span> wr=
ote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex=
;border-left-width:1px;border-left-color:rgb(204,204,204);border-left-style=
:solid;padding-left:1ex"><span class=3D"">On Fri, 2014-12-19 at 01:55 +0800=
, Fu Wei wrote:<br>
&gt; Signed-off-by: Fu Wei &lt;<a href=3D"mailto:fu.wei@linaro.org">fu.wei@=
linaro.org</a>&gt;<br>
&gt; Reviewed-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.=
org">leif.lindholm@linaro.org</a>&gt;<br>
<br>
</span>I&#39;ve tested the code at<br>
git://<a href=3D"http://git.linaro.org/people/fu.wei/grub.git#multiboot_xen=
_support_upstream_v4.0" target=3D"_blank">git.linaro.org/people/fu.wei/grub=
.git#multiboot_xen_support_upstream_v4.0</a><br>
which I believe is the same as this posting on an AMD Seattle system<br>
with a 40_custom containing:<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 menuentry &#39;Baremetal&#39; {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod gzio<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod part_msdos<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod ext2<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 set root=3D&#39;hd0=
,msdos2&#39;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 search --no-floppy =
--fs-uuid --set=3Droot d4178d5c-96a8-46ee-a304-0d87baa545cd<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 linux /boot/vmlinuz=
 console=3DttyAMA0,115200n8 earlycon=3Dpl011,0xe1010000 root=3D/dev/sda2 ro=
otwait<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 menuentry &#39;Xen&#39; {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod gzio<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod part_msdos<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod ext2<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 set root=3D&#39;hd0=
,msdos2&#39;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 search --no-floppy =
--fs-uuid --set=3Droot d4178d5c-96a8-46ee-a304-0d87baa545cd<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 multiboot /boot/xen=
 no-bootscrub console=3Ddtuart conswitch=3Dx dtuart=3D/smb/serial@e1010000 =
noreboot sync_console dom0_mem=3D256M dom0_max_vcpus=3D1<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 module /boot/vmlinu=
z-xen console=3Dhvc0 earlycon=3Dpl011,0xe1010000 root=3D/dev/sda2 rootwait<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
(my system is too confused for 10_linux or 20_linux_xen right now, but I<br=
>
believe this is representative of what they would emit)<br>
<br>
The result was that I could boot both Baremetal and Xen via grub. So:<br>
<br>
Tested-by: Ian Campbell &lt;<a href=3D"mailto:ian.campbell@citrix.com">ian.=
campbell@citrix.com</a>&gt;<br>
<br>
I&#39;ve not looked at the code (although I did review several older<br>
iterations), would it be useful to the grub maintainers for me to do so?<br=
>
<span class=3D""><font color=3D"#888888"><br>
Ian.<br>
<br>
</font></span></blockquote></div><br><br clear=3D"all"><div><br></div>-- <b=
r><div class=3D"gmail_signature"><div dir=3D"ltr">Best regards,
<br>
<br>Fu Wei
<br>Software Engineer
<br>Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
<br>Ph: +86 21 61221326(direct)
<br>Ph: +86 186 2020 4684 (mobile)
<br>Room 1512, Regus One Corporate Avenue,Level 15,
<br>One Corporate Avenue,222 Hubin Road,Huangpu District,
<br>Shanghai,China 200021=C2=A0<br></div></div>
</div></div></div>

--047d7b471fe23d1201050d2a11b7--

