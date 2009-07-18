Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSHbx-0002Y8-Qh
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 17:38:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSHbv-0002Wb-Ib
	for grub-devel@gnu.org; Sat, 18 Jul 2009 17:38:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSHbo-0002UY-Sd
	for grub-devel@gnu.org; Sat, 18 Jul 2009 17:38:25 -0400
Received: from [199.232.76.173] (port=39981 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSHbo-0002UV-MY
	for grub-devel@gnu.org; Sat, 18 Jul 2009 17:38:20 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:39519)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MSHbo-000262-CS
	for grub-devel@gnu.org; Sat, 18 Jul 2009 17:38:20 -0400
Received: by bwz19 with SMTP id 19so1638622bwz.42
	for <grub-devel@gnu.org>; Sat, 18 Jul 2009 14:38:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=x/NNuSfcpb3NkmepdQYx1pyM8FtvPLLp8nRBrYmm2gc=;
	b=YJLPz3oeP6rG9BbdrqFtge0UB6iSNiTO/Ot/iR80vNEKF8OWnIvac94vuV8IXgoNbP
	TBkVNeiTS3q/hUCyx9BELa8VWrJ9/lOIaiF9McW5BZd8kqaRv8jSP0rKH31xIu/2X+Lg
	y6yPHuNTrPKyvUQwi+G+fpFVhJWN7q2wAcF48=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=PfePhpZwZHSGTr0mOsNU0KdA9VsZEVMbVfw1b0KRTMDXPufce7kEdCKlmmBe5uYHTh
	QZqRLBfR2VS3+i1ZCMHViQgb+2lB9vORIjGDDKd8tyAx8rnCfPZ60xEsFn9+NyyAVv5r
	xbeLjVFaD1M8x9PrLiaBsAGra2CKGheDTo/rM=
MIME-Version: 1.0
Received: by 10.204.117.65 with SMTP id p1mr2491072bkq.91.1247953099297; Sat, 
	18 Jul 2009 14:38:19 -0700 (PDT)
In-Reply-To: <d7ead6de0907181141n170ec55fueb9d0dccc365cdf3@mail.gmail.com>
References: <d7ead6de0906170634kdac6775h6f8c1c9322c8da0c@mail.gmail.com>
	<d7ead6de0907160939t56a239e7u8fb309d7e483bb74@mail.gmail.com>
	<20090716203709.cps5jkp0oo0wws8w-cebfxv@webmail.spamcop.net>
	<d7ead6de0907170221h1a204f75ucca48e46c1ff3611@mail.gmail.com>
	<1247842149.25608.44.camel@mj> <20090718175558.GA8867@thorin>
	<d7ead6de0907181141n170ec55fueb9d0dccc365cdf3@mail.gmail.com>
Date: Sat, 18 Jul 2009 23:38:19 +0200
Message-ID: <d7ead6de0907181438h27830827q5f606c7048a0aaa8@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] enable buildable targets by default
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
X-List-Received-Date: Sat, 18 Jul 2009 21:38:27 -0000

On Sat, Jul 18, 2009 at 7:55 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Fri, Jul 17, 2009 at 10:49:09AM -0400, Pavel Roskin wrote:
>> Once everything is compiled by default, some of the configure options
>> become less meaningful, so we can consider removing them.
>> [...]
>> I think we should provide meaningful options. =A0For example, an option =
to
>> disable compiling debugging tools, or an option to add extra sanity
>> checks. =A0An option to disable efiemu64 is not meaningful for someone w=
ho
>> doesn't know how to use efiemu64.
>
> I fully agree. =A0The idea with my proposal (we talked this on IRC, I thi=
nk)
> was to simplify things, so I proposed that we enable everything so we don=
't
> have to provide flags, etc.
The main pro was to avoid frequent breakage as we experienced with grub-emu=
.
>
> I prefer if we got rid of the flags, or at least most of them (lumping th=
em
> together with a flag to disable debug tools or so),
I'm undecided on this point. On one hand they can be useful if used
correctly on the other hand if removing them would avoid users doing
errors
> and remove the summary
> message as well.
>
However I really think summary message should remain. It avoids
developpers to scroll through tons of messages to find out if the part
they need is built and if it isn't why
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>



--
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


