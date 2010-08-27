Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Op1J4-0003cl-8e
	for mharc-grub-devel@gnu.org; Fri, 27 Aug 2010 11:57:30 -0400
Received: from [140.186.70.92] (port=47411 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Op1Iw-0002Ia-5O
	for grub-devel@gnu.org; Fri, 27 Aug 2010 11:57:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1Op1Iq-0002VC-8d
	for grub-devel@gnu.org; Fri, 27 Aug 2010 11:57:21 -0400
Received: from master.dr.deshaw.com ([149.77.227.1]:53008)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1Op1Iq-0002Um-6X
	for grub-devel@gnu.org; Fri, 27 Aug 2010 11:57:16 -0400
Received: from winmail.deshaw.com ([149.77.228.32])
	by master.dr.deshaw.com (8.13.8+Sun/8.13.7/2.0.kim.desco.357) with
	ESMTP id o7RFvEEb000934
	for <grub-devel@gnu.org>; Fri, 27 Aug 2010 11:57:15 -0400 (EDT)
Received: from NYCMBX3.winmail.deshaw.com ([149.77.72.43]) by
	maildrcas1.winmail.deshaw.com ([149.77.228.32]) with mapi;
	Fri, 27 Aug 2010 11:57:14 -0400
From: "Turner, Ian" <Ian.Turner@deshaw.com>
To: "'grub-devel@gnu.org'" <grub-devel@gnu.org>
Date: Fri, 27 Aug 2010 11:57:13 -0400
Thread-Topic: Bug report: PXE blocksize
Thread-Index: ActGAIPyvoVVp+1WTfako3tqAgI3kw==
Message-ID: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFBF@NYCMBX3.winmail.deshaw.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Bug report: PXE blocksize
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
X-List-Received-Date: Fri, 27 Aug 2010 15:57:28 -0000

Hello list,

There seem to be a couple of problems with this variable:

1. The variable name in the code is pxe_blksize, whereas the info file refe=
rences net_pxe_blksize.
2. Changing the blocksize from within a config file which is itself sourced=
 from TFTP breaks the transfer of the remainder of that file, because grub_=
pxe_read() references the grub_pxe_blksize variable at each packet.

Issue #2 can be resolved just by changing the grub_pxe_read() reference to =
grub_pxe_blksize to reference data->block_size instead.

This is in the newreloc branch.

Cheers,

--Ian

