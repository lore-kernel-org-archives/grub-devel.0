Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MKvjw-00040N-0N
	for mharc-grub-devel@gnu.org; Sun, 28 Jun 2009 10:52:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MKvjt-000402-Me
	for grub-devel@gnu.org; Sun, 28 Jun 2009 10:52:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MKvjo-0003zq-8Z
	for grub-devel@gnu.org; Sun, 28 Jun 2009 10:52:16 -0400
Received: from [199.232.76.173] (port=54445 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MKvjo-0003zn-5O
	for grub-devel@gnu.org; Sun, 28 Jun 2009 10:52:12 -0400
Received: from aybabtu.com ([69.60.117.155]:53526)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MKvjn-0002E6-Qp
	for grub-devel@gnu.org; Sun, 28 Jun 2009 10:52:11 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MKugF-0007rN-AZ
	for grub-devel@gnu.org; Sun, 28 Jun 2009 15:44:27 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MKvjj-0001s3-Ti
	for grub-devel@gnu.org; Sun, 28 Jun 2009 16:52:08 +0200
Date: Sun, 28 Jun 2009 16:52:07 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090628145207.GA7184@thorin>
References: <E1M0LDL-0007Vc-4D@cvs.savannah.gnu.org>
	<20090628123526.GA18813@thorin> <87r5x48o56.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87r5x48o56.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: regression in hiddenmenu (Re: [2158] 2009-05-02 Bean
	<bean123ch@gmail.com>)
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
X-List-Received-Date: Sun, 28 Jun 2009 14:52:18 -0000

On Sun, Jun 28, 2009 at 03:48:53PM +0200, Marco Gerards wrote:
> Hi,
> 
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > This commit accidentally broke "hiddenmenu" functionality
> > (http://grub.enbug.org/Hiddenmenu).  Instead of displaying the sleep
> > prompt without clearing the screen, and then clearing the screen and
> > drawing the menu, it first clears the screen, draws the menu and then
> > displays the sleep prompt.
> >
> > I haven't followed much on what this change does;  if I understood
> > correctly, the scripting engine has been moved to a module (sh.mod),
> > which due to asciibetical order is processed after normal.mod, which
> > seems to be the cause for this problem.
> >
> > I can suggest a few possible solutions:
> >
> >   - Rename either (kludge! kludge!)
> >
> >   - Put sh.mod back in kernel.
                           ^^^^^
I think I got it wrong;  sh.mod was moved out of normal.mod, it's never
been in kernel AFAICT.

> Why was it moved out?  Is there any good reason for this?  I could
> have missed the discussion, I am quite busy lately...

Actually I missed that discussion too, I hope someone will explain.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


