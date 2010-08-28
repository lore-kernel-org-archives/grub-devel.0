Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OpFQD-00061Y-EZ
	for mharc-grub-devel@gnu.org; Sat, 28 Aug 2010 03:01:49 -0400
Received: from [140.186.70.92] (port=41495 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OpFQA-00061D-NG
	for grub-devel@gnu.org; Sat, 28 Aug 2010 03:01:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <metatechbe@gmail.com>) id 1OpFQ9-0000tq-GD
	for grub-devel@gnu.org; Sat, 28 Aug 2010 03:01:46 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:42583)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <metatechbe@gmail.com>) id 1OpFQ9-0000tg-Bf
	for grub-devel@gnu.org; Sat, 28 Aug 2010 03:01:45 -0400
Received: by iwn33 with SMTP id 33so4829977iwn.0
	for <grub-devel@gnu.org>; Sat, 28 Aug 2010 00:01:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=T79igN0sjL+SOpmcE+R6pQpmJEzZqYSDOM/bg8GnGOQ=;
	b=TTAZJV/Gr6kS51Id8FwfsurePgidDPTjT3D/kKuQCGlSM9jYN/S2/6sstEJuL7tjVK
	jrsVC+YFzHJAhBq6HH0eA43SWK1HKdxyImlOWSE9uFq6Zmyws10BU2dArTnnXRT1or9p
	GvEoCXMs8DhHJqAlQk/ygjtj1OzFZJ0j4Rlfg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=uXxtsXsd8wHWo2m3Ra4fVYRN5cAzkXIB5YqhUv3+AWbLP63CAMNHdMk5A75vu13m7+
	vSjdnyKB4jq2Z+B0J6v/J7rlL2DcI3K5uZ1ta+/c1a5hN7lKqE4EVh08+Sv1Glsrsszv
	xFsiOJTGe9EqRSGkj5OX4fADGF0otHplN0hEE=
Received: by 10.231.149.140 with SMTP id t12mr2345885ibv.100.1282978904160;
	Sat, 28 Aug 2010 00:01:44 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.231.169.198 with HTTP; Sat, 28 Aug 2010 00:01:14 -0700 (PDT)
In-Reply-To: <AANLkTikTsum38mO73ZgX8Cz0mSSSHHGHVJzJJ0ycthh3@mail.gmail.com>
References: <AANLkTikTsum38mO73ZgX8Cz0mSSSHHGHVJzJJ0ycthh3@mail.gmail.com>
From: meta tech <metatechbe@gmail.com>
Date: Sat, 28 Aug 2010 09:01:14 +0200
Message-ID: <AANLkTike6pc=e4=_T-Z8=HAcWrZTSJBTESCCzq5DHpAN@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=00504501416fd63984048edccd44
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub2 EFI 64-bit capable of loading 32-bit kernel ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 28 Aug 2010 07:01:48 -0000

--00504501416fd63984048edccd44
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

Hello,

I have a MacBook with a EFI 64-bit.
I would like to boot Ubuntu 10.04 32-bit from grub EFI 64-bit.
Is that possible ?

The boot freezes after the following output


ROM image is present
   [Linux-bzImage, setup=3D0x3400, size=3D0x3d56c0]
Video mode: 1440x900-32@0
Display Controller: 2:0.0
Device id: 64710de
MMIO(0): 0xe4000000
VMEM(1): 0xc0000000
MMIO(3): 0xe2000000
Frame buffer base : 0xc0030000
Video line length: 8192
   [Initrd, addr=3D0x3f7fff000, size=3D0x7f0349]


That might be a problem of the kernel, or a video problem (my investigation
are related here : http://ubuntuforums.org/showthread.php?t=3D1557326)

I added some "printf" in the "grub_linux_boot" function of the "efi/linux.c=
"
file but they are never reached.

Also, I tried to configure grub EFI 64-bit to chainload grub EFI 32-bit, bu=
t
I get the following error :

/EndEntire
filepath:/ACPI[=85]/File(\efi\grub32)/File(grub.efi)/EndEntire
error: cannot load image.

Press any key to continue




I tried to chainload grub EFI 64-bit to grub EFI 64-bit (itself), and that
works fine.

Are there any restrictions in loading 32-bit from 64-bit versions ?
I looked in the FAQ and in the source code of "efi/linux.c" but I do not se=
e
an answer.

Thanks in advance,

metatech

--00504501416fd63984048edccd44
Content-Type: text/html; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">Hello,<div><br></div><div>I have a MacBook with =
a EFI 64-bit.</div><div>I would like to boot Ubuntu 10.04 32-bit from grub =
EFI 64-bit.</div><div>Is that possible ?</div><div><br></div><div>The boot =
freezes after the following output</div>



<div><br></div><div><span style=3D"font-family:Verdana, Arial, Tahoma;font-=
size:12px"><pre dir=3D"ltr" style=3D"background-repeat:initial;background-c=
olor:rgb(255, 255, 255);color:rgb(0, 0, 0);margin-top:0px;margin-right:0px;=
margin-bottom:0px;margin-left:0px;padding-top:6px;padding-right:6px;padding=
-bottom:6px;padding-left:6px;border-top-width:1px;border-right-width:1px;bo=
rder-bottom-width:1px;border-left-width:1px;border-top-style:inset;border-r=
ight-style:inset;border-bottom-style:inset;border-left-style:inset;border-c=
olor:initial;width:640px;min-height:194px;text-align:left;overflow-x:auto;o=
verflow-y:auto">

ROM image is present
   [Linux-bzImage, setup=3D0x3400, size=3D0x3d56c0]
Video mode: 1440x900-32@0
Display Controller: 2:0.0
Device id: 64710de
MMIO(0): 0xe4000000
VMEM(1): 0xc0000000
MMIO(3): 0xe2000000
Frame buffer base : 0xc0030000
Video line length: 8192
   [Initrd, addr=3D0x3f7fff000, size=3D0x7f0349]</pre></span></div><div><br=
></div><div>That might be a problem of the kernel, or a video problem (my i=
nvestigation are related here :=A0<a href=3D"http://ubuntuforums.org/showth=
read.php?t=3D1557326" target=3D"_blank">http://ubuntuforums.org/showthread.=
php?t=3D1557326</a>)</div>


<div><br></div><div>I added some &quot;printf&quot; in the &quot;grub_linux=
_boot&quot; function of the &quot;efi/linux.c&quot; file but they are never=
 reached.</div><div><br></div><div>Also, I tried to configure grub EFI 64-b=
it to chainload grub EFI 32-bit, but I get the following error :=A0</div>


<div><br></div><div><span style=3D"font-family:Verdana, Arial, Tahoma;font-=
size:12px"><pre dir=3D"ltr" style=3D"background-repeat:initial;background-c=
olor:rgb(255, 255, 255);color:rgb(0, 0, 0);margin-top:0px;margin-right:0px;=
margin-bottom:0px;margin-left:0px;padding-top:6px;padding-right:6px;padding=
-bottom:6px;padding-left:6px;border-top-width:1px;border-right-width:1px;bo=
rder-bottom-width:1px;border-left-width:1px;border-top-style:inset;border-r=
ight-style:inset;border-bottom-style:inset;border-left-style:inset;border-c=
olor:initial;width:640px;min-height:194px;text-align:left;overflow-x:auto;o=
verflow-y:auto">

<span style=3D"font-family:arial;font-size:small;white-space:normal"><div>/=
EndEntire</div><div>filepath:/ACPI[=85]/File(\efi\grub32)/File(grub.efi)/En=
dEntire</div><div>error: cannot load image.</div><div><br></div><div>Press =
any key to continue</div>



<div><br></div></span>
</pre><div style=3D"text-align:left"><br></div></span></div><div>I tried to=
 chainload grub EFI 64-bit to grub EFI 64-bit (itself), and that works fine=
.</div><div><br></div><div>Are there any restrictions in loading 32-bit fro=
m 64-bit versions ?</div>



<div>I looked in the FAQ and in the source code of &quot;efi/linux.c&quot; =
but I do not see an answer.</div><div><br></div><div>Thanks in advance,</di=
v><div><br></div><div>metatech</div><div><br></div><div><br></div><div>



<br></div>
</div><br>

--00504501416fd63984048edccd44--

