Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VsXiF-0006lv-EJ
	for mharc-grub-devel@gnu.org; Mon, 16 Dec 2013 07:55:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56050)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VsXi4-0006lY-Tx
	for grub-devel@gnu.org; Mon, 16 Dec 2013 07:55:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VsXhv-00048O-S3
	for grub-devel@gnu.org; Mon, 16 Dec 2013 07:55:44 -0500
Received: from gate2.combitech.se ([146.75.247.197]:59026
	helo=weald2.air.saab.se) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VsXhv-00045x-HO
	for grub-devel@gnu.org; Mon, 16 Dec 2013 07:55:35 -0500
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald2.air.saab.se (8.14.4/8.14.4) with ESMTP id rBGCtJOY013874
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 16 Dec 2013 13:55:19 +0100
Received: from corpappl743.corp.saab.se ([136.163.101.18])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id rBGCrTQt030484
	for <grub-devel@gnu.org>; Mon, 16 Dec 2013 13:53:29 +0100
Received: from CORPAPPL747.corp.saab.se ([169.254.4.13]) by
	corpappl743.corp.saab.se ([136.163.101.18]) with mapi id 14.03.0158.001;
	Mon, 16 Dec 2013 13:53:29 +0100
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH] EHCI/USBMS corrections
Thread-Topic: [PATCH] EHCI/USBMS corrections
Thread-Index: AQHO9+M0Z9KSp5OdukaQgjPWZOh0+ZpWy0ew
Date: Mon, 16 Dec 2013 12:53:29 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F95D181@corpappl747.corp.saab.se>
References: <52AACEDA.9060201@volny.cz>
In-Reply-To: <52AACEDA.9060201@volny.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: rBGCrTQt030484
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.792, required 5, BAYES_40 -0.00,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1387803213.93409@t7ZwgKD2npuy3OU+lTTSzA
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald2.air.saab.se [136.163.212.4]);
	Mon, 16 Dec 2013 13:55:19 +0100 (CET)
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
X-List-Received-Date: Mon, 16 Dec 2013 12:55:53 -0000

Ale=B9,

On my client, the patch looks truncated. I don't feel like rewriting it by =
hand.
Can you encapsulate it somehow? I'd like to try too. Just to get some gener=
ic feel for the patch, not that I have any current major problems.

Regards,
Christian

