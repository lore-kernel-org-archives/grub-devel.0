Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1ClWmv-0007zI-FY
	for mharc-grub-devel@gnu.org; Mon, 03 Jan 2005 13:18:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1ClWmt-0007ys-4x
	for grub-devel@gnu.org; Mon, 03 Jan 2005 13:18:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1ClWmr-0007y4-Ku
	for grub-devel@gnu.org; Mon, 03 Jan 2005 13:18:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1ClWmr-0007xj-Af
	for grub-devel@gnu.org; Mon, 03 Jan 2005 13:18:37 -0500
Received: from [209.86.89.66] (helo=smtpauth06.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ClWbO-0006yy-4X
	for grub-devel@gnu.org; Mon, 03 Jan 2005 13:06:46 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth06.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1ClWbN-0005F6-Py
	for grub-devel@gnu.org; Mon, 03 Jan 2005 13:06:45 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <41D94604.40208@yahoo.fr>
References: <20050102190204.GA27325@miracle>
	<87ekh3r17y.fsf@marco.marco-g.com>	<F584CEB0-5D0C-11D9-96F9-000A95A0560C@penguinppc.org>	<87acrrqwka.fsf@marco.marco-g.com>	<11631365-5D32-11D9-96F9-000A95A0560C@penguinppc.org>
	<87mzvq7jx7.fsf@marco.marco-g.com> <41D94604.40208@yahoo.fr>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Message-Id: <3F2A1DE6-5DB2-11D9-B7A9-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: quoted-printable
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 3 Jan 2005 12:06:52 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79a50ed94e34a8500a274775dece2147f3350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: Re: Pentium II boot failure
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
X-List-Received-Date: Mon, 03 Jan 2005 18:18:39 -0000

On Jan 3, 2005, at 7:17 AM, Vincent Pelletier wrote:

> Marco Gerards a =E9crit :
>> Hollis Blanchard <hollis@penguinppc.org> writes:
>>> I pulled a Pentium II out of the closet for testing, but=20
>>> unfortunately
>>> even stock CVS failed to boot to the GRUB prompt. I did a build, =
then
>>> 	./grub-mkimage -d . -o image *.mod
>>> 	dd if=3Dimage of=3D/dev/fd0
>>> 	reboot
>>> That should work, right? This system just hangs with nothing on the
>>> screen except for the last BIOS messages, and the floppy light goes
>>> off. The same thing happens when I use kernel.img without adding
>>> modules.
>> This sounds like a problem Vincent has.  Anyway, it does not matter
>> that much.  At least it compiles, I can test if it also works.
>
> Actually, the problem I had was that grub2 gives that error during=20
> stage 1 :
> GRUB Read Error
> and is because an asm instruction was removed in stage 1 which was a
> workaround for buggy BIOSes like mine.
>
> Does your computer works with grub legacy ? there are not much changes
> between legacy's stage 1 and grub 2's one.

GRUB Legacy, i.e. ftp://alpha.gnu.org/gnu/grub/grub-0.95-i386-pc.ext2fs=20=

, does boot. It could be a problem with my compiler I guess... it's a=20
stock Debian compiler though.

-Hollis



