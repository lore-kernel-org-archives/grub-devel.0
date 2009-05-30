Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAQUK-0002aQ-OE
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 11:28:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAQUJ-0002Z8-DI
	for grub-devel@gnu.org; Sat, 30 May 2009 11:28:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAQUD-0002Q4-HU
	for grub-devel@gnu.org; Sat, 30 May 2009 11:28:45 -0400
Received: from [199.232.76.173] (port=46432 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAQUD-0002Pg-9b
	for grub-devel@gnu.org; Sat, 30 May 2009 11:28:41 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:51443)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAQUC-0000md-Uo
	for grub-devel@gnu.org; Sat, 30 May 2009 11:28:41 -0400
Received: by bwz5 with SMTP id 5so7322703bwz.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 08:28:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Jt9TbXBfX1DzlS1jKxElna4T2cF9NmNrZnrraKcZ9O4=;
	b=az0AUM6urvKXZ/BPfxTjcRjAhvW2cbDMkCD+/VvRRM49arcyUt9de9+rSHwd7KP9LN
	hKE1qlSO7Jak5TTurZiznaIWprqjhO8PK8l1I2+7nPLWN99rJUidIyIU2EOXoHPQzEOZ
	vq983Ajv8eYqh/fmWs8ppkXBjDWrRIkUtNu+E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ggTZEITjiF53suFgdeOAkRV/IXsHzMXGmSshN/kC2+JPLF4ptdoxdBz6ZTxlR8rh/J
	f81Uupd2zNgzTa1wNU4TxLKmCIs58swM61QHQtFPOCJ1pX4De7oLYlSyLhV84n8oaeMa
	sXhxZQ6tXhuQGrk5C57UkZh8OJTznUuH/LIHI=
MIME-Version: 1.0
Received: by 10.204.8.84 with SMTP id g20mr3577408bkg.167.1243697319831; Sat, 
	30 May 2009 08:28:39 -0700 (PDT)
In-Reply-To: <1242325022.6056.7.camel@mj>
References: <49E3E0FB.1070907@verizon.net>
	<d7ead6de0905090217v4f25719dqb3adeec8a0e21e30@mail.gmail.com>
	<1241875621.22837.24.camel@accesodirecto.casa>
	<d7ead6de0905090704r6ecf8901xdd25ed6d22cab60c@mail.gmail.com>
	<1241883761.22837.97.camel@accesodirecto.casa>
	<1242265918.21129.27.camel@mj>
	<d7ead6de0905132349g3fcee9e1ja0e432e6a7be5252@mail.gmail.com>
	<1242309828.12546.15.camel@mj>
	<d7ead6de0905140801k6e2b1715yd7c3b6a3cfa93217@mail.gmail.com>
	<1242325022.6056.7.camel@mj>
Date: Sat, 30 May 2009 17:28:39 +0200
Message-ID: <d7ead6de0905300828i4d7bdff7m132d6213a0c89eca@mail.gmail.com>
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
X-List-Received-Date: Sat, 30 May 2009 15:28:47 -0000

>> > I'm fine with the change from "const void" to "const char", but we nee=
d
>> > to remove a preceding comment about void labels.
>> It's not that I'm opposed to void in principle. Just using the same
>> constructions to do the same things in different files makes code
>> easier to learn and port
>
> I wonder if we can go the other way and use void for all labels without
> storage. =A0Indeed, it's too easy to misuse a char variable by forgetting
> the ampersand before it.
Not  char []
>
>> > As for the parse_biosdisk() change, I'd like to see an explanation.
>> The explanation is that if user uses ata or usbms code and code calls
>> biosdisk, BIOS may issue a command which may conflict with ata/usbms.
>> Unfortunately it's not a scenario we're able to circumvent (BIOS is
>> headache) so I prefer to err on a safe side
>
> I agree that we should avoid touching the hardware. =A0Besides, after
> loading ata we may not see some drives that BIOS can see.
>
> Validation of user input is good, but only if it's implemented
> correctly.
>
> Another approach may be to use biosdisk calls only if biosdisk is
> active. =A0Otherwise, trust the user and turn off validation.
>
I've checked and seen that ata disables biosdisk. This mean that we
need to disable this validation. As for calling biosdisk only if it's
active: "active" isn't well-defined with grub2 and it will add
unnecessary complexity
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


