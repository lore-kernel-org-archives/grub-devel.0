Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7EzZ-00007l-Dd
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 11:13:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7EzX-00007T-J6
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:13:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7EzW-00007B-Hv
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:13:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7EzW-000071-D1
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:13:10 -0400
Received: from [207.217.120.227] (helo=starling.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7Et4-0000Fc-NA
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:06:30 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by starling.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C7Et4-00081m-4E
	for grub-devel@gnu.org; Tue, 14 Sep 2004 08:06:30 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <200409141454.25590.okuji@enbug.org>
References: <29337B5F-05EB-11D9-8F77-000A95A0560C@penguinppc.org>
	<200409141104.09818.okuji@enbug.org>
	<1095162633.4146db09ac148@webmail.han.nl>
	<200409141454.25590.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <A838B122-065F-11D9-981C-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 14 Sep 2004 10:06:29 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec799af342686b56f517ad59f5f19fdce263350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [ppc patch] add "enter" command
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
X-List-Received-Date: Tue, 14 Sep 2004 15:13:11 -0000

On Sep 14, 2004, at 7:54 AM, Yoshinori K. Okuji wrote:

> On Tuesday 14 September 2004 13:50, M. Gerards wrote:
>> Actually, we can make it something generic.  I can imagine it is
>> possible to go back to the firmware with other kinds of firmware
>> as well.  How about something unix like, "suspend" for example.
>> Other than that we could implement generic commands like "exit",
>> "reboot", "halt", "powerdown", for example.
>
> "suspend" looks good. It is impossible on PC, though.
>
> "reboot" and "halt" are nice. They are implemented for GRUB Legacy and 
> I
> want them in GRUB 2 as well.

"reboot" and "halt" will also be implemented as commands that call Open 
Firmware, but since the user wouldn't see that I think it would be ok 
to name the "enter" command "openfirmware".

On the other hand is such a thing possible under e.g. EFI firmware? 
Perhaps we should name it a more generic "firmware", just as "reboot" 
can be expected to work across architectures (if we were naming things 
OF-style we would call that "reset-all").

-Hollis



