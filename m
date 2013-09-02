Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VGTKH-0005AV-Co
	for mharc-grub-devel@gnu.org; Mon, 02 Sep 2013 08:33:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35999)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGTK6-00059h-T0
	for grub-devel@gnu.org; Mon, 02 Sep 2013 08:33:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGTJw-0002nt-FD
	for grub-devel@gnu.org; Mon, 02 Sep 2013 08:33:38 -0400
Received: from weald.air.saab.se ([136.163.212.3]:47854)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGTJw-0002la-43
	for grub-devel@gnu.org; Mon, 02 Sep 2013 08:33:28 -0400
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r82CXQtA021296
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 2 Sep 2013 14:33:26 +0200
Received: from corpappl742.corp.saab.se ([136.163.101.17])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id r82CWbHp008683
	for <grub-devel@gnu.org>; Mon, 2 Sep 2013 14:32:37 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.137]) by
	corpappl742.corp.saab.se ([136.163.101.17]) with mapi id 14.03.0158.001;
	Mon, 2 Sep 2013 14:32:36 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH] Missing USB devices.
Thread-Topic: [PATCH] Missing USB devices.
Thread-Index: Ac6n2HFLFq2LJMWxRfORrsizFmYXdQ==
Date: Mon, 2 Sep 2013 12:32:35 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C60A@corpappl747.corp.saab.se>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: multipart/mixed;
	boundary="_002_BBCDB0B9B472124D9EED8CB900AA04CA1F91C60Acorpappl747corp_"
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r82CWbHp008683
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.793, required 5, PB_NE_FROMS 1.00,
	RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1378729958.57113@mYK/wPbqgciQVa3o6PgDaQ
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Mon, 02 Sep 2013 14:33:26 +0200 (CEST)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 136.163.212.3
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
X-List-Received-Date: Mon, 02 Sep 2013 12:33:47 -0000

--_002_BBCDB0B9B472124D9EED8CB900AA04CA1F91C60Acorpappl747corp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Found the bug after a couple of hours digging. Quite serious. Patch provide=
d.
Trivial but extremely irritating none the less.

Vladimir: Please apply.

Regards,
Christian

--_002_BBCDB0B9B472124D9EED8CB900AA04CA1F91C60Acorpappl747corp_
Content-Type: application/octet-stream; name="usb_hub_ports_20130902.patch"
Content-Description: usb_hub_ports_20130902.patch
Content-Disposition: attachment; filename="usb_hub_ports_20130902.patch";
	size=364; creation-date="Mon, 02 Sep 2013 12:30:46 GMT";
	modification-date="Mon, 02 Sep 2013 12:30:46 GMT"
Content-Transfer-Encoding: base64

SW5kZXg6IGdydWItY29yZS9idXMvdXNiL3VzYmh1Yi5jCj09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KLS0tIGdydWItY29y
ZS9idXMvdXNiL3VzYmh1Yi5jCShyZXZpc2lvbiA1MjI1KQorKysgZ3J1Yi1jb3JlL2J1cy91c2Iv
dXNiaHViLmMJKHdvcmtpbmcgY29weSkKQEAgLTQ4Niw3ICs0ODYsNyBAQAogewogICBncnViX3Vz
Yl9lcnJfdCBlcnI7CiAgIHVuc2lnbmVkIGk7Ci0gIGdydWJfdWludDhfdCBjaGFuZ2VkOworICBn
cnViX3VpbnQzMl90IGNoYW5nZWQ7CiAgIGdydWJfc2l6ZV90IGFjdHVhbCwgbGVuOwogCiAgIGlm
ICghZGV2LT5odWJfdHJhbnNmZXIpCg==

--_002_BBCDB0B9B472124D9EED8CB900AA04CA1F91C60Acorpappl747corp_--

