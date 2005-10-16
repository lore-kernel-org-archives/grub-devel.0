Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ERGkk-0005oy-EJ
	for mharc-grub-devel@gnu.org; Sun, 16 Oct 2005 18:13:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ERGkj-0005ot-Hk
	for grub-devel@gnu.org; Sun, 16 Oct 2005 18:13:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ERGki-0005og-2F
	for grub-devel@gnu.org; Sun, 16 Oct 2005 18:13:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ERGkh-0005od-UN
	for grub-devel@gnu.org; Sun, 16 Oct 2005 18:13:12 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ERGkh-0004Ax-RI
	for grub-devel@gnu.org; Sun, 16 Oct 2005 18:13:12 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 36EE78B38
	for <grub-devel@gnu.org>; Mon, 17 Oct 2005 00:13:11 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 23417-01 for <grub-devel@gnu.org>;
	Mon, 17 Oct 2005 00:13:10 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 463988AB9
	for <grub-devel@gnu.org>; Mon, 17 Oct 2005 00:13:10 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id F1F30C045
	for <grub-devel@gnu.org>; Mon, 17 Oct 2005 00:13:09 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200510152015.33096.okuji@enbug.org>
	<c7dddeaa0510151557q6286bbe2h765a3ddee01bc8d4@mail.gmail.com>
	<873bn1heag.fsf@student.han.nl>
	<a6265da20510161217o25c1fc0ye27325b3190e0c13@mail.gmail.com>
	<c7dddeaa0510161228m1b4c8977hb80e4b50dda692a0@mail.gmail.com>
	<87zmp99nfa.fsf@student.han.nl>
	<c7dddeaa0510161428j207b094s6229d3f93b992700@mail.gmail.com>
	<87vezx9m5e.fsf@student.han.nl>
	<c7dddeaa0510161448m401a6187nc9a4f11a7a2749e2@mail.gmail.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 17 Oct 2005 00:13:20 +0200
In-Reply-To: <c7dddeaa0510161448m401a6187nc9a4f11a7a2749e2@mail.gmail.com>
	(Cyril Plisko's message of "Sun, 16 Oct 2005 23:48:33 +0200")
Message-ID: <87mzl99klb.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [SFS breaks PPC build] Re: GRUB 1.91 is released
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
X-List-Received-Date: Sun, 16 Oct 2005 22:13:13 -0000

Cyril Plisko <cyril.plisko@gmail.com> writes:


Hi Cyril,

> yes I am a Solaris developer. [Open]Solaris x86 uses grub legacy to boot.
> And our plans for Polaris involve using GRUB2 in order to reuse as much
> code as possible. Multiboot naturally is a part of the game. And extending
> it to PPC arch is a necessary step. I heard that there are plans to eventually
> migrate SPARC boot to GRUB too.

As GRUB 2 is ported to the ultra sparc64 it might be wise for us (GRUB
and solaris developers) to talk about multiboot.  Of course other
parties might be interested as well (the Hurd uses multiboot, for
example).

Anyway, what is important for you is that we are thinking about a
portable multiboot and that there is also a sparc port in the making.

--
Marco




