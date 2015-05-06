Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yq0hf-0003CQ-UR
	for mharc-grub-devel@gnu.org; Wed, 06 May 2015 10:53:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60749)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1Yq0hW-0003AA-CB
	for grub-devel@gnu.org; Wed, 06 May 2015 10:53:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1Yq0hQ-0003nh-2P
	for grub-devel@gnu.org; Wed, 06 May 2015 10:53:30 -0400
Received: from mail-oi0-f46.google.com ([209.85.218.46]:36498)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1Yq0hP-0003nd-Sh
	for grub-devel@gnu.org; Wed, 06 May 2015 10:53:24 -0400
Received: by oift201 with SMTP id t201so9356001oif.3
	for <grub-devel@gnu.org>; Wed, 06 May 2015 07:53:23 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=+EWPz3wuXrzFqEcZpQaAw/p0vHQrddfq51z1D6n4dLg=;
	b=iGAaBsQWRwRKxHQMC/jitek7uc07Y3LVWZD+SvEFinU0SnTYAlj3iJBaruvJvneB+W
	bhFjJ/Ni2n8rrxomsPBegXwyaM9Kl79dqENgSWRUlyFUuFwQDJgNbg/ykAwXtMwd7s8N
	ZEBYrwssitc7xDXHXeK0pifyXh/x5GaWY9dy4KoiRjfcnfos8uqPTa5p9MSdXvKmEsER
	rZ2uOP8LNg/4gHLjcDxdJGGQrL4CMAqK4XnPoa0IWF5XwcIphuIPih6GX7Ce/EwA2Z1V
	m7s+1l3YBXN9ox5hX6QJNUmnYnwB40oMQBsExlXbf0ZgIG1C00ZKWXdnUFtiQLpKtIqi
	Qdug==
X-Gm-Message-State: ALoCoQlLohLQr5pEnGVMB4ReZIR7+5Wr3i12Zym1Utud5HZ9OEZoDqcHSyiN/FAbTifQG+erc8AZ
MIME-Version: 1.0
X-Received: by 10.202.85.197 with SMTP id j188mr25696923oib.80.1430924002897; 
	Wed, 06 May 2015 07:53:22 -0700 (PDT)
Received: by 10.202.3.196 with HTTP; Wed, 6 May 2015 07:53:22 -0700 (PDT)
In-Reply-To: <20150503215522.589cbbbf@opensuse.site>
References: <54931519.50905@linaro.org> <1420735118.19787.111.camel@citrix.com>
	<CADyBb7v9kyHJEGo_FMYdcaVG2i0-y-HbdHeQi+-XcSOpTZGSYQ@mail.gmail.com>
	<alpine.DEB.2.02.1501261430010.13428@kaball.uk.xensource.com>
	<CADyBb7s+Rpp5TZL1W+pkxrUSS28U5ovSFyHPMNNETdvk9P3xFg@mail.gmail.com>
	<20150503215522.589cbbbf@opensuse.site>
Date: Wed, 6 May 2015 22:53:22 +0800
Message-ID: <CADyBb7ssGQ9=b+f=drXfB_kU2VhXEnnacXkFEQh2gg8pCLZ1ww@mail.gmail.com>
Subject: Re: [Linaro-uefi] [PATCH 0/5]arm64: Add multiboot support (via fdt)
	for Xen boot
From: Fu Wei <fu.wei@linaro.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=001a113d2d10e4cec505156af43e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.218.46
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
	Stefano Stabellini <stefano.stabellini@eu.citrix.com>,
	Jon Masters <jcm@redhat.com>, linaro-uefi <linaro-uefi@lists.linaro.org>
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
X-List-Received-Date: Wed, 06 May 2015 14:53:36 -0000

--001a113d2d10e4cec505156af43e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Andrie,

Great thanks for your reply!
Please let me know your suggestion for my patch, then I can improve it ASAP=
!

:-)
Thanks!

On 4 May 2015 at 02:55, Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> =D0=92 Fri, 10 Apr 2015 10:32:15 +0800
> Fu Wei <fu.wei@linaro.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > Hi everybody,
> > any suggestion for my patchset?
> > Please let me know if there are some place need to be fixed or improved=
,
> if
> > these patches look good to you, can they be merged?
> >
> > Any feedback or suggestion  is welcome! :-)
> > Great thanks !
> >
>
> Sorry for delay. grub-devel is not overcrowded right now; I started to
> review them but got distracted. I'll try to find time.
>
> > On 26 January 2015 at 22:32, Stefano Stabellini <
> > stefano.stabellini@eu.citrix.com> wrote:
> >
> > > Ping?
> > >
> > > I think it would be great to have multiboot support in grub.
> > > As a matter of fact without it grub cannot load xen on arm.
> > >
> > >
> > > On Wed, 21 Jan 2015, Fu Wei wrote:
> > > > Hi everybody,
> > > > any suggestion for my patchset?
> > > > if these patches look fine, can they be merged?
> > > >
> > > > Any feedback is welcome! :-)
> > > > Great thanks !
> > > >
> > > > On 9 January 2015 at 00:38, Ian Campbell <Ian.Campbell@citrix.com>
> > > wrote:
> > > >       On Fri, 2014-12-19 at 01:55 +0800, Fu Wei wrote:
> > > >       > Signed-off-by: Fu Wei <fu.wei@linaro.org>
> > > >       > Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
> > > >
> > > >       I've tested the code at
> > > >       git://
> > >
> git.linaro.org/people/fu.wei/grub.git#multiboot_xen_support_upstream_v4.0
> > > >       which I believe is the same as this posting on an AMD Seattle
> > > system
> > > >       with a 40_custom containing:
> > > >
> > > >               menuentry 'Baremetal' {
> > > >                       insmod gzio
> > > >                       insmod part_msdos
> > > >                       insmod ext2
> > > >                       set root=3D'hd0,msdos2'
> > > >                       search --no-floppy --fs-uuid --set=3Droot
> > > d4178d5c-96a8-46ee-a304-0d87baa545cd
> > > >                       linux /boot/vmlinuz console=3DttyAMA0,115200n=
8
> > > earlycon=3Dpl011,0xe1010000 root=3D/dev/sda2 rootwait
> > > >               }
> > > >               menuentry 'Xen' {
> > > >                       insmod gzio
> > > >                       insmod part_msdos
> > > >                       insmod ext2
> > > >                       set root=3D'hd0,msdos2'
> > > >                       search --no-floppy --fs-uuid --set=3Droot
> > > d4178d5c-96a8-46ee-a304-0d87baa545cd
> > > >                       multiboot /boot/xen no-bootscrub console=3Ddt=
uart
> > > conswitch=3Dx dtuart=3D/smb/serial@e1010000 noreboot
> > > >       sync_console dom0_mem=3D256M dom0_max_vcpus=3D1
> > > >                       module /boot/vmlinuz-xen console=3Dhvc0
> > > earlycon=3Dpl011,0xe1010000 root=3D/dev/sda2 rootwait
> > > >               }
> > > >
> > > >       (my system is too confused for 10_linux or 20_linux_xen right
> now,
> > > but I
> > > >       believe this is representative of what they would emit)
> > > >
> > > >       The result was that I could boot both Baremetal and Xen via
> grub.
> > > So:
> > > >
> > > >       Tested-by: Ian Campbell <ian.campbell@citrix.com>
> > > >
> > > >       I've not looked at the code (although I did review several
> older
> > > >       iterations), would it be useful to the grub maintainers for m=
e
> to
> > > do so?
> > > >
> > > >       Ian.
> > > >
> > > >
> > > >
> > > >
> > > > --
> > > > Best regards,
> > > >
> > > > Fu Wei
> > > > Software Engineer
> > > > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> > > > Ph: +86 21 61221326(direct)
> > > > Ph: +86 186 2020 4684 (mobile)
> > > > Room 1512, Regus One Corporate Avenue,Level 15,
> > > > One Corporate Avenue,222 Hubin Road,Huangpu District,
> > > > Shanghai,China 200021
> > > >
> > > >
> > >
> > > _______________________________________________
> > > Linaro-uefi mailing list
> > > Linaro-uefi@lists.linaro.org
> > > http://lists.linaro.org/mailman/listinfo/linaro-uefi
> > >
> > >
> >
> >
>
>


--=20
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

--001a113d2d10e4cec505156af43e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div>Hi Andrie,<br><br></div>Great thanks for yo=
ur reply!<br></div>Please let me know your suggestion for my patch, then I =
can improve it ASAP!<br><br>:-)<br></div>Thanks!<br></div><div class=3D"gma=
il_extra"><br><div class=3D"gmail_quote">On 4 May 2015 at 02:55, Andrei Bor=
zenkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=
=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<br><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">=D0=92 Fri, 10 Apr 2015 10:32:15 +0800<br>
Fu Wei &lt;<a href=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt; =
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<span class=3D""><br>
&gt; Hi everybody,<br>
&gt; any suggestion for my patchset?<br>
&gt; Please let me know if there are some place need to be fixed or improve=
d, if<br>
&gt; these patches look good to you, can they be merged?<br>
&gt;<br>
&gt; Any feedback or suggestion=C2=A0 is welcome! :-)<br>
&gt; Great thanks !<br>
&gt;<br>
<br>
</span>Sorry for delay. grub-devel is not overcrowded right now; I started =
to<br>
review them but got distracted. I&#39;ll try to find time.<br>
<div class=3D"HOEnZb"><div class=3D"h5"><br>
&gt; On 26 January 2015 at 22:32, Stefano Stabellini &lt;<br>
&gt; <a href=3D"mailto:stefano.stabellini@eu.citrix.com">stefano.stabellini=
@eu.citrix.com</a>&gt; wrote:<br>
&gt;<br>
&gt; &gt; Ping?<br>
&gt; &gt;<br>
&gt; &gt; I think it would be great to have multiboot support in grub.<br>
&gt; &gt; As a matter of fact without it grub cannot load xen on arm.<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; On Wed, 21 Jan 2015, Fu Wei wrote:<br>
&gt; &gt; &gt; Hi everybody,<br>
&gt; &gt; &gt; any suggestion for my patchset?<br>
&gt; &gt; &gt; if these patches look fine, can they be merged?<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Any feedback is welcome! :-)<br>
&gt; &gt; &gt; Great thanks !<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; On 9 January 2015 at 00:38, Ian Campbell &lt;<a href=3D"mail=
to:Ian.Campbell@citrix.com">Ian.Campbell@citrix.com</a>&gt;<br>
&gt; &gt; wrote:<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0On Fri, 2014-12-19 at 01:55 +0800,=
 Fu Wei wrote:<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; Signed-off-by: Fu Wei &lt;<a =
href=3D"mailto:fu.wei@linaro.org">fu.wei@linaro.org</a>&gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; Reviewed-by: Leif Lindholm &l=
t;<a href=3D"mailto:leif.lindholm@linaro.org">leif.lindholm@linaro.org</a>&=
gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0I&#39;ve tested the code at<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0git://<br>
&gt; &gt; <a href=3D"http://git.linaro.org/people/fu.wei/grub.git#multiboot=
_xen_support_upstream_v4.0" target=3D"_blank">git.linaro.org/people/fu.wei/=
grub.git#multiboot_xen_support_upstream_v4.0</a><br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0which I believe is the same as thi=
s posting on an AMD Seattle<br>
&gt; &gt; system<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0with a 40_custom containing:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0menuen=
try &#39;Baremetal&#39; {<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0insmod gzio<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0insmod part_msdos<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0insmod ext2<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0set root=3D&#39;hd0,msdos2&#39;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0search --no-floppy --fs-uuid --set=3Droot<br>
&gt; &gt; d4178d5c-96a8-46ee-a304-0d87baa545cd<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0linux /boot/vmlinuz console=3DttyAMA0,115200n8<br>
&gt; &gt; earlycon=3Dpl011,0xe1010000 root=3D/dev/sda2 rootwait<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0menuen=
try &#39;Xen&#39; {<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0insmod gzio<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0insmod part_msdos<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0insmod ext2<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0set root=3D&#39;hd0,msdos2&#39;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0search --no-floppy --fs-uuid --set=3Droot<br>
&gt; &gt; d4178d5c-96a8-46ee-a304-0d87baa545cd<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0multiboot /boot/xen no-bootscrub console=3Ddtuart<b=
r>
&gt; &gt; conswitch=3Dx dtuart=3D/smb/serial@e1010000 noreboot<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0sync_console dom0_mem=3D256M dom0_=
max_vcpus=3D1<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0module /boot/vmlinuz-xen console=3Dhvc0<br>
&gt; &gt; earlycon=3Dpl011,0xe1010000 root=3D/dev/sda2 rootwait<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0(my system is too confused for 10_=
linux or 20_linux_xen right now,<br>
&gt; &gt; but I<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0believe this is representative of =
what they would emit)<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0The result was that I could boot b=
oth Baremetal and Xen via grub.<br>
&gt; &gt; So:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0Tested-by: Ian Campbell &lt;<a hre=
f=3D"mailto:ian.campbell@citrix.com">ian.campbell@citrix.com</a>&gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0I&#39;ve not looked at the code (a=
lthough I did review several older<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0iterations), would it be useful to=
 the grub maintainers for me to<br>
&gt; &gt; do so?<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0Ian.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; --<br>
&gt; &gt; &gt; Best regards,<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Fu Wei<br>
&gt; &gt; &gt; Software Engineer<br>
&gt; &gt; &gt; Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch<br>
&gt; &gt; &gt; Ph: <a href=3D"tel:%2B86%2021%2061221326" value=3D"+86216122=
1326">+86 21 61221326</a>(direct)<br>
&gt; &gt; &gt; Ph: <a href=3D"tel:%2B86%20186%202020%204684" value=3D"+8618=
620204684">+86 186 2020 4684</a> (mobile)<br>
&gt; &gt; &gt; Room 1512, Regus One Corporate Avenue,Level 15,<br>
&gt; &gt; &gt; One Corporate Avenue,222 Hubin Road,Huangpu District,<br>
&gt; &gt; &gt; Shanghai,China 200021<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Linaro-uefi mailing list<br>
&gt; &gt; <a href=3D"mailto:Linaro-uefi@lists.linaro.org">Linaro-uefi@lists=
.linaro.org</a><br>
&gt; &gt; <a href=3D"http://lists.linaro.org/mailman/listinfo/linaro-uefi" =
target=3D"_blank">http://lists.linaro.org/mailman/listinfo/linaro-uefi</a><=
br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt;<br>
&gt;<br>
<br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br><div class=
=3D"gmail_signature"><div dir=3D"ltr">Best regards,
<br>
<br>Fu Wei
<br>Software Engineer
<br>Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
<br>Ph: +86 21 61221326(direct)
<br>Ph: +86 186 2020 4684 (mobile)
<br>Room 1512, Regus One Corporate Avenue,Level 15,
<br>One Corporate Avenue,222 Hubin Road,Huangpu District,
<br>Shanghai,China 200021=C2=A0<br></div></div>
</div>

--001a113d2d10e4cec505156af43e--

