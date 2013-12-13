Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VrTYd-0002GX-AU
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2013 09:17:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58124)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VrTYU-0002Ct-RP
	for grub-devel@gnu.org; Fri, 13 Dec 2013 09:17:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VrTYM-000227-Ff
	for grub-devel@gnu.org; Fri, 13 Dec 2013 09:17:26 -0500
Received: from mga02.intel.com ([134.134.136.20]:26806)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VrTYM-00021r-9i
	for grub-devel@gnu.org; Fri, 13 Dec 2013 09:17:18 -0500
Received: from orsmga002.jf.intel.com ([10.7.209.21])
	by orsmga101.jf.intel.com with ESMTP; 13 Dec 2013 06:17:15 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.95,479,1384329600"; d="scan'208";a="451847745"
Received: from irsmsx102.ger.corp.intel.com ([163.33.3.155])
	by orsmga002.jf.intel.com with ESMTP; 13 Dec 2013 06:17:14 -0800
Received: from irsmsx153.ger.corp.intel.com (163.33.192.75) by
	IRSMSX102.ger.corp.intel.com (163.33.3.155) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Fri, 13 Dec 2013 14:17:12 +0000
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.135]) by
	IRSMSX153.ger.corp.intel.com ([169.254.9.129]) with mapi id
	14.03.0123.003; Fri, 13 Dec 2013 14:17:11 +0000
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: GRUB configure option --with-platform=coreboot 
Thread-Topic: GRUB configure option --with-platform=coreboot 
Thread-Index: Ac74DYMXPdbl8ERfS5u4AmT2t/QYdQ==
Date: Fri, 13 Dec 2013 14:17:11 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B141344@IRSMSX104.ger.corp.intel.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [163.33.239.180]
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 134.134.136.20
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
X-List-Received-Date: Fri, 13 Dec 2013 14:17:34 -0000

Hello,

So far, I was able to manage to understand how to configure and update/upgr=
ade GRUB in various scenarios.

Today, I again did git clone grub development master tree (snapshot), and t=
ried to configure for platform coreboot, instead configuring for i386-pc.

After performing ./autogen.sh I executed:
./configure --with-platform=3Dcoreboot --prefix=3D/usr/local --sysconfdir=
=3D/etc

The following error poped up: configure: error: qemu, powerpc-ieee1275, cor=
eboot and loongson ports needs build-time grub-mkfont

I went to investigate a bit, and found that script configure.ac expects to =
have ready/available tool/script called: grub-mkfont.

In fact, I do not have this one in my /usr (as for example /usr/local/sbin/=
grub-mkconfig):
[zoran@localhost usr]$ pwd
/usr
[zoran@localhost usr]$ find . -name grub-mkconfig
find: `./libexec/initscripts/legacy-actions/auditd': Permission denied
find: `./lib/firewalld': Permission denied
./local/sbin/grub-mkconfig
find: `./share/polkit-1/rules.d': Permission denied
[zoran@localhost usr]$ find . -name grub-mkfont
find: `./libexec/initscripts/legacy-actions/auditd': Permission denied
find: `./lib/firewalld': Permission denied
find: `./share/polkit-1/rules.d': Permission denied
[zoran@localhost usr]$

Question: how to fix this error? How to obtain script called grub-mkfont? I=
s there any known workaround for this?

YES, it is good to have SeaBIOS as Coreboot payload, since using FSP + Core=
boot + SeaBIOS I can boot both Win7/Win8.x as well as Linux via GRUB, but I=
 wanted also to try GRUB as payload to Coreboot!

Thank you,
Zoran

Intel GmbH
Dornacher Strasse 1
85622 Feldkirchen/Muenchen, Deutschland
Sitz der Gesellschaft: Feldkirchen bei Muenchen
Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk
Registergericht: Muenchen HRB 47456
Ust.-IdNr./VAT Registration No.: DE129385895
Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052


