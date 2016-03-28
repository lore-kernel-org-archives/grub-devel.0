Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1akdKp-0007TP-5w
	for mharc-grub-devel@gnu.org; Mon, 28 Mar 2016 16:00:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38557)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1akdKn-0007TC-5C
	for grub-devel@gnu.org; Mon, 28 Mar 2016 16:00:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1akdKj-0001yV-Nl
	for grub-devel@gnu.org; Mon, 28 Mar 2016 16:00:21 -0400
Received: from g1t5424.austin.hp.com ([15.216.225.54]:39705)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1akdKj-0001wq-IM
	for grub-devel@gnu.org; Mon, 28 Mar 2016 16:00:17 -0400
Received: from G1W8107.americas.hpqcorp.net (g1w8107.austin.hp.com
	[16.193.72.59]) (using TLSv1.2 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by g1t5424.austin.hp.com (Postfix) with ESMTPS id 9DFAA44
	for <grub-devel@gnu.org>; Mon, 28 Mar 2016 20:00:10 +0000 (UTC)
Received: from G1W8107.americas.hpqcorp.net (2002:10c1:483b::10c1:483b) by
	G1W8107.americas.hpqcorp.net (2002:10c1:483b::10c1:483b) with Microsoft
	SMTP Server (TLS) id 15.0.1076.9; Mon, 28 Mar 2016 20:00:09 +0000
Received: from G9W3616.americas.hpqcorp.net (16.216.186.51) by
	G1W8107.americas.hpqcorp.net (16.193.72.59) with Microsoft SMTP Server
	(TLS)
	id 15.0.1076.9 via Frontend Transport; Mon, 28 Mar 2016 20:00:09 +0000
Received: from G9W0745.americas.hpqcorp.net ([169.254.3.239]) by
	G9W3616.americas.hpqcorp.net ([16.216.186.51]) with mapi id
	14.03.0169.001; Mon, 28 Mar 2016 20:00:09 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: build error - grub_crypto_get_random in xnu
Thread-Topic: build error - grub_crypto_get_random in xnu
Thread-Index: AdGJLEibFY/BecojRW2+UYYFN97eaQ==
Date: Mon, 28 Mar 2016 20:00:08 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40295C389D6A@G9W0745.americas.hpqcorp.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.210.48.36]
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.216.225.54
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
X-List-Received-Date: Mon, 28 Mar 2016 20:00:22 -0000

After patch 22aa31bcc33, I get this build error:

mv syminfo.lst.new syminfo.lst
cat syminfo.lst | sort | gawk -f ./genmoddep.awk > moddep.lst || (rm -f mod=
dep.lst; exit 1)
grub_crypto_get_random in xnu is not defined
Makefile:42418: recipe for target 'moddep.lst' failed
make[3]: *** [moddep.lst] Error 1
make[3]: Leaving directory '/home/xyz/sw/grub/grub-core'


---
Robert Elliott, HPE Persistent Memory



