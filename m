Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CERPa-0007P6-ID
	for mharc-grub-devel@gnu.org; Mon, 04 Oct 2004 07:53:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CERPZ-0007P1-0F
	for grub-devel@gnu.org; Mon, 04 Oct 2004 07:53:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CERPY-0007Oj-Ij
	for grub-devel@gnu.org; Mon, 04 Oct 2004 07:53:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CERPY-0007Ob-Dm
	for grub-devel@gnu.org; Mon, 04 Oct 2004 07:53:48 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CERIf-0008Pt-D5
	for grub-devel@gnu.org; Mon, 04 Oct 2004 07:46:41 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id EA0498F9D
	for <grub-devel@gnu.org>; Mon,  4 Oct 2004 13:46:40 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 19249-01 for <grub-devel@gnu.org>;
	Mon,  4 Oct 2004 13:46:31 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 146E18F80
	for <grub-devel@gnu.org>; Mon,  4 Oct 2004 13:46:31 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id D755DC047
	for <grub-devel@gnu.org>; Mon,  4 Oct 2004 13:46:30 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <0DAD4FE3-05EC-11D9-8F77-000A95A0560C@penguinppc.org>
	<87y8jcq2z1.fsf@marco.marco-g.com>
	<413DB568-06C8-11D9-9FA6-000A95A0560C@penguinppc.org>
	<6AA20768-158E-11D9-8D2A-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 04 Oct 2004 11:46:43 +0000
In-Reply-To: <6AA20768-158E-11D9-8D2A-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Sun, 3 Oct 2004 17:49:00 -0500")
Message-ID: <87oejiso2k.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] fix grub_ofconsole_cls on Old World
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
X-List-Received-Date: Mon, 04 Oct 2004 11:53:49 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

>   static void
>   grub_ofconsole_cls (void)
>   {
>    /* Clear the screen.  */
> -  grub_ofconsole_writeesc ("^L");
> +  grub_ofconsole_writeesc ("\e[2J");
> +  grub_gotoxy (0, 0);
>   }
>
> I've verified that this patch does not break video console on my New
> World Mac, and it fixes serial console with some terminal
> emulators. We already depend on ANSI escape sequences for gotoxy(), so
> can we commit this patch now and worry about termcap later?

In that case, yes.  I am sorry I did not test this.  I have very
little time for hacking lately, but I will be back soon. :)

Thanks,
Marco



