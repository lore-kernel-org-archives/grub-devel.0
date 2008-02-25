Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTbyZ-0002bz-BL
	for mharc-grub-devel@gnu.org; Mon, 25 Feb 2008 06:58:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTbyX-0002bN-AK
	for grub-devel@gnu.org; Mon, 25 Feb 2008 06:58:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTbyV-0002as-6y
	for grub-devel@gnu.org; Mon, 25 Feb 2008 06:58:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTbyU-0002ap-UU
	for grub-devel@gnu.org; Mon, 25 Feb 2008 06:58:27 -0500
Received: from fmmailgate09.web.de ([217.72.192.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <c2h5oh@web.de>) id 1JTbyU-00061d-Nf
	for grub-devel@gnu.org; Mon, 25 Feb 2008 06:58:26 -0500
Received: from web.de 
	by fmmailgate09.web.de (Postfix) with SMTP id BEB9019CF57E
	for <grub-devel@gnu.org>; Mon, 25 Feb 2008 12:57:34 +0100 (CET)
Received: from [84.175.64.136] by freemailng0805.web.de with HTTP;
	Mon, 25 Feb 2008 12:57:34 +0100
Date: Mon, 25 Feb 2008 12:57:34 +0100
Message-Id: <54377369@web.de>
MIME-Version: 1.0
From: Christian Meyer <c2h5oh@web.de>
To: grub-devel@gnu.org
Precedence: fm-user
Organization: http://freemail.web.de/
X-Provags-Id: V01U2FsdGVkX1+T8eEJ8B4p/AUaMiF6JmOYI3xdFnaCxeb4BYI2jAQFzcM2x
	31rA8CZGuW/UGsj8npL1ol3QYHBOPyDzjDFCZ9KbRm2NSSnavY=
Content-Type: text/plain; charset=iso-8859-15
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: grub2: symlink on reiserfs: error: file not found
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Feb 2008 11:58:29 -0000

>> I'm using grub-pc installed on hda9 and chainloaded from grub legacy on=
 hda/hda1.
>> hda3 (Debian Etch) and hda9 (Debian Sid) have reiserfs (v3.6), both sys=
tems are configured to use the=20
>> symlinks vmlinuz and initrd.img in their root directories (linking to t=
he actual kernel and=20
>> ramdisk). This works well using grub legacy from hda1 (so the symlinks =
are okay).
>>=20
>> In grub2 both partitions are recognized (ls and tab completion) as reis=
erfs.
>> Selecting Sid (hda9) works as expected,
>> Selecting Etch (hda3) produces the error: You need to load the ramdisk =
first.
>> Typing on grub commandline: linux (hd0,3)/vmlinuz makes error: file not=
 found
>> Typing: linux (hd0,3)/boot/vmlinuz-2.6.18-6-k7 loads the kernel.

Robert Millan asked me to produce a test case and send it to this mailingl=
ist.
I'm not very familiar with doing so but this should work:

echo "Testfile" >/boot/test
ln -s /boot/test /test

The diskimage http://www.chbmeyer.de/1.reiserfs.gz has a size of 35 MB (co=
mpressed: 36kb).
"ls (hd0)/" works well
"cat (hd0)/test" produces: error: file not found

Thank you for your great work
Christian Meyer
=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F
Unbegrenzter Speicherplatz f=FCr Ihr E-Mail Postfach=3F Jetzt aktivieren!
http://www.digitaledienste.web.de/freemail/club/lp/=3Flp=3D7



