Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZnDu1-0001xs-J8
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2015 18:55:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55430)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <abranches@gmail.com>) id 1ZnDty-0001v0-Je
	for grub-devel@gnu.org; Fri, 16 Oct 2015 18:55:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <abranches@gmail.com>) id 1ZnDtx-00041Q-63
	for grub-devel@gnu.org; Fri, 16 Oct 2015 18:55:06 -0400
Received: from mail-ig0-x22e.google.com ([2607:f8b0:4001:c05::22e]:32972)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <abranches@gmail.com>) id 1ZnDtx-0003sp-0y
	for grub-devel@gnu.org; Fri, 16 Oct 2015 18:55:05 -0400
Received: by igbkq10 with SMTP id kq10so23556333igb.0
	for <grub-devel@gnu.org>; Fri, 16 Oct 2015 15:55:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:content-type; bh=LJKZaP3cNEBslIpKJ2b8I8sNrJ6+Cd+pYKBFgGeH17U=;
	b=Gi75hz4GwzQo/So78dnxnUG+5SbDYHtz5L6vpA5qBxEV/zteqw60igad8YbP0JuRYq
	gmlSIBIwoi/MfGDFDcePnL+jrHLOoL08vscsOk6GNVP+s8OCEWIrRWO+2NVCdiZRJXWM
	2oRLXCCtp6M4XwfwhkVtHyqje5olHK/O+D7nXPzUWXu+cFQLXl7HS+21qmiR77amRE9l
	W9c5JELBQ26qVPGjalSqhmvnd8XvQfAGmkL3HWoBVs/0o6qGWLOi8raXuAHM+YNDst23
	lnzgDK6BJHY3dl2JTAmLB/LnnGdO/mY9i3k7BLmcszXpN3/zjdYAGKMXyRlU4n6FJcxq
	IhJg==
X-Received: by 10.50.43.225 with SMTP id z1mr8112189igl.19.1445036101072; Fri,
	16 Oct 2015 15:55:01 -0700 (PDT)
MIME-Version: 1.0
References: <2DCC166D4F5C8443941662E1E67FD5C178724950@LEICESTER.internal.datapath.co.uk>
In-Reply-To: <2DCC166D4F5C8443941662E1E67FD5C178724950@LEICESTER.internal.datapath.co.uk>
From: Manoel Rebelo Abranches <abranches@gmail.com>
Date: Fri, 16 Oct 2015 22:54:51 +0000
Message-ID: <CABUX+5up_BEC-e9iYay3qa4K+boMvzK=DZUnsvO41nCtfp4ZQw@mail.gmail.com>
Subject: Re: disk/device enumeration within grub
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e010d8dd67dfdb1052240af2e
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c05::22e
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
X-List-Received-Date: Fri, 16 Oct 2015 22:55:08 -0000

--089e010d8dd67dfdb1052240af2e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

As stated in documentation
http://www.gnu.org/software/grub/manual/grub.html#Multi_002dboot-manual-con=
fig
and
hilighted below, you should use UUID instead of the  hdx.

Argument to search after =E2=80=93label is FS LABEL. You can also use UUIDs=
 with
=E2=80=93fs-uuid UUID instead of =E2=80=93label LABEL. You could also use d=
irect
root=3Dhd0,msdosX but this is not recommended due to device name instabilit=
y.

Regards,
Manoel R. Abranches

On Fri, Oct 16, 2015 at 11:00 AM Stuart Weaver <Stuart.Weaver@datapath.co.u=
k>
wrote:

> Hi all,
>
>
>
> My current setup is a device that has eMMC and occasionally a USB both
> with GRUB installed on them via Yocto. All are EFI on an x64 system.
>
>
>
> 1.       When the USB is disconnected the device boots into the eMMC
>
> 2.       When the USB is connected and chosen via the BIOS, the device
> boots into the USB
>
> 3.       When the USB is connected and eMMC is chosen via the BIOS, GRUB
> is loaded from the eMMC (checked by deleting the bootx64.efi file on USB)
> but chooses the USB grub.cfg file and hence boots into USB
>
> 4.       When USB boot is disabled in BIOS it will load GRUB from eMMC
> (checked by deleting the bootx64.efi file on USB) but chooses the USB
> grub.cfg file and hence boots into USB
>
>
>
> When I go to the grub commandline I can see that:
>
>
>
> 1.       When USB is disconnected, eMMC appears as (hd0)
>
> 2.       When USB is connected, USB appears as (hd0) and eMMC appears as
> (hd1)
>
>
>
> I=E2=80=99ve tried trawling the internet and documentation but can=E2=80=
=99t seem to find
> anything detailing how grub enumerates devices. Obviously I would like gr=
ub
> to look for the grub.cfg file from the device it booted from but can=E2=
=80=99t seem
> to find a solution at the moment!
>
>
>
> Could someone detail/point to the process of how grub does the enumeratio=
n
> (is the information passed through from the BIOS?) and whether USB bootin=
g
> can be blocked for the grub that is on the eMMC?
>
>
>
> Best Regards,
>
> Stuart
>
> ______________________________________________________________________
> This email has been scanned by the Symantec Email Security.cloud service.
> For more information please visit http://www.symanteccloud.com
> ______________________________________________________________________
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e010d8dd67dfdb1052240af2e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><font color=3D"#000000" face=3D"Times" size=3D"3"><sp=
an style=3D"line-height:normal">As stated in documentation=C2=A0<a href=3D"=
http://www.gnu.org/software/grub/manual/grub.html#Multi_002dboot-manual-con=
fig">http://www.gnu.org/software/grub/manual/grub.html#Multi_002dboot-manua=
l-config</a>=C2=A0and hilighted below, you should use UUID instead of the =
=C2=A0hdx.</span></font></div><div><font color=3D"#000000" face=3D"Times" s=
ize=3D"3"><span style=3D"line-height:normal"><br></span></font></div>Argume=
nt to search after =E2=80=93label is FS LABEL. You can also use UUIDs with =
=E2=80=93fs-uuid UUID instead of =E2=80=93label LABEL. You could also use d=
irect root=3Dhd0,msdosX but this is not recommended due to device name inst=
ability.<div><br></div><div>Regards,</div><div>Manoel R. Abranches</div></d=
iv><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Fri, Oct 16, 2015 at =
11:00 AM Stuart Weaver &lt;<a href=3D"mailto:Stuart.Weaver@datapath.co.uk">=
Stuart.Weaver@datapath.co.uk</a>&gt; wrote:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">





<div lang=3D"EN-GB" link=3D"#0563C1" vlink=3D"#954F72">
<div>
<p class=3D"MsoNormal">Hi all,<u></u><u></u></p>
<p class=3D"MsoNormal"><u></u>=C2=A0<u></u></p>
<p class=3D"MsoNormal">My current setup is a device that has eMMC and occas=
ionally a USB both with GRUB installed on them via Yocto. All are EFI on an=
 x64 system.<u></u><u></u></p>
<p class=3D"MsoNormal"><u></u>=C2=A0<u></u></p>
<p><u></u><span>1.<span style=3D"font:7.0pt &quot;Times New Roman&quot;">=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
</span></span><u></u>When the USB is disconnected the device boots into the=
 eMMC<u></u><u></u></p>
<p><u></u><span>2.<span style=3D"font:7.0pt &quot;Times New Roman&quot;">=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
</span></span><u></u>When the USB is connected and chosen via the BIOS, the=
 device boots into the USB<u></u><u></u></p>
<p><u></u><span>3.<span style=3D"font:7.0pt &quot;Times New Roman&quot;">=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
</span></span><u></u>When the USB is connected and eMMC is chosen via the B=
IOS, GRUB is loaded from the eMMC (checked by deleting the bootx64.efi file=
 on USB) but chooses the USB grub.cfg file and hence boots into USB<u></u><=
u></u></p>
<p><u></u><span>4.<span style=3D"font:7.0pt &quot;Times New Roman&quot;">=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
</span></span><u></u>When USB boot is disabled in BIOS it will load GRUB fr=
om eMMC (checked by deleting the bootx64.efi file on USB) but chooses the U=
SB grub.cfg file and hence boots into USB<u></u><u></u></p>
<p class=3D"MsoNormal"><u></u>=C2=A0<u></u></p>
<p class=3D"MsoNormal">When I go to the grub commandline I can see that:<u>=
</u><u></u></p>
<p class=3D"MsoNormal"><u></u>=C2=A0<u></u></p>
<p style=3D"margin-left:54.0pt">
<u></u><span>1.<span style=3D"font:7.0pt &quot;Times New Roman&quot;">=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
</span></span><u></u>When USB is disconnected, eMMC appears as (hd0)<u></u>=
<u></u></p>
<p style=3D"margin-left:54.0pt">
<u></u><span>2.<span style=3D"font:7.0pt &quot;Times New Roman&quot;">=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
</span></span><u></u>When USB is connected, USB appears as (hd0) and eMMC a=
ppears as (hd1)<u></u><u></u></p>
<p class=3D"MsoNormal"><u></u>=C2=A0<u></u></p>
<p class=3D"MsoNormal">I=E2=80=99ve tried trawling the internet and documen=
tation but can=E2=80=99t seem to find anything detailing how grub enumerate=
s devices. Obviously I would like grub to look for the grub.cfg file from t=
he device it booted from but can=E2=80=99t seem to find a
 solution at the moment!<u></u><u></u></p>
<p class=3D"MsoNormal"><u></u>=C2=A0<u></u></p>
<p class=3D"MsoNormal">Could someone detail/point to the process of how gru=
b does the enumeration (is the information passed through from the BIOS?) a=
nd whether USB booting can be blocked for the grub that is on the eMMC?
<u></u><u></u></p>
<p class=3D"MsoNormal"><u></u>=C2=A0<u></u></p>
<p class=3D"MsoNormal">Best Regards,<u></u><u></u></p>
<p class=3D"MsoNormal">Stuart<u></u><u></u></p>
</div>
<br clear=3D"both">
______________________________________________________________________<br>
This email has been scanned by the Symantec Email Security.cloud service.<b=
r>
For more information please visit <a href=3D"http://www.symanteccloud.com" =
target=3D"_blank">http://www.symanteccloud.com</a><br>
______________________________________________________________________<br>
</div>

_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--089e010d8dd67dfdb1052240af2e--

