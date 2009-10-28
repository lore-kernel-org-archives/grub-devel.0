Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3BYR-0006gw-4J
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2009 12:39:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3BYP-0006f3-Jf
	for grub-devel@gnu.org; Wed, 28 Oct 2009 12:39:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3BYK-0006Xf-Fz
	for grub-devel@gnu.org; Wed, 28 Oct 2009 12:39:20 -0400
Received: from [199.232.76.173] (port=55389 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3BYK-0006XC-91
	for grub-devel@gnu.org; Wed, 28 Oct 2009 12:39:16 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:62112)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N3BYJ-00006K-H0
	for grub-devel@gnu.org; Wed, 28 Oct 2009 12:39:15 -0400
Received: from [85.180.49.145] (e180049145.adsl.alicedsl.de [85.180.49.145])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MKv5w-1N3BYI0Om0-000DAx; Wed, 28 Oct 2009 17:39:14 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4AE86AF8.1060000@gmail.com>
References: <4AE7A573.4030002@gmail.com>
	<a5d587fb0910280434l2f436fbfo9c6e01f86f0ba57@mail.gmail.com>
	<4AE86AF8.1060000@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Wed, 28 Oct 2009 17:39:13 +0100
Message-ID: <1256747953.12048.5.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18iEbVtCNM/lmTgjKz/74WiXzU+yKQykn4QTmi
	ivAH9qLd/oO8o2LFYcRuq2uHNPbFLJ93rX0kxqS2tg7cOnxDbP
	XzCQuzHTbSXHBKrhcp0NQ==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-1.97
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
X-List-Received-Date: Wed, 28 Oct 2009 16:39:21 -0000

Am Mittwoch, den 28.10.2009, 11:02 -0500 schrieb Bruce Dubbs:
> Since there is only one Makefile, I could take a shot at creating a
> patch to 
> address this problem.  Would you be interested in such a patch? 

That's wrong that there is just one Makefile. Well it's true that there
is just one file named like that, but the main Makefiles are the
conf/*.mk files generated from conf/*.rmk by genmk.rb.

There wasn't yet much talk about improving our build system.
Bean just made it less complex in his lib branch (IIRC he called it
something like that)
But except of this nobody had much interest/time to improve or even
directly replace our build system by something better.
Okuji already objected against automake because according to him it
doestn't satisfy the needs for our build system.

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



