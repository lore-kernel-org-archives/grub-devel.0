Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5Pt1-0002vM-B6
	for mharc-grub-devel@gnu.org; Sat, 16 May 2009 15:49:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5Psz-0002u0-S1
	for grub-devel@gnu.org; Sat, 16 May 2009 15:49:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5Psv-0002nq-8p
	for grub-devel@gnu.org; Sat, 16 May 2009 15:49:33 -0400
Received: from [199.232.76.173] (port=45551 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5Psv-0002nY-2n
	for grub-devel@gnu.org; Sat, 16 May 2009 15:49:29 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:6466)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M5Psu-0005ig-Iq
	for grub-devel@gnu.org; Sat, 16 May 2009 15:49:28 -0400
Received: by ti-out-0910.google.com with SMTP id b6so250061tic.10
	for <grub-devel@gnu.org>; Sat, 16 May 2009 12:49:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ECdPtB+GaOU1ucR1dDp74Hh9UFdTT7ZpnQuBFS5doGE=;
	b=WjaZDnCln4VfbG/DPOEDdyplfBbAXH7nP6jpEfXI5R9JfFva4RhPqHnffBBj+DvEES
	BNL2p0i9m7sa5yjOyc6Gdg4wnAE3sj0PvZNomN+IiOk6CPAE4kbR2kclele3f/CzSClU
	4MfoO3uiiv6PWN9koocrhkh2z6wr2mJMQOqys=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=kkokPzYUNY/CgUwAcA6ic8kkLi1F08HIh3qr+oIC2wbLoB/wqJHXZF1xaJjduNfzxG
	6nc7a7HAkhD9lQb9gXw6vL/t/vf1X1n8dNLZ7w2443BVXMR4kQkbyDROx4vqokJgTItB
	iKswDwQMUWRpehjUm3sGHhk3iRmAcdxLzm7CU=
MIME-Version: 1.0
Received: by 10.110.28.15 with SMTP id b15mr336139tib.33.1242503366598; Sat, 
	16 May 2009 12:49:26 -0700 (PDT)
In-Reply-To: <1242495165.3701.9.camel@fz.local>
References: <1242490995.3701.3.camel@fz.local>
	<d7ead6de0905160934y78a897e6oe36fec51f942c371@mail.gmail.com>
	<1242492751.3701.7.camel@fz.local> <1242494549.3701.8.camel@fz.local>
	<1242494724.4711.1.camel@accesodirecto.casa>
	<d7ead6de0905161027j7e49b3c7r1a814ced67e9ee9a@mail.gmail.com>
	<1242495165.3701.9.camel@fz.local>
Date: Sun, 17 May 2009 03:49:26 +0800
Message-ID: <ca0f59980905161249r228b6abfvdd81b5d232c9e8d4@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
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
X-List-Received-Date: Sat, 16 May 2009 19:49:34 -0000

Hi,

Oh, sorry about the setjmp breakage. BTW, I've written a wiki page on
lua script engine:

http://grub.enbug.org/LUASupport

On Sun, May 17, 2009 at 1:32 AM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Samstag, den 16.05.2009, 19:27 +0200 schrieb Vladimir 'phcoder'
> Serbinenko:
>> 2009/5/16 Javier Mart=EDn <lordhabbit@gmail.com>:
>> > El s=E1b, 16-05-2009 a las 19:22 +0200, Felix Zielcke escribi=F3:
>> >> Am Samstag, den 16.05.2009, 18:52 +0200 schrieb Felix Zielcke:
>> >>
>> >> > As said on IRC, it seems like the -m32 was missing there, even thou=
gh it
>> >> > should be set through the COMMON_CSFLAGS in i386-pc.rmk.
>> >> > But that did the trick in i386.rmk:
>> >> >
>> >> > -setjmp_mod_CFLAGS =3D $(COMMON_CFLAGS)
>> >> > +setjmp_mod_ASFLAGS =3D $(COMMON_ASFLAGS)
>> >>
>> >> Commited this change as Acked-by Vladimir on IRC.
>> > You only changed it in i386. Given that a .S file is always "compiled"
>> > by the assembler, shouldn't the change be applied to all other platfor=
ms
>> > too?
>> >
>> True. I didn't see it was the same mistake in other arches as well. Nice=
 catch
>
> Changed now for the other arches too.
> --
> Felix Zielcke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Bean


