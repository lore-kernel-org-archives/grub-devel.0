Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBFJt-0005Qd-Lf
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 17:45:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBFJr-0005QP-Ci
	for grub-devel@gnu.org; Mon, 01 Jun 2009 17:45:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBFJl-0005PE-Ke
	for grub-devel@gnu.org; Mon, 01 Jun 2009 17:45:21 -0400
Received: from [199.232.76.173] (port=38097 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBFJl-0005PB-Hg
	for grub-devel@gnu.org; Mon, 01 Jun 2009 17:45:17 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:54596)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MBFJl-0003oT-3L
	for grub-devel@gnu.org; Mon, 01 Jun 2009 17:45:17 -0400
Received: by bwz5 with SMTP id 5so8605179bwz.42
	for <grub-devel@gnu.org>; Mon, 01 Jun 2009 14:45:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=/spT6tJ6e9XvCdal/NhpXY+7+HoocYse9xLxPsUl+fA=;
	b=OTFw1PDJbUtOB4lOIHha1lrHUG+4uMJCzlsLcCgHYHtbTouMIdhk7pOUP9eyvKlkBD
	9oQC0A15RDYICnS7m3cN7MgxIhNkubPEugiLwLWmy2UUzXcQk1WyxX/U5q3SblWoBQC7
	4c05J867l1R0W77AO6YhjXRB7nf9ndbYf9ge8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=IVZUYWRhlhqpF0kVnVnBTr12SHBMG7CzaYqf0uuB/kyuHxV/ggvaj1addP9zXVnRTZ
	6Iofk7XV1eCx2z9G9mWs1JYJRi+CaQgJ8wzUe5f5j9AOKURIkrlanrnVTccBtHbzwqvQ
	YHy/sQ6RZhw1bCEDi98M6lhLmB0ZTdk4H6ZSc=
MIME-Version: 1.0
Received: by 10.204.100.70 with SMTP id x6mr6114770bkn.140.1243892712016; Mon, 
	01 Jun 2009 14:45:12 -0700 (PDT)
In-Reply-To: <1243888872.27231.2.camel@accesodirecto.casa>
References: <49E3E0FB.1070907@verizon.net>
	<d7ead6de0905300828i4d7bdff7m132d6213a0c89eca@mail.gmail.com>
	<1243764078.22342.10.camel@accesodirecto.casa>
	<d7ead6de0905310436r5fbfb55duabdf1751bbeb5b1a@mail.gmail.com>
	<1243774114.8044.2.camel@accesodirecto.casa>
	<d7ead6de0905310900k4c59b0ddq102cc4d2fccfa5d2@mail.gmail.com>
	<4A22DC18.7000709@t-online.de>
	<1243800832.8044.80.camel@accesodirecto.casa>
	<d7ead6de0906010253s11fd3a00jdd5d5623db71615f@mail.gmail.com>
	<1243888872.27231.2.camel@accesodirecto.casa>
Date: Mon, 1 Jun 2009 23:45:11 +0200
Message-ID: <d7ead6de0906011445k30742b2dx4f0253a4344397bd@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Mon, 01 Jun 2009 21:45:23 -0000

2009/6/1 Javier Mart=EDn <lordhabbit@gmail.com>:
> El lun, 01-06-2009 a las 11:53 +0200, Vladimir 'phcoder' Serbinenko
> escribi=F3:
>> > Hmm... from those docs, and accepting that we ignore TSRs, we need to
>> > save %ah and %dl at handler entry, then check the saved %ah at exit,
>> > like the old handler from GRUB Legacy did - by the way, when writing t=
he
>> > new handler, I asked what that code did and noone was able to tell me =
=AC=AC
>> I've the check before calling original handler. Let's hope it makes
>> code more readable.
> Personally, I don't think the readability gain is so big to offset the
> code size increase, but this is just a single opinion.
I personally don't really care how to do it. But for economy of effort
I prefer to take what I already have :) But if you insist I can change
it
> I think the other
> part of the patch should be committed right now, though.
This might be a problem ;) (we still have no repository online:( )
>
> --
> -- Lazy, Oblivious, Recurrent Disaster -- Habbit
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


