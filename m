Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Cqz2d-0006K8-VZ
	for mharc-grub-devel@gnu.org; Tue, 18 Jan 2005 14:29:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cqz2a-0006IW-Fw
	for grub-devel@gnu.org; Tue, 18 Jan 2005 14:29:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cqz2V-0006GO-9e
	for grub-devel@gnu.org; Tue, 18 Jan 2005 14:29:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cqz2U-0006Dk-Pn
	for grub-devel@gnu.org; Tue, 18 Jan 2005 14:29:18 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Cqybc-0006D6-S9
	for grub-devel@gnu.org; Tue, 18 Jan 2005 14:01:33 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 3A6818F1F
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 19:56:07 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 14067-08 for <grub-devel@gnu.org>;
	Tue, 18 Jan 2005 19:56:06 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 117F98D12
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 19:56:06 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id C23A9C047
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 19:56:05 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <E1CpUhp-000IYX-00.grub-devel-bounces+serbinenko-vova=list-ru-gnu-org@mx11.mail.ru>
	<41E813E7.9070206@list.ru>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 18 Jan 2005 18:55:50 +0000
In-Reply-To: <41E813E7.9070206@list.ru> (Serbinenko Vladimir's message of
	"Fri, 14 Jan 2005 19:48:07 +0100")
Message-ID: <87zmz6in2h.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Pre-alpha scripting engine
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
X-List-Received-Date: Tue, 18 Jan 2005 19:29:26 -0000

Serbinenko Vladimir <serbinenko.vova@list.ru> writes:

> Script syntax description:
> I took PHP-syntax as a base

Personally I would prefer something like a bash like syntax, but ok...

Assuming you want this to applied to CVS, Okuji has to agree with this
first.  Okuji, what is your opinion on this?

Can you please explain how the parser itself works?  What kind of
parser is it, something about the scanner perhaps, etc?

> For now all script files must be made of functions and nothing except
> functions. All other will be ignored. Function must be declared as:
> function [global] <function
> name>([$arg1[=defval1]][,$arg2[=defval2]][,...]){
>     <function body here>
> }

How about grub.cfg?  It would be nice if it would be possible to embed
code there.

> Notes:
[...]
> Spaces in (type) are not supported,

Sorry, I don't understand this one.

Thanks,
Marco



