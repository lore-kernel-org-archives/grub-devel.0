Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjJwQ-0008Vi-Mh
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 17:34:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjJwN-0008V7-EN
	for grub-devel@gnu.org; Thu, 03 Sep 2009 17:33:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjJwI-0008Ue-U4
	for grub-devel@gnu.org; Thu, 03 Sep 2009 17:33:59 -0400
Received: from [199.232.76.173] (port=56551 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjJwI-0008Ub-Oj
	for grub-devel@gnu.org; Thu, 03 Sep 2009 17:33:54 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:35767)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MjJwH-0000n3-Vb
	for grub-devel@gnu.org; Thu, 03 Sep 2009 17:33:54 -0400
Received: by fxm26 with SMTP id 26so293161fxm.42
	for <grub-devel@gnu.org>; Thu, 03 Sep 2009 14:33:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=nSwBknmiDgAyBJWGEQS+SZzCYQl1fymPpA6cNmAI+vc=;
	b=n29xX6h974YxfHYDZvuiypKL6NjbAVvM8cQWE/s/HnFH9cK9PnT7wZOOPM3oQ4giNH
	43hScaQKyQgJueBXmNzPq1gddQGVh76Ldw+yra63J+wiQuLncdC4DSGTQCrw3n+c4/1+
	ZBVSRVDU3IYsnAvBs2EDtfsDi1H+jF41KORgE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rPWNjpFFtB78eTUx7xIR5tnU6jKKGoOQsicCnHUc2uTxMPEQ120IjQS80QaPQWBH/f
	y9Z/IhuG9Y2wOocM85JV4WGONJO2Pa3M8XOQLv7hskdXmE2uj/+rpkLBVrO6dmcawO4/
	DEy6t0uKUFkRdtGJEjAok0qczeahQZIUbTaOY=
MIME-Version: 1.0
Received: by 10.204.10.131 with SMTP id p3mr8346978bkp.49.1252013631478; Thu, 
	03 Sep 2009 14:33:51 -0700 (PDT)
In-Reply-To: <20090901114643.GB25290@thorin>
References: <A0F6CD8D-6607-43E6-8299-4F7B8045F47A@zetam.org>
	<ca0f59980908080744v688846e4sa81881ec7cded995@mail.gmail.com>
	<20090810114103.GG9344@thorin>
	<d7ead6de0908221100r6d51bf63pff37697b5763c5e4@mail.gmail.com>
	<d7ead6de0908281029g33910217r33ac9a10bd5f8d3b@mail.gmail.com>
	<A7A1EA35-A1C7-4E33-85F9-6D6B26DBA606@zetam.org>
	<20090901114643.GB25290@thorin>
Date: Thu, 3 Sep 2009 23:33:51 +0200
Message-ID: <d7ead6de0909031433n5029a7c4obebe520e71108536@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Report: compil error on OSX for target=i386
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
X-List-Received-Date: Thu, 03 Sep 2009 21:33:59 -0000

>>
>> Compil and work on OSX.
>>
>> Is it ok to commit it ?
>
> However, on our side, I'm not satisfied at all with accomodating to arbit=
rary
> limitations like this one. =A0This seems like a slippery slope. =A0If we =
do it
> now, what's the next one?
I agree that we shouldn't support a compiler if it requires a major
inconvenience for GNU, GNU/* developers. However I also think it has
to be decided on case-by-case basis. In this particular case I believe
that using
  /* Enter Linux.  */
  asm volatile ("xorl %%ebx, %%ebx\n"
                "jmp *%1" : : "S" (real_mode_mem), "a" (params->code32_star=
t));
is of any trouble.
>
> It's much easier to make official GCC a build requirement. =A0People hack=
ing
> on GRUB source, or distributors (e.g. Fink) should have no problem with a
> dependency on GCC.
>
It won't do a lot of difference for people really wanting to compile
GRUB. However it makes entry barrier higher. I know that primary goal
of GNU is to provide freedom to freedom-aware people and that users of
proprietary OSes usually don't care about freedom but I also believe
that spreading the word is important. I personally felt the power of
software freedom only when I started coding and recompiling. If users
try the freedom with GRUB they may in the future value it and convert
at later time
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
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


