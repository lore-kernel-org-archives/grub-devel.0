Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IFd7x-0000Fb-CH
	for mharc-grub-devel@gnu.org; Mon, 30 Jul 2007 17:50:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IFd7w-0000FW-99
	for grub-devel@gnu.org; Mon, 30 Jul 2007 17:50:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IFd7r-0000FK-Th
	for grub-devel@gnu.org; Mon, 30 Jul 2007 17:50:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IFd7r-0000FH-OA
	for grub-devel@gnu.org; Mon, 30 Jul 2007 17:50:03 -0400
Received: from wr-out-0506.google.com ([64.233.184.239])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1IFd7r-0006wV-8E
	for grub-devel@gnu.org; Mon, 30 Jul 2007 17:50:03 -0400
Received: by wr-out-0506.google.com with SMTP id i22so771092wra
	for <grub-devel@gnu.org>; Mon, 30 Jul 2007 14:50:01 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=k7hC80oWYIeyjhpfIYVc2tqKLynN8WdfIyB0WQo5mRvXsD49UJJmqxH174y1jAKP99xU2vmxlCrvXT7fQK1ZLZlrSHrPi3bR7MZRoNNZJGOolGuEKCk4OxjguPLb4bos9SPecBw4hpG58gTFi/Hi5KcjvQYuiIEEEWllb6XihEs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=jbT4TEd0WHT5lL2Sw350iLRIOWcFQwBZpklAwvkfE1y/s9F29Ivjm2Eiy8YIeRBiPAFcM4ltvp727c8knMCh2DOQ6oTx9qF8weavoeWuMgNImIXHzGFo9RrTyV74Cbzy3hYyGsz1TCXtiZ/ux5cnQhcvJfBrbJzC4ElG/V3aYQU=
Received: by 10.100.109.13 with SMTP id h13mr4919892anc.1185832201681;
	Mon, 30 Jul 2007 14:50:01 -0700 (PDT)
Received: by 10.100.91.2 with HTTP; Mon, 30 Jul 2007 14:50:01 -0700 (PDT)
Message-ID: <9f50a7a00707301450j492ada8bne05b2e574f44367@mail.gmail.com>
Date: Mon, 30 Jul 2007 16:50:01 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87bqdth9hc.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <E1IDUyx-00052s-AR@cvs.savannah.gnu.org> <46A7BDBF.3040903@nic.fi>
	<9f50a7a00707251528x3c9c927dk8bb4fb3e956c9203@mail.gmail.com>
	<87bqdth9hc.fsf@xs4all.nl>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: grub2 ChangeLog conf/i386-pc.rmk conf/powerpc-i...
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
X-List-Received-Date: Mon, 30 Jul 2007 21:50:08 -0000

On 7/30/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> "Jerone Young" <jerone@gmail.com> writes:
>
> > This was no mistake. So here is the thinking here (I figured this
> > would come up). The multiboot heads outside of the grub directory are
> > not grub specific. This gives other operating systems or programs (in
> > this case GPL 3 compatible operating systems) the ability to include
> > these headers and use them. They mainly contain definitions that are
> > not just specific to grub, but multiboot.
>
> It would be better to discuss such things on the list first, clearly.
> The directory structure is, unfortunately, quite permanent in CVS and
> difficult to change properly.
>
> How about using include/multiboot/*.h instead?

That could work also. Having include/multiboot/*.h wouldn't hurt.
Though is it necessary to have everything in it's own directory under
the include directory? I'm in favor either way.

>
> --
> Marco
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


