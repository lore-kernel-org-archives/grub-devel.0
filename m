Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LvY23-0002ky-0O
	for mharc-grub-devel@gnu.org; Sun, 19 Apr 2009 10:30:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LvY20-0002kS-U7
	for grub-devel@gnu.org; Sun, 19 Apr 2009 10:30:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LvY1v-0002k1-Lc
	for grub-devel@gnu.org; Sun, 19 Apr 2009 10:30:04 -0400
Received: from [199.232.76.173] (port=37387 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LvY1v-0002jy-ID
	for grub-devel@gnu.org; Sun, 19 Apr 2009 10:29:59 -0400
Received: from c60.cesmail.net ([216.154.195.49]:47656)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LvY1v-0002iW-8R
	for grub-devel@gnu.org; Sun, 19 Apr 2009 10:29:59 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 19 Apr 2009 10:29:58 -0400
Received: from 209-6-146-114.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com
	(209-6-146-114.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com [209.6.146.114])
	by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 19 Apr 2009
	10:29:58 -0400
Message-ID: <20090419102958.tfy97u7lc8400c4c-cebfxv@webmail.spamcop.net>
Date: Sun, 19 Apr 2009 10:29:58 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1239983697.4383.15.camel@mj>
	<ca0f59980904171233y55697d2bxe17c2ab9714bf292@mail.gmail.com>
	<1240004288.9057.5.camel@mj>
	<ca0f59980904182338i700ba084ld1a1aceec10b5f9@mail.gmail.com>
In-Reply-To: <ca0f59980904182338i700ba084ld1a1aceec10b5f9@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Eliminating nested functions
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
X-List-Received-Date: Sun, 19 Apr 2009 14:30:05 -0000

Quoting Bean <bean123ch@gmail.com>:

> Yeah, I agree with you. The conversion will take some effort, but it
> could payoff in the long run. Perhaps we can achieve this in two
> steps:
>
> 1, Change nested function definition to accept only one parameter. For
> function with multiple parameters, place them in a structure and pass
> the pointer. This would eliminate NESTED_FUNC_ATTR, as the regparm
> issue won't occur in function with only one parameter.
>
> 2. Eliminate nested function. This would be easier after step 1. As we
> now pass parameters in a structure, we can append extra variables at
> the end, and cast it to the required type. Inside the callback
> function, we cast it back to use the extra fields.

That's an excellent plan!  Thank you!

Considering the amount of changes, it may be a good idea to use the  
git mirror with stgit, so that several patches can be made and  
everything is well tested together before applying.

-- 
Regards,
Pavel Roskin


