Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTiht-0004H1-Hq
	for mharc-grub-devel@gnu.org; Mon, 25 Feb 2008 14:09:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTihr-0004GU-NF
	for grub-devel@gnu.org; Mon, 25 Feb 2008 14:09:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTihq-0004G5-4q
	for grub-devel@gnu.org; Mon, 25 Feb 2008 14:09:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTihq-0004G2-1b
	for grub-devel@gnu.org; Mon, 25 Feb 2008 14:09:42 -0500
Received: from fmmailgate04.web.de ([217.72.192.242])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <c2h5oh@web.de>) id 1JTihp-0001Mz-NE
	for grub-devel@gnu.org; Mon, 25 Feb 2008 14:09:41 -0500
Received: from web.de 
	by fmmailgate04.web.de (Postfix) with SMTP id A2DBF49F69C8
	for <grub-devel@gnu.org>; Mon, 25 Feb 2008 20:09:40 +0100 (CET)
Received: from [84.175.80.214] by freemailng0804.web.de with HTTP;
	Mon, 25 Feb 2008 20:09:39 +0100
Date: Mon, 25 Feb 2008 20:09:39 +0100
Message-Id: <55071222@web.de>
MIME-Version: 1.0
From: Christian Meyer <c2h5oh@web.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Precedence: fm-user
Organization: http://freemail.web.de/
X-Provags-Id: V01U2FsdGVkX19EP+Cg2vOCQ4sCUsIyKijhhRIaYUKBANv4/R+w9wn8mxwVM
	afdZwOJzIbiDNFZfO8R6OdA4pka/CyDS0XucX6PxaOIIjOnJ0g=
Content-Type: text/plain; charset=iso-8859-15
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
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
X-List-Received-Date: Mon, 25 Feb 2008 19:09:44 -0000

Bean <bean123ch@gmail.com> schrieb am 25.02.2008 15:08:56:
>=20
> On Mon, Feb 25, 2008 at 7:57 PM, Christian Meyer <c2h5oh@web.de> wrote:
> >
> >  The diskimage http://www.chbmeyer.de/1.reiserfs.gz has a size of 35 M=
B (compressed: 36kb).
>=20
> The test file have problem, the link is pointed to /mnt/boot/test
> instead of /boot/test.

Oh, I'm really sorry about it, too stupid.
Fixed it with http://www.chbmeyer.de/1.reiserfs.gz

I used the symlink that caused the trouble:
cp -dp /media/hda3/vmlinuz /mnt/
and exchanged the kernel by a textfile.

Christian Meyer
=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F
Mit der Gruppen-SMS von WEB.DE FreeMail k=F6nnen Sie eine SMS an alle=20
Freunde gleichzeitig schicken: http://freemail.web.de/features/=3Fmc=3D021179





