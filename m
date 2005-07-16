Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DttFK-0004IN-0d
	for mharc-grub-devel@gnu.org; Sat, 16 Jul 2005 16:26:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DttFI-0004Ht-2n
	for grub-devel@gnu.org; Sat, 16 Jul 2005 16:26:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DttDm-0003xj-5w
	for grub-devel@gnu.org; Sat, 16 Jul 2005 16:25:25 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DttDj-0003uD-Oe
	for grub-devel@gnu.org; Sat, 16 Jul 2005 16:25:11 -0400
Received: from [209.86.89.65] (helo=smtpauth05.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dtt86-0000hM-NV
	for grub-devel@gnu.org; Sat, 16 Jul 2005 16:19:22 -0400
Received: from [24.61.140.138] (helo=[192.168.1.103])
	by smtpauth05.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DtszW-00050w-FM
	for grub-devel@gnu.org; Sat, 16 Jul 2005 16:10:30 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <87vf3aegix.fsf@student.han.nl>
References: <42D26452.3010706@yahoo.fr> <200507121258.40668.okuji@enbug.org>
	<42D3B827.4090103@yahoo.fr> <87hdf0p4jy.fsf@student.han.nl>
	<42D3C877.3040607@yahoo.fr>
	<5b8d0feefaf6717dc015cc834de2da1b@penguinppc.org>
	<877jfwowlo.fsf@student.han.nl> <42D41013.4040601@yahoo.fr>
	<d27594e0ba2eaadbd0015b792c7a1bc5@penguinppc.org>
	<87k6juadlg.fsf@student.han.nl>
	<7f2f3597952c64ba8bb70f54ca34379f@penguinppc.org>
	<87u0ix7lv1.fsf@student.han.nl>
	<c1cdc484351ac3077d73fd20e075dee8@penguinppc.org>
	<42D6ED25.4030101@yahoo.fr> <87vf3aegix.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <19e92455d45cb240ed564e60a5a76303@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 16 Jul 2005 16:10:29 -0400
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec790688a13bfebdd3a388216d92c412de42350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.61.140.138
Subject: Re: common ieee1275 code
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
X-List-Received-Date: Sat, 16 Jul 2005 20:26:48 -0000

On Jul 16, 2005, at 2:45 PM, Marco Gerards wrote:

> Vincent Pelletier <subdino2004@yahoo.fr> writes:
>
>> Reboot is "reset-all" too, and shutdown is "power-off" (from OB v3
>> documentation). Tested on U1, U10, Sun blade 150.
>> Maybe could these be set with #define.
>
> It should be detected run-time, I think.  For example there are
> multiple Open Firmware implementations for the PPC.  One binary should
> be usable on multiple implementations.  So a flag or so would be
> better.

We do not need runtime selection between PPC and Sparc commands. There 
is no problem with each architecture defining its own grub_reboot() and 
grub_halt(), in fact you would expect this! Right now each function is 
a one-liner even...

AFAIK all PPC implementations use "reset-all" to reboot, so until we 
know of another command used by some other PPC firmware, no flag is 
needed.

-Hollis



