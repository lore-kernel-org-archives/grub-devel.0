Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WXduf-0002mB-Vf
	for mharc-grub-devel@gnu.org; Tue, 08 Apr 2014 17:50:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33232)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WXduZ-0002cP-Lu
	for grub-devel@gnu.org; Tue, 08 Apr 2014 17:50:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WXduV-00077t-8T
	for grub-devel@gnu.org; Tue, 08 Apr 2014 17:50:31 -0400
Received: from mail-qg0-x235.google.com ([2607:f8b0:400d:c04::235]:62943)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WXduU-00075K-T0
	for grub-devel@gnu.org; Tue, 08 Apr 2014 17:50:27 -0400
Received: by mail-qg0-f53.google.com with SMTP id f51so709018qge.40
	for <grub-devel@gnu.org>; Tue, 08 Apr 2014 14:50:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:content-type:message-id:mime-version:subject:date:references
	:to:in-reply-to;
	bh=dzAeo0Cg+akhS9OI2PLkOPdtxnbsmIB65Vqsj1mqNyE=;
	b=c4yuTq5t8Cg0qk2dUFuBittRys99szLzeaqCw4bs0AKbM+NcGjAYRmNlVxTR4LIBEb
	4onRQSBhmJ1Rfyb3j6DcCiWrCg4i+3JQpG49OwUNgOsKEHnUjWciFJW8Ehxp7C4k5+oV
	AfQ1mz8HZU27NuOjEUOVvtzfGOVIm0Tl7dIMiDJKaqNswJlUDNId6yjshtlxuiikWU3v
	JiJv7X164nunWaqqzsZbF9D+a7X6STI38dkRYPtTcE6ct8Vlf8YhybRRUvnUv50MkC8s
	4UL4QACbsP+GowMpqD/C7Ty13E67r1vZIF/wv5mwOktfLAKPrKmP0sGeXQaT92gm7cVH
	cR/A==
X-Received: by 10.229.58.68 with SMTP id f4mr8034149qch.18.1396993825715;
	Tue, 08 Apr 2014 14:50:25 -0700 (PDT)
Received: from [10.0.0.14] (c-50-169-245-128.hsd1.nh.comcast.net.
	[50.169.245.128])
	by mx.google.com with ESMTPSA id r4sm6397824qat.16.2014.04.08.14.50.24
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 08 Apr 2014 14:50:25 -0700 (PDT)
From: SevenBits <sevenbitstech@gmail.com>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_7DAB6A75-5AF6-4222-A576-4BA729FAE27B";
	protocol="application/pgp-signature"; micalg=pgp-sha512
Message-Id: <57490760-FC00-4764-AF94-6AB8B47FC51F@gmail.com>
Mime-Version: 1.0 (Mac OS X Mail 7.1 \(1827\))
Subject: Re: Patch to compile grub2 with Apple compiler
Date: Tue, 8 Apr 2014 17:50:25 -0400
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>	<534301C7.9060306@gmail.com>	<8A285E3D-F116-4C77-8075-AC00FBC6C338@zetam.org>	<CAEaD8JNS6W=UukDNSVzT5V7vXRfQG39vJRj=9QK6aaZrx2Rf1A@mail.gmail.com>
	<C8BF8952-82F9-4207-8EE7-2461297D9585@zetam.org>
	<53446E60.4040607@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <53446E60.4040607@gmail.com>
X-Mailer: Apple Mail (2.1827)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::235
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
X-List-Received-Date: Tue, 08 Apr 2014 21:50:36 -0000


--Apple-Mail=_7DAB6A75-5AF6-4222-A576-4BA729FAE27B
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

On Apr 8, 2014, at 5:47 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 08.04.2014 14:27, Yves Blusseau wrote:
>>=20
>> Le 8 avr. 2014 =C3=A0 11:00, Vladimir 'phcoder' Serbinenko =
<phcoder@gmail.com
>> <mailto:phcoder@gmail.com>> a =C3=A9crit :
>>=20
>>>=20
>>> On 8 Apr 2014 10:55, "Yves Blusseau" <blusseau@zetam.org
>>> <mailto:blusseau@zetam.org>> wrote:
>>>>=20
>>>> Hi Vladimir,
>>>>=20
>>>> this patch is needed because the declaration of __bzero must made
>>> also for non util AND util compilation: __bzero is used in =
compilation
>>> of grub-core/kern/misc.c (line 546).
>>>>=20
>>>> Without this patch we have this error: http://pastebin.com/aiPGcte0
>>>> So the declaration must be made even if GRUB_UTIL is defined.
>>>>=20
>>> Not true. You just need to guard implementation as well
>>>=20
>> Don=E2=80=99t understand. What is the solution to solve the problem =
of compilation ?
>>=20
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index 54db2e1..c5c815d 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -542,6 +542,9 @@ memset (void *s, int c, grub_size_t n)
>   return grub_memset (s, c, n);
> }
>=20
> +#endif
> +
> +#if !defined(GRUB_UTIL) && defined(__APPLE__)
> void GRUB_BUILTIN_ATTR
> __bzero (void *s, grub_size_t n)
> {

Yves: what I presume was meant was that your patch only needs to be =
applied on Apple machines, and so you should surround certain parts in =
preprocessor statements so they don=E2=80=99t negatively effect =
compilation on other platforms and compilers.

>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_7DAB6A75-5AF6-4222-A576-4BA729FAE27B
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP using GPGMail

-----BEGIN PGP SIGNATURE-----
Version: GnuPG/MacGPG2 v2.0.20 (Darwin)
Comment: GPGTools - http://gpgtools.org

iQEcBAEBCgAGBQJTRG8iAAoJEFbRvtGxmFPE2wIH/1glTTXMEl9UOjYx5bRSBQ/G
s9aa1WPAASrhnQiqPVRFc0WqyOcrinm8esX4Z05JTM1zwo6mpIMORbUKwO20LmxB
x8dge4FnxThd9/xmvRhCP4VJbXwTuX7WO7GosTfw697ZP0hNeHWSCQhScXa5aTbD
1LBZ9WxNGqQgXRzTjkDYOoyDeow9qgMtIZejfLrqTLx1DdC5qGZHMQhDlnnKZXCF
CeGq2I0N6m+rYh8BhHy8nk//8JgPikDqfwMLAPYkzFew+hD9GiBiHqrPTM8ouR2R
K3dNx7VEgEzVbvuucSolXHEzK+aizt15IpKImrXyEuaWDjpw9X1adNfcVklKWJA=
=cZnA
-----END PGP SIGNATURE-----

--Apple-Mail=_7DAB6A75-5AF6-4222-A576-4BA729FAE27B--

