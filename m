Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BRpc7-0000Bg-Ea
	for mharc-grub-devel@gnu.org; Sun, 23 May 2004 05:50:00 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BRpbr-00008d-0t
	for grub-devel@gnu.org; Sun, 23 May 2004 05:49:35 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BRpbH-0008TJ-G4
	for grub-devel@gnu.org; Sun, 23 May 2004 05:49:30 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BRpbH-0008TF-4O
	for grub-devel@gnu.org; Sun, 23 May 2004 05:48:59 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id F1D7A82B1
	for <grub-devel@gnu.org>; Sun, 23 May 2004 11:43:57 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 02045-07 for <grub-devel@gnu.org>;
	Sun, 23 May 2004 11:43:56 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id A6BBC82AE
	for <grub-devel@gnu.org>; Sun, 23 May 2004 11:43:56 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id CC835C046
	for <grub-devel@gnu.org>; Sun, 23 May 2004 10:43:55 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200405221344.48097.timothy.baldwin1@tesco.net>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 23 May 2004 11:46:23 +0200
In-Reply-To: <200405221344.48097.timothy.baldwin1@tesco.net> (Timothy
	Baldwin's message of "Sat, 22 May 2004 13:44:47 +0100")
Message-ID: <871xlblbm8.fsf@marco.marco-g.com>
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
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 23 May 2004 09:49:36 -0000

Timothy Baldwin <timothy.baldwin1@tesco.net> writes:

> Rescue mode crashes when a null string is entered (only sometimes on bochs). 
> Here is a patch to fix it:

Nice catch.  Thanks a lot for fixing this.  If it is ok for Okuji I
will put this in.

Can you please write a changelog entry the next time you write a
patch?  You can find in the GNU Coding Standards how to do this:

http://www.gnu.org/prep/standards_40.html#SEC40

Thanks,
Marco



