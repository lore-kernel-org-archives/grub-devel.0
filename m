Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D8mK6-0008IO-CK
	for mharc-grub-devel@gnu.org; Tue, 08 Mar 2005 16:33:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D8mK2-0008F8-R0
	for grub-devel@gnu.org; Tue, 08 Mar 2005 16:32:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D8mJz-0008Db-Vj
	for grub-devel@gnu.org; Tue, 08 Mar 2005 16:32:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D8mJz-0008CR-Kt
	for grub-devel@gnu.org; Tue, 08 Mar 2005 16:32:55 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D8m1Z-00056P-9a
	for grub-devel@gnu.org; Tue, 08 Mar 2005 16:13:53 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id CB9049734
	for <grub-devel@gnu.org>; Tue,  8 Mar 2005 22:13:52 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 06668-09 for <grub-devel@gnu.org>;
	Tue,  8 Mar 2005 22:13:51 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id DEBB486AC
	for <grub-devel@gnu.org>; Tue,  8 Mar 2005 22:13:51 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id A9272C045
	for <grub-devel@gnu.org>; Tue,  8 Mar 2005 22:13:51 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4225D5CE.4050909@auto.ucl.ac.be>
	<200503022236.52235.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 08 Mar 2005 22:13:53 +0100
In-Reply-To: <200503022236.52235.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Wed, 2 Mar 2005 22:36:52 +0100")
Message-ID: <87is41lu26.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: compiling with 2.95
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
X-List-Received-Date: Tue, 08 Mar 2005 21:32:59 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

>> Although I don't know if you are interrested in that or not, I'm
>> sending some modifications about these three items that allows grub 2
>> to be compiled with 2.95.4 (at least on my system).
>
> Your patch is definitely useful. But I'm not sure about unnamed union... 
> It is not so convenient to specify union names. I think the code was 
> written by Marco, so I'd like to hear his opinion about this.

This weekend I will have a look at this.  I had the feeling it
should've worked with gcc 2.95, but I never tried it myself.
Hopefully I can find some box with gcc 2.95...  In the weekend I will
try to do some other hacking as well.

Thanks,
Marco




