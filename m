Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RVIh7-0002eZ-6L
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2011 03:05:37 -0500
Received: from eggs.gnu.org ([140.186.70.92]:49912)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RVIh2-0002bW-HV
	for grub-devel@gnu.org; Tue, 29 Nov 2011 03:05:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RVIgy-0005Ni-1f
	for grub-devel@gnu.org; Tue, 29 Nov 2011 03:05:32 -0500
Received: from rcsinet15.oracle.com ([148.87.113.117]:34203)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RVIgx-0005N1-Pp
	for grub-devel@gnu.org; Tue, 29 Nov 2011 03:05:28 -0500
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	pAT85PKS025486
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 29 Nov 2011 08:05:26 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	pAT85OoK029891
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 29 Nov 2011 08:05:25 GMT
Received: from abhmt113.oracle.com (abhmt113.oracle.com [141.146.116.65])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	pAT85J7W012841
	for <grub-devel@gnu.org>; Tue, 29 Nov 2011 02:05:19 -0600
Received: from [192.168.2.13] (/98.210.248.164)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 29 Nov 2011 00:05:19 -0800
Subject: Re: [PATCH, RFC, RFT] Mactel integration
References: <4ED38BC0.6090100@gmail.com> <4ED409C8.1000307@gmail.com>
	<36DA8C1F-F042-48E9-A552-3B1C076306DA@oracle.com>
	<CAMPnHXygSyM=JuOgreKX-B33LM49S+KirM018h83mYeotJUNkw@mail.gmail.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: multipart/alternative;
	boundary=Apple-Mail-FC02070A-8A7E-4DA7-8C2E-D8897CBEA6E7
X-Mailer: iPhone Mail (9A405)
In-Reply-To: <CAMPnHXygSyM=JuOgreKX-B33LM49S+KirM018h83mYeotJUNkw@mail.gmail.com>
Message-Id: <5334DDAD-9B13-4909-B68E-5DEF68E82A9B@oracle.com>
Date: Tue, 29 Nov 2011 00:05:17 -0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (1.0)
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-CT-RefId: str=0001.0A090203.4ED49246.00D4,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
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
X-List-Received-Date: Tue, 29 Nov 2011 08:05:34 -0000


--Apple-Mail-FC02070A-8A7E-4DA7-8C2E-D8897CBEA6E7
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

Hi,

 I do think it's important to support installation of the efi boot applicati=
on in one place but modules (prefix)  in another.  That scenario makes sense=
, at least, for oses that store the prefix on redundant file systems/abstrac=
tions.

  --S

On Nov 28, 2011, at 11:25 PM, Keshav P R <the.ridikulus.rat@gmail.com> wrote=
:

> On Tue, Nov 29, 2011 at 12:04, Seth Goldberg <seth.goldberg@oracle.com> wr=
ote:
>=20
> On Nov 28, 2011, at 2:23 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko wr=
ote:
>=20
> > On 28.11.2011 14:25, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> >> Hello all. Based on the information from http://mjg59.dreamwidth.org/74=
68.html I intend to add support for such install. It requires a small HFS+ v=
olume mounted at /boot/mactel. I also simplify handling of EFI directories b=
y adding explicit option to specify it and removing some "compatibility" klu=
dges (they don't make anything compatible with anything since "old behaviour=
" was mostly not to install at all) which made the code in question difficul=
t to maintain. Patch attached and branch "mactel" pushed.
> > Now attached the right patch.
> >> I've tested only as far as to see the appropriate directory structure i=
n place. Can anybody test it on real mac?
> >>
> >
>=20
>  The only thing I'd suggest, after some more thought, is to remove --efi-d=
irectory and just use the install_device (the non-option arg given to grub-i=
nstall) as the EFI directory -- this is also most-consistent with the usage a=
 user might expect (IMHO).
>=20
> The --efi-directory option does same thing as --root-directory option for s=
pecifying mountpoint of UEFISYS partition. At first I thought grub-install n=
ow allows specifying the EXACT directory where all the files aka grub.efi , *=
.mod and grub.cfg should exist.
>=20
> =46rom my understanding of how grub-install works, if I specify
>=20
> --efi-directory=3D/boot/efi --bootloader-id=3Dgrub2=20
>=20
> grubx64.efi is installed at /boot/efi/efi/grub2/grubx64.efi ,  but the mod=
ules are located at /boot/grub (which is $grubdir aka prefix set in grubx64.=
efi/core.efi). But this again creates confusion for some users who have to f=
ind out the "actual" prefix dir in case he/she wants to modify grub.cfg and g=
rubenv in that dir. The only way to force grub-install to install "everythin=
g" in /boot/efi/efi/grub/ is to use
>=20
> --efi-directory=3D/boot/efi --boot-directory=3D/boot/efi/efi --bootloader-=
id=3Dgrub
>=20
> Even if I use
>=20
> --efi-directory=3D/boot/efi --boot-directory=3D/boot/efi/efi --bootloader-=
id=3Dgrub2
>=20
> I get /boot/efi/efi/grub/{core.efi,*.mod} and /boot/efi/efi/grub2/grubx64.=
efi . Is there any option to specify to exact dir (both for grub-install and=
 grub-mkconfig and other related scripts which use --boot-dir and --root-dir=
)?
>=20
> I don't know whether it is okay to compare grub2 with syslinux, but extlin=
ux provides --install option to specify the directory where ALL syslinux rel=
ated files are present, no --root-dir , --boot-dir , --bootloader-id confusi=
on. I want all files under one dir (/boot/efi/efi/grub2, not referencing to /=
boot/grub or /boot/efi/efi/grub). Thanks in advance.
>=20
> Regards.
>=20
> Keshav
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--Apple-Mail-FC02070A-8A7E-4DA7-8C2E-D8897CBEA6E7
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head></head><body bgcolor=3D"#FFFFFF"><div>Hi,</div><div><br></div><d=
iv>&nbsp;I do think it's important to support installation of the efi boot a=
pplication in one place but modules (prefix) &nbsp;in another. &nbsp;That sc=
enario makes sense, at least, for oses that store the prefix on redundant fi=
le systems/abstractions.</div><div><br></div><div>&nbsp; --S</div><div><br>O=
n Nov 28, 2011, at 11:25 PM, Keshav P R &lt;<a href=3D"mailto:the.ridikulus.=
rat@gmail.com">the.ridikulus.rat@gmail.com</a>&gt; wrote:<br><br></div><div>=
</div><blockquote type=3D"cite"><div><div class=3D"gmail_quote">On Tue, Nov 2=
9, 2011 at 12:04, Seth Goldberg <span dir=3D"ltr">&lt;<a href=3D"mailto:seth=
.goldberg@oracle.com">seth.goldberg@oracle.com</a>&gt;</span> wrote:<br><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex;">

<div class=3D"im"><br>
On Nov 28, 2011, at 2:23 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrot=
e:<br>
<br>
</div><div><div class=3D"h5">&gt; On 28.11.2011 14:25, Vladimir '=CF=86-code=
r/phcoder' Serbinenko wrote:<br>
&gt;&gt; Hello all. Based on the information from <a href=3D"http://mjg59.dr=
eamwidth.org/7468.html" target=3D"_blank">http://mjg59.dreamwidth.org/7468.h=
tml</a> I intend to add support for such install. It requires a small HFS+ v=
olume mounted at /boot/mactel. I also simplify handling of EFI directories b=
y adding explicit option to specify it and removing some "compatibility" klu=
dges (they don't make anything compatible with anything since "old behaviour=
" was mostly not to install at all) which made the code in question difficul=
t to maintain. Patch attached and branch "mactel" pushed.<br>


&gt; Now attached the right patch.<br>
&gt;&gt; I've tested only as far as to see the appropriate directory structu=
re in place. Can anybody test it on real mac?<br>
&gt;&gt;<br>
&gt;<br>
<br>
</div></div> &nbsp;The only thing I'd suggest, after some more thought, is t=
o remove --efi-directory and just use the install_device (the non-option arg=
 given to grub-install) as the EFI directory -- this is also most-consistent=
 with the usage a user might expect (IMHO).<br>


<span class=3D"HOEnZb"><font color=3D"#888888"></font></span></blockquote><d=
iv><br>The --efi-directory option does same thing as --root-directory option=
 for specifying mountpoint of UEFISYS partition. At first I thought grub-ins=
tall now allows specifying the EXACT directory where all the files aka grub.=
efi , *.mod and grub.cfg should exist.<br>

<br>=46rom my understanding of how grub-install works, if I specify<br><br>-=
-efi-directory=3D/boot/efi --bootloader-id=3Dgrub2 <br><br>grubx64.efi is in=
stalled at /boot/efi/efi/grub2/grubx64.efi ,&nbsp; but the modules are locat=
ed at /boot/grub (which is $grubdir aka prefix set in grubx64.efi/core.efi).=
 But this again creates confusion for some users who have to find out the "a=
ctual" prefix dir in case he/she wants to modify grub.cfg and grubenv in tha=
t dir. The only way to force grub-install to install "everything" in /boot/e=
fi/efi/grub/ is to use<br>

<br>--efi-directory=3D/boot/efi --boot-directory=3D/boot/efi/efi --bootloade=
r-id=3Dgrub<br><br>Even if I use<br><br>--efi-directory=3D/boot/efi --boot-d=
irectory=3D/boot/efi/efi --bootloader-id=3Dgrub2<br><br>I get /boot/efi/efi/=
grub/{core.efi,*.mod} and /boot/efi/efi/grub2/grubx64.efi . Is there any opt=
ion to specify to exact dir (both for grub-install and grub-mkconfig and oth=
er related scripts which use --boot-dir and --root-dir)?<br>

<br>I don't know whether it is okay to compare grub2 with syslinux, but extl=
inux provides --install option to specify the directory where ALL syslinux r=
elated files are present, no --root-dir , --boot-dir , --bootloader-id confu=
sion. I want all files under one dir (/boot/efi/efi/grub2, not referencing t=
o /boot/grub or /boot/efi/efi/grub). Thanks in advance.<br>

<br>Regards.<br><br>Keshav<br>
<br></div></div><br>
</div></blockquote><blockquote type=3D"cite"><div><span>____________________=
___________________________</span><br><span>Grub-devel mailing list</span><b=
r><span><a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a></span><=
br><span><a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https=
://lists.gnu.org/mailman/listinfo/grub-devel</a></span><br></div></blockquot=
e></body></html>=

--Apple-Mail-FC02070A-8A7E-4DA7-8C2E-D8897CBEA6E7--

