Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CsMFP-0004Pi-Re
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2005 09:28:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CsMF6-0004IX-5D
	for grub-devel@gnu.org; Sat, 22 Jan 2005 09:28:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CsMF0-0004Cx-3G
	for grub-devel@gnu.org; Sat, 22 Jan 2005 09:27:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CsMEw-0004BP-El
	for grub-devel@gnu.org; Sat, 22 Jan 2005 09:27:50 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CsLy0-0004GR-2x
	for grub-devel@gnu.org; Sat, 22 Jan 2005 09:10:20 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 16246A0AF
	for <grub-devel@gnu.org>; Sat, 22 Jan 2005 15:08:02 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 13475-02 for <grub-devel@gnu.org>;
	Sat, 22 Jan 2005 15:08:01 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 393E8A0A5
	for <grub-devel@gnu.org>; Sat, 22 Jan 2005 15:08:01 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id DAD9FC045
	for <grub-devel@gnu.org>; Sat, 22 Jan 2005 15:08:00 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1105038132.8012.5.camel@localhost>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 22 Jan 2005 14:07:49 +0000
In-Reply-To: <1105038132.8012.5.camel@localhost> (MG A.'s message of "Thu,
	06 Jan 2005 20:02:13 +0100")
Message-ID: <87y8el5zgq.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Desired functionality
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
X-List-Received-Date: Sat, 22 Jan 2005 14:28:05 -0000

MG A <carmonense@andaluciajunta.es> writes:

> 	I'd like grub to do this :
> - Save somehow the boot configuration, previous to the Microsoft
> installation 
> - Recover from the Microsoft OS installation, so that I can boot again
> Linux. That is, grub can restore and recreate the boot menu, somehow,
> booting from a Linux CD and executing grub, for example. 
>
> That feature exists or is planned ? 

A scripting language is planned.  I think such things can be scripted
in the future.

--
Marco



