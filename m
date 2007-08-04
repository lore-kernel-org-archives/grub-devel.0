Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IHO9c-0007e2-Tb
	for mharc-grub-devel@gnu.org; Sat, 04 Aug 2007 14:15:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IHO9b-0007dj-8I
	for grub-devel@gnu.org; Sat, 04 Aug 2007 14:15:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IHO9X-0007d9-Gk
	for grub-devel@gnu.org; Sat, 04 Aug 2007 14:15:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IHO9X-0007d5-Dm
	for grub-devel@gnu.org; Sat, 04 Aug 2007 14:15:03 -0400
Received: from h81172195114.kund.kommunicera.umea.se ([81.172.195.114]
	helo=micha.ume.nu) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <zorry@ume.nu>) id 1IHO9Q-0005Xl-2Y
	for grub-devel@gnu.org; Sat, 04 Aug 2007 14:14:57 -0400
Received: from localhost (micha.ume.nu [127.0.0.1])
	by micha.ume.nu (Postfix) with ESMTP id 9AD1914204
	for <grub-devel@gnu.org>; Sat,  4 Aug 2007 20:31:36 +0200 (CEST)
X-Virus-Scanned: amavisd-new at ume.nu
Received: from micha.ume.nu ([127.0.0.1])
	by localhost (micha.ume.nu [127.0.0.1]) (amavisd-new, port 10024)
	with LMTP id 18-RxbDspZHV for <grub-devel@gnu.org>;
	Sat,  4 Aug 2007 20:31:30 +0200 (CEST)
Received: from MediaDator (h81172195069.kund.kommunicera.umea.se
	[81.172.195.69]) by micha.ume.nu (Postfix) with ESMTP id A87A1141E7
	for <grub-devel@gnu.org>; Sat,  4 Aug 2007 20:31:30 +0200 (CEST)
Message-ID: <D2366BA2D3A049EBBAA1F1BAC17891E6@MediaDator>
From: "Magnus Granberg" <zorry@ume.nu>
To: <grub-devel@gnu.org>
Date: Sat, 4 Aug 2007 20:13:21 +0200
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_000B_01C7D6D3.E75F8970"
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Windows Mail 6.0.6000.16480
X-MimeOLE: Produced By Microsoft MimeOLE V6.0.6000.16480
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: grub-setup Segmentation fault
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 04 Aug 2007 18:15:07 -0000

This is a multi-part message in MIME format.

------=_NextPart_000_000B_01C7D6D3.E75F8970
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

>>    boot_file=3D<value optimized out>, core_file=3D0x805cb2a =
"core.img",=20
>> root=3D0x8067050 "vg-boot", dest=3D0x0, must_embed=3D1)
>>    at util/i386/pc/grub-setup.c:223
>> #2  0x0804a0bc in main (argc=3DCannot access memory at address 0xb
>> ) at util/i386/pc/grub-setup.c:733
>> (gdb)
>
>Could you try the attached patch?
>
>--=20
>Robert Millan
>
It did't fix the Segmentation fault :(

/Magnus
------=_NextPart_000_000B_01C7D6D3.E75F8970
Content-Type: text/html;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD>
<META http-equiv=3DContent-Type content=3D"text/html; =
charset=3Diso-8859-1">
<META content=3D"MSHTML 6.00.6000.16481" name=3DGENERATOR>
<STYLE></STYLE>
</HEAD>
<BODY bgColor=3D#ffffff>
<DIV><FONT face=3DArial size=3D2><FONT face=3D"Times New Roman"=20
size=3D3>&gt;&gt;&nbsp;&nbsp;&nbsp; boot_file=3D&lt;value optimized =
out&gt;,=20
core_file=3D0x805cb2a "core.img", <BR>&gt;&gt; root=3D0x8067050 =
"vg-boot", dest=3D0x0,=20
must_embed=3D1)<BR>&gt;&gt;&nbsp;&nbsp;&nbsp; at=20
util/i386/pc/grub-setup.c:223<BR>&gt;&gt; #2&nbsp; 0x0804a0bc in main=20
(argc=3DCannot access memory at address 0xb<BR>&gt;&gt; ) at=20
util/i386/pc/grub-setup.c:733<BR>&gt;&gt; (gdb)<BR><FONT face=3DArial=20
size=3D2>&gt;</FONT><BR>&gt;Could you try the attached patch?<BR><FONT =
face=3DArial=20
size=3D2>&gt;</FONT><BR>&gt;-- <BR>&gt;Robert =
Millan</FONT><BR>&gt;</FONT></DIV>
<DIV><FONT face=3DArial size=3D2>It&nbsp;did't fix the Segmentation =
fault=20
:(</FONT></DIV>
<DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT face=3DArial size=3D2>/Magnus</FONT></DIV></BODY></HTML>

------=_NextPart_000_000B_01C7D6D3.E75F8970--



