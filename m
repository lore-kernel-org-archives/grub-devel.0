Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1ClSHY-00012e-DG
	for mharc-grub-devel@gnu.org; Mon, 03 Jan 2005 08:30:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1ClSHW-00011i-56
	for grub-devel@gnu.org; Mon, 03 Jan 2005 08:29:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1ClSHU-000115-Vz
	for grub-devel@gnu.org; Mon, 03 Jan 2005 08:29:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1ClSHU-00010n-NS
	for grub-devel@gnu.org; Mon, 03 Jan 2005 08:29:56 -0500
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1ClS5t-0000dT-7f
	for grub-devel@gnu.org; Mon, 03 Jan 2005 08:17:57 -0500
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.39.216 with
	plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 3 Jan 2005 13:17:56 -0000
Message-ID: <41D94604.40208@yahoo.fr>
Date: Mon, 03 Jan 2005 14:17:56 +0100
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Mozilla Thunderbird 0.9 (X11/20041124)
X-Accept-Language: fr, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050102190204.GA27325@miracle>
	<87ekh3r17y.fsf@marco.marco-g.com>	<F584CEB0-5D0C-11D9-96F9-000A95A0560C@penguinppc.org>	<87acrrqwka.fsf@marco.marco-g.com>	<11631365-5D32-11D9-96F9-000A95A0560C@penguinppc.org>
	<87mzvq7jx7.fsf@marco.marco-g.com>
In-Reply-To: <87mzvq7jx7.fsf@marco.marco-g.com>
X-Enigmail-Version: 0.89.0.0
X-Enigmail-Supports: pgp-inline, pgp-mime
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-List-Received-Date: Mon, 03 Jan 2005 13:29:58 -0000

Marco Gerards a écrit :
> Hollis Blanchard <hollis@penguinppc.org> writes:
> 
> 
>>I pulled a Pentium II out of the closet for testing, but unfortunately
>>even stock CVS failed to boot to the GRUB prompt. I did a build, then
>>	./grub-mkimage -d . -o image *.mod
>>	dd if=image of=/dev/fd0
>>	reboot
>>That should work, right? This system just hangs with nothing on the
>>screen except for the last BIOS messages, and the floppy light goes
>>off. The same thing happens when I use kernel.img without adding
>>modules.
> 
> 
> This sounds like a problem Vincent has.  Anyway, it does not matter
> that much.  At least it compiles, I can test if it also works.


Actually, the problem I had was that grub2 gives that error during stage 1 :
GRUB Read Error
and is because an asm instruction was removed in stage 1 which was a
workaround for buggy BIOSes like mine.

Does your computer works with grub legacy ? there are not much changes
between legacy's stage 1 and grub 2's one.

Vincent Pelletier


