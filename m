Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PH3qh-0005T1-3R
	for mharc-grub-devel@gnu.org; Fri, 12 Nov 2010 19:20:07 -0500
Received: from [140.186.70.92] (port=40028 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PH3qf-0005RT-58
	for Grub-devel@gnu.org; Fri, 12 Nov 2010 19:20:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adhyas@gmail.com>) id 1PH3qe-0006Ua-3F
	for Grub-devel@gnu.org; Fri, 12 Nov 2010 19:20:05 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:54306)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adhyas@gmail.com>) id 1PH3qd-0006UC-VG
	for Grub-devel@gnu.org; Fri, 12 Nov 2010 19:20:04 -0500
Received: by wwi17 with SMTP id 17so2563213wwi.30
	for <Grub-devel@gnu.org>; Fri, 12 Nov 2010 16:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type:content-transfer-encoding;
	bh=XqjkcSyNBoiUALVDDQ9GrNm1/+jw6SOigFvCim9XZzo=;
	b=nRPaSViI1SoZUEUP/azogsEFFDsl+7kqcdAmBP37DnuSwOrCd3wXiQL3faNoTSDcn+
	j5b9h6kWpPVr4O3e9acNrr/OJPLFUItLnb4cblnd5QXvumLIWw3AvYa/QLmzS1FwXYGW
	IDG3Na29XA3T1jAjI+whutd4R43j/LdDgE+Vg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=ti5VUyrA2zAhMxd3+n+gb7d3pLTyR2wp2ctKqelI0tU4ciKwMnkLmK0OTZxAmOoVw8
	d95SUw8Y3AElUk2toQsY4Od/Ab8UgNdacFMl7Xf2LKuG8t9U6OHxUSJEp2Kk11FDKwix
	86C8ZgkPLxs/2Qh8qnsR0yGNAOf305OkAb8xE=
MIME-Version: 1.0
Received: by 10.216.143.9 with SMTP id k9mr4183496wej.64.1289607601888; Fri,
	12 Nov 2010 16:20:01 -0800 (PST)
Received: by 10.216.63.201 with HTTP; Fri, 12 Nov 2010 16:20:01 -0800 (PST)
Date: Fri, 12 Nov 2010 16:20:01 -0800
Message-ID: <AANLkTinDNNi3-emidg50GX7Dn5GdciP+2bKVNPdQ04wQ@mail.gmail.com>
From: Adhyas Avasthi <adhyas@gmail.com>
To: The development of GNU GRUB <Grub-devel@gnu.org>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Error in creating the EFI image for Grub2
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
X-List-Received-Date: Sat, 13 Nov 2010 00:20:06 -0000

I got the latest sources with bzr. Host is Ubuntu 10.04 x86_64
Wish to build a x86_64 grub2 efi boot loader image.

Did the following:
./autogen.sh
./configure --with-platform=3Defi
make
./grub-mkimage -d /usr/lib/grub/i386-pc -O x86_64-efi -v

And the output is an error as follows:
./grub-mkimage: info: the total module size is 0x18.
./grub-mkimage: info: getting the size of /usr/lib/grub/i386-pc/kernel.img.
./grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.
./grub-mkimage: info: getting the size of /usr/lib/grub/i386-pc/kernel.img.
./grub-mkimage: error: invalid ELF header.

What am I doing wrong?

Thanks,
Adhyas
********************************************************************
Two types have compatible type if their types are the same.
=A0 =A0 =97 ANSI C Standard, 3.1.2.6.
********************************************************************

