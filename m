Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MScqi-00041R-4E
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 16:19:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MScqf-0003zJ-E2
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:19:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MScqa-0003wc-LC
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:19:04 -0400
Received: from [199.232.76.173] (port=49668 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MScqa-0003wX-AW
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:19:00 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:52160)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MScqa-0002P0-0G
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:19:00 -0400
Received: by bwz19 with SMTP id 19so2042779bwz.42
	for <grub-devel@gnu.org>; Sun, 19 Jul 2009 13:18:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=RsqDR46F9Z+vDJKwNMjhnAeL82QCWRFZwRZ03bfAGK8=;
	b=RXQBj5tkIWhPpBfkhQAgsBcDvcDqQzUgF33KV8hv2zoLaBhMFQKrIL/aqle5ACJeSE
	SCFeRVnDSzttAs9O7e7K4sMKxrl5B1q1pm/co0l3mAcxn2CI2q+0fVgRjlEdaHziv4rd
	IELxO/rvqOwnOpqwcCMWaWCWFMCIHIokY9VeA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=AHCoLLKgRR+I8I0M23azvxO/sAB+DRNgjB0kNLJMGNY2OgCqrEuAnLoCvFBFPwIcWW
	9SvbyWSCVYZLIYkrdaDMAgEyiHioWnarWjDpScWSg+YfOOt/feo+RbwU2kEZkY4HK2AT
	vXNLFMAd5aTHv5epiQzrsZ0tQxdzuqzNUJtOc=
MIME-Version: 1.0
Received: by 10.204.71.82 with SMTP id g18mr3520253bkj.120.1248034738975; Sun, 
	19 Jul 2009 13:18:58 -0700 (PDT)
In-Reply-To: <1248034257.2519.26.camel@mj>
References: <d7ead6de0907171230m2c196f1bh6d28013547d1f974@mail.gmail.com>
	<d7ead6de0907171535q12e3e542m47ac33ea59dadf67@mail.gmail.com>
	<20090719011129.nnkkuesb4cwwwoos-cebfxv@webmail.spamcop.net>
	<d7ead6de0907190620ia3933c7mcf23418ee776a3fd@mail.gmail.com>
	<1248034257.2519.26.camel@mj>
Date: Sun, 19 Jul 2009 22:18:58 +0200
Message-ID: <d7ead6de0907191318q2c1f77f0occ02c073d373d323@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] AFS fixes and improvements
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
X-List-Received-Date: Sun, 19 Jul 2009 20:19:05 -0000

On Sun, Jul 19, 2009 at 10:10 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Sun, 2009-07-19 at 15:20 +0200, Vladimir 'phcoder' Serbinenko wrote:
>
>> > - =A0if ((! dir->inode.stream.size) ||
>> > + =A0if ((dir->inode.stream.size =3D=3D 0) ||
>> >
>> > The later is marginally better, but it would be easier to review your
>> > patches if you don't include such changes.
>> It's not a stylistic improvement. dir->inode.stream.size is 64-bit
>> quantity which will be truncated on 32-bit platform
>
> No, values are not truncated like that. =A0No implicit conversions shorte=
n
> the value. =A0That worst thing you can get is conversion from signed to
> unsigned or vice versa, but you will get a warning about it with -Wall.
>
> Just try compiling this for 32-bit:
>
You're right. Such a problem was pointed to me once by Yoshinori K
Okuji and I accepted it without really checking. Anyway with =3D=3D 0 it's
sure to work and we both agree that it is a bit more readable even if
technically equivalent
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


