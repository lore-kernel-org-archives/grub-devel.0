Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FhPdp-0005L6-0u
	for mharc-grub-devel@gnu.org; Sat, 20 May 2006 07:29:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FhPdn-0005L1-PZ
	for grub-devel@gnu.org; Sat, 20 May 2006 07:29:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FhPdm-0005J6-BS
	for grub-devel@gnu.org; Sat, 20 May 2006 07:29:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FhPdm-0005Iv-4r
	for grub-devel@gnu.org; Sat, 20 May 2006 07:29:02 -0400
Received: from [194.109.24.33] (helo=smtp-vbr13.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FhPhI-0004iX-H9
	for grub-devel@gnu.org; Sat, 20 May 2006 07:32:40 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr13.xs4all.nl (8.13.6/8.13.6) with ESMTP id k4KBT0aV038586
	for <grub-devel@gnu.org>; Sat, 20 May 2006 13:29:00 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1147008423.5354.1.camel@localhost>
	<40121130-B532-4E5C-9DC2-71E3178DF2D0@laposte.net>
	<87iro8ptet.wl%jeroen@vrijschrift.org>
	<200605141813.26370.okuji@enbug.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sat, 20 May 2006 13:31:38 +0200
In-Reply-To: <200605141813.26370.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sun, 14 May 2006 18:13:26 +0200")
Message-ID: <87y7wx3pb9.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: [PATCH] Give an error if curses isn't found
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
X-List-Received-Date: Sat, 20 May 2006 11:29:03 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Sunday 14 May 2006 16:34, Jeroen Dekkers wrote:
>> We already check for it, but we just continue when we don't find
>> it. Configure should abort when it doesn't find curses however. This
>> patch gives you an error message when the curses library isn't
>> found.
>
> I'm not sure if this is a good idea. Isn't it better to just skip the 
> compilation of grub-emu, since grub-emu is not really necessary? Marco, what 
> is your opinion?

The only reason for grub-emu to exist is for debugging reasons.  At
least that is how I see it.  It would be even better if grub-emu would
not be compiled by default.

--
Marco



