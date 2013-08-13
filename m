Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V9DJr-0008Rt-2t
	for mharc-grub-devel@gnu.org; Tue, 13 Aug 2013 08:03:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40937)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V9DJh-0008Pw-Uk
	for grub-devel@gnu.org; Tue, 13 Aug 2013 08:03:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V9DJZ-0005pC-Rs
	for grub-devel@gnu.org; Tue, 13 Aug 2013 08:03:13 -0400
Received: from mga03.intel.com ([143.182.124.21]:43957)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1V9DJZ-0005od-IH
	for grub-devel@gnu.org; Tue, 13 Aug 2013 08:03:05 -0400
Received: from azsmga001.ch.intel.com ([10.2.17.19])
	by azsmga101.ch.intel.com with ESMTP; 13 Aug 2013 05:03:02 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.89,868,1367996400"; d="scan'208";a="345658898"
Received: from irsmsx103.ger.corp.intel.com ([163.33.3.157])
	by azsmga001.ch.intel.com with ESMTP; 13 Aug 2013 05:03:01 -0700
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.157]) by
	IRSMSX103.ger.corp.intel.com ([169.254.3.49]) with mapi id
	14.03.0123.003; Tue, 13 Aug 2013 13:03:00 +0100
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, "Vladimir
	'f-coder/phcoder' Serbinenko" <phcoder@gmail.com>
Subject: RE: Some questions about GRUB
Thread-Topic: Some questions about GRUB
Thread-Index: Ac6IdaCw1mFaPENdTAWTgWtwKxAl2wAC73sAAC/9/7D///omAP/ibvig/8Sx9hA=
Date: Tue, 13 Aug 2013 12:02:59 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B0D7BA2@IRSMSX104.ger.corp.intel.com>
References: <67BFA875989E5748A862DFF55409F2A21B0D4B5C@IRSMSX104.ger.corp.intel.com>
	<51EFFEDE.60202@gmail.com>
	<67BFA875989E5748A862DFF55409F2A21B0D4F6A@IRSMSX104.ger.corp.intel.com>
	<51F13C08.1080201@gmail.com>
	<67BFA875989E5748A862DFF55409F2A21B0D7B1A@IRSMSX104.ger.corp.intel.com>
In-Reply-To: <67BFA875989E5748A862DFF55409F2A21B0D7B1A@IRSMSX104.ger.corp.intel.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [163.33.239.181]
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.182.124.21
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
X-List-Received-Date: Tue, 13 Aug 2013 12:03:21 -0000

Hvuuuuussssh... I am missing entire autogen 5.10.x package!

Sorry! :(

Zoran
_______
Most of The Time you should be "intel inside" to be capable to think "out o=
f the box".

-----Original Message-----
From: grub-devel-bounces+zoran.stojsavljevic=3Dintel.com@gnu.org [mailto:gr=
ub-devel-bounces+zoran.stojsavljevic=3Dintel.com@gnu.org] On Behalf Of Stoj=
savljevic, Zoran
Sent: Tuesday, August 13, 2013 11:54 AM
To: The development of GNU GRUB; Vladimir 'f-coder/phcoder' Serbinenko
Subject: RE: Some questions about GRUB

Hello Vladimir,

I managed to download GNU bazaar bzr and upgrade my Fedora 18 VM with this =
package. Then I executed the command:
bzr branch http://bzr.savannah.gnu.org/r/grub/trunk/grub

And downloaded latest GRUB 5091 source code tree revision, as you pointed t=
o me:
http://bzr.savannah.gnu.org/lh/grub/trunk/grub/changes

I executed configure as: [zoran@localhost grub]$ ./configure --with-platfor=
m=3Dcoreboot --prefix=3D/usr/local --sysconfdir=3D/etc Then I started make.=
 The following error appeared:
make[4]: Leaving directory `/home/zoran/projects/grub-devel/grub/grub-core/=
gnulib'
make[3]: Leaving directory `/home/zoran/projects/grub-devel/grub/grub-core/=
gnulib'
make[2]: Leaving directory `/home/zoran/projects/grub-devel/grub/grub-core/=
gnulib'
Making all in .
make[2]: Entering directory `/home/zoran/projects/grub-devel/grub'
make[2]: *** No rule to make target `grub-mkconfig_lib', needed by `all-am'=
.  Stop.
make[2]: Leaving directory `/home/zoran/projects/grub-devel/grub'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/home/zoran/projects/grub-devel/grub'
make: *** [all] Error 2

I use latest upgrades from Fedora 18 (some packages version):
gcc version 4.7.2 20121109 (Red Hat 4.7.2-8) (GCC) GNU Make 3.82 gettext (G=
NU gettext-runtime) 0.18.1 flex 2.5.36 Python 2.7.3 autoconf (GNU Autoconf)=
 2.69 automake (GNU automake) 1.12.2

Any clue (anybody) why this does happen?

Thank you,
Zoran
_______
Most of The Time you should be "intel inside" to be capable to think "out o=
f the box".

Intel GmbH
Dornacher Strasse 1
85622 Feldkirchen/Muenchen, Deutschland
Sitz der Gesellschaft: Feldkirchen bei Muenchen
Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk
Registergericht: Muenchen HRB 47456
Ust.-IdNr./VAT Registration No.: DE129385895 Citibank Frankfurt a.M. (BLZ 5=
02 109 00) 600119052 _______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel
Intel GmbH
Dornacher Strasse 1
85622 Feldkirchen/Muenchen, Deutschland
Sitz der Gesellschaft: Feldkirchen bei Muenchen
Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk
Registergericht: Muenchen HRB 47456
Ust.-IdNr./VAT Registration No.: DE129385895
Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052


