Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UUkkd-0001Nf-Bq
	for mharc-grub-devel@gnu.org; Tue, 23 Apr 2013 17:27:47 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50188)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wei.xu.prc@gmail.com>) id 1UUW93-00009W-5d
	for grub-devel@gnu.org; Tue, 23 Apr 2013 01:52:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wei.xu.prc@gmail.com>) id 1UUW91-0000eY-Jl
	for grub-devel@gnu.org; Tue, 23 Apr 2013 01:52:01 -0400
Received: from mail-wg0-x229.google.com ([2a00:1450:400c:c00::229]:61496)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wei.xu.prc@gmail.com>) id 1UUW91-0000eH-8R
	for grub-devel@gnu.org; Tue, 23 Apr 2013 01:51:59 -0400
Received: by mail-wg0-f41.google.com with SMTP id e11so1360252wgh.4
	for <grub-devel@gnu.org>; Mon, 22 Apr 2013 22:51:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=z+wbN7ZXdo4hF2DiZxI2/pt86IYNsX+8ce+Se0pm8X8=;
	b=d/gESZ56SDB43ZodpJ140iUwU29y4fzvqpjMDERZ6A4vwpqYL3M9KHeI6Pcur4N3Rt
	/Qd0Lxw/cWyxC0Kauyp1fI6jNzDTdZXMkTIraONakv+EbJXZQvnCXnq3K26bVaq9MCIL
	Nd7FCl3XWXrb0C0FT1xXA3n9bo4XfoV5Z+wjVa7gl+bqGLcJAbMtpJ9aABM6TuhEWanL
	iTpEPRR4QOcZgRExnlmMOjLoAxU16/hxWNk+uE5Fp2IBxTYelCgcFJgAI/+oaeFDB1k1
	0ywhnPneNA+lfoiEHcg/wiEwPI7ZJ3VRlEx4CbgV2IKXbhUoUatPo8w0XeSADCrjdLNr
	Qd1A==
MIME-Version: 1.0
X-Received: by 10.194.171.74 with SMTP id as10mr58256528wjc.0.1366696318311;
	Mon, 22 Apr 2013 22:51:58 -0700 (PDT)
Received: by 10.216.32.200 with HTTP; Mon, 22 Apr 2013 22:51:58 -0700 (PDT)
In-Reply-To: <CAH=9XOYz1ipLxcKEf7MNbGezxW2W=aqV7mij6BtiuqkD2XXPuA@mail.gmail.com>
References: <CAH=9XOYz1ipLxcKEf7MNbGezxW2W=aqV7mij6BtiuqkD2XXPuA@mail.gmail.com>
Date: Tue, 23 Apr 2013 13:51:58 +0800
Message-ID: <CAH=9XOawNrRKnhr-cYWR0Xgu1Sew5L2J348aF4HcbQQRHk=tng@mail.gmail.com>
Subject: Fwd: Questions about multiboot of grub2 about Xen&Ubuntu
From: Wei Xu <wei.xu.prc@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=089e013c6c0e91a33204db00c86d
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::229
X-Mailman-Approved-At: Tue, 23 Apr 2013 17:27:45 -0400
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
X-List-Received-Date: Tue, 23 Apr 2013 05:52:03 -0000

--089e013c6c0e91a33204db00c86d
Content-Type: text/plain; charset=ISO-8859-1

Hi All,
I have posted it to to grub help mail list, but nobody answer, can some one
help to answer it?

Thanks,
Wei

---------- Forwarded message ----------
From: Wei Xu <wei.xu.prc@gmail.com>
Date: Mon, Apr 22, 2013 at 5:29 PM
Subject: Questions about multiboot of grub2 about Xen&Ubuntu
To: help-grub@gnu.org


Hi,
I'm running Xen & Ubuntu with grub2 recently, after running for some time
and read grub user guide document and multiboot specification, i got 2
questions.

Q1:
my grub entry is like below.
submenu "Xen xen" {
menuentry 'GNU/Linux, with Xen xen and Linux 3.2.0' --class gnu-linux
--class gnu --class os --class xen {
    insmod part_msdos
    insmod ext2
    set root='(hd0,msdos6)'
    search --no-floppy --fs-uuid --set=root
cc10bb0a-f7ca-4aea-bbdc-052e182ed36c
    echo    'Loading Xen xen ...'
    multiboot    /boot/xen.gz placeholder
    echo    'Loading Linux 3.2.0 ...'
    module    /boot/vmlinuz-3.2.0 placeholder root=/dev/sda6 ro
}

I'm wondering about the system bootup sequence, why 'initrd' is not need
here? normally a single linux OS in grub should like this:
gnu-linux --class gnu --class os {
...
    linux /boot/vmlinuz-2.6.32-33-generic
root=UUID=5f9bfa20-5574-4c53-98ee-e910b90a79a9 ro quiet splash
    initrd /boot/initrd.img-2.6.32-33-generic
}

Q2:
i checked multiboot specification, it told there is a multiboot header, but
i checked both 'xen' and 'linux kernel' file with 'readelf -e', there's
nothing about the header, is it right? if that's true, is this 'multiboot'
the same with the 'multiboot' in the grub entry?

    multiboot    /boot/xen.gz placeholder
    echo    'Loading Linux 3.2.0 ...'
    module    /boot/vmlinuz-3.2.0 placeholder root=/dev/sda6 ro

output of kernel:
# readelf  -e vmlinux
ELF Header:
  Magic:   7f 45 4c 46 02 01 01 00 00 00 00 00 00 00 00 00
  Class:                             ELF64
  Data:                              2's complement, little endian
  Version:                           1 (current)
  OS/ABI:                            UNIX - System V
  ABI Version:                       0
  Type:                              EXEC (Executable file)
  Machine:                           Advanced Micro Devices X86-64
  Version:                           0x1
  Entry point address:               0x1000000
  Start of program headers:          64 (bytes into file)
  Start of section headers:          147264472 (bytes into file)
  Flags:                             0x0
  Size of this header:               64 (bytes)
  Size of program headers:           56 (bytes)
  Number of program headers:         5
  Size of section headers:           64 (bytes)
  Number of section headers:         46
  Section header string table index: 43


output of xen:
# readelf -e  ./xen-4.1.3.build/xen/xen
ELF Header:
  Magic:   7f 45 4c 46 01 01 01 00 00 00 00 00 00 00 00 00
  Class:                             ELF32
  Data:                              2's complement, little endian
  Version:                           1 (current)
  OS/ABI:                            UNIX - System V
  ABI Version:                       0
  Type:                              EXEC (Executable file)
  Machine:                           Intel 80386
  Version:                           0x1
  Entry point address:               0x100000
  Start of program headers:          52 (bytes into file)
  Start of section headers:          1527912 (bytes into file)
  Flags:                             0x0
  Size of this header:               52 (bytes)
  Size of program headers:           32 (bytes)
  Number of program headers:         1
  Size of section headers:           40 (bytes)
  Number of section headers:         3
  Section header string table index: 2

Can anyone help to answer? any help will be greatly appreciated.

Regards,
Wei

--089e013c6c0e91a33204db00c86d
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi All,<br>I have posted it to to grub help mail list, but=
 nobody answer, can some one help to answer it?<br><div><br></div><div>Than=
ks,<br></div><div>Wei<br><br></div><div><div class=3D"gmail_quote">--------=
-- Forwarded message ----------<br>
From: <b class=3D"gmail_sendername">Wei Xu</b> <span dir=3D"ltr">&lt;<a hre=
f=3D"mailto:wei.xu.prc@gmail.com">wei.xu.prc@gmail.com</a>&gt;</span><br>Da=
te: Mon, Apr 22, 2013 at 5:29 PM<br>Subject: Questions about multiboot of g=
rub2 about Xen&amp;Ubuntu<br>
To: <a href=3D"mailto:help-grub@gnu.org">help-grub@gnu.org</a><br><br><br><=
div dir=3D"ltr"><div><div>Hi,<br></div>I&#39;m running Xen &amp; Ubuntu wit=
h grub2 recently, after running for some time and read grub user guide docu=
ment and multiboot specification, i got 2 questions.<br>
</div><div><br>Q1: <br>
</div>my grub entry is like below.<br><div><div><div>submenu &quot;Xen xen&=
quot; {<br>menuentry &#39;GNU/Linux, with Xen xen and Linux 3.2.0&#39; --cl=
ass gnu-linux --class gnu --class os --class xen {<br>=A0=A0=A0 insmod part=
_msdos<br>

=A0=A0=A0 insmod ext2<br>=A0=A0=A0 set root=3D&#39;(hd0,msdos6)&#39;<br>=A0=
=A0=A0 search --no-floppy --fs-uuid --set=3Droot cc10bb0a-f7ca-4aea-bbdc-05=
2e182ed36c<br>=A0=A0=A0 echo=A0=A0=A0 &#39;Loading Xen xen ...&#39;<br>=A0=
=A0=A0 multiboot=A0=A0=A0 /boot/xen.gz placeholder=A0 <br>

=A0=A0=A0 echo=A0=A0=A0 &#39;Loading Linux 3.2.0 ...&#39;<br>=A0=A0=A0 modu=
le=A0=A0=A0 /boot/vmlinuz-3.2.0 placeholder root=3D/dev/sda6 ro=A0 <br>}<br=
><br></div><div>I&#39;m wondering about the system bootup sequence, why &#3=
9;initrd&#39; is not need here? normally a single linux OS in grub should l=
ike this:<br>

gnu-linux --class gnu --class os {<br>... <br>=A0=A0=A0 linux /boot/vmlinuz=
-2.6.32-33-generic root=3DUUID=3D5f9bfa20-5574-4c53-98ee-e910b90a79a9 ro qu=
iet splash<br>=A0=A0=A0 initrd /boot/initrd.img-2.6.32-33-generic<br>}<br><=
br></div><div>

Q2:<br></div><div>i checked multiboot specification, it told there is a mul=
tiboot header, but i checked both &#39;xen&#39; and &#39;linux kernel&#39; =
file with &#39;readelf -e&#39;, there&#39;s nothing about the header, is it=
 right? if that&#39;s true, is this &#39;multiboot&#39; the same with the &=
#39;multiboot&#39; in the grub entry?<br>

</div><div><br></div><div>=A0=A0=A0 multiboot=A0=A0=A0 /boot/xen.gz placeho=
lder=A0 <br>=A0=A0=A0 echo=A0=A0=A0 &#39;Loading Linux 3.2.0 ...&#39;<br>=
=A0=A0=A0 module=A0=A0=A0 /boot/vmlinuz-3.2.0 placeholder root=3D/dev/sda6 =
ro<br><br>output of kernel:<br># readelf=A0 -e vmlinux <br>

ELF Header:<br>=A0 Magic:=A0=A0 7f 45 4c 46 02 01 01 00 00 00 00 00 00 00 0=
0 00 <br>=A0 Class:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 ELF64<br>=A0 Data:=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 2&#39;s com=
plement, little endian<br>=A0 Version:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 1 (current)<br>

=A0 OS/ABI:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0 UNIX - System V<br>=A0 ABI Version:=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 0<br>=A0 Type:=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 EX=
EC (Executable file)<br>=A0 Machine:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 Advanced Micro Devices X86-64<br>

=A0 Version:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0 0x1<br>=A0 Entry point address:=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0 0x1000000<br>=A0 Start of program headers:=A0=A0=A0=A0=A0=
=A0=A0=A0=A0 64 (bytes into file)<br>=A0 Start of section headers:=A0=A0=A0=
=A0=A0=A0=A0=A0=A0 147264472 (bytes into file)<br>

=A0 Flags:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 0x0<br>=A0 Size of this header:=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 64 (bytes)<br>=A0 Size of program headers:=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 56 (bytes)<br>=A0 Number of program headers:=A0=A0=A0=
=A0=A0=A0=A0=A0 5<br>=A0 Size of section headers:=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0 64 (bytes)<br>

=A0 Number of section headers:=A0=A0=A0=A0=A0=A0=A0=A0 46<br>=A0 Section he=
ader string table index: 43<br><br><br></div><div>output of xen:<br># reade=
lf -e=A0 ./xen-4.1.3.build/xen/xen<br>ELF Header:<br>=A0 Magic:=A0=A0 7f 45=
 4c 46 01 01 01 00 00 00 00 00 00 00 00 00 <br>

=A0 Class:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 ELF32<br>=A0 Data:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 2&#39;s complement, =
little endian<br>=A0 Version:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 1 (current)<br>=A0 OS/ABI:=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 UNIX - S=
ystem V<br>

=A0 ABI Version:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0 0<br>=A0 Type:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 EXEC (Executable file)<br>=A0 Machine:=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0 Intel 80386<br>=A0 Version:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 0x1<br>=A0 Entry point address:=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 0x100000<br>

=A0 Start of program headers:=A0=A0=A0=A0=A0=A0=A0=A0=A0 52 (bytes into fil=
e)<br>=A0 Start of section headers:=A0=A0=A0=A0=A0=A0=A0=A0=A0 1527912 (byt=
es into file)<br>=A0 Flags:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 0x0<br>=A0 Size of this header:=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 52 (bytes)<br>

=A0 Size of program headers:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 32 (bytes)<br>=
=A0 Number of program headers:=A0=A0=A0=A0=A0=A0=A0=A0 1<br>=A0 Size of sec=
tion headers:=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 40 (bytes)<br>=A0 Number of sec=
tion headers:=A0=A0=A0=A0=A0=A0=A0=A0 3<br>=A0 Section header string table =
index: 2<br>

<br></div><div>Can anyone help to answer? any help will be greatly apprecia=
ted.<br><br></div><div>Regards,<br></div><div>Wei<br></div></div></div></di=
v>
</div><br></div></div>

--089e013c6c0e91a33204db00c86d--

