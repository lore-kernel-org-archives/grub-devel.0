Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqXON-0007r0-8W
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 16:25:15 -0400
Received: from [140.186.70.92] (port=43973 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqXOF-0007pn-Gd
	for grub-devel@gnu.org; Tue, 31 Aug 2010 16:25:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <metatechbe@gmail.com>) id 1OqXOA-0000SO-4x
	for grub-devel@gnu.org; Tue, 31 Aug 2010 16:25:07 -0400
Received: from mail-gw0-f41.google.com ([74.125.83.41]:53075)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <metatechbe@gmail.com>) id 1OqXOA-0000Rp-2d
	for grub-devel@gnu.org; Tue, 31 Aug 2010 16:25:02 -0400
Received: by gwj16 with SMTP id 16so4058276gwj.0
	for <grub-devel@gnu.org>; Tue, 31 Aug 2010 13:25:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=boTQ8HfjifNUvi+BCxJvdlpYm0KQF4NTnZEh5tj8QJE=;
	b=gAmheNkzYXviY4dLgMcF4i8gHErIm1a77bumzG147MaOOHxRkcDSeqG2pKnPZRiRGO
	WP5oVbBPOYFt0zE1tnKrk0ZaNm25E6DFUy+c6pZVO3I0rnlUyQOhByzso7p9Q3+1uWXV
	7uEridBVzcpYuAOD5tywM+QEN9DzRPI/5WXJI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=A5sWYcmzHpoe3N7F12LJVFV3UxQD7J43bRgBko140NKRxNt8da+5NYOnoDtLM99wuN
	FT9orYgNCJgTV+6ptZD4t7Gv0Z/x+7Ucq+5BDP1USIwNdLp2GU88QE6bP/X/1JfyhN5K
	bVtFUroQDlJeDNeRLgVqJO++LdZgzoJv3gDZk=
Received: by 10.150.201.5 with SMTP id y5mr2529183ybf.83.1283286297417; Tue,
	31 Aug 2010 13:24:57 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.231.170.83 with HTTP; Tue, 31 Aug 2010 13:24:27 -0700 (PDT)
From: meta tech <metatechbe@gmail.com>
Date: Tue, 31 Aug 2010 22:24:27 +0200
Message-ID: <AANLkTik0DJpPZTQY7Z6ezVYhC4bzyveOmB2NhhNX5iVo@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=000e0cd4d2c2e7252c048f245f9b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: ../grub-mkimage: error: cannot stat ./sh.mod.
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
X-List-Received-Date: Tue, 31 Aug 2010 20:25:13 -0000

--000e0cd4d2c2e7252c048f245f9b
Content-Type: text/plain; charset=ISO-8859-1

Hello,

I am trying to build grub2 from the bzr repository, but I receive the error
:
../grub-mkimage: error: cannot stat ./sh.mod.
I have read in the mailing list archive that sh.mod was replaced by
normal.mod, but I can't figure out how to fix it.

Here are the commands I run :
bzr branch http://bzr.savannah.gnu.org/r/grub/trunk/grub
cd grub
./autogen.sh
./configure --prefix=~/Downloads/grub-trunk/build --with-platform=efi
--target=x86_64
make
make install
cd grub-core
../grub-mkimage -O x86_64-efi -d . -o grub.efi part_gpt hfsplus fat ext2
normal sh chain boot configfile linux multiboot
../grub-mkimage: error: cannot stat ./sh.mod.

Could you give me a hint please ?
Thanks in advance,

metatech

--000e0cd4d2c2e7252c048f245f9b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello,<br><br>I am trying to build grub2 from the bzr repository, but I rec=
eive the error : <br>../grub-mkimage: error: cannot stat ./sh.mod.<br>I hav=
e read in the mailing list archive that sh.mod was replaced by normal.mod, =
but I can&#39;t figure out how to fix it.<br>

<br>Here are the commands I run :<br>bzr branch <a href=3D"http://bzr.savan=
nah.gnu.org/r/grub/trunk/grub">http://bzr.savannah.gnu.org/r/grub/trunk/gru=
b</a><br>cd grub<br>./autogen.sh<br>./configure --prefix=3D~/Downloads/grub=
-trunk/build --with-platform=3Defi --target=3Dx86_64<br>

make<br>make install<br>cd grub-core<br>../grub-mkimage -O x86_64-efi -d . =
-o grub.efi part_gpt hfsplus fat ext2 normal sh chain boot configfile linux=
 multiboot<br>../grub-mkimage: error: cannot stat ./sh.mod.<br><br>Could yo=
u give me a hint please ?<br>

Thanks in advance,<br><br>metatech<br>

--000e0cd4d2c2e7252c048f245f9b--

