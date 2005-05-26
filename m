Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Db7JI-0003eF-Vm
	for mharc-grub-devel@gnu.org; Wed, 25 May 2005 21:37:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Db7JB-0003WG-NR
	for grub-devel@gnu.org; Wed, 25 May 2005 21:37:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Db7J8-0003UA-UT
	for grub-devel@gnu.org; Wed, 25 May 2005 21:37:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Db7J8-0003Se-H8
	for grub-devel@gnu.org; Wed, 25 May 2005 21:37:10 -0400
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Db7DO-0000x1-Ft
	for grub-devel@gnu.org; Wed, 25 May 2005 21:31:14 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1Db7Cr-00073o-EP
	for grub-devel@gnu.org; Wed, 25 May 2005 21:30:41 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <87ll63l07p.fsf@yahoo.it>
References: <87ll63l07p.fsf@yahoo.it>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <cea287ad57bb8b4990c19da7a413d028@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 25 May 2005 20:30:43 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79bcac76f30b8224f70b8dc51ba6529824350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: grub on ppc -- a CHRP script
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
X-List-Received-Date: Thu, 26 May 2005 01:37:15 -0000

Hi!

On May 25, 2005, at 11:49 AM, Maurizio Boriani wrote:
>
> I tried grub2 on my ppc (apple iBook g3) but I don't
> like to change openfw boot-device var every time (I use
> the same laptop for my daily stuff) as suggested in
> grub wiki.
>
> So written a CHRP script which permit to choose
> yaboot or GRUB2, here it is:
<snip>

Nice... I just wish such scripts could be simpler. :)

Personally I don't mind booting to OF and typing "boot hd:6,yaboot" as 
needed, but that's just me. Perhaps you could add your script to the 
wiki, maybe on its own page?

> If someone isn't already doing, I'm going to write a reiserfs
> module (let me know).

There has been at least one request for that already, so I think it 
would be welcome. Marco has done most of the filesystem stuff so far, 
but I think is unavailable for further work until July.

> Also what about multiboot specification support in grub2?
> Is available (on ppc and ia32)? If not why ? :)

The multiboot spec is still x86-specific. There is multiboot loader for 
x86 in GRUB2, but I don't know how much testing it's seen. I am working 
on a project which will eventually require multiboot for PPC, but as 
far as I know there have been no other requests for it...

If you are looking for things to work on, the PPC section of the TODO 
list (http://www.autistici.org/grub/moin.cgi/TodoList) is up-to-date. I 
have been working on the devalias filtering. Actually, I think the 
devalias filtering was misprioritized (my fault), but there are a lot 
of critical items on that list, some large, some small...

-Hollis



