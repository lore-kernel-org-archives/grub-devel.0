Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TycLX-0002K6-Hv
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2013 01:01:03 -0500
Received: from eggs.gnu.org ([208.118.235.92]:51906)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TycLQ-0002K0-A6
	for grub-devel@gnu.org; Fri, 25 Jan 2013 01:01:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TycLM-00040G-UF
	for grub-devel@gnu.org; Fri, 25 Jan 2013 01:00:56 -0500
Received: from qmta03.emeryville.ca.mail.comcast.net ([76.96.30.32]:54512)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TycLM-000400-8n
	for grub-devel@gnu.org; Fri, 25 Jan 2013 01:00:52 -0500
Received: from omta20.emeryville.ca.mail.comcast.net ([76.96.30.87])
	by qmta03.emeryville.ca.mail.comcast.net with comcast
	id s5P11k0031smiN4A360oZd; Fri, 25 Jan 2013 06:00:48 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.205.42])
	by omta20.emeryville.ca.mail.comcast.net with comcast
	id s60m1k00N0vQSkg8g60nle; Fri, 25 Jan 2013 06:00:48 +0000
From: Chris Murphy <lists@colorremedies.com>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
Subject: Mac OS X entries don't work (fail or crash), part 1
Message-Id: <E490D26A-0847-4079-95B9-F50E455D0CC7@colorremedies.com>
Date: Thu, 24 Jan 2013 23:00:46 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1359093648;
	bh=kQMdzXLDGA2BYmaHGiRF5X30YhUtskczo5VjogXWw48=;
	h=Received:Received:From:Content-Type:Subject:Message-Id:Date:To:
	Mime-Version;
	b=aWMiwpWpy8e19ZiLk+REcrvtzWR6YZ0mhG61A6VAUay+NSR/TCrJ19nSiw1Us1goh
	BxbzHMKyfNKONpyFBQrRjs3KpNbi1NdMYvMKFWLlBepplM3+hX/ezP/YeYmfNk5P7O
	LTF7i1yoiFhdjQf/kw8RYF0QPaEl976JCmtC9OV2YOOrcgRaDu5CtIS0C6inB+KGLy
	SBMAtTFFQfG4UYILqADOlGvvhpa9unDNyM1iXMC+ma9MhbRV6IPEzmGSUTDGojJ2SQ
	9ZA/sG92YdO3YOQ4gCdInQboBnt7mScC0OX4Rz4O1916jUxKgRIUDgc6dICWSC9VqA
	4BoVWh/6iF1SA==
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.32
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
X-List-Received-Date: Fri, 25 Jan 2013 06:01:01 -0000


Fedora 18, grub2-efi-2.00-13.fc18

When I choose any Mac OS X entry I get:

error: can't find command 'xnu_uuid'=20
error: can't find command 'xnu_kernel64'=20
error: can't find command 'xnu_kextdir'

Press any key to continue=85

I already know how I can fix this, I'm inquiring on what exactly is =
wrong and how it needs to get fixed in Fedora so it works.

1. The Fedora installed grubx64.efi doesn't have the necessary xnu =
modules baked into it. Should it? Or is it better for it to depend on =
finding the modules and loading them on demand?

2. The grubx64.efi prefix is looking on the ESP in =
/EFI/fedora/x86_64-efi for the modules. Is this the correct location for =
modules on (U)EFI systems?

3. The Fedora grub2-efi package doesn't install any modules to either =
location (not to the ESP, not to /boot/grub2). Should it?

4. The Fedora installer, doesn't call grub2-install, to cause the =
modules to be installed anywhere. Should it?

Clearly either the grubx64.efi needs the xnu mod files baked in, OR the =
modules need to be installed by the grub2 package in a location where =
grubx64.efi can find them; OR the installer needs to call grub2-install =
to get them installed to a location where grubx64.efi can find them. I'm =
just not clear where they are supposed to go on a (U)EFI system.

The grub2-install help description for --boot-directory=3D says they =
should go in /boot/grub2, apparently even on (U)EFI systems, not on the =
ESP. If I use this to direct it to /boot/efi, they still end up in the =
wrong place because a grub2 folder is created.

When I run grub2-install by itself, the modules are installed to =
/boot/grub2/x86_64-efi, but I also get a message:

/boot/efi doesn't look like an EFI partition.

So grub2-install presumably wanted to do something on the ESP? What? I =
see nothing written.  Is the failure because Fedora is using an HFS+ =
volume as the EFI System partition, grub2-install then falls back to =
installing modules into /boot/grub2?

Results from grub2-install --debug:


[root@f18s ~]# grub2-install --debug
+ setup_verbose=3D--verbose
+ efi_quiet=3D-q
+ '[' -z '' ']'
+ bootdir=3D/boot
+ '[' -n '' ']'
++ echo /boot/grub2
++ sed 's,//*,/,g'
+ grubdir=3D/boot/grub2
+ device_map=3D/boot/grub2/device.map
+ '[' x86_64-efi =3D i386-pc ']'
+ '[' x86_64-efi =3D sparc64-ieee1275 ']'
+ set /usr/bin/grub2-mkimage dummy
+ test -f /usr/bin/grub2-mkimage
+ :
+ '[' xefi =3D xefi ']'
+ test -n ''
+ test -d /boot/efi
++ /usr/sbin/grub2-probe --target=3Ddevice --device-map=3D /boot/efi
+ install_device=3D/dev/sda4
++ /usr/sbin/grub2-probe --target=3Ddevice --device-map=3D /boot
+ test x/dev/sda4 '!=3D' x/dev/sda6
+ efidir=3D/boot/efi
+ test -n /boot/efi
++ /usr/sbin/grub2-probe --target=3Dfs =
--device-map=3D/boot/grub2/device.map /boot/efi
+ efi_fs=3Dhfsplus
+ test xhfsplus =3D xfat
+ gettext_printf '%s doesn'\''t look like an EFI partition.\n' /boot/efi
+ gettext_printf_format=3D'%s doesn'\''t look like an EFI partition.\n'
+ shift
++ gettext '%s doesn'\''t look like an EFI partition.\n'
+ printf '%s doesn'\''t look like an EFI partition.\n' /boot/efi
/boot/efi doesn't look like an EFI partition.
+ efidir=3D
+ test -n ''
+ efidir=3D/boot/grub2
+ efi_distributor=3D
+ efi_file=3Dgrub.efi
+ mkdir -p /boot/grub2
+ mkdir -p /boot/grub2/x86_64-efi
+ test no =3D yes
+ test -f /boot/grub2/device.map
+ device_map=3D

I have previously fixed the missing modules part of this, but then get a =
kernel panic when choosing the OS X options. I'll discuss that part =
after I resolve where everything is supposed to go so I can file an =
appropriate Fedora bug, and the work around for where things should go =
in the future.


Chris Murphy=

