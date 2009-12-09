Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIKP4-0005lo-PY
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 06:08:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIKP2-0005kZ-HX
	for grub-devel@gnu.org; Wed, 09 Dec 2009 06:08:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIKOx-0005h6-LZ
	for grub-devel@gnu.org; Wed, 09 Dec 2009 06:08:15 -0500
Received: from [199.232.76.173] (port=54292 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIKOx-0005gz-AS
	for grub-devel@gnu.org; Wed, 09 Dec 2009 06:08:11 -0500
Received: from mail-px0-f183.google.com ([209.85.216.183]:53488)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nando4eva@gmail.com>) id 1NIKOw-0002dH-RF
	for grub-devel@gnu.org; Wed, 09 Dec 2009 06:08:11 -0500
Received: by pxi13 with SMTP id 13so3630417pxi.24
	for <grub-devel@gnu.org>; Wed, 09 Dec 2009 03:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=zZzy6clTaHYBCFtjiJ+9ibgtaUImviPMy21Oiw6LYiE=;
	b=RCI3LeOYmasxioN8nrrENd2FhnBZ9NURqdYLYe9QeHxp5yceOrQDaYFKMlDBQcbRHA
	pi2fKY2VxQig3wohju/L/EWmf9Z94vWqV3bwvyym+7OmE/PyjhcIebbVQzNqDWmHPUhz
	uuyD22VSLgo5dTioqLqLpG/F3epg9kR5m7OHc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=QBItlpviRqJD8AnE6FsShE1yI7WfSy4cNfXDFpGARnTuXQEfvv72XGnFpt9CMSWoWW
	2lx0ziNHhw+SQErKWHqXhtCPEHoYidmpykozPhT6C2leEzep68gPlETzlYLr5/YnY+6T
	zXHKntW6zB2q+yqQ5t4W2nsRzUYT8mkaiQ1ZI=
MIME-Version: 1.0
Received: by 10.143.20.10 with SMTP id x10mr1073485wfi.224.1260356890096; Wed, 
	09 Dec 2009 03:08:10 -0800 (PST)
Date: Wed, 9 Dec 2009 22:08:10 +1100
Message-ID: <4116f8730912090308r10531d96o62518575120dbcd8@mail.gmail.com>
From: Nando <nando4eva@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00504502cbe9b973c6047a49b4c0
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Easy grub2 installation for non Linux (Windows) systems?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Dec 2009 11:08:17 -0000

--00504502cbe9b973c6047a49b4c0
Content-Type: text/plain; charset=ISO-8859-1

Hi Grub2 Development team,

I've worked with a colleague to successfully implement ICHxM SMBUS PLL
overclocking using grub2 as described here:
http://forum.notebookreview.com/showthread.php?p=5569693

This is great as it means an overclocked CPU state from the bootloader,
providing a somewhat universal solution regardless of operating system being
used. The module developed 'setfsb.mod' I presume must exist on a Linux
partition.

For non Linux users, it is possible to load the grub2 package and modules on
an ntfs filesystem? If so, is there some easy to follow instructions on how
to go about doing that?

Nando

--00504502cbe9b973c6047a49b4c0
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi Grub2 Development team,<br><br>I&#39;ve worked with a colleague to succe=
ssfully implement ICHxM SMBUS PLL overclocking using grub2 as described her=
e: <a href=3D"http://forum.notebookreview.com/showthread.php?p=3D5569693">h=
ttp://forum.notebookreview.com/showthread.php?p=3D5569693</a><br>
<br>This is great as it means an overclocked CPU state from the bootloader,=
 providing a somewhat universal solution regardless of operating system bei=
ng used. The module developed &#39;setfsb.mod&#39; I presume must exist on =
a Linux partition. <br>
<br>For non Linux users, it is possible to load the grub2 package and modul=
es on an ntfs filesystem? If so, is there some easy to follow instructions =
on how to go about doing that?<br><br>Nando<br>

--00504502cbe9b973c6047a49b4c0--


