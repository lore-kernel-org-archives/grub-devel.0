Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FLrEX-0000bU-Rg
	for mharc-grub-devel@gnu.org; Tue, 21 Mar 2006 19:29:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FLrEW-0000YK-2G
	for grub-devel@gnu.org; Tue, 21 Mar 2006 19:29:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FLrEV-0000WY-BP
	for grub-devel@gnu.org; Tue, 21 Mar 2006 19:29:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FLrEV-0000WN-8q
	for grub-devel@gnu.org; Tue, 21 Mar 2006 19:29:51 -0500
Received: from [205.138.18.151] (helo=mail.libertyusa.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FLrEZ-0002Rx-B9
	for grub-devel@gnu.org; Tue, 21 Mar 2006 19:29:55 -0500
X-ASG-Debug-ID: 1142987376-11142-135-0
X-Barracuda-URL: http://205.138.18.151:8000/cgi-bin/mark.cgi
Received: from necz1 (pitts-69-72-110-123.dynamic-dialup.coretel.net
	[69.72.110.123])
	by mail.libertyusa.com (Spam Firewall) with ESMTP id E0A519AB6F
	for <grub-devel@gnu.org>; Tue, 21 Mar 2006 19:29:36 -0500 (EST)
X-Mailer: exmh version 2.7.2 01/07/2005 (debian 1:2.7.2-4) with nmh-1.1
From: Brian Sammon <grub-devel@brisammon.fastmail.fm>
To: The development of GRUB 2 <grub-devel@gnu.org>
X-ASG-Orig-Subj: Re: Lzo configure failure. 
In-reply-to: <200603212157.25168.okuji@enbug.org> 
References: <000e01c64c70$e0f5efa0$6401a8c0@who7>
	<200603212157.25168.okuji@enbug.org>
Comments: In-reply-to "Yoshinori K. Okuji" <okuji@enbug.org>
	message dated "Tue, 21 Mar 2006 21:57:25 +0100."
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Date: Tue, 21 Mar 2006 19:29:37 -0500
Message-Id: <20060322002936.E0A519AB6F@mail.libertyusa.com>
X-Barracuda-Bayes: INNOCENT GLOBAL 0.8771 1.0000 2.9851
X-Virus-Scanned: by Barracuda Spam Firewall at libertyusa.com
X-Barracuda-Spam-Score: 3.69
X-Barracuda-Spam-Status: Yes, SCORE=3.69 using global scores of TAG_LEVEL=3.5
	QUARANTINE_LEVEL=9.0 KILL_LEVEL=6.0 tests=MSGID_FROM_MTA_ID
X-Barracuda-Spam-Report: Code version 3.02, rules version 3.0.9942
	Rule breakdown below pts rule name              description
	---- ----------------------
	--------------------------------------------------
	0.70 MSGID_FROM_MTA_ID Message-Id for external message added locally
X-Priority: 5 (Lowest)
X-MSMail-Priority: Low
Importance: Low
X-Barracuda-Spam-Flag: YES
Subject: Re: Lzo configure failure. 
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
X-List-Received-Date: Wed, 22 Mar 2006 00:29:52 -0000

> > Actually libraries such as the LZO one belong in /usr/lib not
> > usr/local/lib (Note my correct spelling.) that might be most of
> > his/your problems.
> 
> It is interesting when this changed. In the past, the standard location for 
> add-on packages were always /usr/local, even with GNU/Linux.

I don't really think it has.  As I've understood it, the convention is that 
libraries that are installed from the distribution go in /usr/lib, and 
libraries that are installed from source or from external archives of binary 
packages should go in /usr/local/lib/.

The FHS (http://www.pathname.com/fhs/pub/fhs-2.3.html#USRLOCALLOCALHIERARCHY) 
while
a little vague on a few points[1], seems to support my understanding.

[1] Since they aren't defined in the spec, there may be some disagreement 
about what "locally installed" or "software" means.




