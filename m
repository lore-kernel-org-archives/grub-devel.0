Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jjfgm-0002sr-43
	for mharc-grub-devel@gnu.org; Wed, 09 Apr 2008 15:10:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jjfgk-0002sd-E9
	for grub-devel@gnu.org; Wed, 09 Apr 2008 15:10:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jjfgi-0002sR-0W
	for grub-devel@gnu.org; Wed, 09 Apr 2008 15:10:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jjfgh-0002sO-QP
	for grub-devel@gnu.org; Wed, 09 Apr 2008 15:10:27 -0400
Received: from gv-out-0910.google.com ([216.239.58.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <markryde@gmail.com>) id 1Jjfgg-0007Kw-Fx
	for grub-devel@gnu.org; Wed, 09 Apr 2008 15:10:27 -0400
Received: by gv-out-0910.google.com with SMTP id y18so784320gvf.17
	for <grub-devel@gnu.org>; Wed, 09 Apr 2008 12:10:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=dZu3ur1QKtc4lMm5lOlDPvhBFGhLrfYs7RuaxCeKowQ=;
	b=kUhjGTGh92/Tn0OnkQazZV0NRMePEfZ35HD82CFgQfaBaKyP9tzguKdlbjfBozTiS5RQEV8CAi5o19VEoAMr6CHSZTXikR7WwQjwgTuA4u7Qe4gtaXGyN74ZHblSLTOnSORfBE8yL/AsgxmAtnV6UBmpDELeCMPkHiZCFtGa9G4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=nNmj28XKn8PwwIyLrbAznVZ/5Xn1EDpqf8MsvROG0tKlYlFn76E8T3ONJGw+Dsh4zN7Eg4b7lwOfHykiI5YhJTgj+GotBOBh0LsQHlNykd4WV0mO7lRO1CpEQsW4dddOx0t013rsbjAq5+C4SPTsFFEzNoFlEfu2+pg2R4y9VRI=
Received: by 10.150.192.7 with SMTP id p7mr816053ybf.21.1207768224232;
	Wed, 09 Apr 2008 12:10:24 -0700 (PDT)
Received: by 10.151.9.12 with HTTP; Wed, 9 Apr 2008 12:10:24 -0700 (PDT)
Message-ID: <dac45060804091210r643f7209ye41c3ebd5769d435@mail.gmail.com>
Date: Wed, 9 Apr 2008 22:10:24 +0300
From: "Mark Ryden" <markryde@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1207767890.3944.13.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <dac45060804090001n3141e04ct6e6fb94c7071888a@mail.gmail.com>
	<1207725547.8539.101.camel@rd>
	<dac45060804090607r5b369fbat754ac3787baba7eb@mail.gmail.com>
	<1207767890.3944.13.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Google Wireless Transcoder (1)
Subject: Re: Booting into a different entry without changing grub.conf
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
X-List-Received-Date: Wed, 09 Apr 2008 19:10:30 -0000

Hello,
sorry, I checked it; but also with savedefault 1  ( without "=".) it
does not work
Mark

On Wed, Apr 9, 2008 at 10:04 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Wed, 2008-04-09 at 16:07 +0300, Mark Ryden wrote:
>  > Hi,
>  >
>  >  I tried it but it did not work. could it be that I was wrong somewhere?
>  > below is the grub.conf.
>  >
>  > It was with  default=1, and I changed it to default=2.
>  > I added savedefault=1 to the second error (see below).
>
>  That should be "savedefault 1", without "=".
>
>
>  > >  GRUB 1 has "savedefault" for that.  Adding "savedefault 0" to the second
>  > >  entry would tell grub to boot the first entry next time.  GRUB 2 doesn't
>  > >  have such facility yet.
>
>  Please don't top post - it will make it easier for you to see what you
>  are replying to and notice the difference.  And it will make it easier
>  for others to quote you.
>
>  --
>
>
> Regards,
>  Pavel Roskin
>
>
>  _______________________________________________
>  Grub-devel mailing list
>  Grub-devel@gnu.org
>  http://lists.gnu.org/mailman/listinfo/grub-devel
>


