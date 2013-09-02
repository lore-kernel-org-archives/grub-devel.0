Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VGPqM-0007Z6-84
	for mharc-grub-devel@gnu.org; Mon, 02 Sep 2013 04:50:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46165)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGPqC-0007Qr-Bk
	for grub-devel@gnu.org; Mon, 02 Sep 2013 04:50:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGPq3-0005DC-BO
	for grub-devel@gnu.org; Mon, 02 Sep 2013 04:50:32 -0400
Received: from gate2.combitech.se ([146.75.247.197]:41361
	helo=weald2.air.saab.se) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGPq2-0005Bj-VS
	for grub-devel@gnu.org; Mon, 02 Sep 2013 04:50:23 -0400
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald2.air.saab.se (8.14.4/8.14.4) with ESMTP id r828oHQF008330
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 2 Sep 2013 10:50:17 +0200
Received: from corpappl741.corp.saab.se ([136.163.101.16])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id r828ndMN015165
	for <grub-devel@gnu.org>; Mon, 2 Sep 2013 10:49:39 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.137]) by
	corpappl741.corp.saab.se ([136.163.101.16]) with mapi id 14.03.0158.001;
	Mon, 2 Sep 2013 10:49:39 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: USB 1.0/1.1 devices on modern machines with only EHCI/XHCI.
Thread-Topic: USB 1.0/1.1 devices on modern machines with only EHCI/XHCI.
Thread-Index: Ac6khhy+4ZMkjubhSL6AzAk+3ww5eQBQC2eAAHy6cCA=
Date: Mon, 2 Sep 2013 08:49:39 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C5C5@corpappl747.corp.saab.se>
References: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C424@corpappl747.corp.saab.se>
	<522127F7.3050903@volny.cz>
In-Reply-To: <522127F7.3050903@volny.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: multipart/mixed;
	boundary="_002_BBCDB0B9B472124D9EED8CB900AA04CA1F91C5C5corpappl747corp_"
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r828ndMN015165
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=2.593, required 5, BAYES_50 0.80,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1378716581.2324@sRRAD6DY46v3fLI0hMx82w
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald2.air.saab.se [136.163.212.4]);
	Mon, 02 Sep 2013 10:50:17 +0200 (CEST)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 146.75.247.197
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
X-List-Received-Date: Mon, 02 Sep 2013 08:50:41 -0000

--_002_BBCDB0B9B472124D9EED8CB900AA04CA1F91C5C5corpappl747corp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Sorry Ales,

Here is a lsusb -vvv dump of the E6430 machine.
I meant to include it the first time.

BR,
Christian


--_002_BBCDB0B9B472124D9EED8CB900AA04CA1F91C5C5corpappl747corp_
Content-Type: application/x-gzip; name="dump.gz"
Content-Description: dump.gz
Content-Disposition: attachment; filename="dump.gz"; size=2290;
	creation-date="Mon, 02 Sep 2013 00:51:33 GMT";
	modification-date="Mon, 02 Sep 2013 00:51:32 GMT"
Content-Transfer-Encoding: base64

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
/D8CVc4YXHMAAA==

--_002_BBCDB0B9B472124D9EED8CB900AA04CA1F91C5C5corpappl747corp_--

