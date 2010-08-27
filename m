Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OomvK-0002Sm-Hn
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2010 20:36:02 -0400
Received: from [140.186.70.92] (port=54242 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OomvI-0002Sh-FA
	for grub-devel@gnu.org; Thu, 26 Aug 2010 20:36:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1OomvH-0005fW-Cg
	for grub-devel@gnu.org; Thu, 26 Aug 2010 20:36:00 -0400
Received: from master.dr.deshaw.com ([149.77.227.1]:62658)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1OomvH-0005fP-AC
	for grub-devel@gnu.org; Thu, 26 Aug 2010 20:35:59 -0400
Received: from winmail.deshaw.com ([149.77.72.51])
	by master.dr.deshaw.com (8.13.8+Sun/8.13.7/2.0.kim.desco.357) with
	ESMTP id o7R0ZwFJ003351
	for <grub-devel@gnu.org>; Thu, 26 Aug 2010 20:35:58 -0400 (EDT)
Received: from NYCMBX3.winmail.deshaw.com ([149.77.72.43]) by
	mailnychts1.winmail.deshaw.com ([149.77.72.51]) with mapi;
	Thu, 26 Aug 2010 20:35:58 -0400
From: "Turner, Ian" <Ian.Turner@deshaw.com>
To: "'grub-devel@gnu.org'" <grub-devel@gnu.org>
Date: Thu, 26 Aug 2010 20:35:57 -0400
Thread-Topic: Problems booting Solaris 10 U8 with GRUB
Thread-Index: ActFf9A8ECKwAiwNQmyG+BWhsbXFcw==
Message-ID: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFBA@NYCMBX3.winmail.deshaw.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Problems booting Solaris 10 U8 with GRUB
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
X-List-Received-Date: Fri, 27 Aug 2010 00:36:01 -0000

It looks like the command-line arguments are not getting passed through. So=
laris is looking for an amd64 kernel even though I specified not to on the =
command line.

Grub configuration:

menuentry "Solaris 10" {
    set root=3D(pxe)
    set kernel=3D"/sun/boot/pxefiles/multiboot"
    set module=3D"/sun/boot/pxefiles/x86.miniroot "
    echo "Loading ${kernel} ..."
    multiboot ${kernel} kernel/unix -v -B
    echo "Loading ${module} ..."
    module ${module}
    echo "Booting Solaris ..."
    boot
}

Grub seems to run fine, but then I get:

Panic: cannot open kernel/amd64/unix
Press any key to reboot

Note that this works fine using the Sun-provided pxegrub, which is based on=
 0.9x. Thoughts?

--Ian

