Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETWHW-00009f-Ui
	for mharc-grub-devel@gnu.org; Sat, 22 Oct 2005 23:12:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETWHV-00009X-3J
	for grub-devel@gnu.org; Sat, 22 Oct 2005 23:12:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETWHT-00009L-FL
	for grub-devel@gnu.org; Sat, 22 Oct 2005 23:12:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETWHT-00009I-C8
	for grub-devel@gnu.org; Sat, 22 Oct 2005 23:12:19 -0400
Received: from [209.86.89.66] (helo=smtpauth06.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ETWHT-0000ZX-A2
	for grub-devel@gnu.org; Sat, 22 Oct 2005 23:12:19 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth06.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1ETWHS-00073l-K5
	for grub-devel@gnu.org; Sat, 22 Oct 2005 23:12:18 -0400
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <435A2F96.7090304@yahoo.fr>
References: <434D4D91.10207@yahoo.fr> <435A2F96.7090304@yahoo.fr>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <c8b00ee82836e3edb1b58da1fbb14c6a@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 22 Oct 2005 22:12:15 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7923404e26f06284284ab9451708eb5448350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [PATCH] DL support on usparc & cls disabling when debugging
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
X-List-Received-Date: Sun, 23 Oct 2005 03:12:21 -0000

On Oct 22, 2005, at 7:24 AM, Vincent Pelletier wrote:

> Vincent Pelletier wrote:
>> I'll send a separate patch for the .mk & .rmk files, because I have a
>> lot of dust in those files.
>
> Here they are, along with cache.S
> I'll commit those tomorrow if nothing is wrong with those
> (conf/sparc64-ieee1275.rmk, conf/sparc64-ieee1275.mk and
> kern/sparc64/dl.c, kern/sparc64/cache.S, -kern/sparc64/cache.c).

Especially since your patch affects only sparc64 files, I'd say go 
right ahead and commit. :)

> 2005-10-22  Vincent Pelletier <subdino2004@yahoo.fr>
> ...
> 	* conf/sparc64-ieee1275.mk: Generated from sparc64-ieee1275.rmk.

We've been in the habit of simply not mentioning the .mk files: not in 
the changelog, and not in patches to the list. The diffs are simply too 
large and not meaningful.

However, when you commit, please do commit the .mk file in addition to 
the real changes.

Warning: this particular patch you sent has a lot of CVS conflicts in 
the .mk file. In general please do a build/boot test before sending out 
a patch... even for "trivial" changes. I've been embarrassed by that a 
few times myself. :)

-Hollis



