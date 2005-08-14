Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4IGa-0008Em-18
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2005 09:11:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4IGV-0008B7-MX
	for grub-devel@gnu.org; Sun, 14 Aug 2005 09:11:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4IGS-00088F-A1
	for grub-devel@gnu.org; Sun, 14 Aug 2005 09:11:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4IGQ-000865-8N
	for grub-devel@gnu.org; Sun, 14 Aug 2005 09:10:58 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4IOS-0005le-6P
	for grub-devel@gnu.org; Sun, 14 Aug 2005 09:19:16 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id A6CF48344
	for <grub-devel@gnu.org>; Sun, 14 Aug 2005 15:03:38 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 14284-02 for <grub-devel@gnu.org>;
	Sun, 14 Aug 2005 15:03:35 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 074CB82C4
	for <grub-devel@gnu.org>; Sun, 14 Aug 2005 15:03:35 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id BACEAC047
	for <grub-devel@gnu.org>; Sun, 14 Aug 2005 15:03:34 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4219D62D.3000109@omniflux.com>
	<200503022233.18661.okuji@enbug.org> <42F94D30.7030204@omniflux.com>
	<874q9vm9ek.fsf@student.han.nl> <42FD2049.2050903@omniflux.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 14 Aug 2005 15:03:37 +0200
In-Reply-To: <42FD2049.2050903@omniflux.com> (omniflux+lists@omniflux.com's
	message of "Fri, 12 Aug 2005 16:18:49 -0600")
Message-ID: <87r7cwk6vq.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: x86 serial support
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
X-List-Received-Date: Sun, 14 Aug 2005 13:11:04 -0000

Omniflux <omniflux+lists@omniflux.com> writes:

Hi,

> Why anyone would now be using such a terminal I do not know, but if we
> do not mention the proper way to use such a terminal, or not to use
> such a terminal at all, I'm sure someone will try it.

There are also people using 286 computers, etc.  My opinion is that we
should focus on the most important things first.  That is vt100/ansi
support first.  If someone really wants dumb terminal support he can
explain why and he can implement it if it does not break anything
else.  What do you think?

--
Marco



