Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DWb7C-0007yz-VP
	for mharc-grub-devel@gnu.org; Fri, 13 May 2005 10:26:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DWb78-0007vW-Eu
	for grub-devel@gnu.org; Fri, 13 May 2005 10:26:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DWb72-0007tW-02
	for grub-devel@gnu.org; Fri, 13 May 2005 10:26:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DWb71-0007rO-IW
	for grub-devel@gnu.org; Fri, 13 May 2005 10:25:59 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DWb90-0002cw-S5
	for grub-devel@gnu.org; Fri, 13 May 2005 10:28:03 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id D0F50916D
	for <grub-devel@gnu.org>; Fri, 13 May 2005 16:20:54 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 24995-06 for <grub-devel@gnu.org>;
	Fri, 13 May 2005 16:20:53 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 88EDB93EB
	for <grub-devel@gnu.org>; Fri, 13 May 2005 16:20:53 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 401E6C046
	for <grub-devel@gnu.org>; Fri, 13 May 2005 16:20:53 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050509050526.GA18510@miracle> <20050513124307.GA13577@suse.de>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 13 May 2005 16:20:54 +0200
In-Reply-To: <20050513124307.GA13577@suse.de> (Olaf Hering's message of
	"Fri, 13 May 2005 14:43:07 +0200")
Message-ID: <87ekcb8awp.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [ppc] [patch] set environment from commandline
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
X-List-Received-Date: Fri, 13 May 2005 14:26:09 -0000

Olaf Hering <olh@suse.de> writes:

>> Also, this patch allows you to boot from the OF commandline, overriding
>> the defaults. Example:
>>     boot enet:,grubof prefix=foo; debug=bar
>
> Can one override essential parts of grub that way?
> Like loading a different config file?

The configfile is loaded from the path set by prefix.  So it is
possible by pointing to another directory.

--
Marco



