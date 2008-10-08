Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KnQPd-0005zl-SR
	for mharc-grub-devel@gnu.org; Wed, 08 Oct 2008 00:12:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KnQPb-0005wV-Es
	for grub-devel@gnu.org; Wed, 08 Oct 2008 00:12:35 -0400
Received: from [199.232.76.173] (port=42962 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KnQPa-0005w4-VQ
	for grub-devel@gnu.org; Wed, 08 Oct 2008 00:12:35 -0400
Received: from smtp.aircanopy.net ([66.160.208.25]:33508)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <unununium@aircanopy.net>) id 1KnQPa-0007qS-Hc
	for grub-devel@gnu.org; Wed, 08 Oct 2008 00:12:34 -0400
X-ASG-Debug-ID: 1223439152-712400040000-Td4drV
X-Barracuda-URL: http://66.160.208.25:8000/cgi-bin/mark.cgi
Received: from aczmr1.aircanopy.net (aczmr1.aircanopy.net [66.160.208.172])
	by smtp.aircanopy.net (Spam Firewall) with ESMTP id 69758799130
	for <grub-devel@gnu.org>; Tue,  7 Oct 2008 23:12:32 -0500 (CDT)
Received: from aczmr1.aircanopy.net (aczmr1.aircanopy.net [66.160.208.172]) by
	smtp.aircanopy.net with ESMTP id iIMtB3iawS7EGiVM for
	<grub-devel@gnu.org>; Tue, 07 Oct 2008 23:12:32 -0500 (CDT)
Received: from localhost (localhost [127.0.0.1])
	by aczmr1.aircanopy.net (Postfix) with ESMTP id 4F66C1D6A0
	for <grub-devel@gnu.org>; Tue,  7 Oct 2008 23:12:32 -0500 (CDT)
X-Virus-Scanned: amavisd-new at 
X-Spam-Score: -2.839
Received: from aczmr1.aircanopy.net ([127.0.0.1])
	by localhost (aczmr1.aircanopy.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id ZSnwYcdBZYIs for <grub-devel@gnu.org>;
	Tue,  7 Oct 2008 23:12:31 -0500 (CDT)
Received: from aczmb1.aircanopy.net (aczmb1.aircanopy.net [66.160.208.170])
	by aczmr1.aircanopy.net (Postfix) with ESMTP id DFB6718216
	for <grub-devel@gnu.org>; Tue,  7 Oct 2008 23:12:31 -0500 (CDT)
Date: Tue, 7 Oct 2008 23:12:31 -0500 (CDT)
From: Andy Goth <unununium@aircanopy.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <1460730204.89441223439151710.JavaMail.root@aczmb1>
In-Reply-To: <270343305.88391223432285723.JavaMail.root@aczmb1>
X-ASG-Orig-Subj: Re: No scrolling for long input lines
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Originating-IP: [66.160.219.98]
X-Mailer: Zimbra 5.0.8_GA_2462.SLES10_64 (ZimbraWebClient - FF2.0
	(Linux)/5.0.8_GA_2462.SLES10_64)
X-Barracuda-Connect: aczmr1.aircanopy.net[66.160.208.172]
X-Barracuda-Start-Time: 1223439152
X-Barracuda-Virus-Scanned: by Aircanopy Spam Firewall at aircanopy.net
X-Barracuda-Spam-Score: 0.00
X-Barracuda-Spam-Status: No, SCORE=0.00 using global scores of TAG_LEVEL=1000.0
	QUARANTINE_LEVEL=1000.0 KILL_LEVEL=9.0 tests=
X-Barracuda-Spam-Report: Code version 3.2, rules version 3.2.1.7528
	Rule breakdown below
	pts rule name              description
	---- ----------------------
	--------------------------------------------------
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: No scrolling for long input lines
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
X-List-Received-Date: Wed, 08 Oct 2008 04:12:36 -0000

"Andy Goth" <unununium@aircanopy.net> wrote:
> I'll test the current SVN this Friday, or perhaps Thursday night at
> the earliest.

Actually I did spend time tonight investigating.  I needed to get the latest SVN for another reason (about which I have questions I'll ask in a few days), so I went ahead and looked into my scrolling input problem.

Yup, still there.  Today's SVN is affected.

The problem is present when actually booting using GRUB (ordinary VGA text mode), but it all works fine in grub-emu.

Wait, I take that back.  In grub-emu, typing very long lines (that wrap and *cause the screen to scroll*) results in the text wrapping at column 80 instead of column 79, so that there is *not* a white space character in the rightmost column.  Pressing Ctrl-U from such a line will only erase only the bottom line of text, except for the first six characters (which presumably correspond to "grub> ").

Something's flaky!  However, this grub-emu stuff might be unrelated to the problem I've been having with the actual boot loader.

I also add that in grub-emu, the carriage doesn't return after printing an error message, so I get a stairstep effect.  With such an indented prompt, issuing a command like "ls" causes output to be printed to the *left* of the prompt.

Enough about grub-emu.  In the actual boot loader, I noticed that the pattern seems to be: it will scroll the screen if inserting text will cause the last character to overflow the right edge of the screen.  That sounds like the way it should be, right?  The problem is that only currently visible characters appear to be checked for overflow.  This doesn't include the character being typed or characters that previously have failed to scroll onscreen.

Test cases:

1. Near the top of the screen, type a bunch of text and overflow the edge.  Works fine.
2. Hold down enter until the screen starts scrolling.  Works fine.
3. Type a bunch of text and overflow the edge.  Fails to scroll!
4. Use the left arrow key one or two times and type text.  Fails to scroll!
5. Use the left arrow key until the cursor is onscreen, and type text.  Everything scrolls into view.

I'd absolutely love to debug all this and provide patches, but I really don't have time right now.  In fact I didn't have time to do the research I did; I should have been sleeping. :^(

-- 
Andy Goth | http://andy.junkdrome.org/
unununium@{aircanopy.net,openverse.com}


