Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CrNdG-0001pn-JW
	for mharc-grub-devel@gnu.org; Wed, 19 Jan 2005 16:44:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CrNdA-0001mj-LM
	for grub-devel@gnu.org; Wed, 19 Jan 2005 16:44:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CrNd8-0001kC-8A
	for grub-devel@gnu.org; Wed, 19 Jan 2005 16:44:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CrNMY-0003JJ-L1
	for grub-devel@gnu.org; Wed, 19 Jan 2005 16:27:38 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CrMnL-0007wY-1E
	for grub-devel@gnu.org; Wed, 19 Jan 2005 15:51:15 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 515669D32
	for <grub-devel@gnu.org>; Wed, 19 Jan 2005 21:49:16 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 05342-03 for <grub-devel@gnu.org>;
	Wed, 19 Jan 2005 21:49:14 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 506179D50
	for <grub-devel@gnu.org>; Wed, 19 Jan 2005 21:49:14 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 20DF3C046
	for <grub-devel@gnu.org>; Wed, 19 Jan 2005 21:49:14 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <E1CpUhp-000IYX-00.grub-devel-bounces+serbinenko-vova=list-ru-gnu-org@mx11.mail.ru>
	<41ED6964.9010102@list.ru> <87oeflwp1n.fsf@marco.marco-g.com>
	<200501192104.41983.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 19 Jan 2005 20:48:59 +0000
In-Reply-To: <200501192104.41983.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Wed, 19 Jan 2005 21:04:41 +0100")
Message-ID: <87wtu9uouc.fsf@marco.marco-g.com>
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
X-List-Received-Date: Wed, 19 Jan 2005 21:44:50 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Wednesday 19 January 2005 14:01, Marco Gerards wrote:
>> But as I said before, the most important thing that needs to be done
>> is that Okuji agrees with the syntax.
>
> Honestly speaking, I don't know.
>
> I also prefer that it looks more like BASH, but shell scripting is 
> sometimes very ugly (e.g. "i = `expr $i + 1`"). So I don't know what 
> the best is.

[...]

> I'd like to hear others' opinions. I have been thinking this issue for 
> some years, but I still don't know a good answer.

A sane bash look alike would seem the best to me.  I don't have
problems with PHP-like syntax either.  As long as it is sane, looks
like other languages and is easy to learn.

Thanks,
Marco



