Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CyD9H-0001To-F9
	for mharc-grub-devel@gnu.org; Mon, 07 Feb 2005 12:58:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CyD92-0001NJ-VR
	for grub-devel@gnu.org; Mon, 07 Feb 2005 12:57:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CyD8x-0001J2-0X
	for grub-devel@gnu.org; Mon, 07 Feb 2005 12:57:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CyD8l-00015a-4N
	for grub-devel@gnu.org; Mon, 07 Feb 2005 12:57:39 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CyClQ-000703-TM
	for grub-devel@gnu.org; Mon, 07 Feb 2005 12:33:33 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 3F2EC97B4
	for <grub-devel@gnu.org>; Mon,  7 Feb 2005 18:33:32 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 22132-02 for <grub-devel@gnu.org>;
	Mon,  7 Feb 2005 18:33:31 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 4D09D9782
	for <grub-devel@gnu.org>; Mon,  7 Feb 2005 18:33:31 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 0E2CCC04A
	for <grub-devel@gnu.org>; Mon,  7 Feb 2005 18:33:31 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050207121011.GC1380@mjk.myfqdn.de> <42077EA1.5090403@list.ru>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 07 Feb 2005 17:33:37 +0000
In-Reply-To: <42077EA1.5090403@list.ru> (Serbinenko Vladimir's message of
	"Mon, 07 Feb 2005 15:43:45 +0100")
Message-ID: <87is54tgum.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [Suggestion] LILO-like direct menu item access && scripting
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
X-List-Received-Date: Mon, 07 Feb 2005 17:57:58 -0000

Serbinenko Vladimir <serbinenko.vova@list.ru> writes:

> Not at all because this syntax will mean that key is executed
> before choosing entry that I don't like. I propose the following
> syntaxes (I'm waiting for your suggestions which to use):

In that case you just should not press that key. :)

There is only the problem of key collisions (c is used for the
console, for example).  Perhaps 0-9, c-a and c-z can be used or so, I
personally don't care too much about this.

But it would be nice, IMHO, if it was clear which entry has which
hotkey.  Perhaps the title can be followed by the key in some
different color or so?

> entry "SuSE 7.3 (2.4.29)":l
> {
>     root (hd0,2)
>     kernel /boot/vmlinuz root=/dev/sda1 vga=extended rootflags=data=journal
> }

Personally I would prefer something like:

entry "SuSE 7.3 (2.4.29)" key="1"
{
    root (hd0,2)
    kernel /boot/vmlinuz root=/dev/sda1 vga=extended rootflags=data=journal
}

Or we could just give *every* menu item a hotkey and make it
configurable to make it visual (like I described above) or not.

Thanks,
Marco



