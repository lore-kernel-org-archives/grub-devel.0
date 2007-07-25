Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IDpLD-0002Pa-DU
	for mharc-grub-devel@gnu.org; Wed, 25 Jul 2007 18:28:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IDpLC-0002PV-3r
	for grub-devel@gnu.org; Wed, 25 Jul 2007 18:28:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IDpL9-0002PJ-MQ
	for grub-devel@gnu.org; Wed, 25 Jul 2007 18:28:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IDpL9-0002PG-Ho
	for grub-devel@gnu.org; Wed, 25 Jul 2007 18:28:19 -0400
Received: from an-out-0708.google.com ([209.85.132.242])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1IDpL9-0002Rq-7o
	for grub-devel@gnu.org; Wed, 25 Jul 2007 18:28:19 -0400
Received: by an-out-0708.google.com with SMTP id c25so59010ana
	for <grub-devel@gnu.org>; Wed, 25 Jul 2007 15:28:18 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=LrByjX2IU77C7VHOsICYhjmiZ/2uITpZUHBe4M0VdeV3mIrk3rvFkQTe2avD4BEQAoAAmiiPBryJFY50XWdodwpgnCWhPrgijzF5M7V1L0hjk8VRPG9rmQBhyGLGDsIQO3IKnP1qGj4UcVO7BawE7jqIYBkZue5NN8mb8Qikdqo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=CHaD3C3m6p/R18OgGOdA7azYmqQnA0a/s5bLRfCNQbQ9bvyxGeJs4S1ag0uIAYZRgyI9CWT9W0VWzodY5+UctaJE2xYKDhBU5wln3QMZOpxe0udu3lCzIvMMXVo4wjJz3L4bqE3VW4rswzqmAKrIGRBACB7met4aCne5OIIholU=
Received: by 10.100.127.1 with SMTP id z1mr692931anc.1185402498181;
	Wed, 25 Jul 2007 15:28:18 -0700 (PDT)
Received: by 10.100.47.3 with HTTP; Wed, 25 Jul 2007 15:28:18 -0700 (PDT)
Message-ID: <9f50a7a00707251528x3c9c927dk8bb4fb3e956c9203@mail.gmail.com>
Date: Wed, 25 Jul 2007 17:28:18 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <46A7BDBF.3040903@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <E1IDUyx-00052s-AR@cvs.savannah.gnu.org> <46A7BDBF.3040903@nic.fi>
X-detected-kernel: Linux 2.6 (newer, 2)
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
X-List-Received-Date: Wed, 25 Jul 2007 22:28:22 -0000

This was no mistake. So here is the thinking here (I figured this
would come up). The multiboot heads outside of the grub directory are
not grub specific. This gives other operating systems or programs (in
this case GPL 3 compatible operating systems) the ability to include
these headers and use them. They mainly contain definitions that are
not just specific to grub, but multiboot.



On 7/25/07, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wrote:
> Jerone Young wrote:
> > Added files:
> >       include        : multiboot.h multiboot2.h
> >       include/grub   : multiboot.h multiboot2.h multiboot_loader.h
>
> include directory should be clean of grub includes, so I suppose first
> line is mistake commit?
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


