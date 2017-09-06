Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dpc1b-0007yG-Uk
	for mharc-grub-devel@gnu.org; Wed, 06 Sep 2017 11:13:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51235)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dpc1V-0007s9-BG
	for grub-devel@gnu.org; Wed, 06 Sep 2017 11:13:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dpc1U-0004dv-6s
	for grub-devel@gnu.org; Wed, 06 Sep 2017 11:13:49 -0400
Received: from mail-oi0-x233.google.com ([2607:f8b0:4003:c06::233]:33211)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dpc1U-0004ct-02
	for grub-devel@gnu.org; Wed, 06 Sep 2017 11:13:48 -0400
Received: by mail-oi0-x233.google.com with SMTP id r20so14400263oie.0
	for <grub-devel@gnu.org>; Wed, 06 Sep 2017 08:13:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=9d3k+u9O+e0fGNQf2baBtSxc+ZzByniBoVxIYh5T6Vk=;
	b=SwT4f5Q3KyNqSs17qIe6KYaHqfX+6bKcsJbluFij+AW5yz1sY4BWZ8AG5y5KYOoqNG
	icbnm1Lt9bAye80Ih+6WKvZECyYuh+UD5S7XCTdfu1V5nFguBKkhwzG3Qr1waSPQrqRP
	gNZ8Mlf9C+EHfKIL4thVYh9Kbn9DkRlzi2QOC1uU0px8CIxf8Lbp4a1wt5Paevg7K1CD
	mDysiKmfuf6QGScHjTFarIOLrKbNRMdqusF28OJWj6CVVBqd1xmKV4cigIGpVO/zjHvh
	hUPiAlYZ4hOZn9ZZARLHQFT+4zBux4SlapaUxNtoYoaNX0KgRsOqtSWL2E7NIidFQdVb
	Zq5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=9d3k+u9O+e0fGNQf2baBtSxc+ZzByniBoVxIYh5T6Vk=;
	b=oJuMICwaHXKcRZKcd18MR/Y36uN20brye9JcdXC1F7VPZ2f5gty5cJ9TDAC/Su4pxf
	d42jvWKz5EKwPvHw1lx7aQvo5zBE15zfKQMvUXaeYh+z+F8EIrEpAHgFGuupI/TmVMM1
	xd++KrLbqLB/0U1e1/4crtJ4xZ5CvTH03mBM7YNXd6ft3tW5CUfQ2URAegzvswtsKztM
	ZPBty955pTb2wD6Rqbi4wYA3ap3CPJbPGwplXxEsQEmNElKPsthtNDMZGQptwtnLiqV0
	2DU2cZ+kTu5x4cA3MhtjW1APnhnAQT6oq2+n+7YKcAjgeAZ5GCvqClTaeCZ6zUbaKUfU
	87JA==
X-Gm-Message-State: AHPjjUjyJC46c7NIDEKxodC+Fot4IiwKbwog38tDfLm/xdWHed3oul98
	yLh7pkHUfOh/HDl9krivSck0yo/NFw==
X-Google-Smtp-Source: ADKCNb6zQ0NU6gxiEJIgTy4YlFLzsfwQGAMmXIhBUB3Z9FfIFKE/cu3Ofn2GXiZFAiyoVgF2gihng5jYCk08gGlLQXg=
X-Received: by 10.202.171.147 with SMTP id u141mr2727557oie.312.1504710827212; 
	Wed, 06 Sep 2017 08:13:47 -0700 (PDT)
MIME-Version: 1.0
References: <20170905191100.sx4czyfcck6p4m6m@bivouac.eciton.net>
	<CAEaD8JNU7ZbizKWVLOyRnFDeRydmUzptQJ83RUtoU92fPZkH_g@mail.gmail.com>
	<20170906134320.o3myylwodej2hieo@bivouac.eciton.net>
In-Reply-To: <20170906134320.o3myylwodej2hieo@bivouac.eciton.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 06 Sep 2017 15:13:36 +0000
Message-ID: <CAEaD8JOq02tpnD454fcL65M7DS+iQLkJDDbpRwUdwZTiguvo3g@mail.gmail.com>
Subject: Re: master broken?
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="001a113cc3625886c4055886caf5"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::233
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
X-List-Received-Date: Wed, 06 Sep 2017 15:13:55 -0000

--001a113cc3625886c4055886caf5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Sep 6, 2017, 15:43 Leif Lindholm <leif.lindholm@linaro.org> wrote:

> This seems to have fixed the "bios" build.
> But the efi variant (--with-efi) still breaks with
>
I tried x86_64-efi and it seems to work. And --with-efi doesn't seem to be
one of our options. Which exact platform fails?

>
> loader/multiboot.c: In function =E2=80=98efi_boot=E2=80=99:
> loader/multiboot.c:142:47: error: =E2=80=98MULTIBOOT2_EFI_INITIAL_STATE=
=E2=80=99
> undeclared (first use in this function)
>     struct grub_relocator_efi_state state_efi =3D
> MULTIBOOT2_EFI_INITIAL_STATE;
>
> ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
> loader/multiboot.c:142:47: note: each undeclared identifier is reported
> only once for each function it appears in
> loader/multiboot.c:146:44: error: =E2=80=98grub_multiboot_payload_eip=E2=
=80=99 undeclared
> (first use in this function)
>     state_efi.MULTIBOOT_EFI_ENTRY_REGISTER =3D grub_multiboot_payload_eip=
;
>
>
> ^~~~~~~~~~~~~~~~~~~~~~~~~~
>
> /
>     Leif
>
> On Tue, Sep 05, 2017 at 07:11:32PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > Repairing
> >
> > On Tue, Sep 5, 2017, 21:11 Leif Lindholm <leif.lindholm@linaro.org>
> wrote:
> >
> > > Hi,
> > >
> > > Preparing a new prerequisite set for the ARM* EFI changes, I find
> > > myself to test build any of the x86 targets after
> > >
> > > 21e4a6fa0 multiboot: disentangle multiboot and multiboot2
> > >
> > > Build fails with
> > > loader/multiboot_mbi2.c:25:29: fatal error: grub/multiboot2.h: No suc=
h
> > > file or directory  #include <grub/multiboot2.h>
> > >
> > > For now, I will submit the set rebased to the commit before that.
> > >
> > > /
> > >     Leif
> > >
>

--001a113cc3625886c4055886caf5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, Sep 6, 2017, 15=
:43 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif.lind=
holm@linaro.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">This=
 seems to have fixed the &quot;bios&quot; build.<br>
But the efi variant (--with-efi) still breaks with<br></blockquote></div><d=
iv>I tried x86_64-efi and it seems to work. And --with-efi doesn&#39;t seem=
 to be one of our options. Which exact platform fails?</div><div class=3D"g=
mail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex">
<br>
loader/multiboot.c: In function =E2=80=98efi_boot=E2=80=99:<br>
loader/multiboot.c:142:47: error: =E2=80=98MULTIBOOT2_EFI_INITIAL_STATE=E2=
=80=99 undeclared (first use in this function)<br>
=C2=A0 =C2=A0 struct grub_relocator_efi_state state_efi =3D MULTIBOOT2_EFI_=
INITIAL_STATE;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~<br>
loader/multiboot.c:142:47: note: each undeclared identifier is reported onl=
y once for each function it appears in<br>
loader/multiboot.c:146:44: error: =E2=80=98grub_multiboot_payload_eip=E2=80=
=99 undeclared (first use in this function)<br>
=C2=A0 =C2=A0 state_efi.MULTIBOOT_EFI_ENTRY_REGISTER =3D grub_multiboot_pay=
load_eip;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 ^~~~~~~~~~~~~~~~~~~~~~~~~~<br>
<br>
/<br>
=C2=A0 =C2=A0 Leif<br>
<br>
On Tue, Sep 05, 2017 at 07:11:32PM +0000, Vladimir &#39;phcoder&#39; Serbin=
enko wrote:<br>
&gt; Repairing<br>
&gt;<br>
&gt; On Tue, Sep 5, 2017, 21:11 Leif Lindholm &lt;<a href=3D"mailto:leif.li=
ndholm@linaro.org" target=3D"_blank">leif.lindholm@linaro.org</a>&gt; wrote=
:<br>
&gt;<br>
&gt; &gt; Hi,<br>
&gt; &gt;<br>
&gt; &gt; Preparing a new prerequisite set for the ARM* EFI changes, I find=
<br>
&gt; &gt; myself to test build any of the x86 targets after<br>
&gt; &gt;<br>
&gt; &gt; 21e4a6fa0 multiboot: disentangle multiboot and multiboot2<br>
&gt; &gt;<br>
&gt; &gt; Build fails with<br>
&gt; &gt; loader/multiboot_mbi2.c:25:29: fatal error: grub/multiboot2.h: No=
 such<br>
&gt; &gt; file or directory=C2=A0 #include &lt;grub/multiboot2.h&gt;<br>
&gt; &gt;<br>
&gt; &gt; For now, I will submit the set rebased to the commit before that.=
<br>
&gt; &gt;<br>
&gt; &gt; /<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0Leif<br>
&gt; &gt;<br>
</blockquote></div>

--001a113cc3625886c4055886caf5--

