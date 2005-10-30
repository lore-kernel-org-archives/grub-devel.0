Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EWHkg-0001Lo-GP
	for mharc-grub-devel@gnu.org; Sun, 30 Oct 2005 13:17:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EWHke-0001Kl-6x
	for grub-devel@gnu.org; Sun, 30 Oct 2005 13:17:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EWHkc-0001Jm-F6
	for grub-devel@gnu.org; Sun, 30 Oct 2005 13:17:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EWHkc-0001Ji-CE
	for grub-devel@gnu.org; Sun, 30 Oct 2005 13:17:50 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EWHkc-0006lM-B0
	for grub-devel@gnu.org; Sun, 30 Oct 2005 13:17:50 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP
	id ADB378AB9; Sun, 30 Oct 2005 19:17:49 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024)
	with ESMTP id 20897-03; Sun, 30 Oct 2005 19:17:49 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id E2E6D8A4A; Sun, 30 Oct 2005 19:17:48 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id 9A2D4C048; Sun, 30 Oct 2005 19:17:48 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: Vladimir Serbinenko <phcoder@gmail.com>
References: <87u0f0t30k.fsf@student.han.nl> <4364DB7F.1060309@gmail.com>
	<87vezfgfde.fsf@student.han.nl> <4364F8F9.9080407@gmail.com>
	<87d5lngcuh.fsf@student.han.nl> <4364FFC4.2080401@gmail.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 30 Oct 2005 19:17:49 +0100
In-Reply-To: <4364FFC4.2080401@gmail.com> (Vladimir Serbinenko's message of
	"Sun, 30 Oct 2005 18:15:48 +0100")
Message-ID: <877jbuhnsi.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Scripting support (PATCH)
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
X-List-Received-Date: Sun, 30 Oct 2005 18:17:52 -0000

Vladimir Serbinenko <phcoder@gmail.com> writes:

> Marco Gerards wrote:
>
>>Vladimir Serbinenko <phcoder@gmail.com> writes:
>>
>>So the problem with approach #1 is doing double work, less obvious
>>integration with the rest of the parser and memory leakage.
>>
>>
> Of course in real code it would be freed. It was just schemathical

Right, but the other disadvantages remain.  So I really want approach
#2 to be used unless it has a clear disadvantage.

--
Marco



