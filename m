Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMR4F-00033g-LK
	for mharc-grub-devel@gnu.org; Thu, 02 Jul 2009 14:31:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMR4D-00030k-AS
	for grub-devel@gnu.org; Thu, 02 Jul 2009 14:31:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMR4C-0002zU-0F
	for grub-devel@gnu.org; Thu, 02 Jul 2009 14:31:28 -0400
Received: from [199.232.76.173] (port=37589 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMR4B-0002z7-PE
	for grub-devel@gnu.org; Thu, 02 Jul 2009 14:31:27 -0400
Received: from ey-out-1920.google.com ([74.125.78.144]:33053)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MMR4B-0005gJ-El
	for grub-devel@gnu.org; Thu, 02 Jul 2009 14:31:27 -0400
Received: by ey-out-1920.google.com with SMTP id 3so422871eyh.36
	for <grub-devel@gnu.org>; Thu, 02 Jul 2009 11:31:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Ssl7gv6Q2ND9Wr6McQoEu/aT7LHt25l5/MLZ0qxk5Oc=;
	b=RXzRjNVJJlsyQB4RqxHeHvS6u83TqDyv6RWvCp/JW+XhPu42X35zhOMPmDvV0T6wkr
	pmWNgPvY5SrhsKJIiLUgyyJ0p3+HI2r/YfpsTSH//yvIV4Pl5+3/kLkoY7RkRHctVAnk
	qfutFMhbhRxim48CfuLRkNlBc1CuKL11ofWUs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=PHuNyIuK+h2eMyOD/s9KqCyOVjRk869vXTW1+1T6uzmf3VxqoX+VLXW7RxlakgycEp
	adqIta5Tjury9WXaQ0cRETj3/s/mp73U7a2cQC5WiNqp4oUb5yONfHWvBQmdP3B3BVsH
	MDfkiHp/Jp3qKNaWF6ReDR/GZ89PJRfNYFgtk=
MIME-Version: 1.0
Received: by 10.210.102.12 with SMTP id z12mr463863ebb.5.1246559484657; Thu, 
	02 Jul 2009 11:31:24 -0700 (PDT)
In-Reply-To: <1246557469.30158.24.camel@mj>
References: <a36f61da0907011949t7095abc8je00afb56a38a0abf@mail.gmail.com>
	<1246557469.30158.24.camel@mj>
Date: Thu, 2 Jul 2009 20:31:24 +0200
Message-ID: <d7ead6de0907021131l73b36894o64e0dca90b1bcc9c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: where is grub2 roadmap?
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
X-List-Received-Date: Thu, 02 Jul 2009 18:31:29 -0000

Hello

On Thu, Jul 2, 2009 at 7:57 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Thu, 2009-07-02 at 10:49 +0800, zhang Peter wrote:
>> Does anybody know how to get grub2 devel roadmap?
>> I'd like to take a look at it and decide how to join this open
>> project. Thanks!
>
> There is no official roadmap. =A0The closest thing to that would be the
> TODO list on the GRUB wiki: http://grub.enbug.org/TodoList
>
This is an old place. I moved some time ago everything to savannah
task tracker. Beware however that this list is largely incomplete and
fresh and new ideas are welcome. But speak about our idea before
implementing it otherwise you may waste your time if e.g. someone else
is already on it
> You may want to see the whole wiki: http://grub.enbug.org/
>
> Please note that the wiki may be out of date in some places. =A0The main
> effort is coding, not keeping the wiki up-to-date. =A0But you'll get the
> idea.
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


