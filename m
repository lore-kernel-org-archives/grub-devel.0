Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhuOY-0002da-6Z
	for mharc-grub-devel@gnu.org; Wed, 17 Feb 2010 19:37:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhuOV-0002dG-Vr
	for grub-devel@gnu.org; Wed, 17 Feb 2010 19:37:28 -0500
Received: from [140.186.70.92] (port=43097 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhuOT-0002d4-Ch
	for grub-devel@gnu.org; Wed, 17 Feb 2010 19:37:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <joey+lists@kidfixit.com>) id 1NhuOP-0003k6-JZ
	for grub-devel@gnu.org; Wed, 17 Feb 2010 19:37:25 -0500
Received: from fed1rmmtao106.cox.net ([68.230.241.40]:36153)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <joey+lists@kidfixit.com>) id 1NhuOO-0003jb-Lv
	for grub-devel@gnu.org; Wed, 17 Feb 2010 19:37:21 -0500
Received: from fed1rmimpo03.cox.net ([70.169.32.75]) by fed1rmmtao106.cox.net
	(InterMail vM.8.00.01.00 201-2244-105-20090324) with ESMTP id
	<20100218003716.WERR18268.fed1rmmtao106.cox.net@fed1rmimpo03.cox.net>
	for <grub-devel@gnu.org>; Wed, 17 Feb 2010 19:37:16 -0500
Received: from mail.phx1.kidfixit.com ([68.110.127.170])
	by fed1rmimpo03.cox.net with bizsmtp
	id jCdG1d00J3gixDg04CdHFM; Wed, 17 Feb 2010 19:37:17 -0500
X-VR-Score: -100.00
X-Authority-Analysis: v=1.1 cv=3OYv9oSQMPl2mzQJct9Z0gr0/14v7p3aTRAVsPGESI0=
	c=1 sm=1 a=99DZK9sqN0EA:10 a=wuBMPUXIKj/V06tqseGGQw==:17
	a=HqhU5Q3nAAAA:8
	a=rQacNnsIyv3-W4XCjncA:9 a=TFxnkJWd_S9c3wBQ4sTPpSRlsVMA:4
	a=wuBMPUXIKj/V06tqseGGQw==:117
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id A9717808C45E
	for <grub-devel@gnu.org>; Thu, 18 Feb 2010 00:37:16 +0000 (UTC)
References: <4B61C481.2050203@auby.no>
Message-ID: <cone.1266453436.416380.3486.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Wed, 17 Feb 2010 17:37:16 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Re: Serial and graphical console at the same time
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Feb 2010 00:37:28 -0000

Christian Auby writes:

> How would I go about setting up grub2 with both serial console and
> graphical console?
> 

You can't run simultaneous consoles with a stock grub2 build.
The experimental branch does support it though:
http://robertmh.wordpress.com/2009/12/25/multiple-grub-terminals/#comment-520

I know GRUB2 is in freeze now but if I run some test builds of experimental 
branch w/multicons enabled on various hardware and report success, could 
multicons be slated for main branch inclusion in the next-release+1? I can't 
upgrade remote machines of mine from grub-legacy without simultaneous 
serial + VGA consoles.

Thanks for reading
-joey




