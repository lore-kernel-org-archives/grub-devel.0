Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Joxuk-0001dV-2v
	for mharc-grub-devel@gnu.org; Thu, 24 Apr 2008 05:38:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Joxui-0001cA-7B
	for grub-devel@gnu.org; Thu, 24 Apr 2008 05:38:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Joxue-0001Ys-DV
	for grub-devel@gnu.org; Thu, 24 Apr 2008 05:38:47 -0400
Received: from [199.232.76.173] (port=43220 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Joxue-0001Yi-8U
	for grub-devel@gnu.org; Thu, 24 Apr 2008 05:38:44 -0400
Received: from fmmailgate05.web.de ([217.72.192.243])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <c2h5oh@web.de>) id 1Joxud-0000kN-Mq
	for grub-devel@gnu.org; Thu, 24 Apr 2008 05:38:43 -0400
Received: from web.de 
	by fmmailgate05.web.de (Postfix) with SMTP id 9CE4A4FB4EE0
	for <grub-devel@gnu.org>; Thu, 24 Apr 2008 11:38:03 +0200 (CEST)
Received: from [84.175.73.1] by freemailng0805.web.de with HTTP;
	Thu, 24 Apr 2008 11:38:03 +0200
Date: Thu, 24 Apr 2008 11:38:03 +0200
Message-Id: <138796508@web.de>
MIME-Version: 1.0
From: Christian Meyer <c2h5oh@web.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Precedence: fm-user
Organization: http://freemail.web.de/
X-Provags-Id: V01U2FsdGVkX18wyCeGAY3EGKOH0MfI7IjwEtDpyAMLu09fRnCnu0toiO3OT
	c/NqjHRSizQhfu7wXdDq0wMWCAv7xh5QTvbZRoZk8wbGeIjm+o=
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
X-List-Received-Date: Thu, 24 Apr 2008 09:38:48 -0000

Robert Millan <rmh@aybabtu.com> schrieb am 24.04.2008 10:17:32:
> On Tue, Apr 22, 2008 at 11:34:38PM +0200, Christian Meyer wrote:
> > Bean <bean123ch@gmail.com> schrieb am 26.02.2008 06:37:47:
> >=20
> > > Ok, i found the bug, symbol link name in reiserfs is not null-ended,=

> > > so we need to add 0 at the end of string:

> > I cannot confirm that the bug is gone

> Please provide a filesystem image where we can reproduce this

Here it is:
http://chbmeyer.de/image.reiserfs.gz

created with:
cp -dp /vmlinuz /mnt/
cp -dp /initrd.img /mnt/
echo "testfile 1" > /mnt/boot/vmlinuz-2.6.18-6-k7
echo "testfile 2" > /mnt/boot/initrd.img-2.6.18-6-k7

Christian
=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F
Schon geh=F6rt=3F Der neue WEB.DE MultiMessenger kann`s mit allen:=20
http://www.produkte.web.de/messenger/=3Fdid=3D3016



