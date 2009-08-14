Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbqVy-00008x-4F
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2009 02:43:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbqVw-00008n-KC
	for grub-devel@gnu.org; Fri, 14 Aug 2009 02:43:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbqVr-00008K-Ty
	for grub-devel@gnu.org; Fri, 14 Aug 2009 02:43:48 -0400
Received: from [199.232.76.173] (port=46575 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbqVr-00008H-MX
	for grub-devel@gnu.org; Fri, 14 Aug 2009 02:43:43 -0400
Received: from mx20.gnu.org ([199.232.41.8]:31025)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fzielcke@z-51.de>) id 1MbqVr-0005kG-BS
	for grub-devel@gnu.org; Fri, 14 Aug 2009 02:43:43 -0400
Received: from moutng.kundenserver.de ([212.227.17.9])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MbqVn-0002PR-OQ
	for grub-devel@gnu.org; Fri, 14 Aug 2009 02:43:40 -0400
Received: from [85.180.28.101] (e180028101.adsl.alicedsl.de [85.180.28.101])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MKsym-1MbqVk1n8I-000liD; Fri, 14 Aug 2009 08:43:36 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090611210904.xhw8ky4io0sck8cw-cebfxv@webmail.spamcop.net>
References: <1244022215.3429.17.camel@fz.local>
	<1244062540.20653.11.camel@mj> <1244067102.3407.51.camel@fz.local>
	<1244579094.3477.18.camel@fz.local>
	<20090611210904.xhw8ky4io0sck8cw-cebfxv@webmail.spamcop.net>
Content-Type: text/plain
Date: Fri, 14 Aug 2009 08:44:40 +0200
Message-Id: <1250232280.3572.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.90 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19mS/jF1qE9E7wl62yeNb3KIaoDawiXTHOCOZm
	pYnDa9ceR0haG88YVMM66jO7SrmnwXvZwWA4Ki+DWGn79UwOCA
	dkH/XdwE3u/QtRYxX1mAnzIfxN0Qdx6
X-Detected-Operating-System: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Fri, 14 Aug 2009 06:43:49 -0000

Am Donnerstag, den 11.06.2009, 21:09 -0400 schrieb Pavel Roskin:
> Quoting Felix Zielcke <fzielcke@z-51.de>:
> 
> >> So you would prefer something like the attached patch?
> >> Though then we'll need to tell people to explicit enable gfxterm.
> >
> > Pavel? Seems like you missed my mail.
> 
> No, it's still in my INBOX.  The patch looks reasonable, but I didn't  
> have a chance to test it yet.
> 

So what do we do know with this?
If we're going to make gfxterm not the default then I think it would be
good to have this changed before 1.97 is released.



