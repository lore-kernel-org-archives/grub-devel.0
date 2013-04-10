Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UQ1P6-0000KB-Ep
	for mharc-grub-devel@gnu.org; Wed, 10 Apr 2013 16:14:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50432)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skiselkov.ml@gmail.com>) id 1UPujA-00041b-Cg
	for grub-devel@gnu.org; Wed, 10 Apr 2013 09:06:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skiselkov.ml@gmail.com>) id 1UPuj9-00074b-4R
	for grub-devel@gnu.org; Wed, 10 Apr 2013 09:06:16 -0400
Received: from mail-ea0-x22b.google.com ([2a00:1450:4013:c01::22b]:56492)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skiselkov.ml@gmail.com>) id 1UPuj8-00074M-Ts
	for grub-devel@gnu.org; Wed, 10 Apr 2013 09:06:15 -0400
Received: by mail-ea0-f171.google.com with SMTP id b15so220237eae.16
	for <grub-devel@gnu.org>; Wed, 10 Apr 2013 06:06:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:cc
	:subject:references:in-reply-to:x-enigmail-version:content-type
	:content-transfer-encoding;
	bh=a5mqXYkv3snS3nHS0KM8M1dUq6tTQHPKHtVAdfrJaLQ=;
	b=c2+luyx6Pcf2PT2bEXaJGGmtZQxEfuFiBwD6/4HiJLCFwK5wv4BxGJXB1D2skEYFp9
	qjxRdJwVYnGT4RJHdXXceQr2QFcHmWGeP1Q/LEQaBe9sqYSGs2BQDA+Upw64V59CAnly
	M/jc6ml/shHhLpo7dzHiyVf7zJ5MFuxtW2VE70VLU3loRNszk6PQn/mQupAPqQWzEpc6
	dTDMMHiBJPSKfYbppsThAWNLxXV6HpxVsalfvMDR/PdQNw1pjuZSUex3RLYWGs+1z4Sz
	+JFXb4MRM37hX1r4EtSnw8fMJwmpwT/k9BxO7msYRaKg2AxHNUfFXZ4wwRysdK8gPK+y
	fNoQ==
X-Received: by 10.15.36.135 with SMTP id i7mr5410463eev.34.1365599173340;
	Wed, 10 Apr 2013 06:06:13 -0700 (PDT)
Received: from [192.168.71.154] ([193.108.133.10])
	by mx.google.com with ESMTPS id
	cb50sm21859570eeb.14.2013.04.10.06.06.11
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 10 Apr 2013 06:06:12 -0700 (PDT)
Message-ID: <516563C2.1010505@gmail.com>
Date: Wed, 10 Apr 2013 15:06:10 +0200
From: =?UTF-8?B?U2HFoW8gS2lzZWxrb3Y=?= <skiselkov.ml@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130308 Thunderbird/17.0.4
MIME-Version: 1.0
To: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
Subject: Re: [PATCH 0/5] ZFS Feature flags and LZ4 compression support
References: <510F9696.4040608@massimo-maggi.eu>
	<51655C8B.90603@massimo-maggi.eu> <51655F89.6050807@gmail.com>
In-Reply-To: <51655F89.6050807@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22b
X-Mailman-Approved-At: Wed, 10 Apr 2013 16:13:59 -0400
Cc: dajhorn@vanadac.com, The development of GNU GRUB <grub-devel@gnu.org>,
	christopher.siden@delphix.com,
	Massimo Maggi <me@massimo-maggi.eu>, ryao@cs.stonybrook.edu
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
X-List-Received-Date: Wed, 10 Apr 2013 13:06:18 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On 04/10/2013 02:48 PM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 10.04.2013 14:35, Massimo Maggi wrote:
> 
>> This fact made me assume that there are no licensing problems,
>> however to ease the merging procedure, a public statement (on the
>> grub-devel mailing list, as requested from the mantainer) from
>> the original authors of the code about the legality of this
>> porting would be greatly appreciated. Regards,
> 
> Specifically my main concern is that CDDL code might have been
> copied when creating those files.

Hi Vladimir,

I'm the one who integrated LZ4 support into Illumos. The bits of glue
code that I wrote to get LZ4 integrated are GPL'd in GRUB and CDDL'd
in the Illumos kernel - I'm the original author, so I can release the
code under any number of licenses I choose to.

As to the LZ4 decompressor, that is 2-clause BSD (aka FreeBSD) written
by Yann Collet: http://fastcompression.blogspot.com/
The FreeBSD license is compatible with both GPL and CDDL, so there is
no licensing issue there either:
https://www.gnu.org/licenses/license-list.html#FreeBSD

Cheers,
- --
Saso
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEARECAAYFAlFlY7gACgkQle4gLqwmJMfSMQCffWPtzXYRf1aXlpWyV4pPy+Vz
yYIAoJg3Luc+rP65s7ohg3rXOhIqGtUl
=2J04
-----END PGP SIGNATURE-----

