Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RLuAc-00033B-4Y
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2011 06:05:14 -0400
Received: from eggs.gnu.org ([140.186.70.92]:50781)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <johan.lenthamre@saabgroup.com>) id 1RLuAW-00030y-4I
	for Grub-devel@gnu.org; Thu, 03 Nov 2011 06:05:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <johan.lenthamre@saabgroup.com>) id 1RLuAQ-0000yC-R3
	for Grub-devel@gnu.org; Thu, 03 Nov 2011 06:05:08 -0400
Received: from weald.air.saab.se ([136.163.212.3]:45589)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <johan.lenthamre@saabgroup.com>) id 1RLuAQ-0000x0-I1
	for Grub-devel@gnu.org; Thu, 03 Nov 2011 06:05:02 -0400
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald.air.saab.se (8.13.6/8.13.6) with ESMTP id pA3A4sCC011599
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <Grub-devel@gnu.org>; Thu, 3 Nov 2011 11:04:54 +0100
Received: from corpappl743.corp.saab.se ([136.163.101.18])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id pA3A4nVR028604
	for <Grub-devel@gnu.org>; Thu, 3 Nov 2011 11:04:49 +0100
Received: from CORPAPPL747.corp.saab.se ([169.254.4.228]) by
	corpappl743.corp.saab.se ([136.163.101.18]) with mapi id 14.01.0289.001;
	Thu, 3 Nov 2011 11:04:49 +0100
From: Lenthamre Johan <johan.lenthamre@saabgroup.com>
To: "Grub-devel@gnu.org" <Grub-devel@gnu.org>
Subject: Stall due to babble when reading card ATR from CCID device using UHCI
Thread-Topic: Stall due to babble when reading card ATR from CCID device
	using UHCI
Thread-Index: AcyaEAQR4WnEWUbjTZKq2TCe+2f3eA==
Date: Thu, 3 Nov 2011 10:04:47 +0000
Message-ID: <337158B407DC184B80C1AAF740ABE8A701B2BD@corpappl747.corp.saab.se>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.77.171]
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: pA3A4nVR028604
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=0.293, required 5, BAYES_00 -0.50,
	RDNS_NONE 0.79)
X-Saab-MailScanner-From: johan.lenthamre@saabgroup.com
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.0rc2
	(weald.air.saab.se [136.163.212.3]);
	Thu, 03 Nov 2011 11:04:54 +0100 (CET)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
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
X-List-Received-Date: Thu, 03 Nov 2011 10:05:12 -0000

Hi,

When reading card ATR from a CCID device (RDR_to_PC_DataBlock), the bulk-in=
 endpoint is stalled due to babble. I still get the complete ATR though. I'=
ve successfully issued other commands, such as PC_to_RDR_GetSlotStatus and =
read back the result ok. The reader is a 2.0 device plugged into a 1.1 cont=
roller using GRUB's UHCI driver. The TD status is 0x18500009; stall + babbl=
e. I am not really sure where to go from here or where to start looking. An=
y hints are appreciated.

Clear halt doesn't solve the issue.

BR

/Johan

---------------------------------------
Johan Lenthamre
Software Engineer
Command and Control Systems Division
Security and Defence Solutions
Telephone: +46 8 5808 4818
Mobile: +46 73 437 4818
johan.lenthamre@saabgroup.com=20
Saab
Nettov=E4gen 6
SE-175 88 J=E4rf=E4lla
www.saabgroup.com=20
---------------------------------------
This e-mail is private and confidential between the sender and the addresse=
e. In the event of misdirection, the recipient is prohibited from using, co=
pying or disseminating it or any information in it. Please notify the above=
 of any such misdirection.



