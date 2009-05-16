Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5FMU-0003Gv-69
	for mharc-grub-devel@gnu.org; Sat, 16 May 2009 04:35:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5FMS-0003Go-Mb
	for grub-devel@gnu.org; Sat, 16 May 2009 04:35:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5FMQ-0003GV-V1
	for grub-devel@gnu.org; Sat, 16 May 2009 04:35:16 -0400
Received: from [199.232.76.173] (port=49109 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5FMQ-0003GS-IN
	for grub-devel@gnu.org; Sat, 16 May 2009 04:35:14 -0400
Received: from ey-out-1920.google.com ([74.125.78.148]:17361)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <usercheg@gmail.com>) id 1M5FMP-00030V-GS
	for grub-devel@gnu.org; Sat, 16 May 2009 04:35:13 -0400
Received: by ey-out-1920.google.com with SMTP id 13so553772eye.24
	for <grub-devel@gnu.org>; Sat, 16 May 2009 01:35:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=kBcqCzyK7qb0kI+49v9cYmS9xhqKWWEnzGsBzwOE+zY=;
	b=P0Gt3/tiz1NB8uc+Cdf+M/Js8sZ1Dn18nVZfPlgI8Fd8cJvbdglp9yY9R0fMy6OAXt
	qCzURlN6ZE/cCPwDkPBu+KZ5KFB2uAf1YMErQFZ1BUrNcbIPGh5Xyd2pzto6VSuYIYDq
	PAKz7AD+9yk9Uq524RyLJ7oCbK1QFzRHOfud0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=iFRBh+9L9LKQHxWIp9WS84bV+2BrAL5r7ue3oTsVvS2baBJqx0MCJWW6LKgrFqlSJu
	3l+TwEogPnNXxedAXvtpDUQdgILiX5Q9CSBHBUDwvVeHZGGc3it1MNzUARbocxiLbdc4
	vOXff8rwjE673W0ewO9MashCi5knYwhC+N/bY=
MIME-Version: 1.0
Received: by 10.216.6.198 with SMTP id 48mr1466713wen.200.1242462911777; Sat, 
	16 May 2009 01:35:11 -0700 (PDT)
In-Reply-To: <4A0C8BF3.7090503@own-hero.net>
References: <3497C1B2-D191-48B1-9364-1882648F0C7E@mac.com>
	<4A0C8BF3.7090503@own-hero.net>
Date: Sat, 16 May 2009 11:35:11 +0300
Message-ID: <fd8d61830905160135s73ccb06wa4014866acd64d0f@mail.gmail.com>
From: uzer cheg <usercheg@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016364d1d9180cb66046a037092
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Xserve specs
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
X-List-Received-Date: Sat, 16 May 2009 08:35:17 -0000

--0016364d1d9180cb66046a037092
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Fri, May 15, 2009 at 12:24 AM, decoder <decoder@own-hero.net> wrote:
>
>
> D4T from the thread on the Ubuntu forum reported grub svn revision 2063 to
> work with Xserve 1,1 without problems, using fakebios and the proper kernel
> options.
>

Just note that you have to build grub2 in i386 mode.

Just tested on lates build (do not remember exact revision number). It
works.

I done it this way:

./autogen.sh
./configure --with-platform=efi --target=i386
make
/grub-mkimage -p /efi/grub -d . -o grub.efi  appleldr cat cmp chain
configfile crc date echo ext2 fixvideo fat fs_uuid gpt halt help hexdump hfs
hfsplus iso9660 linux loopback loadbios lspci ls minicmd memrw ntfs pc pci
reboot reiserfs read scsi sleep search video videotest xfs fixvideo loadbios
 date datehook lsmmap

mkdir efi_2202 ; cp grub.efi *.mod fs.lst command.lst  ./efi_2202

menuentry "2.6.28 x86_64 " {

  fakebios

  search --set /vmlinuz

  linux /vmlinuz video=efiifb noefi

  initrd /initrd.gz

}

--0016364d1d9180cb66046a037092
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Fri, May 15, 2009 at 12:24 AM, decode=
r <span dir=3D"ltr">&lt;<a href=3D"mailto:decoder@own-hero.net">decoder@own=
-hero.net</a>&gt;</span> wrote:<blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">

<br>
D4T from the thread on the Ubuntu forum reported grub svn revision 2063 to =
work with Xserve 1,1 without problems, using fakebios and the proper kernel=
 options.<br></blockquote><div>=A0</div><div>Just note that you have to bui=
ld grub2 in i386 mode.</div>
<div><br></div><div>Just tested on lates build (do not remember exact revis=
ion number). It works.</div><div><br></div><div>I done it this way:</div><d=
iv><br></div><div><span class=3D"Apple-style-span" style=3D"font-family: He=
lvetica; font-size: 12px; "><div>
./autogen.sh</div><div>./configure --with-platform=3Defi --target=3Di386</d=
iv><div>make</div><div>/grub-mkimage -p /efi/grub -d . -o grub.efi=A0 apple=
ldr cat cmp chain configfile crc date echo ext2 fixvideo fat fs_uuid gpt ha=
lt help hexdump hfs hfsplus iso9660 linux loopback loadbios lspci ls minicm=
d memrw ntfs pc pci reboot reiserfs read scsi sleep search video videotest =
xfs fixvideo loadbios =A0date=A0datehook=A0lsmmap=A0<br>
</div><div><br></div><div><div><div><div>mkdir efi_2202 ; cp grub.efi *.mod=
 fs.lst command.lst =A0./efi_2202</div><div><br></div><pre><font class=3D"A=
pple-style-span" face=3D"Helvetica" size=3D"3"><span class=3D"Apple-style-s=
pan" style=3D"font-size: 12px; white-space: normal; ">menuentry &quot;2.6.2=
8 x86_64 &quot;=A0{=A0</span></font></pre>
<pre><font class=3D"Apple-style-span" face=3D"Helvetica" size=3D"3"><span c=
lass=3D"Apple-style-span" style=3D"font-size: 12px; white-space: normal; ">=
=A0=A0fakebios=A0</span></font></pre><pre><font class=3D"Apple-style-span" =
face=3D"Helvetica" size=3D"3"><span class=3D"Apple-style-span" style=3D"fon=
t-size: 12px; white-space: normal; ">=A0=A0search --set /vmlinuz=A0</span><=
/font></pre>
<pre><font class=3D"Apple-style-span" face=3D"Helvetica" size=3D"3"><span c=
lass=3D"Apple-style-span" style=3D"font-size: 12px; white-space: normal; ">=
=A0=A0linux /vmlinuz video=3Defiifb noefi=A0</span></font></pre><pre><font =
class=3D"Apple-style-span" face=3D"Helvetica" size=3D"3"><span class=3D"App=
le-style-span" style=3D"font-size: 12px; white-space: normal; ">=A0=A0initr=
d /initrd.gz=A0</span></font></pre>
<pre><font class=3D"Apple-style-span" face=3D"Helvetica" size=3D"3"><span c=
lass=3D"Apple-style-span" style=3D"font-size: 12px; white-space: normal; ">=
}</span></font></pre><div>=A0</div><div><br></div></div></div></div></span>=
</div></div>

--0016364d1d9180cb66046a037092--


