Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YgOk3-00083a-JQ
	for mharc-grub-devel@gnu.org; Thu, 09 Apr 2015 22:32:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32775)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1YgOk0-00082k-6Z
	for grub-devel@gnu.org; Thu, 09 Apr 2015 22:32:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1YgOjw-0004Eg-VS
	for grub-devel@gnu.org; Thu, 09 Apr 2015 22:32:20 -0400
Received: from mail-qk0-f172.google.com ([209.85.220.172]:34983)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1YgOjw-0004EM-Rm
	for grub-devel@gnu.org; Thu, 09 Apr 2015 22:32:16 -0400
Received: by qkhg7 with SMTP id g7so9896973qkh.2
	for <grub-devel@gnu.org>; Thu, 09 Apr 2015 19:32:15 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=r8ufzfqh83vue/r3V6TkwPfUCU/DfzoGBSAvPU77RwE=;
	b=CC1OEO6+4aPRAUNZiPgOwKLwRjSrJ9dtZsBuBY7HEK2/sAMJSwmEWdN9bAk6xSE6bi
	oUMZE+ZutxjrounQLpPjjNl/M5e8dLv3mDkjNKfn/fvsHaTuGnOl4fHmUUjpvn6F2p33
	PrscUM2BjmWJQhtpKIWhVRHw75NOjJUC9xPNIjHk+g2GAfZCXESgjWus0+uBYd+jCTwE
	fiIVoi88+tJWkYXbyWVmJ7Fy0SiMnydPdP38lT80Q8Rvw/Kqna7kTIJRrc15hPWoxyc5
	m2+C7+NdBKfcrJoNBAVIreiEHOUfbEHUiAid9QyAMlcDDnTLBS4EYmLjBUL/PoLNAcsk
	hNAA==
X-Gm-Message-State: ALoCoQlXEscuv4kDgfuPkncX5vKV+ncgarsChRA1awBwPawdooX4NzRHFf0JwJ5TyTf5tUS4ikMw
MIME-Version: 1.0
X-Received: by 10.182.165.69 with SMTP id yw5mr25368301obb.5.1428633135424;
	Thu, 09 Apr 2015 19:32:15 -0700 (PDT)
Received: by 10.202.106.20 with HTTP; Thu, 9 Apr 2015 19:32:15 -0700 (PDT)
In-Reply-To: <alpine.DEB.2.02.1501261430010.13428@kaball.uk.xensource.com>
References: <54931519.50905@linaro.org> <1420735118.19787.111.camel@citrix.com>
	<CADyBb7v9kyHJEGo_FMYdcaVG2i0-y-HbdHeQi+-XcSOpTZGSYQ@mail.gmail.com>
	<alpine.DEB.2.02.1501261430010.13428@kaball.uk.xensource.com>
Date: Fri, 10 Apr 2015 10:32:15 +0800
Message-ID: <CADyBb7s+Rpp5TZL1W+pkxrUSS28U5ovSFyHPMNNETdvk9P3xFg@mail.gmail.com>
Subject: Re: [Linaro-uefi] [PATCH 0/5]arm64: Add multiboot support (via fdt)
	for Xen boot
From: Fu Wei <fu.wei@linaro.org>
To: Stefano Stabellini <stefano.stabellini@eu.citrix.com>
Content-Type: multipart/alternative; boundary=001a11c2d69e8d369205135592e1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.220.172
Cc: linaro-uefi <linaro-uefi@lists.linaro.org>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
	Jon Masters <jcm@redhat.com>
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
X-List-Received-Date: Fri, 10 Apr 2015 02:32:22 -0000

--001a11c2d69e8d369205135592e1
Content-Type: text/plain; charset=UTF-8

Hi everybody,
any suggestion for my patchset?
Please let me know if there are some place need to be fixed or improved, if
these patches look good to you, can they be merged?

Any feedback or suggestion  is welcome! :-)
Great thanks !

On 26 January 2015 at 22:32, Stefano Stabellini <
stefano.stabellini@eu.citrix.com> wrote:

> Ping?
>
> I think it would be great to have multiboot support in grub.
> As a matter of fact without it grub cannot load xen on arm.
>
>
> On Wed, 21 Jan 2015, Fu Wei wrote:
> > Hi everybody,
> > any suggestion for my patchset?
> > if these patches look fine, can they be merged?
> >
> > Any feedback is welcome! :-)
> > Great thanks !
> >
> > On 9 January 2015 at 00:38, Ian Campbell <Ian.Campbell@citrix.com>
> wrote:
> >       On Fri, 2014-12-19 at 01:55 +0800, Fu Wei wrote:
> >       > Signed-off-by: Fu Wei <fu.wei@linaro.org>
> >       > Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
> >
> >       I've tested the code at
> >       git://
> git.linaro.org/people/fu.wei/grub.git#multiboot_xen_support_upstream_v4.0
> >       which I believe is the same as this posting on an AMD Seattle
> system
> >       with a 40_custom containing:
> >
> >               menuentry 'Baremetal' {
> >                       insmod gzio
> >                       insmod part_msdos
> >                       insmod ext2
> >                       set root='hd0,msdos2'
> >                       search --no-floppy --fs-uuid --set=root
> d4178d5c-96a8-46ee-a304-0d87baa545cd
> >                       linux /boot/vmlinuz console=ttyAMA0,115200n8
> earlycon=pl011,0xe1010000 root=/dev/sda2 rootwait
> >               }
> >               menuentry 'Xen' {
> >                       insmod gzio
> >                       insmod part_msdos
> >                       insmod ext2
> >                       set root='hd0,msdos2'
> >                       search --no-floppy --fs-uuid --set=root
> d4178d5c-96a8-46ee-a304-0d87baa545cd
> >                       multiboot /boot/xen no-bootscrub console=dtuart
> conswitch=x dtuart=/smb/serial@e1010000 noreboot
> >       sync_console dom0_mem=256M dom0_max_vcpus=1
> >                       module /boot/vmlinuz-xen console=hvc0
> earlycon=pl011,0xe1010000 root=/dev/sda2 rootwait
> >               }
> >
> >       (my system is too confused for 10_linux or 20_linux_xen right now,
> but I
> >       believe this is representative of what they would emit)
> >
> >       The result was that I could boot both Baremetal and Xen via grub.
> So:
> >
> >       Tested-by: Ian Campbell <ian.campbell@citrix.com>
> >
> >       I've not looked at the code (although I did review several older
> >       iterations), would it be useful to the grub maintainers for me to
> do so?
> >
> >       Ian.
> >
> >
> >
> >
> > --
> > Best regards,
> >
> > Fu Wei
> > Software Engineer
> > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> > Ph: +86 21 61221326(direct)
> > Ph: +86 186 2020 4684 (mobile)
> > Room 1512, Regus One Corporate Avenue,Level 15,
> > One Corporate Avenue,222 Hubin Road,Huangpu District,
> > Shanghai,China 200021
> >
> >
>
> _______________________________________________
> Linaro-uefi mailing list
> Linaro-uefi@lists.linaro.org
> http://lists.linaro.org/mailman/listinfo/linaro-uefi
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

--001a11c2d69e8d369205135592e1
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi=C2=A0everybody,<br>
any suggestion for my patchset? <br>Please let me know if there are some pl=
ace need to be fixed or improved, if these patches look good to you, can th=
ey be merged?<br>
<br>
Any feedback or suggestion=C2=A0 is welcome! :-)<br>Great thanks !<div clas=
s=3D"gmail_extra"><br><div class=3D"gmail_quote">On 26 January 2015 at 22:3=
2, Stefano Stabellini <span dir=3D"ltr">&lt;<a href=3D"mailto:stefano.stabe=
llini@eu.citrix.com" target=3D"_blank">stefano.stabellini@eu.citrix.com</a>=
&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0px=
 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><sp=
an class=3D"im">Ping?<br>
<br>
I think it would be great to have multiboot support in grub.<br>
As a matter of fact without it grub cannot load xen on arm.<br>
<br>
<br>
On Wed, 21 Jan 2015, Fu Wei wrote:<br>
</span><div class=3D""><div class=3D"h5">&gt; Hi=C2=A0everybody,<br>
&gt; any suggestion for my patchset?<br>
&gt; if these patches look fine, can they be merged?<br>
&gt;<br>
&gt; Any feedback is welcome! :-)<br>
&gt; Great thanks !<br>
&gt;<br>
&gt; On 9 January 2015 at 00:38, Ian Campbell &lt;<a href=3D"mailto:Ian.Cam=
pbell@citrix.com">Ian.Campbell@citrix.com</a>&gt; wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0On Fri, 2014-12-19 at 01:55 +0800, Fu Wei wr=
ote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; Signed-off-by: Fu Wei &lt;<a href=3D"ma=
ilto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; Reviewed-by: Leif Lindholm &lt;<a href=
=3D"mailto:leif.lindholm@linaro.org">leif.lindholm@linaro.org</a>&gt;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0I&#39;ve tested the code at<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0git://<a href=3D"http://git.linaro.org/peopl=
e/fu.wei/grub.git#multiboot_xen_support_upstream_v4.0" target=3D"_blank">gi=
t.linaro.org/people/fu.wei/grub.git#multiboot_xen_support_upstream_v4.0</a>=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0which I believe is the same as this posting =
on an AMD Seattle system<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0with a 40_custom containing:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 menuentry &#39;B=
aremetal&#39; {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 insmod gzio<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 insmod part_msdos<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 insmod ext2<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 set root=3D&#39;hd0,msdos2&#39;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 search --no-floppy --fs-uuid --set=3Droot d4178d5c-96a8-46ee-=
a304-0d87baa545cd<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 linux /boot/vmlinuz console=3DttyAMA0,115200n8 earlycon=3Dpl0=
11,0xe1010000 root=3D/dev/sda2 rootwait<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 menuentry &#39;X=
en&#39; {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 insmod gzio<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 insmod part_msdos<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 insmod ext2<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 set root=3D&#39;hd0,msdos2&#39;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 search --no-floppy --fs-uuid --set=3Droot d4178d5c-96a8-46ee-=
a304-0d87baa545cd<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 multiboot /boot/xen no-bootscrub console=3Ddtuart conswitch=
=3Dx dtuart=3D/smb/serial@e1010000 noreboot<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0sync_console dom0_mem=3D256M dom0_max_vcpus=
=3D1<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 module /boot/vmlinuz-xen console=3Dhvc0 earlycon=3Dpl011,0xe1=
010000 root=3D/dev/sda2 rootwait<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0(my system is too confused for 10_linux or 2=
0_linux_xen right now, but I<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0believe this is representative of what they =
would emit)<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0The result was that I could boot both Bareme=
tal and Xen via grub. So:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0Tested-by: Ian Campbell &lt;<a href=3D"mailt=
o:ian.campbell@citrix.com">ian.campbell@citrix.com</a>&gt;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0I&#39;ve not looked at the code (although I =
did review several older<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0iterations), would it be useful to the grub =
maintainers for me to do so?<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0Ian.<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; --<br>
&gt; Best regards,<br>
&gt;<br>
&gt; Fu Wei<br>
&gt; Software Engineer<br>
&gt; Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch<br>
&gt; Ph: <a href=3D"tel:%2B86%2021%2061221326" value=3D"+862161221326">+86 =
21 61221326</a>(direct)<br>
&gt; Ph: <a href=3D"tel:%2B86%20186%202020%204684" value=3D"+8618620204684"=
>+86 186 2020 4684</a> (mobile)<br>
&gt; Room 1512, Regus One Corporate Avenue,Level 15,<br>
&gt; One Corporate Avenue,222 Hubin Road,Huangpu District,<br>
&gt; Shanghai,China 200021=C2=A0<br>
&gt;<br>
&gt; </div></div><br>_______________________________________________<br>
Linaro-uefi mailing list<br>
<a href=3D"mailto:Linaro-uefi@lists.linaro.org">Linaro-uefi@lists.linaro.or=
g</a><br>
<a href=3D"http://lists.linaro.org/mailman/listinfo/linaro-uefi" target=3D"=
_blank">http://lists.linaro.org/mailman/listinfo/linaro-uefi</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br><div class=3D"gmail=
_signature"><div dir=3D"ltr">Best regards,
<br>
<br>Fu Wei
<br>Software Engineer
<br>Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
<br>Ph: +86 21 61221326(direct)
<br>Ph: +86 186 2020 4684 (mobile)
<br>Room 1512, Regus One Corporate Avenue,Level 15,
<br>One Corporate Avenue,222 Hubin Road,Huangpu District,
<br>Shanghai,China 200021=C2=A0<br></div></div>
</div></div>

--001a11c2d69e8d369205135592e1--

