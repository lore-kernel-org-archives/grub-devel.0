Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VsT2F-0006T5-A1
	for mharc-grub-devel@gnu.org; Mon, 16 Dec 2013 02:56:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47191)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VsT28-0006Si-9w
	for grub-devel@gnu.org; Mon, 16 Dec 2013 02:56:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VsT22-00071E-Gp
	for grub-devel@gnu.org; Mon, 16 Dec 2013 02:56:08 -0500
Received: from mga14.intel.com ([143.182.124.37]:64666)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VsT22-00070e-A9
	for grub-devel@gnu.org; Mon, 16 Dec 2013 02:56:02 -0500
Received: from fmsmga001.fm.intel.com ([10.253.24.23])
	by azsmga102.ch.intel.com with ESMTP; 15 Dec 2013 23:55:59 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.95,493,1384329600"; d="scan'208";a="444858417"
Received: from irsmsx101.ger.corp.intel.com ([163.33.3.153])
	by fmsmga001.fm.intel.com with ESMTP; 15 Dec 2013 23:55:36 -0800
Received: from irsmsx105.ger.corp.intel.com (163.33.3.28) by
	IRSMSX101.ger.corp.intel.com (163.33.3.153) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Mon, 16 Dec 2013 07:54:10 +0000
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.135]) by
	IRSMSX105.ger.corp.intel.com ([169.254.7.215]) with mapi id
	14.03.0123.003; Mon, 16 Dec 2013 07:54:11 +0000
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: GRUB configure option --with-platform=coreboot
Thread-Topic: GRUB configure option --with-platform=coreboot
Thread-Index: AQHO+A/aAFiT0W1NKEStkNMKYxqUSppWd2KQ
Date: Mon, 16 Dec 2013 07:54:09 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B141868@IRSMSX104.ger.corp.intel.com>
References: <67BFA875989E5748A862DFF55409F2A21B141344@IRSMSX104.ger.corp.intel.com>
	<CAEaD8JMrZDyo3QMMfW7qTH5UygowCH8vFVh+0-X-zNC6x0+cxw@mail.gmail.com>
In-Reply-To: <CAEaD8JMrZDyo3QMMfW7qTH5UygowCH8vFVh+0-X-zNC6x0+cxw@mail.gmail.com>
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
X-Received-From: 143.182.124.37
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
X-List-Received-Date: Mon, 16 Dec 2013 07:56:14 -0000

Vladimir writes: "Short answer: libfreetype-dev. I'll make message a little=
 bit more informative"

Please, do so.

Thank you,
Zoran
_______
Most of The Time you should be "intel inside" to be capable to think "out o=
f the box".

From: grub-devel-bounces+zoran.stojsavljevic=3Dintel.com@gnu.org [mailto:gr=
ub-devel-bounces+zoran.stojsavljevic=3Dintel.com@gnu.org] On Behalf Of Vlad=
imir 'phcoder' Serbinenko
Sent: Friday, December 13, 2013 3:30 PM
To: The development of GNU GRUB
Subject: Re: GRUB configure option --with-platform=3Dcoreboot
Short answer: libfreetype-dev. I'll make message a little bit more informat=
ive
On Dec 13, 2013 3:17 PM, "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.=
com> wrote:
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


