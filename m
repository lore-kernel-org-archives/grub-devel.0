Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VekP9-0006xk-Cd
	for mharc-grub-devel@gnu.org; Fri, 08 Nov 2013 06:39:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33794)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ascanio.alba7@gmail.com>) id 1VekP6-0006vP-TJ
	for grub-devel@gnu.org; Fri, 08 Nov 2013 06:39:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ascanio.alba7@gmail.com>) id 1VekP2-0002e9-29
	for grub-devel@gnu.org; Fri, 08 Nov 2013 06:39:08 -0500
Received: from mail-vc0-x235.google.com ([2607:f8b0:400c:c03::235]:51244)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ascanio.alba7@gmail.com>) id 1VekP1-0002dB-SQ
	for grub-devel@gnu.org; Fri, 08 Nov 2013 06:39:03 -0500
Received: by mail-vc0-f181.google.com with SMTP id ij19so1302196vcb.12
	for <grub-devel@gnu.org>; Fri, 08 Nov 2013 03:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=+9XuwlYBiuFiI2Zc4bJEnZfWDWlzWyUqMzAB9owxMaU=;
	b=m4kZXuPc64Uunvgt5KPhX3xrB734QAnp3H3O1QsnQlXO8JpkMTDUI5pGTLxjm/DLEW
	+bP7xch7AhajOPsZWakx5sekl0LGyYoQ6uYI06adL/v4YI63CDbV215TR9qorRA/BriD
	sPpRJPRgVJK8fYdJqeYo/UqvQPMxl4sDxDNtJ+S9OM6ydJATueCI0PYG5l1XGvbVGNTI
	gyzm6ELkv57wcPPkTmvvMP6tOxS3uTC3+YpI8zJOgC3QXVVlXZIsOODsaC3jxxP/+LLm
	JPq577IiODywjiRjLzeajlHPCtQoE7NcCpkWNWZVutNmlLUoFmn1DHsBC9EmnNFOWmOF
	yDWw==
MIME-Version: 1.0
X-Received: by 10.58.161.231 with SMTP id xv7mr11579100veb.2.1383910742725;
	Fri, 08 Nov 2013 03:39:02 -0800 (PST)
Received: by 10.58.191.1 with HTTP; Fri, 8 Nov 2013 03:39:02 -0800 (PST)
In-Reply-To: <20131107215538.73da30b2@opensuse.site>
References: <CADkWibd9Ow+oL3SxDUBeTjWkj4m3j6K_1EvhvYNV=svZOk2PNg@mail.gmail.com>
	<20131107215538.73da30b2@opensuse.site>
Date: Fri, 8 Nov 2013 19:39:02 +0800
Message-ID: <CADkWibe+yt9LALzDMuFdAWUUAaH+AR+mCenvChiXWtiFMaNwHA@mail.gmail.com>
Subject: Re: UEFI/PXE: couldn't send network packet
From: Anthony Alba <ascanio.alba7@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b677472389da304eaa8d4fb
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::235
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
X-List-Received-Date: Fri, 08 Nov 2013 11:39:10 -0000

--047d7b677472389da304eaa8d4fb
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Yes: DHCP autoconfiguration works but it looks odd: after UEFI, the IP
information is attached to efinet5. If I want to use bootp to try
autoconfiguration, it only works on efinet4.
efinet5 / efinet4 both refer to the same Broadcom NIC, one for LAN, and the
other for iSCSI.
The mac addresses are the same but should actually differ by 1 (as seen in
the BIOS).




On Fri, Nov 8, 2013 at 1:55 AM, Andrey Borzenkov <arvidjaar@gmail.com>wrote=
:

> =D0=92 Wed, 6 Nov 2013 14:00:24 +0800
> Anthony Alba <ascanio.alba7@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > Hi,
> >
> > I have hit a Dell UEFI BIOS (PowerEdge R720 with
> > Broadcom LAN-on-motherboard 2 x 10GbE 2 x 1GbE) which
> > loads GRUB by PXE but GRUB itself hits "error: couldn't send network
> > packet" and cannot download grub.cfg.
> >
>
> Does autoconfiguration by DHCP succeed?
>
> > GRUB shows 8(!) efinet cards; there are four physical NICs,
> > each with 2 mac addresses (one for LAN, one for iSCSI offload).
> > This is  a Broadcom BCM57800.
> >
> > However efinet0 efinet1 are given the same mac address
> > similarly for efinet2, efinet3 etc etc instead, the mac addresses shoul=
d
> > differ by 1.
> >
> > The box boots fine with grub-legacy, and an older BIOS/NIC firmware (in
> > fact that is how I got it to install). After the BIOS/NIC firmware
> upgrade
> > the problems started.
> >
> > net_ls_addrs, net_ls_cards net_ls_routes don't look suspicious (except
> for
> > the duplicate mac addresses).
> >
> > Anthony
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b677472389da304eaa8d4fb
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Yes: DHCP autoconfiguration works but it looks odd: after =
UEFI, the IP information is attached to efinet5. If I want to use bootp to =
try autoconfiguration, it only works on efinet4.<div>efinet5 / efinet4 both=
 refer to the same Broadcom NIC, one for LAN, and the other for iSCSI.</div=
>
<div>The mac addresses are the same but should actually differ by 1 (as see=
n in the BIOS).</div><div><br></div><div><br></div></div><div class=3D"gmai=
l_extra"><br><br><div class=3D"gmail_quote">On Fri, Nov 8, 2013 at 1:55 AM,=
 Andrey Borzenkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.c=
om" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">=D0=92 Wed, 6 Nov 2013 14:00:24 +0800<br>
Anthony Alba &lt;<a href=3D"mailto:ascanio.alba7@gmail.com">ascanio.alba7@g=
mail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<div class=3D"im"><br>
&gt; Hi,<br>
&gt;<br>
&gt; I have hit a Dell UEFI BIOS (PowerEdge R720 with<br>
&gt; Broadcom LAN-on-motherboard 2 x 10GbE 2 x 1GbE) which<br>
&gt; loads GRUB by PXE but GRUB itself hits &quot;error: couldn&#39;t send =
network<br>
&gt; packet&quot; and cannot download grub.cfg.<br>
&gt;<br>
<br>
</div>Does autoconfiguration by DHCP succeed?<br>
<div class=3D"im"><br>
&gt; GRUB shows 8(!) efinet cards; there are four physical NICs,<br>
&gt; each with 2 mac addresses (one for LAN, one for iSCSI offload).<br>
&gt; This is =C2=A0a Broadcom BCM57800.<br>
&gt;<br>
&gt; However efinet0 efinet1 are given the same mac address<br>
&gt; similarly for efinet2, efinet3 etc etc instead, the mac addresses shou=
ld<br>
&gt; differ by 1.<br>
&gt;<br>
&gt; The box boots fine with grub-legacy, and an older BIOS/NIC firmware (i=
n<br>
&gt; fact that is how I got it to install). After the BIOS/NIC firmware upg=
rade<br>
&gt; the problems started.<br>
&gt;<br>
&gt; net_ls_addrs, net_ls_cards net_ls_routes don&#39;t look suspicious (ex=
cept for<br>
&gt; the duplicate mac addresses).<br>
&gt;<br>
&gt; Anthony<br>
<br>
<br>
</div>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br></div>

--047d7b677472389da304eaa8d4fb--

