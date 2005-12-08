Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkNOk-0001ib-JW
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2005 10:09:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkNOg-0001h3-F4
	for grub-devel@gnu.org; Thu, 08 Dec 2005 10:09:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkNOd-0001gA-EM
	for grub-devel@gnu.org; Thu, 08 Dec 2005 10:09:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkNOc-0001g4-FU
	for grub-devel@gnu.org; Thu, 08 Dec 2005 10:09:22 -0500
Received: from [64.233.162.194] (helo=zproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EkNPe-0002Ry-OA
	for grub-devel@gnu.org; Thu, 08 Dec 2005 10:10:26 -0500
Received: by zproxy.gmail.com with SMTP id x3so659158nzd
	for <grub-devel@gnu.org>; Thu, 08 Dec 2005 07:09:02 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:x-gpgmail-state:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=LrLFsOK+/Xm4dMayq1BW3STGnNcwZFQt38q7Qr+fzL6/qQtmihfL8bC53Ff3aZK7IAMpigQE36Wb9yJ+Z8Fl0Dwd2cse6KjH0/CKeK1I6UXe/fZXwsngJvntl89dx0LhTU3KupbgiLIy7CGt5z1LbXe5GX9h/bYArz/QTpvtE6s=
Received: by 10.36.227.80 with SMTP id z80mr2657879nzg;
	Thu, 08 Dec 2005 07:09:02 -0800 (PST)
Received: from ?192.168.198.55? ( [69.219.51.131])
	by mx.gmail.com with ESMTP id 36sm1433687nza.2005.12.08.07.09.01;
	Thu, 08 Dec 2005 07:09:01 -0800 (PST)
Mime-Version: 1.0 (Apple Message framework v746.2)
In-Reply-To: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
References: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
X-Gpgmail-State: !signed
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <4C77A3ED-0E4F-4282-8098-BD14B6575F61@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Thu, 8 Dec 2005 09:09:01 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.746.2)
Subject: Re: GRUB2 Build on Mac OS X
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
X-List-Received-Date: Thu, 08 Dec 2005 15:09:27 -0000

I think the best solution would be to entirely avoid Apple's bundled  
OS X-specific GCC. An powerpc-elf -targetted GCC cross-compiler  
hosted on OS X should be perfect for both OpenSolaris and for GRUB2.

On Dec 8, 2005, at 12:10 AM, Andre Smith wrote:

> The GRUB2 build fails on Mac OS X, due to non-support of nested  
> functions in GCC on OS X. The reasoning behind this, the GCC  
> implementation of nested functions uses stack based execution.  
> Hackers use buffer overflows, along with stack based execution, to  
> exploit weaknesses in poorly written code. Apple has decided to  
> disable nested function support until a volunteer has patched GCC  
> with a non-stack based implementation of nested functions.
>
> I would like to see the PowerPC port of Open Solaris build on Mac  
> hardware. I have been working on patches for the code that uses  
> nested functions in the GRUB2 project and I would like get some  
> feedback from the list. I would also like to solicit help in  
> testing the patches against the official tree for regression testing.
>
> Thanks,
> Andre
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



