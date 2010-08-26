Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OolVK-0002EH-Bs
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2010 19:05:06 -0400
Received: from [140.186.70.92] (port=34674 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OolVH-0002D6-0U
	for grub-devel@gnu.org; Thu, 26 Aug 2010 19:05:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1OolVF-00034x-Qc
	for grub-devel@gnu.org; Thu, 26 Aug 2010 19:05:02 -0400
Received: from master.nyc.deshaw.com ([149.77.10.1]:33529)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1OolVF-00034q-Ey
	for grub-devel@gnu.org; Thu, 26 Aug 2010 19:05:01 -0400
Received: from winmail.deshaw.com ([149.77.228.32])
	by master.nyc.deshaw.com (8.13.8+Sun/8.13.7/2.0.kim.desco.357) with
	ESMTP id o7QN50gc008472
	for <grub-devel@gnu.org>; Thu, 26 Aug 2010 19:05:00 -0400 (EDT)
Received: from NYCMBX3.winmail.deshaw.com ([149.77.72.43]) by
	maildrcas1.winmail.deshaw.com ([149.77.228.32]) with mapi;
	Thu, 26 Aug 2010 19:04:59 -0400
From: "Turner, Ian" <Ian.Turner@deshaw.com>
To: "'grub-devel@gnu.org'" <grub-devel@gnu.org>
Date: Thu, 26 Aug 2010 19:04:59 -0400
Thread-Topic: Chain-booting PXE bootloaders
Thread-Index: ActFcxuAAEMKjEVuSxqNeY5kDa3BRA==
Message-ID: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFB5@NYCMBX3.winmail.deshaw.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Chain-booting PXE bootloaders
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
X-List-Received-Date: Thu, 26 Aug 2010 23:05:04 -0000

Hello all,

We're trying to chainload PXE bootloaders. This is required in order to net=
boot Windows or DOS, and is also useful for Solaris jumpstart builds. Is th=
is feature supported by GRUB? Simply running the following command line cau=
ses GRUB to read the configuration file the TFTP server, then either hang o=
r reboot:

chainloader --force /path/to/pxelinux.0
boot

Thanks in advance for your thoughts.

--Ian Turner

