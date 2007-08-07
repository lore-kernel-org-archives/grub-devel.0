Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IIV38-0003pG-8R
	for mharc-grub-devel@gnu.org; Tue, 07 Aug 2007 15:49:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IIV36-0003nU-L7
	for grub-devel@gnu.org; Tue, 07 Aug 2007 15:49:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IIV2z-0003l2-G8
	for grub-devel@gnu.org; Tue, 07 Aug 2007 15:48:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IIV2z-0003ky-Cv
	for grub-devel@gnu.org; Tue, 07 Aug 2007 15:48:53 -0400
Received: from an-out-0708.google.com ([209.85.132.247])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1IIV2x-0003N0-Ff
	for grub-devel@gnu.org; Tue, 07 Aug 2007 15:48:52 -0400
Received: by an-out-0708.google.com with SMTP id c25so292862ana
	for <grub-devel@gnu.org>; Tue, 07 Aug 2007 12:48:14 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=AKqOJL9NvU1Vyfw5kR85N/3WeMrp18a0TWJINQ21KGDk1sCr1KCSxBU/3nTu+xEjeKUMprMCX81bUy7kePFNcIUhRvZO3Zt7sRE11+6BnyJOdCeO4KPs1l3ZK9628N7Kgr/3GyD7MEPpxPOA67wsGbC0YOFU/6hZAr253NIKHuY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=CJYPfOjIyjZQkdfrKkhlU4A5R5vfallp17sMWXwJ/ro9KXFCrxH22N/rEshfnJDG7qIiclATX/E6+iW6LnXVAO7d0PesvlOko2BrWq6SvbvPoCfrXP/+6LdgGavo/ir04euF881OxdlzE5WiQ+I/cL/BO+AOVAplmevqQvh1pkA=
Received: by 10.100.189.17 with SMTP id m17mr4142579anf.1186516094074;
	Tue, 07 Aug 2007 12:48:14 -0700 (PDT)
Received: by 10.100.91.2 with HTTP; Tue, 7 Aug 2007 12:48:14 -0700 (PDT)
Message-ID: <9f50a7a00708071248j3b433df2q84ccef96712b411e@mail.gmail.com>
Date: Tue, 7 Aug 2007 14:48:14 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200708072119.08147.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <E1IDUyx-00052s-AR@cvs.savannah.gnu.org> <46A7BDBF.3040903@nic.fi>
	<9f50a7a00707251528x3c9c927dk8bb4fb3e956c9203@mail.gmail.com>
	<200708072119.08147.okuji@enbug.org>
X-Detected-Kernel: Linux 2.6 (newer, 2)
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
X-List-Received-Date: Tue, 07 Aug 2007 19:49:01 -0000

That sounds reasonable. So perhaps having a multiboot directory as
Marco specified is the best way to go then. Let me know if this is an
a way everyone agrees on and I'll get a patch together to make things
nice for everyone.

On 8/7/07, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> Hello,
>
> On Thursday 26 July 2007 00:28, Jerone Young wrote:
> > This was no mistake. So here is the thinking here (I figured this
> > would come up). The multiboot heads outside of the grub directory are
> > not grub specific. This gives other operating systems or programs (in
> > this case GPL 3 compatible operating systems) the ability to include
> > these headers and use them. They mainly contain definitions that are
> > not just specific to grub, but multiboot.
>
> First of all, thank you for the great contribution! I guess I really must
> finish writing up the specification now...
>
> About the headers, I don't like the location, either. As I said before, the
> purpose of GRUB is not to provide a library. Even if code can be reused, this
> is out of our concern. And, more importantly, the reason why the header files
> are put under grub/ is to avoid conflicts with system headers. Although the
> probablity of having such a conflict on multiboot.h, I still prefer to
> segregate our own headers under grub.
>
> Thanks,
> Okuji
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


