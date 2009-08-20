Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeEBY-0004hu-74
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 16:24:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeEBV-0004fL-Nh
	for grub-devel@gnu.org; Thu, 20 Aug 2009 16:24:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeEBR-0004XA-4Q
	for grub-devel@gnu.org; Thu, 20 Aug 2009 16:24:33 -0400
Received: from [199.232.76.173] (port=43806 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeEBR-0004Ww-23
	for grub-devel@gnu.org; Thu, 20 Aug 2009 16:24:29 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:53534)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MeEBQ-00014C-K0
	for grub-devel@gnu.org; Thu, 20 Aug 2009 16:24:28 -0400
Received: by fxm26 with SMTP id 26so161381fxm.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 13:24:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=/NlE+DGvg4QFtUw3O+dKaLCy9nm42usI97I7fQrDW6U=;
	b=HnAfG/2NZ18aXH433cACr5jfRS00WdfHZE1ZTAKTQF5j2YVOaOPoq6ihiHE95gHxjo
	EUwvM7u30i9yZusev2U2YKONsGuxL1l+V94ViDuu3fpMaKDLuIG60IsEOPrFamacX/tR
	A7mHDcDUVnzOog+watD98r/tkE6S1ER72Nzhc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=weNuCmhCN8EqaspV+2nr8+RFPLuW8ivFZ+bWXfwWFRT7DJ7XvLc1BmKEhuntaGthcT
	jT56cc0WGEpFMKmp4S2gPCZe5gaydgon4RwZBQTZPgXiMf07TY0Z+VjRE1H4vLUE8RxZ
	uFjowP/Wn3Cx/3etri/mhE4ZPlBiOI3vKS+kk=
MIME-Version: 1.0
Received: by 10.204.7.204 with SMTP id e12mr180246bke.117.1250799867554; Thu, 
	20 Aug 2009 13:24:27 -0700 (PDT)
In-Reply-To: <4A8DADF3.8040109@own-hero.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908201008.01687.michael@gorven.za.net>
	<a5d587fb0908200120u631f3ae7o8819e12fad3aa042@mail.gmail.com>
	<200908201033.21202.michael@gorven.za.net>
	<a5d587fb0908200358j1a5a279as4175b322361b261b@mail.gmail.com>
	<4A8D7A47.90704@duboucher.eu> <20090820174705.GA18371@thorin>
	<4A8D9776.9030809@own-hero.net> <20090820200211.GA28050@thorin>
	<4A8DADF3.8040109@own-hero.net>
Date: Thu, 20 Aug 2009 22:24:27 +0200
Message-ID: <d7ead6de0908201324m5aea9726y65c87cf5686bfc2e@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: about smartcards (Re: TPM support status ?)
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
X-List-Received-Date: Thu, 20 Aug 2009 20:24:33 -0000

On Thu, Aug 20, 2009 at 10:11 PM, decoder<decoder@own-hero.net> wrote:
> Robert Millan wrote:
>>>
>>> This is wrong. Smartcards of course have a an interface to interact wit=
h
>>> =A0them.
>>>
>>
>> Yes, but it's usually just a button or similar. =A0It doesn't behave lik=
e a
>> computer.
>>
>
> What I meant is the software interface. There are crypto protocols to
> interact with a smartcard and they are similar to the TPM protocols.
TPM has TCG bootpath smartcards don't have.
> The TPM module itself does not implement DRM either... It provides the
> necessary crypto routines, a smartcard does so too.
But it can be made to give the key only if you use Crippleware Reader
on Cripple OS with all drivers signed.
> You can use a smartcard as well for that purpose. Crippleware Reader 2.0 =
can
> cryptographically make sure that the smartcard is attached, and refuse to
> work otherwise. And you can make the Smartcard a requirement to read the
> book.
>
Few hours of PrintScreen job and I have DRM-free version of book. Or I
dump the memory of Crippleware reader. Or write Good Alternative
Reader. But with TCG bootpath these ways can be disabled
> I don't really see the point why people keep bashing the TPM module for
> purposes like DRM.
TCG bootpath with cryptographical distinguishibility from an emulator
even if you aren't computer owner (the one who bought it).

--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


