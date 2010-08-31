Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqWNy-0002k5-Eb
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 15:20:46 -0400
Received: from [140.186.70.92] (port=35527 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqWNv-0002jY-Tm
	for grub-devel@gnu.org; Tue, 31 Aug 2010 15:20:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1OqWNu-0006Zj-QU
	for grub-devel@gnu.org; Tue, 31 Aug 2010 15:20:43 -0400
Received: from master.dr.deshaw.com ([149.77.227.1]:48383)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1OqWNu-0006Zf-NF
	for grub-devel@gnu.org; Tue, 31 Aug 2010 15:20:42 -0400
Received: from winmail.deshaw.com ([149.77.72.51])
	by master.dr.deshaw.com (8.13.8+Sun/8.13.7/2.0.kim.desco.357) with
	ESMTP id o7VJKgtN019865
	for <grub-devel@gnu.org>; Tue, 31 Aug 2010 15:20:42 -0400 (EDT)
Received: from NYCMBX3.winmail.deshaw.com ([149.77.72.43]) by
	mailnychts1.winmail.deshaw.com ([149.77.72.51]) with mapi;
	Tue, 31 Aug 2010 15:20:42 -0400
From: "Turner, Ian" <Ian.Turner@deshaw.com>
To: "'The development of GNU GRUB'" <grub-devel@gnu.org>
Date: Tue, 31 Aug 2010 15:20:41 -0400
Thread-Topic: status of grub netboot in GRUB2
Thread-Index: ActJQRijjOSUWkoSRc6hPmVUsy4D3wAAFwHw
Message-ID: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFE1@NYCMBX3.winmail.deshaw.com>
References: <COL116-W35B5396B6E6649360C79C4A38A0@phx.gbl>
	<20100831191616.GE2632@caffeine.csclub.uwaterloo.ca>
In-Reply-To: <20100831191616.GE2632@caffeine.csclub.uwaterloo.ca>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: RE: status of grub netboot in GRUB2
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
X-List-Received-Date: Tue, 31 Aug 2010 19:20:45 -0000

> What is the point of having a bootloader that needs to sit on a disk on
> a box, when then network boots?  With PXE and the like you don't need
> any disk and means you are really net booting.

In all fairness, this is useful if you want to network-boot a box for OS in=
stallation but do not control the DHCP servers on the network. But I suspec=
t you can boot GRUB from physical media and then still activate the PXE mod=
ule afterwards.

--Ian

