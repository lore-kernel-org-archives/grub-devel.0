Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yoz37-0003ae-PT
	for mharc-grub-devel@gnu.org; Sun, 03 May 2015 14:55:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58106)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yoz35-0003aP-Bg
	for grub-devel@gnu.org; Sun, 03 May 2015 14:55:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yoz31-0002TV-94
	for grub-devel@gnu.org; Sun, 03 May 2015 14:55:31 -0400
Received: from mail-lb0-x22a.google.com ([2a00:1450:4010:c04::22a]:33844)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yoz30-0002TK-Ou
	for grub-devel@gnu.org; Sun, 03 May 2015 14:55:27 -0400
Received: by lbcga7 with SMTP id ga7so92542800lbc.1
	for <grub-devel@gnu.org>; Sun, 03 May 2015 11:55:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=7PIaXXzcnhg0xmm0myxpqhorCTgZI3TOLHKhp8737n0=;
	b=qB1QB1CudJlHSpk20+OA2Hk3/BTRC1cci2WxIvPlcZdSW9jvGKbWBh69V90sHG3YZ0
	eZwrpsGcRMYfM6mRwRiXD3l+vMIhr5t4qKMiLaIfuZg1WEHQyxuduI/SNAmOaY8keCmu
	jGfawxgu8qvIssW5DoEz+zBqkYd3Ya4d+5urPx/vzAYY8QymlcVbrivsxPXGbVbjEYIs
	KyN1pP9NTj5Bf/KwoQ7jFya5qzyQhsM65hC/uJxroCT5RK7ecSBBhwaqOlMv72//CTkx
	9OgPWJqCVtXFgbJQ6PWZ67y7jZ930QArRhlTyCpHn3ZG2seo24DiJxbtmXH08uTA/9BQ
	u/pg==
X-Received: by 10.152.28.34 with SMTP id y2mr16830362lag.14.1430679325353;
	Sun, 03 May 2015 11:55:25 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	gn6sm2848714lbc.28.2015.05.03.11.55.23
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 03 May 2015 11:55:24 -0700 (PDT)
Date: Sun, 3 May 2015 21:55:22 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Fu Wei <fu.wei@linaro.org>
Subject: Re: [Linaro-uefi] [PATCH 0/5]arm64: Add multiboot support (via fdt)
	for Xen boot
Message-ID: <20150503215522.589cbbbf@opensuse.site>
In-Reply-To: <CADyBb7s+Rpp5TZL1W+pkxrUSS28U5ovSFyHPMNNETdvk9P3xFg@mail.gmail.com>
References: <54931519.50905@linaro.org> <1420735118.19787.111.camel@citrix.com>
	<CADyBb7v9kyHJEGo_FMYdcaVG2i0-y-HbdHeQi+-XcSOpTZGSYQ@mail.gmail.com>
	<alpine.DEB.2.02.1501261430010.13428@kaball.uk.xensource.com>
	<CADyBb7s+Rpp5TZL1W+pkxrUSS28U5ovSFyHPMNNETdvk9P3xFg@mail.gmail.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22a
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
X-List-Received-Date: Sun, 03 May 2015 18:55:32 -0000

=D0=92 Fri, 10 Apr 2015 10:32:15 +0800
Fu Wei <fu.wei@linaro.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> Hi everybody,
> any suggestion for my patchset?
> Please let me know if there are some place need to be fixed or improved, =
if
> these patches look good to you, can they be merged?
>=20
> Any feedback or suggestion  is welcome! :-)
> Great thanks !
>=20

Sorry for delay. grub-devel is not overcrowded right now; I started to
review them but got distracted. I'll try to find time.

> On 26 January 2015 at 22:32, Stefano Stabellini <
> stefano.stabellini@eu.citrix.com> wrote:
>=20
> > Ping?
> >
> > I think it would be great to have multiboot support in grub.
> > As a matter of fact without it grub cannot load xen on arm.
> >
> >
> > On Wed, 21 Jan 2015, Fu Wei wrote:
> > > Hi everybody,
> > > any suggestion for my patchset?
> > > if these patches look fine, can they be merged?
> > >
> > > Any feedback is welcome! :-)
> > > Great thanks !
> > >
> > > On 9 January 2015 at 00:38, Ian Campbell <Ian.Campbell@citrix.com>
> > wrote:
> > >       On Fri, 2014-12-19 at 01:55 +0800, Fu Wei wrote:
> > >       > Signed-off-by: Fu Wei <fu.wei@linaro.org>
> > >       > Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
> > >
> > >       I've tested the code at
> > >       git://
> > git.linaro.org/people/fu.wei/grub.git#multiboot_xen_support_upstream_v4=
.0
> > >       which I believe is the same as this posting on an AMD Seattle
> > system
> > >       with a 40_custom containing:
> > >
> > >               menuentry 'Baremetal' {
> > >                       insmod gzio
> > >                       insmod part_msdos
> > >                       insmod ext2
> > >                       set root=3D'hd0,msdos2'
> > >                       search --no-floppy --fs-uuid --set=3Droot
> > d4178d5c-96a8-46ee-a304-0d87baa545cd
> > >                       linux /boot/vmlinuz console=3DttyAMA0,115200n8
> > earlycon=3Dpl011,0xe1010000 root=3D/dev/sda2 rootwait
> > >               }
> > >               menuentry 'Xen' {
> > >                       insmod gzio
> > >                       insmod part_msdos
> > >                       insmod ext2
> > >                       set root=3D'hd0,msdos2'
> > >                       search --no-floppy --fs-uuid --set=3Droot
> > d4178d5c-96a8-46ee-a304-0d87baa545cd
> > >                       multiboot /boot/xen no-bootscrub console=3Ddtua=
rt
> > conswitch=3Dx dtuart=3D/smb/serial@e1010000 noreboot
> > >       sync_console dom0_mem=3D256M dom0_max_vcpus=3D1
> > >                       module /boot/vmlinuz-xen console=3Dhvc0
> > earlycon=3Dpl011,0xe1010000 root=3D/dev/sda2 rootwait
> > >               }
> > >
> > >       (my system is too confused for 10_linux or 20_linux_xen right n=
ow,
> > but I
> > >       believe this is representative of what they would emit)
> > >
> > >       The result was that I could boot both Baremetal and Xen via gru=
b.
> > So:
> > >
> > >       Tested-by: Ian Campbell <ian.campbell@citrix.com>
> > >
> > >       I've not looked at the code (although I did review several older
> > >       iterations), would it be useful to the grub maintainers for me =
to
> > do so?
> > >
> > >       Ian.
> > >
> > >
> > >
> > >
> > > --
> > > Best regards,
> > >
> > > Fu Wei
> > > Software Engineer
> > > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> > > Ph: +86 21 61221326(direct)
> > > Ph: +86 186 2020 4684 (mobile)
> > > Room 1512, Regus One Corporate Avenue,Level 15,
> > > One Corporate Avenue,222 Hubin Road,Huangpu District,
> > > Shanghai,China 200021
> > >
> > >
> >
> > _______________________________________________
> > Linaro-uefi mailing list
> > Linaro-uefi@lists.linaro.org
> > http://lists.linaro.org/mailman/listinfo/linaro-uefi
> >
> >
>=20
>=20


