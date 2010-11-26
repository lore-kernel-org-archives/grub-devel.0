Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PMiWP-0000rQ-Bw
	for mharc-grub-devel@gnu.org; Sun, 28 Nov 2010 09:46:33 -0500
Received: from [140.186.70.92] (port=34293 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PM4mT-00006E-FN
	for grub-devel@gnu.org; Fri, 26 Nov 2010 15:20:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <imwithid@yahoo.com>) id 1PM4mS-0004tn-9r
	for grub-devel@gnu.org; Fri, 26 Nov 2010 15:20:29 -0500
Received: from web114708.mail.gq1.yahoo.com ([98.136.183.135]:35290)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <imwithid@yahoo.com>) id 1PM4mS-0004tX-0O
	for grub-devel@gnu.org; Fri, 26 Nov 2010 15:20:28 -0500
Received: (qmail 28856 invoked by uid 60001); 26 Nov 2010 20:20:26 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1290802825; bh=7oQ8RDxjfNmBUVheCZgKeUt2kg9IrZmPej382yTYzWo=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=U+D/w79NSC9aOkvPUvsgrBm1gJZ8KGPr2H/hCITGfWZRKURHxNhAW2iXvcg2V+NRPkVbUM3ohu+nIeFlD3qF5iEJl6zVL2UJfYDX6MI1Bq3zk9gP+s+VByi8DXyi5FYUufI34USS2e8JtScgFggpd9nE9P4dBcUf+R9TcjvzsOs=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=dqrBC492nujQZlzy2zh5YyxaNv2iPiOsYGTmPEI9cpkCLbxfpqDDrGrvrJnk/eISwaXBrvLxsRl/k02q21MfgGvv26O9LffP0jPdrydJdn+iyZeovCFIKdnwXVPCrpm597uktuQyZfTEVyUvXXpZ1huC+axXdlibQC61MbtOdNw=;
Message-ID: <926068.28819.qm@web114708.mail.gq1.yahoo.com>
X-YMail-OSG: E.dewyYVM1k4pXgyHE4d47BiUQowGa0TC0Beu5sdwVVYQ.O
	p6ZR5BUvjHlOPfzVqcmvAow4tcN34jmW.rgGTTz.J.GAWttabO1kCZ_Bh0Oj
	dQrOJrhlNSN5_b_lPVzcruM4My8XJNOkN8KTVGXlw6zsQMWvHxGdSaNWAvSp
	2UhZHjdoezkGo1Cbn40r8GodwH0K9dO3C1dYWIG2svUvsxZjf8xxYoEyX3jw
	4QB0FZ1pJiMPxXb3dR2F5Sirjj74r_CU7mRmhl7BY4IPBp0f11Thu3zjxLqv
	G2lFU8lEiQOQ2_Q4rqWEyH3XcL2XgKt0BEuhrhH2Or.mWzKpJPR1FPjDFR4V WNmQ7
Received: from [65.95.141.189] by web114708.mail.gq1.yahoo.com via HTTP;
	Fri, 26 Nov 2010 12:20:25 PST
X-Mailer: YahooMailClassic/11.4.9 YahooMailWebService/0.8.107.285259
Date: Fri, 26 Nov 2010 12:20:25 -0800 (PST)
From: Dan M <imwithid@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-662010570-1290802825=:28819"
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
X-Mailman-Approved-At: Sun, 28 Nov 2010 09:46:31 -0500
Subject: Grub2 Feature Request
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
X-List-Received-Date: Fri, 26 Nov 2010 20:20:30 -0000

--0-662010570-1290802825=:28819
Content-Type: text/plain; charset=us-ascii

Support for USB devices even though BIOS does not support boot from USB.
I find that I can boot from most computers but some older (between 2001 and 2006) will not boot via USB external hard drive. I'm wondering if this is a possible hdx vs sdx issue since the error I get is:
error: no such device xxxxxxx-4xxx-xxxx-xxxx-xxxxxxxxxxxx.
error: hd1,1 cannot get C/H/S values.
error: you need to load the kernel first.

Press any key to continue...

Using Ubuntu 10.04.1 x86 Kernel 2.6.32-26 and GNU GRUB 1.98-1ubuntu8
Regards,Dan.


--0-662010570-1290802825=:28819
Content-Type: text/html; charset=us-ascii

<table cellspacing="0" cellpadding="0" border="0" ><tr><td valign="top" style="font: inherit;"><p>Support for USB devices even though BIOS does not support boot from USB.</p><p><br></p><p>I find that I can boot from most computers but some older (between 2001 and 2006) will not boot via USB external hard drive. I'm wondering if this is a possible hdx vs sdx issue since the error I get is:</p><p><br></p><p>error: no such device xxxxxxx-4xxx-xxxx-xxxx-xxxxxxxxxxxx.<br>error: hd1,1 cannot get C/H/S values.<br>error: you need to load the kernel first.<br><br>Press any key to continue...<br></p><p><br></p><p>Using Ubuntu 10.04.1 x86 Kernel 2.6.32-26 and GNU GRUB 1.98-1ubuntu8</p><p><br></p><p>Regards,</p><p>Dan.</p></td></tr></table><br>
--0-662010570-1290802825=:28819--

