Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTuoK-0004Qi-On
	for mharc-grub-devel@gnu.org; Tue, 26 Feb 2008 03:05:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTuoI-0004QU-25
	for grub-devel@gnu.org; Tue, 26 Feb 2008 03:05:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTuoG-0004QH-8O
	for grub-devel@gnu.org; Tue, 26 Feb 2008 03:05:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTuoG-0004QE-3W
	for grub-devel@gnu.org; Tue, 26 Feb 2008 03:05:08 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <c2h5oh@web.de>) id 1JTuoF-0000DI-FX
	for grub-devel@gnu.org; Tue, 26 Feb 2008 03:05:07 -0500
Received: from fmmailgate09.web.de ([217.72.192.184])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <c2h5oh@web.de>) id 1JTuoE-0005sA-N6
	for grub-devel@gnu.org; Tue, 26 Feb 2008 03:05:06 -0500
Received: from web.de 
	by fmmailgate09.web.de (Postfix) with SMTP id A2EC219DAA66
	for <grub-devel@gnu.org>; Tue, 26 Feb 2008 09:05:04 +0100 (CET)
Received: from [84.175.67.250] by freemailng0803.web.de with HTTP;
	Tue, 26 Feb 2008 09:05:04 +0100
Date: Tue, 26 Feb 2008 09:05:04 +0100
Message-Id: <55681502@web.de>
MIME-Version: 1.0
From: Christian Meyer <c2h5oh@web.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Precedence: fm-user
Organization: http://freemail.web.de/
X-Provags-Id: V01U2FsdGVkX1+xz726VHhmyroApTTiJ4jTTwSG4VnB12FdlToDHfEWYQZyr
	ADj5vTAt4nCLLMMIo3DXCBEErbNOh0ctN/XlKBGrIFp1pSkfb8=
Content-Type: text/plain; charset=iso-8859-15
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by mx20.gnu.org: Linux 2.4-2.6
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: grub2: symlink on reiserfs: error: file not found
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
X-List-Received-Date: Tue, 26 Feb 2008 08:05:10 -0000

Vincent Pelletier <plr.vincent@gmail.com> schrieb am 25.02.2008 23:58:37:
>=20
> Le Monday 25 February 2008 15:08:31 Bean, vous avez =E9crit=A0:
> > The test file have problem, the link is pointed to /mnt/boot/test
> > instead of /boot/test.
>=20
> BTW, I wonder if the initial problam is similar...
> Christian: can you double-check that the symlink is consistent with its=20
> containing partition =3F
> For example, having a partition mounted on /boot with symlinks inside it=
 which=20
> are absolute from OS point of view will be broken from grub point of vie=
w, as=20
> it has no fstab notion.
> Of course, if you don't have a separate /boot partition, having an absol=
ute=20
> symlink should work, and if it doesn't it's a bug.

I want grub to be independent from any OS installed:
grub1 is on hda1, grub2 on hda9.

Debians '/boot/' and '/' (containing the symlink) lives on hda3
cat /etc/fstab | grep boot
cat /etc/fstab | grep hda1
cat /etc/fstab | grep hda9
there is no entry (boot, hda1 or hda9) in (hda3)/etc/fstab

grub1 (sees it from hda1) works with symlink 'vmlinuz', grub2 (from hda9) =
doesn't.
But grub2 works properly with symlink 'initrd.img' on the same partition, =
created by the same Debian-script.

Booting from hda3:
ls -l /
lrwxrwxrwx   1 root root     27 2008-01-30 18:21 initrd.img -> boot/initrd=
.img-2.6.18-6-k7
lrwxrwxrwx   1 root root     24 2008-01-30 18:21 vmlinuz -> boot/vmlinuz-2=
.6.18-6-k7

Booting from Kanotix-Live-CD:
ls -l /media/hda3
lrwxrwxrwx   1 root root     27 2008-01-30 18:21 initrd.img -> boot/initrd=
.img-2.6.18-6-k7
lrwxrwxrwx   1 root root     24 2008-01-30 18:21 vmlinuz -> boot/vmlinuz-2=
.6.18-6-k7

Christian
=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F
GRATIS: Movie-FLAT. Jetzt freischalten!
http://freemail.web.de/club/maxdome.htm



