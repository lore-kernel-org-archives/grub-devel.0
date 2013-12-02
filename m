Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnVa8-00049z-Ny
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 10:38:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54430)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VnVZy-00042F-8T
	for grub-devel@gnu.org; Mon, 02 Dec 2013 10:38:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VnVZp-0007G4-Ma
	for grub-devel@gnu.org; Mon, 02 Dec 2013 10:38:34 -0500
Received: from mga11.intel.com ([192.55.52.93]:32114)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1VnVZp-00077M-Go
	for grub-devel@gnu.org; Mon, 02 Dec 2013 10:38:25 -0500
Received: from fmsmga002.fm.intel.com ([10.253.24.26])
	by fmsmga102.fm.intel.com with ESMTP; 02 Dec 2013 07:38:21 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.93,811,1378882800"; d="scan'208";a="443221026"
Received: from irsmsx102.ger.corp.intel.com ([163.33.3.155])
	by fmsmga002.fm.intel.com with ESMTP; 02 Dec 2013 07:38:20 -0800
Received: from irsmsx153.ger.corp.intel.com (163.33.192.75) by
	IRSMSX102.ger.corp.intel.com (163.33.3.155) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Mon, 2 Dec 2013 15:38:17 +0000
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.135]) by
	IRSMSX153.ger.corp.intel.com ([169.254.9.129]) with mapi id
	14.03.0123.003; Mon, 2 Dec 2013 15:38:17 +0000
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: How to implant in GRUB 1.96 and GRUB 2.00+ kernel command from GRUB
	0.97?
Thread-Topic: How to implant in GRUB 1.96 and GRUB 2.00+ kernel command from
	GRUB 0.97?
Thread-Index: Ac7vdH8NlQCL5wKkSMau8DlXkinnSA==
Date: Mon, 2 Dec 2013 15:38:16 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B13CB10@IRSMSX104.ger.corp.intel.com>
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
X-Received-From: 192.55.52.93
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
X-List-Received-Date: Mon, 02 Dec 2013 15:38:43 -0000

Hello,

I have old 32bit GRUB version 0.97 installed long time ago on HDD. I am add=
ing to it 32bit kernels for testing with the command: linux (hd0, 1)/images=
/bzImage_x.y.z [options] ...<cr>

I was able to add and boot standalone Bare Metal environment (around 60KB i=
n size) using the following two lines:
kernel (hd0,1)/images/kernel<cr>
boot<cr>

This does boot my CPUs to use cases I would like them to execute.

I tried the same for GRUB version 1.96, but this does not work anymore! Did=
 not try it for GRUB 2.00+...

The question is: what are the substitutes for commands (in GRUB 0.97):  ker=
nel (hd0,1)/images/kernel<cr> boot<cr>
[1] For GRUB 1.96?
[2] For GRUB 2.00+?

Thank you in advance,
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
Ust.-IdNr./VAT Registration No.: DE129385895
Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052


