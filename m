Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXeH9-0005OG-04
	for mharc-grub-devel@gnu.org; Sun, 02 Aug 2009 12:51:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXeH6-0005Nb-BN
	for grub-devel@gnu.org; Sun, 02 Aug 2009 12:51:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXeH1-0005MA-B1
	for grub-devel@gnu.org; Sun, 02 Aug 2009 12:51:07 -0400
Received: from [199.232.76.173] (port=36563 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXeH0-0005M2-V2
	for grub-devel@gnu.org; Sun, 02 Aug 2009 12:51:02 -0400
Received: from web37106.mail.mud.yahoo.com ([209.191.85.108]:41023)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <love4boobies@yahoo.com>) id 1MXeH0-00064z-07
	for grub-devel@gnu.org; Sun, 02 Aug 2009 12:51:02 -0400
Received: (qmail 70447 invoked by uid 60001); 2 Aug 2009 16:51:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1249231860; bh=okfX9r+yqMVx8cXBMANJhXJ0INZYiRIyQM93KRfVao0=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=a3K6sD25nIliy7/fWqWUGpe1ZDcD8PtgMMbr2CAbpWHwHhOS175KcR2RxSbQ2Qk/UVLm1SO+UOJplSR1UIbqa9kpby7CmHiBESVCLYsciybsOlUFC2k+UXQXpelBcaEN4TJZFVtazM0wmbEF3CSJVzJJj7Ngi0NCXaauf1nxL8I=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=HMO20aLnDd4m90Kj1+XzjeNY/x0rp8EhQ09yEO3ncRSjTl4ct6PTk5jiae6OOcgitE7uQo5D7xOeQGA8L7mnSyeg2VSFYM7LuqFa7zvnrlRPCCWw57krXSkKvLsfeS0qBmv3dZ75H3mUSOvCOZm1bpEW2xzCNS8Ur9pePaDqCtQ=;
Message-ID: <443004.70141.qm@web37106.mail.mud.yahoo.com>
X-YMail-OSG: XlFg_hsVM1luRFI.3UexHE3KjsNTjPENTkgGiCApOTSyoLQQHh8qif1xBXDoGbXCNu2nCvtpg51dqpZ3W8EXQkMrf9BhZDJXSizrgi1TOmIyboHnyDkSu8aQ5y5Z5zyeoeuXr_IDuPRQtECqX9t2T0A7_2vPinJms4ikSXuM.PUtX7yCKc8k17TLsfrRMP2f4qYeb2PLeLXYSDIW0AQmuVkBnFIuX1558qg7Wsux4JhKae2M9CAZ.HZqqOMfC8_XK6UtmSqymaZp3IUpJDqbbp46MMFsA9ZkfeTYuPAdpk9RD0vyqFv4CobwaNudtk5738gE9qoGN_4-
Received: from [94.65.156.57] by web37106.mail.mud.yahoo.com via HTTP;
	Sun, 02 Aug 2009 09:51:00 PDT
X-Mailer: YahooMailRC/1358.22 YahooMailWebService/0.7.289.15
Date: Sun, 2 Aug 2009 09:51:00 -0700 (PDT)
From: Bogdan <love4boobies@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Finishing off Multiboot Specification
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 02 Aug 2009 16:51:08 -0000


Hi.

I'm interested in helping out with development of GRUB 2. I am particularly interested in seeing the Multiboot Specification being updated; the old one is *very* outdated and the draft isn't actively being worked on. I'm part of both OSDev.org and BonaFide (osdever.net) communities and we'd really like to see an updated version. What can I do to help?

I assume GRUB is of primary interest here and the Multiboot Specification is mostly explaining what GRUB expects. In that case I assume there might be some things that you already implemented in GRUB that would drive the spec in a certain direction.

Cheers,
Bogdan



      


