Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Cuxo3-0000YJ-F5
	for mharc-grub-devel@gnu.org; Sat, 29 Jan 2005 13:58:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cuxnt-0000U6-JP
	for grub-devel@gnu.org; Sat, 29 Jan 2005 13:58:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cuxnn-0000Nt-7o
	for grub-devel@gnu.org; Sat, 29 Jan 2005 13:58:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cuxnm-0000K2-V4
	for grub-devel@gnu.org; Sat, 29 Jan 2005 13:58:35 -0500
Received: from [209.86.89.63] (helo=smtpauth03.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CuxW0-0006iC-W6
	for grub-devel@gnu.org; Sat, 29 Jan 2005 13:40:13 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth03.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CuxVz-0007VE-BX
	for grub-devel@gnu.org; Sat, 29 Jan 2005 13:40:11 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <200501290210.07399.okuji@enbug.org>
References: <87pszp1fjq.fsf@marco.marco-g.com> <41FAA3D8.3090108@yahoo.fr>
	<87hdl11ctw.fsf@marco.marco-g.com>
	<200501290210.07399.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <3276E8FD-7225-11D9-B993-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 29 Jan 2005 12:40:07 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79ba6d4eb5e8c3ac2ad71c13a88b69f369350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: Re: reboot and halt commands for the PPC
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
X-List-Received-Date: Sat, 29 Jan 2005 18:58:48 -0000

On Jan 28, 2005, at 7:10 PM, Yoshinori K. Okuji wrote:

> On Friday 28 January 2005 22:08, Marco Gerards wrote:
>>> Isn't it "power-off" ?
>>> afaik, my sparc only understand power-off to cut the power.
>>
>> Is that a client interface command or a command for the command line
>> interface?  On my pegasos I have the shut-down command on the command
>> line interface.  The power-off command does not exist.
>
> IIRC, power-off is used on Sparc, and shut-down on PowerPC. I don't 
> know
> why they are inconsistent, though.

Unfortunately, neither are listed in IEEE1275.

Further, "interpret" is an optional client interface command, and will 
not exist on systems without the Forth user interface (like PIBS, IBM's 
firmware for embedded PPC). I think the flow will need to go something 
like this:

grub_cmd_shutdown (...) {
	grub_ieee1275_interpret ("shut-down", 0); /* Apple Open Firmware */
	grub_ieee1275_interpret ("power-off", 0); /* IBM Open Firmware and Sun 
OpenBoot */
	return grub_error(GRUB_ERR_INVALID_COMMAND, "don't know how to shut 
down");
}

grub_cmd_reboot (...) {
	grub_ieee1275_interpret ("reset-all", 0);
	hard_reset ();
}

/* Manually jump to firmware's System Reset exception handler. */
hard_reset:
	lis		3, 0xfff0
	ori		3, 3, 0x0100
	mtctr	r3
	mfmsr	3
	ori		3, 3, MSR_IP
	mtmsr	3
	bctr

-Hollis



