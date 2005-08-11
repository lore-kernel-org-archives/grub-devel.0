Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E39Tj-0005no-AJ
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2005 05:35:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E39Sb-0005Ti-Jz
	for grub-devel@gnu.org; Thu, 11 Aug 2005 05:34:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E39ST-0005Ok-Ft
	for grub-devel@gnu.org; Thu, 11 Aug 2005 05:34:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E39SS-0004zb-AC
	for grub-devel@gnu.org; Thu, 11 Aug 2005 05:34:40 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E39Q0-0000gP-SB
	for grub-devel@gnu.org; Thu, 11 Aug 2005 05:32:09 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id B36868346
	for <grub-devel@gnu.org>; Thu, 11 Aug 2005 11:17:18 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 09690-05 for <grub-devel@gnu.org>;
	Thu, 11 Aug 2005 10:27:46 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id D3173875E
	for <grub-devel@gnu.org>; Thu, 11 Aug 2005 11:17:15 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 9759EC047
	for <grub-devel@gnu.org>; Thu, 11 Aug 2005 11:17:15 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200508071939.45278.okuji@enbug.org> <42FA2608.80600@mauery.com>
	<42FA377E.5040701@yahoo.fr> <42FA3BFD.1000208@mauery.com>
	<42FA5C8D.9090609@gmail.com> <42FA6733.2060003@yahoo.fr>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 11 Aug 2005 11:17:13 +0200
In-Reply-To: <42FA6733.2060003@yahoo.fr> (Vincent Pelletier's message of
	"Wed, 10 Aug 2005 22:44:35 +0200")
Message-ID: <87k6isx27a.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: GRUB 1.90 is released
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
X-List-Received-Date: Thu, 11 Aug 2005 09:35:57 -0000

Vincent Pelletier <subdino2004@yahoo.fr> writes:

> Vladimir Serbinenko wrote:
>> Try to make an fsck on this partition and repair the errors if any.
>> If it doesn't work could you send the characteristics of your ext3 FS?
>> (like size)
>
> I'm quite sure there is a bug in ext fs handler (and probably fat), but
> I don't have time to check right now...

Can you tell me how to reproduce it?

> Oh, and aren't 3-indirection level blocks unsupported ?

They are, but that should not be any problem.

--
Marco



