Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdSkA-0000bL-Co
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2009 13:45:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdSk8-0000aY-Fr
	for grub-devel@gnu.org; Tue, 18 Aug 2009 13:45:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdSk0-0000Wp-Jk
	for grub-devel@gnu.org; Tue, 18 Aug 2009 13:45:05 -0400
Received: from [199.232.76.173] (port=41841 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdSk0-0000Wf-Ap
	for grub-devel@gnu.org; Tue, 18 Aug 2009 13:45:00 -0400
Received: from c60.cesmail.net ([216.154.195.49]:47982)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MdSjz-0004Q9-Mg
	for grub-devel@gnu.org; Tue, 18 Aug 2009 13:44:59 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 18 Aug 2009 13:44:57 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 1236D34C88
	for <grub-devel@gnu.org>; Tue, 18 Aug 2009 13:59:27 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1248260661.3517.7.camel@fz.local>
References: <1244022215.3429.17.camel@fz.local>
	<1244062540.20653.11.camel@mj> <1244067102.3407.51.camel@fz.local>
	<d7ead6de0906110909s32ad2c4awdbeff98d9efbf3ca@mail.gmail.com>
	<1248260661.3517.7.camel@fz.local>
Content-Type: text/plain
Date: Tue, 18 Aug 2009 13:44:53 -0400
Message-Id: <1250617493.3810.15.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 (2.26.3-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-mkconfig fails on every non i386-pc because of gfxterm/vbe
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
X-List-Received-Date: Tue, 18 Aug 2009 17:45:09 -0000

On Wed, 2009-07-22 at 13:04 +0200, Felix Zielcke wrote:
> Am Donnerstag, den 11.06.2009, 18:09 +0200 schrieb Vladimir 'phcoder'
> Serbinenko:
> > The correct solution would be to check the presence of graphical
> > backend and base the default on it. Or even better is to make the
> > default depend on platform. It would solve the situations in which
> > video backend is available but known to cause problems
> 
> Pavel already wanted that gfxterm isn't anymore the default but didn't
> replied yet to my other mail about it.

I'm sorry, I'm very busy these days.  I don't know what message you are
talking about, but I still have a lot of mail to read.

I don't insist on changing the default, as long as GRUB behaves
correctly.  I have verified that setting GRUB_TERMINAL_OUTPUT=console
in /usr/local/etc/default/grub would disable gfxterm, and that should be
OK.

The only problem I see right now is that it's not documented in the
textinfo documentation, so that users won't be able to figure it out
without reading the code.

-- 
Regards,
Pavel Roskin


