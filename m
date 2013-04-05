Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UO1LY-0007tD-Gv
	for mharc-grub-devel@gnu.org; Fri, 05 Apr 2013 03:46:04 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51805)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UO1LS-0007pJ-At
	for grub-devel@gnu.org; Fri, 05 Apr 2013 03:46:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UO1LM-0007Gt-P5
	for grub-devel@gnu.org; Fri, 05 Apr 2013 03:45:58 -0400
Received: from mail-ee0-f48.google.com ([74.125.83.48]:53661)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UO1LM-0007Gb-2F
	for grub-devel@gnu.org; Fri, 05 Apr 2013 03:45:52 -0400
Received: by mail-ee0-f48.google.com with SMTP id b15so1306016eek.21
	for <grub-devel@gnu.org>; Fri, 05 Apr 2013 00:45:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=HMxA7h9pesM4uRhX6C+0VKzRX7rdC8yIx688yxUpZCo=;
	b=uy6nMaW494p8Xqi6X0CmZkS4uYgBGoyT/Ta1DYTsD63bGjg+c2Y/VN98hwAQuBaiBN
	+HYfVAXjpjSC8Dlw0Q0f2tExgtDUeS1rIYZbxb8Ms94xk4aHu93j+KTRSMqu0EEheo4i
	YFjwjMYg1Wvwok1jRxc1gRxDICNbJJ/NbPLPJZg04jJK11eqkD5P3jLTWo//gkku/KYw
	43NTEb2zv13AaQigNrUlwznMaf7KCvLuhpQl+f/Im7wQA2yp/pSe50TYqWmGQ71gOSsa
	WErOuba/UUOey4P2q/eXbfSRDi1FzuJQ8Xhfv8yUYpV+U3W81G8kbI1zx6H2d1b1ixL7
	GPKQ==
X-Received: by 10.14.200.137 with SMTP id z9mr17208453een.20.1365147951192;
	Fri, 05 Apr 2013 00:45:51 -0700 (PDT)
Received: from debian.x201.phnet (45-233.197-178.cust.bluewin.ch.
	[178.197.233.45])
	by mx.google.com with ESMTPS id s47sm13934140eeg.8.2013.04.05.00.45.40
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 05 Apr 2013 00:45:50 -0700 (PDT)
Message-ID: <515E8122.8030302@gmail.com>
Date: Fri, 05 Apr 2013 09:45:38 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Command documentation part 1.
References: <20130122170851.1bb50f87@opensuse.site>
	<20130122171218.GA9543@riva.dynamic.greenend.org.uk>
	<20130129142517.44838703@opensuse.site>
	<51163783.7030006@gmail.com>
	<20130224114056.4cd4a5b0@opensuse.site>
	<513874D0.7090306@gmail.com>
	<20130310204523.78d800fe@opensuse.site> <51517D05.10306@gmail.com>
	<20130330124648.41c13002@opensuse.site>
	<515BF250.6090508@gmail.com>
	<20130405114149.075bc332@opensuse.site>
In-Reply-To: <20130405114149.075bc332@opensuse.site>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD6FCBD48B588608C35A409AE"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.48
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
X-List-Received-Date: Fri, 05 Apr 2013 07:46:03 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD6FCBD48B588608C35A409AE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.04.2013 09:41, Andrey Borzenkov wrote:

> =D0=92 Wed, 03 Apr 2013 11:11:44 +0200
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> On 30.03.2013 09:46, Andrey Borzenkov wrote:
>>
>>> =D0=92 Tue, 26 Mar 2013 11:48:37 +0100
>>> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=
=D0=B8=D1=88=D0=B5=D1=82:
>>>
>>>>> +@deffn Command background_color color
>>>>> +Set background color for active terminal. For valid color specific=
ations see
>>>>> +@pxref{Theme file format, ,Colors}. Background color can be change=
d only when
>>>>> +using @samp{gfxterm} for terminal output.
>>>>> +@end deffn
>>>>
>>>> There is a confusion between the background behind the letters
>>>> (background_color_normal/_highlight variables) and solid color used =
as
>>>> background image (background_color command). This description would
>>>> probably suggest former rather than the latter.
>>>>
>>>
>>> I'm afraid this exceeds my language skills. This is called background=

>>> color for what I know. Any native English speaker to chime in?
>>>
>>
>> I don't think it's about skills. It doesn't seem to be a clear term to=

>> distinguish the both usages. I think a sentence explaining which colou=
r
>> is meant is the best way to deal with the situation.
>>
>=20
> Is it OK?
>=20
> @@ -3483,6 +3483,10 @@ If @samp{superusers} is empty, this command retu=
rns true. @xref{Security}.
>  Set background color for active terminal. For valid color specificatio=
ns see
>  @pxref{Theme file format, ,Colors}. Background color can be changed on=
ly when
>  using @samp{gfxterm} for terminal output.
> +
> +This command sets color of empty areas without text. Text background c=
olor
> +is controlled by environment variables @var{color_normal}, @var{color_=
highlight},
> +@var{menu_color_normal}, @var{menu_color_highlight}. @xref{Special env=
ironment variables}.
>  @end deffn
>=20

Yes. Could you send the patch as whole so I can commit it?

=20
> =20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enigD6FCBD48B588608C35A409AE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFegSIACgkQNak7dOguQglaLwD/UTxMqlnSZaOuSS683VAj77Nf
ccug5k/BQKgzOyK3TjsA/R3lhDhDqaSqv1jOD+WZwOn7d3izHBc42qE4s2IhdA7P
=OA4j
-----END PGP SIGNATURE-----

--------------enigD6FCBD48B588608C35A409AE--

