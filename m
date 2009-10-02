Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MtaY6-0004kb-Bl
	for mharc-grub-devel@gnu.org; Fri, 02 Oct 2009 01:19:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MtaY3-0004jC-Es
	for grub-devel@gnu.org; Fri, 02 Oct 2009 01:19:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MtaXy-0004g6-S8
	for grub-devel@gnu.org; Fri, 02 Oct 2009 01:19:18 -0400
Received: from [199.232.76.173] (port=56997 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MtaXy-0004fo-N2
	for grub-devel@gnu.org; Fri, 02 Oct 2009 01:19:14 -0400
Received: from mail-vw0-f201.google.com ([209.85.212.201]:36476)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1MtaXy-0006y3-A5
	for grub-devel@gnu.org; Fri, 02 Oct 2009 01:19:14 -0400
Received: by vws39 with SMTP id 39so454837vws.26
	for <grub-devel@gnu.org>; Thu, 01 Oct 2009 22:19:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=OlfQJWaCdg+Lqnk9OfXQRyOq7y8TREJHVn5OPDW+018=;
	b=tOFNTcE+fj7NINzU6BC/9xneA/ngYJ1UhAbwAmAVcyMJ9bevTS3vcEiy5tz5tqGoSM
	r61Dwpp5Pe8le7xUXjNyqK+IleilUtk1lLg24JIXBDcRJrlvwtJlO//LqVt38XPv+9xh
	aMEZSr57bqysKaBB9UafJyqTNhMDbAzenEzPc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=pdSqWcqJG/uW5Ma6MKoJKSe+IWFVIiOhLkW/QvDiz4SfWjKr/bDLQdZ29/ex/j4j8x
	eugX3mQrrnd2Y1PoRo/6iIJ+ELoJDig9HSPUPfq2x1XkSqOZv36NiX0/DocDOPu4O4uY
	IqR6cpn43Kj3dBBBqcDKgXizLY1NhyyIqyfAY=
MIME-Version: 1.0
Received: by 10.220.16.85 with SMTP id n21mr3960099vca.13.1254460753233; Thu, 
	01 Oct 2009 22:19:13 -0700 (PDT)
In-Reply-To: <ca0f59980910011255o7a21fec3x1f5a89f3c77f6a39@mail.gmail.com>
References: <a5d587fb0910010817o1bfffb38vb9b76ee79637b7a1@mail.gmail.com>
	<ca0f59980910010848s62564675jbbf39e9252ccf474@mail.gmail.com>
	<a5d587fb0910011129x1aadc515k9358d4d4320c0fb7@mail.gmail.com>
	<ca0f59980910011255o7a21fec3x1f5a89f3c77f6a39@mail.gmail.com>
Date: Fri, 2 Oct 2009 15:19:13 +1000
Message-ID: <48f46e890910012219p532d62c5j76639080867e72de@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001485e2ead094c5fc0474ece76a
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Creating an (Apple) EFI bootable media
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
X-List-Received-Date: Fri, 02 Oct 2009 05:19:19 -0000

--001485e2ead094c5fc0474ece76a
Content-Type: text/plain; charset=ISO-8859-1

OSX bless works for me with grub.efi in any hfsplus partition using the form
  bless --folder /xyz  --file /xyz/grub/grub.efi
(if the file paths are correct - I use GUI and drag the file icon onto a
terminal commandline)

However it is not always necessary to bless. On Apple Mac, the UEFI spec
will boot *.efi  without needing to be blessed, and without refit, if it
fits the naming convention in the UEFI spec. So a simple bootable package
can be built.

http://www.uefi.org/specs/ -
 EFI System Partition Subdirectory Registry
 UEFI Specification Version 2.3
 3.4.1.1 Removable Media Boot Behavior - Table 9. UEFI Image Types

If grub.efi is renamed to bootx64.efi or bootia32.efi and placed in fat32 or
hfsplus tree /efi/boot, it will then be shown on the restart with Optiion
key.

However to get an automatic default boot, probably requires the bless form
with the --setBoot option.

For Apple Mac with 64 bit EFI -
 pxw@im:~/test$ tree efi
 efi
 `-- boot
     |-- bootx64.efi
     |-- bootx64.icns
     `-- grub.cfg




-- 
Cros (pxw)

--001485e2ead094c5fc0474ece76a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

OSX bless works for me with grub.efi in any hfsplus partition using the for=
m<br>=A0 bless --folder /xyz=A0 --file /xyz/grub/grub.efi <br>(if the file =
paths are correct - I use GUI and drag the file icon onto a terminal comman=
dline)<br>
<br>However it is not always necessary to bless. On Apple Mac, the UEFI spe=
c will boot *.efi=A0 without needing to be blessed, and without refit, if i=
t fits the naming convention in the UEFI spec. So a simple bootable package=
 can be built. <br>
<br><a href=3D"http://www.uefi.org/specs/">http://www.uefi.org/specs/</a> -=
 <br>=A0EFI System Partition Subdirectory Registry<br>=A0UEFI Specification=
 Version 2.3<br>=A03.4.1.1 Removable Media Boot Behavior - Table 9. UEFI Im=
age Types<br>
<br>If grub.efi is renamed to bootx64.efi or bootia32.efi and placed in fat=
32 or hfsplus tree /efi/boot, it will then be shown on the restart with Opt=
iion key.<br><br>However to get an automatic default boot, probably require=
s the bless form with the --setBoot option.<br>
<br>For Apple Mac with 64 bit EFI -<br>=A0pxw@im:~/test$ tree efi<br>=A0efi=
<br>=A0`-- boot<br>=A0=A0=A0=A0 |-- bootx64.efi<br>=A0=A0=A0=A0 |-- bootx64=
.icns<br>=A0=A0=A0=A0 `-- grub.cfg<br><br><br><br><br>-- <br>Cros (pxw)<br>=
<br><br>

--001485e2ead094c5fc0474ece76a--


