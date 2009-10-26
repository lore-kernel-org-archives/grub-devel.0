Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2XJ4-0002Pk-Kq
	for mharc-grub-devel@gnu.org; Mon, 26 Oct 2009 17:40:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2XJ2-0002PM-Lu
	for grub-devel@gnu.org; Mon, 26 Oct 2009 17:40:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2XIx-0002O9-Jx
	for grub-devel@gnu.org; Mon, 26 Oct 2009 17:40:47 -0400
Received: from [199.232.76.173] (port=40945 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2XIx-0002O5-Eo
	for grub-devel@gnu.org; Mon, 26 Oct 2009 17:40:43 -0400
Received: from moutng.kundenserver.de ([212.227.17.8]:61993)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N2XIw-0005PN-CZ
	for grub-devel@gnu.org; Mon, 26 Oct 2009 17:40:43 -0400
Received: from [85.180.33.155] (e180033155.adsl.alicedsl.de [85.180.33.155])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0LZlbI-1MLodY35uW-00m5f9; Mon, 26 Oct 2009 22:40:41 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <8e04b5820910261432m61c0d8a8h574ef0af35e845df@mail.gmail.com>
References: <8e04b5820910261401r6a54d9aao35fd4c8b09493e05@mail.gmail.com>
	<8e04b5820910261432m61c0d8a8h574ef0af35e845df@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 26 Oct 2009 22:40:39 +0100
Message-ID: <1256593239.3276.25.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+2jl8YDookpngMz8XpsoKN15+IluFqsgwEBl3
	MpX3hYECcO980/Y6ZjW0h25K1VDA2TvP0gjFvfWXej+DhEGVxg
	zIeU92VtSQXt6tnfhKBH5VCSuFFI3vI
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Fwd: Problems with linux and framebuffer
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
X-List-Received-Date: Mon, 26 Oct 2009 21:40:48 -0000

Am Montag, den 26.10.2009, 23:32 +0200 schrieb Ciprian Dorin, Craciun:
> I've tried initially to send this email to the mailing list
> without beeing subscribed. Now I've subscribed and send the email
> again.
> 
>     Ciprian.
> 
>     P.S.: Is there any mailing list for Grub users?
> 

There is help-grub@gnu.org but it's pretty low traffic and at least I'm
not subscribed there.
For support questions about grub2 our IRC channel is better: #grub on
irc.freenode.net

> ---------- Forwarded message ----------
> From: Ciprian Dorin, Craciun <ciprian.craciun@gmail.com>
> Date: Mon, Oct 26, 2009 at 11:01 PM
> Subject: Problems with linux and framebuffer
> To: grub-devel@gnu.org
> 
> 
>    Hello all!
> 
>    I've just installed Grub 1.97 on my laptop, and tried it... (I've
> installed it manualy by calling grub-mkimage and grub-setup.)
> 
>    The problem is related with not beeing able to boot a Linux kernel
> with framebuffer... (I've already tried the gfx dance...) :) (See the
> attached config where I've commented the lines in discussion.)
> 
>    Can anyone send me a working grub.cfg example?

grub-mkconfig should generate a gfxterm config if you have the fonts
compiled.
If you used grub-mkfont yourself you can use
GRUB_FONT_PATH=/boot/myfont.pf2 in /etc/default/grub
or /usr/local/default/grub depending what --prefix option was used
to ./configure

For `set gfxpayload=1024x768x32' or the deprecated `vga=0x317' to work
you need at least `insmod vbe'

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



