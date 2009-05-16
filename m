Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5Ng3-00020E-O0
	for mharc-grub-devel@gnu.org; Sat, 16 May 2009 13:28:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5Ng1-0001zE-Qh
	for grub-devel@gnu.org; Sat, 16 May 2009 13:28:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5Ng1-0001yg-1l
	for grub-devel@gnu.org; Sat, 16 May 2009 13:28:01 -0400
Received: from [199.232.76.173] (port=45239 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5Ng0-0001yc-IW
	for grub-devel@gnu.org; Sat, 16 May 2009 13:28:00 -0400
Received: from ey-out-1920.google.com ([74.125.78.148]:62775)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M5Ng0-0005br-8I
	for grub-devel@gnu.org; Sat, 16 May 2009 13:28:00 -0400
Received: by ey-out-1920.google.com with SMTP id 13so587268eye.24
	for <grub-devel@gnu.org>; Sat, 16 May 2009 10:27:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Dxt4TWPUp4K7PZ/GSC5wfAxSuR0IA2ff5TLBgbkzA8g=;
	b=SdcTl6JZ9rvqvOMehE7ItXQnlGmEJsHlv+R/dxRZZQuVI8CVqTwcwZHpJmjfraEn3p
	HCbJRqAMLiF58ICW9sdlVc1kwBQ6w6uIh1VIPi3sKR1iY4tevyAzoB7SWV+IR9Z4+pq7
	czV4QRePWztD0VBGdyvmuZK+n+wH11i0nGeB0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=PYxFctU99v5icHCpfyxb1bFGkBN/ASeZDfLpU+LIQET39e4MK9DDyt9+9EhD5cSxNI
	8zBZdKNprgkZa3bebUCXH07Bv+ztf+xvL2DVM6/aEFIjzitGF6navcCFXzN/gDTvTb0d
	TT6VQTR8ki183pMMlcuWVijHlEdolL4yWb+gA=
MIME-Version: 1.0
Received: by 10.210.39.2 with SMTP id m2mr1721754ebm.75.1242494879149; Sat, 16 
	May 2009 10:27:59 -0700 (PDT)
In-Reply-To: <1242494724.4711.1.camel@accesodirecto.casa>
References: <1242490995.3701.3.camel@fz.local>
	<d7ead6de0905160934y78a897e6oe36fec51f942c371@mail.gmail.com>
	<1242492751.3701.7.camel@fz.local> <1242494549.3701.8.camel@fz.local>
	<1242494724.4711.1.camel@accesodirecto.casa>
Date: Sat, 16 May 2009 19:27:59 +0200
Message-ID: <d7ead6de0905161027j7e49b3c7r1a814ced67e9ee9a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: can't compile r220 because of setjmp.S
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
X-List-Received-Date: Sat, 16 May 2009 17:28:02 -0000

2009/5/16 Javier Mart=EDn <lordhabbit@gmail.com>:
> El s=E1b, 16-05-2009 a las 19:22 +0200, Felix Zielcke escribi=F3:
>> Am Samstag, den 16.05.2009, 18:52 +0200 schrieb Felix Zielcke:
>>
>> > As said on IRC, it seems like the -m32 was missing there, even though =
it
>> > should be set through the COMMON_CSFLAGS in i386-pc.rmk.
>> > But that did the trick in i386.rmk:
>> >
>> > -setjmp_mod_CFLAGS =3D $(COMMON_CFLAGS)
>> > +setjmp_mod_ASFLAGS =3D $(COMMON_ASFLAGS)
>>
>> Commited this change as Acked-by Vladimir on IRC.
> You only changed it in i386. Given that a .S file is always "compiled"
> by the assembler, shouldn't the change be applied to all other platforms
> too?
>
True. I didn't see it was the same mistake in other arches as well. Nice ca=
tch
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


