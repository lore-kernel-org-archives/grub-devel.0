Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O8IYQ-0001e4-Ta
	for mharc-grub-devel@gnu.org; Sat, 01 May 2010 15:40:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O8IYP-0001dz-R6
	for grub-devel@gnu.org; Sat, 01 May 2010 15:40:45 -0400
Received: from [140.186.70.92] (port=54079 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O8IYO-0001dp-De
	for grub-devel@gnu.org; Sat, 01 May 2010 15:40:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O8IYM-0005cl-WC
	for grub-devel@gnu.org; Sat, 01 May 2010 15:40:44 -0400
Received: from mail-bw0-f223.google.com ([209.85.218.223]:60577)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O8IYM-0005cb-Pf
	for grub-devel@gnu.org; Sat, 01 May 2010 15:40:42 -0400
Received: by bwz23 with SMTP id 23so719788bwz.26
	for <grub-devel@gnu.org>; Sat, 01 May 2010 12:40:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=9fzXepZjmLm++YqE0GURGuAgwD7w0MNnaO67jzFHZnw=;
	b=oYyK2CHu8pgQheC5pojwxd6Xf4nXNxPT168HTnIU5Q02BUtsQVoONpz5mA5qSafXAm
	wyxwg7NHAQrOc1LlI0Krus02C+TXZyt0QKkqDrpNY9kDcyjgVhOSTmi6GQ32EsocCkNQ
	Y7tj/oKsyIkk08hvgqwbWACZZQyQJZLjTrerc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=VUfmIDAqbmiQ4l0ePYkpb13JPuXffGJOsPTRMZ5s9YpMOK1DKxXSNDv7LK1ytUAE2F
	n4J4PgkZAWQl0QubuzLe6WFgNSKGVLhU9VnVc4lNvBkIRmY8an/5ifh448fbjHZ8ggh3
	hkP25G/snzasl+4PFmN7dPMqju4BKAXs6PaqU=
Received: by 10.204.154.153 with SMTP id o25mr596582bkw.68.1272742841674;
	Sat, 01 May 2010 12:40:41 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.128.60])
	by mx.google.com with ESMTPS id 13sm1104736bwz.7.2010.05.01.12.40.36
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 01 May 2010 12:40:40 -0700 (PDT)
Message-ID: <4BDC8394.80906@gmail.com>
Date: Sat, 01 May 2010 21:40:04 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BC60B1D.8080609@t-online.de>	<4BD4F04D.8030005@gmail.com>	<4BD52EE8.5020403@t-online.de>	<4BD53918.9030609@gmail.com>
	<4BD5687C.1020507@t-online.de>
In-Reply-To: <4BD5687C.1020507@t-online.de>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFED2401D1CBE7D1E113A1EF2"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix Cygwin path handling
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 01 May 2010 19:40:46 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFED2401D1CBE7D1E113A1EF2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Committed
Christian Franke wrote:
> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>
>> I actually seen the '/' case and have incorrectly assumed it's always
>> so. However there is still one case when you patch changes the
>> behaviour:
>> $ grub-mkrelpath /
>>
>> $ ./grub-mkrelpath /
>> /
>> Although:
>> $ ./grub-mkrelpath /mnt/boot/
>>
>> $ grub-mkrelpath /mnt/boot/
>>
>>
>>   =20
>
> I actually did not test the "/" corner case, sorry. New patch attached.=

>
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigFED2401D1CBE7D1E113A1EF2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvcg5oACgkQNak7dOguQgmGUgEAiVHHMOvidt7Ke6g+iJf0IA1h
o4ShWCCE/Q2+MgFaXFwA/iLkwD3GrDEftHNrux8mZuJXY8Vi+nPtY502ZKtcfwin
=Mvbx
-----END PGP SIGNATURE-----

--------------enigFED2401D1CBE7D1E113A1EF2--


