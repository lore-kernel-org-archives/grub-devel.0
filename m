Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BeY3b-00022h-E7
	for mharc-grub-devel@gnu.org; Sun, 27 Jun 2004 07:42:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BeY3Z-00022M-AD
	for grub-devel@gnu.org; Sun, 27 Jun 2004 07:42:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BeY3X-00022A-Qn
	for grub-devel@gnu.org; Sun, 27 Jun 2004 07:42:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BeY3X-000227-Nn
	for grub-devel@gnu.org; Sun, 27 Jun 2004 07:42:43 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BeY1v-0001Nd-PM
	for grub-devel@gnu.org; Sun, 27 Jun 2004 07:41:04 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 21FA88900
	for <grub-devel@gnu.org>; Sun, 27 Jun 2004 13:37:11 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 06945-08 for <grub-devel@gnu.org>;
	Sun, 27 Jun 2004 13:37:08 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 59D2688FC
	for <grub-devel@gnu.org>; Sun, 27 Jun 2004 13:37:08 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 88055C045
	for <grub-devel@gnu.org>; Sun, 27 Jun 2004 12:37:07 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200405221622.12594.T.E.Baldwin99@members.leeds.ac.uk>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 27 Jun 2004 13:37:13 +0200
In-Reply-To: <200405221622.12594.T.E.Baldwin99@members.leeds.ac.uk> (Timothy
	Baldwin's message of "Sat, 22 May 2004 16:22:12 +0100")
Message-ID: <87brj544gm.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Fix for rescue mode crashes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Sun, 27 Jun 2004 11:42:45 -0000

Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk> writes:

> Rescue mode crashes when a null string is entered (only sometimes on bochs). 
> Here is a patch to fix it:

Thanks for your patch, I've committed it.

--
Marco



