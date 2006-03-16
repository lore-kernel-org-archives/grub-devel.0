Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FJitB-0007wU-RM
	for mharc-grub-devel@gnu.org; Wed, 15 Mar 2006 22:11:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FJit9-0007tz-Jx
	for grub-devel@gnu.org; Wed, 15 Mar 2006 22:10:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FJit8-0007t6-Fe
	for grub-devel@gnu.org; Wed, 15 Mar 2006 22:10:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FJit8-0007st-At
	for grub-devel@gnu.org; Wed, 15 Mar 2006 22:10:58 -0500
Received: from [209.86.89.64] (helo=smtpauth04.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FJixh-0001S4-0y
	for grub-devel@gnu.org; Wed, 15 Mar 2006 22:15:41 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by smtpauth04.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1FJit5-0007ps-Cf; Wed, 15 Mar 2006 22:10:56 -0500
In-Reply-To: <DB24B77B-C6C2-4A54-9102-057B5E65DD9C@gmail.com>
References: <DB24B77B-C6C2-4A54-9102-057B5E65DD9C@gmail.com>
Mime-Version: 1.0 (Apple Message framework v623)
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <8e523372badaa7690c507823dbceee51@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 15 Mar 2006 21:10:52 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79a0d045594cf250b2837b6a4cacb6c238350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Cc: 
Subject: Re: NewWorld CD Booting?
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
X-List-Received-Date: Thu, 16 Mar 2006 03:11:00 -0000

On Mar 14, 2006, at 10:43 PM, Andrei Warkentin wrote:
>
> I really don't know who else to approach with this, and this is 
> (potentially) GRUB 2 related (if/when GRUB2 boots from CD).

GRUB2 should boot just fine from a CD.

> Basically I hack away at my "kernel attempt" on  a an '05 iBook (dev 
> system is 10.4), and decided to look into making a bootable CD so I 
> could use QEMU PPC emulator instead of rebooting to test after every 
> compile.
>
> I created the bootinfo file (like this):
<snip>

> If I boot up while holding "C", I get the gray screen, I can hear the 
> CDROM spin up, then I get kicked back to the white and black OF screen 
> and there is an error about memory access violation.

You didn't mention where you placed the bootinfo.txt. It should be 
/ppc/chrp/bootinfo.txt on the CD. 
http://penguinppc.org/ppc64/power-bootable-iso/ may have some 
information that helps you (though some of it isn't directly 
applicable).

-Hollis



