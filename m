Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CvIr6-0003dJ-Cg
	for mharc-grub-devel@gnu.org; Sun, 30 Jan 2005 12:27:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CvIr0-0003bP-R0
	for grub-devel@gnu.org; Sun, 30 Jan 2005 12:27:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CvIqr-0003W3-2s
	for grub-devel@gnu.org; Sun, 30 Jan 2005 12:27:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CvIqq-0003Tv-Nw
	for grub-devel@gnu.org; Sun, 30 Jan 2005 12:27:08 -0500
Received: from [209.86.89.65] (helo=smtpauth05.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CvIVk-0003bz-RX
	for grub-devel@gnu.org; Sun, 30 Jan 2005 12:05:21 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by smtpauth05.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CvIVk-0005j3-EH
	for grub-devel@gnu.org; Sun, 30 Jan 2005 12:05:20 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87vf9fhs69.fsf@marco.marco-g.com>
References: <87pszp1fjq.fsf@marco.marco-g.com> <41FAA3D8.3090108@yahoo.fr>
	<87hdl11ctw.fsf@marco.marco-g.com>
	<200501290210.07399.okuji@enbug.org>
	<3276E8FD-7225-11D9-B993-000A95A0560C@penguinppc.org>
	<87vf9fhs69.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <1CE5FB91-72E1-11D9-B4CE-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 30 Jan 2005 11:05:16 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79e3e667c172047a69b252f267cc27d105350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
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
X-List-Received-Date: Sun, 30 Jan 2005 17:27:22 -0000

On Jan 30, 2005, at 9:07 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> On Jan 28, 2005, at 7:10 PM, Yoshinori K. Okuji wrote:
>>
>>> On Friday 28 January 2005 22:08, Marco Gerards wrote:
>>>>> Isn't it "power-off" ?
>>>>> afaik, my sparc only understand power-off to cut the power.
>>>>
>>>> Is that a client interface command or a command for the command line
>>>> interface?  On my pegasos I have the shut-down command on the 
>>>> command
>>>> line interface.  The power-off command does not exist.
>>>
>>> IIRC, power-off is used on Sparc, and shut-down on PowerPC. I don't
>>> know why they are inconsistent, though.
>>
>> Unfortunately, neither are listed in IEEE1275.
>
> Right.  But I don't think this should not be a reason not to add this
> feature.  It works on both the apple and bplan firmware.
>
> Calling the functions after each other won't work on the bplan
> firmware, IIRC because it crashes.

Ugh, really? I think we could use the "test-method" call in that case? 
Or just reverse the ordering of the calls, assuming Apple/IBM OF 
doesn't crash.

>> Further, "interpret" is an optional client interface command, and will
>> not exist on systems without the Forth user interface (like PIBS,
>> IBM's firmware for embedded PPC). I think the flow will need to go
>> something like this:
>
> You are right.  Personally I don't want to add something like this
> until GRUB works on such box.  Perhaps the interpret call makes the
> box crash or so.  So I want to keep it this way until we can get
> access to such box.
>
> Is that ok for you?

Yes.

-Hollis



