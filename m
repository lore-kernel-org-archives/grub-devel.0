Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B2LMK-0007Yk-9N
	for mharc-grub-devel@gnu.org; Sat, 13 Mar 2004 21:28:12 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B2L6D-0002uc-BJ
	for grub-devel@gnu.org; Sat, 13 Mar 2004 21:11:33 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B1O4R-0002Pk-IL
	for grub-devel@gnu.org; Thu, 11 Mar 2004 06:10:19 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.30)
	id 1B1O4Q-0002PL-Q2; Thu, 11 Mar 2004 06:09:46 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 9B9D5839B; Thu, 11 Mar 2004 12:09:47 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 14198-04; Thu, 11 Mar 2004 12:09:45 +0100 (CET)
Received: from mail.han.nl (mail.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 826FC8290; Thu, 11 Mar 2004 12:09:45 +0100 (CET)
Received: from india.han.nl (india.han.nl [145.74.103.15])
	by mail.han.nl (Postfix) with ESMTP
	id 3A499C046; Thu, 11 Mar 2004 12:09:40 +0100 (CET)
Received: by india.han.nl (Postfix, from userid 48)
	id 2B2B07865; Thu, 11 Mar 2004 12:09:40 +0100 (CET)
Received: from 145.74.169.175 ( [145.74.169.175])
	as user metgerards@localhost by webmail.han.nl with HTTP;
	Thu, 11 Mar 2004 12:09:39 +0100
Message-ID: <1079003379.405048f3f3078@webmail.han.nl>
Date: Thu, 11 Mar 2004 12:09:39 +0100
From: "M. Gerards" <metgerards@student.han.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>,
	"Yoshinori K. Okuji" <okuji@gnu.org>
References: <200403071235.50356.okuji@gnu.org>
In-Reply-To: <200403071235.50356.okuji@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
User-Agent: Internet Messaging Program (IMP) 3.1
X-Originating-IP: 145.74.169.175
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Cc: grub-devel@gnu.org
Subject: Re: from pupa to grub or grub2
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
X-List-Received-Date: Sun, 14 Mar 2004 02:28:03 -0000

Quoting "Yoshinori K. Okuji" <okuji@gnu.org>:

> I started to replace pupa with grub or grub2. It still contains PUPA in 
> many places, but I'd like to remove all PUPA names from GRUB 2, so that 
> the user wouldn't be confused with the mixture of project names.

That is nice.  Can you please wait until I applied my patches?  There
are two big patched I'd like to apply this week.

> But I have one question: Which is better, GRUB 2 or GRUB? Since the code 
> base is quite different, I think the distinction between GRUB and GRUB 
> 2 is a good thing, although I prefer GRUB to GRUB 2 as a software name.

Both are fine for me.  But the best thing is to make sure people will not
get confused, with the reasoning GRUB 2 would be better.  Personally
I do like GRUB better because is looks nicer.

> For now, I call it sometimes GRUB 2, and sometimes just GRUB. IMO, it is 
> better to have a good guideline which specifies which name should be 
> used in a given situation. Do you have any idea?

It would be better to use it GRUB 2 all the time.  

--
Marco


