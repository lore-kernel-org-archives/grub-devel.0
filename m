Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MKukh-0001Kw-PA
	for mharc-grub-devel@gnu.org; Sun, 28 Jun 2009 09:49:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MKukf-0001Kn-AL
	for grub-devel@gnu.org; Sun, 28 Jun 2009 09:49:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MKuka-0001Kb-SS
	for grub-devel@gnu.org; Sun, 28 Jun 2009 09:49:00 -0400
Received: from [199.232.76.173] (port=45304 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MKuka-0001KY-Ls
	for grub-devel@gnu.org; Sun, 28 Jun 2009 09:48:56 -0400
Received: from smtp-vbr6.xs4all.nl ([194.109.24.26]:3344)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1MKukZ-0002Zp-V6
	for grub-devel@gnu.org; Sun, 28 Jun 2009 09:48:56 -0400
Received: from marco (249-174.surfsnel.dsl.internl.net [145.99.174.249])
	by smtp-vbr6.xs4all.nl (8.13.8/8.13.8) with ESMTP id n5SDmrHd090289
	for <grub-devel@gnu.org>; Sun, 28 Jun 2009 15:48:54 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <E1M0LDL-0007Vc-4D@cvs.savannah.gnu.org>
	<20090628123526.GA18813@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 28 Jun 2009 15:48:53 +0200
In-Reply-To: <20090628123526.GA18813@thorin> (Robert Millan's message of "Sun, 
	28 Jun 2009 14:35:26 +0200")
Message-ID: <87r5x48o56.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 4.6-4.9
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
X-List-Received-Date: Sun, 28 Jun 2009 13:49:01 -0000

Hi,

Robert Millan <rmh@aybabtu.com> writes:

> This commit accidentally broke "hiddenmenu" functionality
> (http://grub.enbug.org/Hiddenmenu).  Instead of displaying the sleep
> prompt without clearing the screen, and then clearing the screen and
> drawing the menu, it first clears the screen, draws the menu and then
> displays the sleep prompt.
>
> I haven't followed much on what this change does;  if I understood
> correctly, the scripting engine has been moved to a module (sh.mod),
> which due to asciibetical order is processed after normal.mod, which
> seems to be the cause for this problem.
>
> I can suggest a few possible solutions:
>
>   - Rename either (kludge! kludge!)
>
>   - Put sh.mod back in kernel.

Why was it moved out?  Is there any good reason for this?  I could
have missed the discussion, I am quite busy lately...

--
Marco



