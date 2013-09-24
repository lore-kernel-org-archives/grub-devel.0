Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VONDp-0006kN-6o
	for mharc-grub-devel@gnu.org; Tue, 24 Sep 2013 03:39:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54214)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VONDf-0006in-6p
	for grub-devel@gnu.org; Tue, 24 Sep 2013 03:39:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VONDW-0000yx-KY
	for grub-devel@gnu.org; Tue, 24 Sep 2013 03:39:39 -0400
Received: from weald.air.saab.se ([136.163.212.3]:36720)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VONDW-0000xr-9x
	for grub-devel@gnu.org; Tue, 24 Sep 2013 03:39:30 -0400
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r8O7dI9K004257
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 24 Sep 2013 09:39:18 +0200
Received: from corpappl741.corp.saab.se ([136.163.101.16])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id r8O7dA2x015081
	for <grub-devel@gnu.org>; Tue, 24 Sep 2013 09:39:11 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.152]) by
	corpappl741.corp.saab.se ([136.163.101.16]) with mapi id 14.03.0158.001;
	Tue, 24 Sep 2013 09:39:10 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: grub_video_blit_bitmap - mouse pointer implementation.
Thread-Topic: grub_video_blit_bitmap - mouse pointer implementation.
Thread-Index: Ac64+IIlkng7iyoxRri5fcbxe3l43Q==
Date: Tue, 24 Sep 2013 07:39:10 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F929E2A@corpappl747.corp.saab.se>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r8O7dA2x015081
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.293, required 5, BAYES_00 -0.50,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1380613151.52273@ZFtEcnjjUR7epTh0ds6R/w
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Tue, 24 Sep 2013 09:39:18 +0200 (CEST)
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
X-List-Received-Date: Tue, 24 Sep 2013 07:39:47 -0000

Hi.

I'm trying to draw a mouse pointer in GRUB. My problem is that the mouse is=
 a little bit special.
I would like to draw that bitmap last and ask damaged bitmaps to do refresh=
 when refreshing the mouse pointer.
But GRUB does not work that way (Or have I misunderstood? I'd prefer not to=
 refresh all bitmaps!)
So what I would temporarily want is a way to copy framebuffer data for the =
mouse-driver to store when undoing the damage.
This probably won't work in all situations, but it's still better than noth=
ing.
GRUB has no functions to extract framebuffer data into a bitmap for the hig=
er levels to use later.
So far I have a fully working mouse but it leaves "snail trails" on other b=
itmaps. :)
Does anyone have any hints?

/Christian


