Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qk1Hh-0004tj-5n
	for mharc-grub-devel@gnu.org; Thu, 21 Jul 2011 17:59:57 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33108)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qk1Hd-0004tV-OS
	for grub-devel@gnu.org; Thu, 21 Jul 2011 17:59:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qk1Hc-0004Ed-61
	for grub-devel@gnu.org; Thu, 21 Jul 2011 17:59:53 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:58923)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qk1Hb-0004EO-SY
	for grub-devel@gnu.org; Thu, 21 Jul 2011 17:59:52 -0400
Received: by wwf22 with SMTP id 22so1349334wwf.30
	for <grub-devel@gnu.org>; Thu, 21 Jul 2011 14:59:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=a0cj1NKJFRBwFAI20szkRWJ++9k3OWNHiqzyPP8vyEQ=;
	b=DCkuFrO3y6y9th8yoqrdKqp6M14QglmiYTojZZjuE/2gsarWRkYA+FKS3FmVFLz/TO
	FrFdLn79wmelritw1/fZXFALshefuiQ6t3Y0oUxYPcTuQqIuEsJTGr8Iv09vQ4S2IyqF
	3VoFsK7LQwdk/+9Y57O/AvkwLQP/j6WQlWsGQ=
Received: by 10.227.7.32 with SMTP id b32mr661740wbb.16.1311285590291;
	Thu, 21 Jul 2011 14:59:50 -0700 (PDT)
Received: from debian.x201.phnet (25-138.203-62.cust.bluewin.ch
	[62.203.138.25])
	by mx.google.com with ESMTPS id fc2sm1396277wbb.1.2011.07.21.14.59.46
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 21 Jul 2011 14:59:48 -0700 (PDT)
Message-ID: <4E28A149.4010008@gmail.com>
Date: Thu, 21 Jul 2011 23:59:37 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] EHCI driver - USB 2.0 support
References: <1309029199.2532.35.camel@pracovna>	<201106252151.12483.szymon@janc.net.pl>
	<1309120668.3268.153.camel@pracovna>
In-Reply-To: <1309120668.3268.153.camel@pracovna>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7E7240F9F1432F11ABDCE1F9"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 Jul 2011 21:59:55 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7E7240F9F1432F11ABDCE1F9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> To Vladimir:
>
> Ufff, You sent a lot of comments... :-)
Don't take it as not appreciation of your work. I appreciate it and if
you have no time to do the requested fixes I can help you. It's very
important patch.
> Note, it is first working/tested version... My main problem is the time=
,
> so I wrote it piece by piece through approx. half of year, often I
> forgot what I did before... - so the code looks like it looks...
I understand.
> I will rewrite some part according to Your comments but don't expect it=

> too early...
>
>
> Answers/questions to most of Your comments:
>
> ... macro->inline func. - I like macros... :-) But You are right.
>
Macros are a good way to hit quirks and unless really necessary are to
be avoided.
> ... run indent - Why not. But what options of indent are preferred for
> GRUB source ? I can set in the same way also my favorite editor (Geany)=

> to prevent necessity of such source code additional processing.
>
No options, just defaults.
> ... __attribute__((packed)) - I remember, we probably discussed the sam=
e
> thing on OHCI/UHCI in past. In these drivers are such attributes still
> used for HW structures. I think it is more safe - we probably cannot
> assume that compiler will align structure members to 32 bits.
You already ensure that the structures are aligned at 16 bytes which is
more than 4 bytes.
> ... only 32 bits - The driver is very simple, similarly as UHCI driver.=

> EHCI can support memory higher than 4G but I currently don't care about=

> it, I fill all related registers with zero... I cannot test it (my
> computer is little bit older and cannot use more than 4GB RAM...) and,
> generally, I don't have experiences with 64 bits...
Even on 64-bit machines it's fine and recommended to keep all structures
in first 4G. We currently do so for AHCI
> Similarly, to be simple, driver currently does not use DMA allocations
> (as UHCI driver) - there is too much work with it... :-) - some thing
> should be done little bit different because in GRUB is missing some
> function which can convert DMA address to virtual address and vice
> versa.
P2V wouldn't be single-valued. We have grub_vtop but the DMA address to
write into registers is different from the physical address on Yeeloong
so DMA needs separate function to retrieve this value.
>  I made some helping functions in OHCI driver but I am not sure if
> these functions are safe because of possible not continuous DMA memory =
-
> or does the function grub_memalign_dma32 ensure that whole allocated
> memory is continuous in both DMA and virtual spaces in every case ?
It does.
> Under term "full 64-bit compatible" I understand that any register,
> QH/TD structure and any buffer data can be above 4G - maybe it is wrong=

> from my side.
There is no need. We can just stick to use first 4G of memory to stay on
the safe side. For GRUB 3G of RAM is much more than we need.
> ... "No need to specifically exclude those. Just zero-pad address." -
> Hm, I think it could be not so easy because (base_h !=3D0) means that E=
HCI
> I/O memory registers are mapped above 4G... Maybe stupid question - doe=
s
> it work access to mapped I/O in this case properly in GRUB ?
>
It doesn't. on i386-pc GRUB is limited to first 4G
> ... "e->iobase should have volatile attribute" - I have related but
> probably stupid question - why does work evaluation of QH/TD values in
> runtime properly even if related variables are not declared as
> "volatile" ? (It is the same in UHCI/OHCI drivers.)
> AFAIK "volatile" should be used for variables which can be modified
> "outside" of compiler code, i.e. by HW/DMA. So, I cannot understand why=

> for example e->iobase should be "volatile" (even if this variable canno=
t
> be changed by HW/DMA - but, of course, values of memory area related to=

> this pointer can be changed by HW - maybe this is the reason (?)) and
> structures QH/TD need not to be "volatile" even if their values can be
> changed by HW/DMA... ???
But its a pointer to an area which has this property, hence it needs
volatile attribute.
> ... "Arithmetics with PCI address aren't guaranteed to be available or
> to behave in a sane way." - Hm, yes, I change it to usual construction =
-
> read whole DWORD, change only one bit and write it back.
Read bytes is both correct and fine. Trouble is incrementing an address
like e.g. addr =3D ...; addr++;
> I will also add the "hard way" of ownership as You propose.
>
I have a laptop we can test it on.
> Best regards
> Ales
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7E7240F9F1432F11ABDCE1F9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4ooUkACgkQNak7dOguQgmZHQEAmEzhZ+q3u+7N8qeN7gbsu80T
riTnCjsq8bMI/IFPnVYA/09ghzlMArsy6FNA1ZiAlPdmkbVXDjV2qYaATxQB5/tc
=KyPk
-----END PGP SIGNATURE-----

--------------enig7E7240F9F1432F11ABDCE1F9--

