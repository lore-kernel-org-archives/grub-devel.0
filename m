Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BRrBW-0007JN-Te
	for mharc-grub-devel@gnu.org; Sun, 23 May 2004 07:30:31 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BRr3q-0006Xu-Gs
	for grub-devel@gnu.org; Sun, 23 May 2004 07:22:34 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BRpQ7-00064Y-1L
	for grub-devel@gnu.org; Sun, 23 May 2004 05:38:00 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BRpQ6-00064K-A8
	for grub-devel@gnu.org; Sun, 23 May 2004 05:37:26 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id BF50781B0
	for <grub-devel@gnu.org>; Sun, 23 May 2004 11:37:25 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 00560-07 for <grub-devel@gnu.org>;
	Sun, 23 May 2004 11:37:23 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 2EBB08170
	for <grub-devel@gnu.org>; Sun, 23 May 2004 11:37:23 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 4B7E0C047
	for <grub-devel@gnu.org>; Sun, 23 May 2004 10:37:22 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87zna0mxir.fsf@marco.marco-g.com>
	<200405211444.47965.T.E.Baldwin99@members.leeds.ac.uk>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 23 May 2004 11:39:50 +0200
In-Reply-To: <200405211444.47965.T.E.Baldwin99@members.leeds.ac.uk> (Timothy
	Baldwin's message of "Fri, 21 May 2004 14:44:47 +0100")
Message-ID: <8765anlbx5.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: PPC Port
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
X-List-Received-Date: Sun, 23 May 2004 11:30:27 -0000

Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk> writes:

> On Sunday 28 March 2004 23:12, Marco Gerards wrote:
>> Hi,
>>
>> Some minutes ago I've committed the PPC port of GRUB 2.  It is not
>> completely done yet, this mail is to describe some bugs and short
>> comings of it.
>>
>
> What configuration of gcc and binutils do I need to compile it? 

I am using gcc 3.2.3.  I do not know about the binutils version, I
can't check that right now.

> Why is all the ieee1272 code under "powerpc" directories? ieee1272 is not PPC 
> specific.

For now it is quite dependent on the new world apple.  I wouldn't be
surprised even if it only worked on my laptop. ;)

Of course this needs to be changed to work for other architectures as
well.  There is not much free documentation around so I am happy I
came this far.  If you want to help with other ports, that would be
great.

--
Marco



