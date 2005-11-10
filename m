Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EaIpC-0004pJ-2u
	for mharc-grub-devel@gnu.org; Thu, 10 Nov 2005 15:15:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EaIpB-0004pE-BY
	for grub-devel@gnu.org; Thu, 10 Nov 2005 15:15:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EaIp9-0004p1-9Y
	for grub-devel@gnu.org; Thu, 10 Nov 2005 15:15:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EaIp9-0004oy-4P
	for grub-devel@gnu.org; Thu, 10 Nov 2005 15:15:07 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EaIp8-0003Wl-N6
	for grub-devel@gnu.org; Thu, 10 Nov 2005 15:15:07 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 7FF0B86DE; Thu, 10 Nov 2005 21:14:57 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024)
	with ESMTP id 14950-08; Thu, 10 Nov 2005 21:14:56 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 4C6998B95; Thu, 10 Nov 2005 21:14:56 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id CBFFFC046; Thu, 10 Nov 2005 21:14:55 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>, guertin@brucemaudesign.com
References: <E3085441-4E5C-46EC-A21C-6030862550E8@brucemaudesign.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 10 Nov 2005 21:14:56 +0100
In-Reply-To: <E3085441-4E5C-46EC-A21C-6030862550E8@brucemaudesign.com> (Mark
	Guertin's message of "Thu, 10 Nov 2005 15:03:25 -0500")
Message-ID: <87vez045vj.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Cc: 
Subject: Re: grub2 ppc test compile problem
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
X-List-Received-Date: Thu, 10 Nov 2005 20:15:09 -0000

Mark Guertin <guertin@brucemaudesign.com> writes:

> Not sure if this is a grub or distro problem (is pre-release of YDL
> 4.1).  I haven't had time to look at this closely yet, but told
> Hollis I would post the info so here goes:
>
> This is where it seems to choke out:
>
> if (grub_script_lexer_done)
>      return 0;

Thanks for the report.  I guess I broke something that I didn't catch
with my minor test...

I will fix this tomorrow.

--
Marco



