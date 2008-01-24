Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHy4p-0000tg-Ff
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 04:08:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHy4m-0000sh-Ld
	for grub-devel@gnu.org; Thu, 24 Jan 2008 04:08:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHy4l-0000rS-Nm
	for grub-devel@gnu.org; Thu, 24 Jan 2008 04:08:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHy4l-0000r8-7I
	for grub-devel@gnu.org; Thu, 24 Jan 2008 04:08:47 -0500
Received: from smtp-vbr3.xs4all.nl ([194.109.24.23])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JHy4k-0000de-SE
	for grub-devel@gnu.org; Thu, 24 Jan 2008 04:08:47 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr3.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0O98hnM032961
	for <grub-devel@gnu.org>; Thu, 24 Jan 2008 10:08:44 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080123104737.GA24943@thorin> <20080123111822.GC25594@thorin>
	<87fxword4x.fsf@xs4all.nl> <200801240940.31521.okuji@enbug.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 24 Jan 2008 10:10:02 +0100
In-Reply-To: <200801240940.31521.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Thu, 24 Jan 2008 09:40:31 +0100")
Message-ID: <87ejc7zj11.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] use at_keyboard.c on i386-ieee1275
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
X-List-Received-Date: Thu, 24 Jan 2008 09:08:49 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Wednesday 23 January 2008 12:32, Marco Gerards wrote:
>> > Which reminds me, is 1.96 coming soon?  When lvm/raid, reiserfs and
>> > powerpc issues are fixed, it might be a good time.  What do you think?
>>
>> Fine for me, we didn't have a release for quite a while.  To be
>> honest, I just hate the upload procedure of ftp://alpha.gnu.org.  The
>> documents can be interpreted in two ways, or my English simply sucks.
>> That's one reason for me not to release that quickly. ;-)
>
> Just leave the task to me. I have been the release manager for long, thus I 
> know how to do it right.

:-)

As you noticed, I have no problem with this at all, just leave me to
the C code :P

> All I need is ping from Robert. My preference is to publish a new version 
> regularly, no matter whatever bugs remain (yeah, I am very aggressive in GRUB 
> 2), but he stopped me releasing 1.96 previosly, IIRC.

Ok :-)

--
Marco



