Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ERFiK-0001WM-6a
	for mharc-grub-devel@gnu.org; Sun, 16 Oct 2005 17:06:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ERFiH-0001VN-Pk
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:06:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ERFiG-0001Ux-OC
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:06:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ERFiG-0001Us-J9
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:06:36 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ERFiG-0008Dv-E6
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:06:36 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id DD5758754
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 23:06:35 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 21330-01 for <grub-devel@gnu.org>;
	Sun, 16 Oct 2005 23:06:35 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 07BE38927
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 23:06:35 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 92AD0C048
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 23:06:34 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200510152015.33096.okuji@enbug.org> <4352ACF1.8050908@gmail.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 16 Oct 2005 23:06:44 +0200
In-Reply-To: <4352ACF1.8050908@gmail.com> (Joe Ciccone's message of "Sun,
	16 Oct 2005 15:41:37 -0400")
Message-ID: <874q7hb28r.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: GRUB 1.91 is released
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
X-List-Received-Date: Sun, 16 Oct 2005 21:06:38 -0000

Joe Ciccone <jciccone@gmail.com> writes:

> Yoshinori K. Okuji wrote:.
>
>>* Add support for x86_64.
>>
>
> I am curious if support for x86_64 still uses -m32 in the build process,
> and if so, why?

It does.  And the reason is that it works like that for me.  My
question: why not?

At the moment GRUB itself (so what you use at boot time) is build as
32 bits binaries.  The utilities to install GRUB are compiled as AMD64
binaries.  So you do not need any 32 bits libraries.

There is a problem, there is a bug in some test that requires 32 bits
binaries.  It's a bug and it will be fixed.

So I do not see a reason why we shouldn't use -m32.

--
Marco



