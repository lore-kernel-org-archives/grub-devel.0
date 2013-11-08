Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Venjm-0004u1-LU
	for mharc-grub-devel@gnu.org; Fri, 08 Nov 2013 10:12:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36655)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1Venjb-0004kS-IR
	for grub-devel@gnu.org; Fri, 08 Nov 2013 10:12:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VenjT-0007bW-01
	for grub-devel@gnu.org; Fri, 08 Nov 2013 10:12:31 -0500
Received: from weald.air.saab.se ([136.163.212.3]:53359)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VenjS-0007Xs-EE
	for grub-devel@gnu.org; Fri, 08 Nov 2013 10:12:22 -0500
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id rA8FCAc0015617
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 8 Nov 2013 16:12:11 +0100
Received: from corpappl741.corp.saab.se ([136.163.101.16])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id rA8FC6Qa019662
	for <grub-devel@gnu.org>; Fri, 8 Nov 2013 16:12:06 +0100
Received: from CORPAPPL747.corp.saab.se ([169.254.4.137]) by
	corpappl741.corp.saab.se ([136.163.101.16]) with mapi id 14.03.0158.001;
	Fri, 8 Nov 2013 16:12:05 +0100
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: term/at_keyboard.c / 8042 probe and bailout.
Thread-Topic: term/at_keyboard.c / 8042 probe and bailout.
Thread-Index: Ac7clOJVSkysJq7/Q0+ZWPgn84gUuQ==
Date: Fri, 8 Nov 2013 15:12:04 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F946970@corpappl747.corp.saab.se>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: rA8FC6Qa019662
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.293, required 5, BAYES_00 -0.50,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1384528326.27561@+elUv+1G7ECQZHQyP9vW+g
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Fri, 08 Nov 2013 16:12:11 +0100 (CET)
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
X-List-Received-Date: Fri, 08 Nov 2013 15:12:40 -0000

Hi.

Modern machines might not have an 8042 controller (or emulated one) listeni=
ng at port 60/64.
The current code assumes that the controller exists if you have inserted th=
e module and activated the terminal.
This behaviour causes GRUB to hang on one of my Core i7 machines.
A backoff at failure -> dead terminal or bailout at probe would be a better=
 solution.

Regards,
Christian

