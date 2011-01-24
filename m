Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhR8U-0001iP-JP
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2011 13:27:30 -0500
Received: from [140.186.70.92] (port=42578 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhR8S-0001iH-14
	for grub-devel@gnu.org; Mon, 24 Jan 2011 13:27:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PhR8Q-0007VQ-BK
	for grub-devel@gnu.org; Mon, 24 Jan 2011 13:27:27 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:52190)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PhR8Q-0007V0-2D
	for grub-devel@gnu.org; Mon, 24 Jan 2011 13:27:26 -0500
Received: by wwb17 with SMTP id 17so4724534wwb.30
	for <grub-devel@gnu.org>; Mon, 24 Jan 2011 10:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=5ETy13oPzTlDCRswffvdd6x9wqGkhnKVVpUOhSWp5bI=;
	b=M1ZZpQflu/pLlY8GWWOj3OjHfnXGf4Njj9eH8L8JN01d7IjUs7rmOSWp/B4kTnrT25
	qfsSt7nHt1GLc6AUko264LRj85aax9p9Q9MHi79yUoDbisFfP48tAJyiOgW5E0AwnnzX
	BhWGeobLp6QetP/q46YRSIecbZKi6ZjeiKhKs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=SxWjLL5btHkTTTERIHwXwy0G375+zoQYEK9qn+3fykEQhiFx+/2WA3GC7UbYMoguXb
	Ts1DtHaBsvKs/HkUr5OUcLbGxjfdDpSHzELGf5EeHE/Z5rihGly17+zKU+o9I63rBoxe
	+YsMovVzS7d36iPYOTJkG9IHWsgtyze0j7auc=
Received: by 10.227.133.143 with SMTP id f15mr4737464wbt.115.1295893644394;
	Mon, 24 Jan 2011 10:27:24 -0800 (PST)
Received: from debian.x201.phnet (gprs23.swisscom-mobile.ch [193.247.250.23])
	by mx.google.com with ESMTPS id 11sm9473475wbi.6.2011.01.24.10.27.22
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 24 Jan 2011 10:27:23 -0800 (PST)
Message-ID: <4D3DC48F.20906@gmail.com>
Date: Mon, 24 Jan 2011 19:27:27 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTimVNo5GNY8m6b6cAFtSAt0HVithfy2tPOWQB+2P@mail.gmail.com>	<4D3DB112.2000008@gmail.com>
	<AANLkTim=PT0CxvxjLXqa6BJa+SQcUp3_kFGnweBvrtiW@mail.gmail.com>
In-Reply-To: <AANLkTim=PT0CxvxjLXqa6BJa+SQcUp3_kFGnweBvrtiW@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig85CE618A72DC5045D3DC9135"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB_THEME
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 24 Jan 2011 18:27:29 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig85CE618A72DC5045D3DC9135
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/24/2011 07:00 PM, Alberich de megres wrote:
> I try put it on 00_header and after that grub-mkconfig but nothing happ=
end.
>
>  =20
it goes to /etc/default/grub
>
> 2011/1/24 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com=
>:
>  =20
>> On 01/24/2011 04:43 PM, Alberich de megres wrote:
>>    =20
>>> Hi again!
>>>
>>> I'm trying to set up a theme on grub 1.99
>>> But i cannot get nothing more than the usual text baset menu.
>>>
>>> I tired setting GRUB_THEME,  set theme=3D"path_to_theme.txt", end som=
e
>>> other but nothing happened.
>>>
>>>      =20
>> You need to activate gfxterm as well:
>> GRUB_TERMINAL_OUTPUT=3Dgfxterm
>>    =20
>>> Can anyone pointme how to load themes on grub?
>>>
>>> thanks!
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>>      =20
>>
>> --
>> Regards
>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>>    =20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig85CE618A72DC5045D3DC9135
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk09xI8ACgkQNak7dOguQgmCCQD/cIPAWsA4Y6WFZCJs3nEvZbnw
QgAzaQ6Et3qg2c3qB7gA+wRQNMbsqvzz/tcckF6jHXUaBZocYBbpjbCS4sNXY3ZA
=8u5I
-----END PGP SIGNATURE-----

--------------enig85CE618A72DC5045D3DC9135--

