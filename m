Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdrNy-00053q-Bn
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:03:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdrNw-00053l-Hc
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:03:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdrNv-00053Z-To
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:03:52 -0400
Received: from [199.232.76.173] (port=56703 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdrNv-00053W-QJ
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:03:51 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:59205 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1MdrNu-0004dY-TN
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:03:51 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 47DB87E270;
	Wed, 19 Aug 2009 22:03:49 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=date:from
	:to:subject:message-id:references:mime-version:content-type
	:in-reply-to; s=alpha; bh=JwNLpzpCyClQcfG59kyF3ZPzfc0=; b=TYDc1d
	oVW+1R4OfNgAk+tmqUZMS/wLi6VCvLseA+HFLL6hXvWekTn4GS2J1EvfbG9daVbt
	0bvQWaLzFbV972sQkrE1O4pmC974PYJZfoU/4g3EjBeEJU0zyk2Gjyf7VIiHZk9A
	Wpya3P+gHu/4SsgC8fKTsJyuLrLUdItx+LqdQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=date:from
	:to:subject:message-id:references:mime-version:content-type
	:in-reply-to; q=dns; s=alpha; b=cgrCTSmKjGjQRcewGngcmVK7HswboiSD
	/Omrh6P8mh3zFOpXvJ/u7GYLaZKkzpuLp35mqfOFivocoh/TC0d0Ca3e6Mj18nRe
	6a9r6dA83to1k8rNU5lsa308sG45FgfOII1tYzE4awebq29FfyGEssyp7ZWf+0kI
	WoLaHS9oQGQ=
Received: by mail.mene.za.net (Postfix, from userid 1000)
	id 3A6797E41C; Wed, 19 Aug 2009 22:03:49 +0200 (SAST)
Date: Wed, 19 Aug 2009 22:03:49 +0200
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090819200349.GF3561@mammon.mene.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908191425.29202.michael@gorven.za.net>
	<d7ead6de0908190542n43cf75aas7f69a5863666ef6c@mail.gmail.com>
	<200908191524.42432.michael@gorven.za.net>
	<4A8C1DED.7030501@isaac.cedarswampstudios.org>
	<4A8C3577.2060104@duboucher.eu>
	<d7ead6de0908191101t2960f683lf960673228263378@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="qFgkTsE6LiHkLPZw"
Content-Disposition: inline
In-Reply-To: <d7ead6de0908191101t2960f683lf960673228263378@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Wed, 19 Aug 2009 20:03:52 -0000


--qFgkTsE6LiHkLPZw
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Aug 19, 2009 at 08:01:06PM +0200, Vladimir 'phcoder' Serbinenko wro=
te:
>> I can imagine a world with computers you can access from free and from
>> whom you can boot with your USB pen-drive (or trust the installed OS, or
>> whatever you want). But this world is still far away from here ... :|
>TPM doesn't protect your computer from being stolen and HD wiped.

No it doesn't, and that's not what I'm trying to avoid.

>> Also, you are not owning a computer by using a chain of trust. You=20
>> are
>> only sure that the software you trust on your computer haven't been
>> tampered. And you can keep trusting them, even if they have a backdoor
>> you weren't aware of! ;)
>>
>That's what open source is here for. You just said it yourself that
>you can easier trust open source than closed source and TPM doesn't
>change that.

So make an open hardware TPM chip.

>>> - Lock down via proprietary crypto chip (TPM). =A0Different software can
>>> happen if "attacker" figured out how to break into your TPM, which is
>>> actually quite possibly easier, not harder, than replacing hardware
>>> because the TPMs are closed systems that don't disclose their design and
>>> flaws...
>> Wow! Software hacked TPM? Software breaking into TPM? I must be missing
>> something. :|
>It's possible that using some kind of obscure power control sequence
>you can reset tpm to its boot state and then nicely ask it to do
>whatever you want.

Yes, and then the decryption key is gone and my data is safe.

>> Every technology has its design and its implementation, and also its
>> design flaws and implementation flaws. Remember Debian and OpenSSL.
>> Well, if a chip has a design flaw, it is more expensive to change it;
>> however, people that will truly require it will also be able to. ;)
>>
>TPM claims to e.g. protect your hd encryption keys. But what a hacker
>would do is to boot computer, wait that it retrieves the keys and then
>execute cold boot attack (in most cases it's enough to just cool RAM
>down and reboot with a USB key which will dump the memory). I don't
>spend my time on implementing a "security" which increases hacking
>cost by $15, claims to be unbreakable and can be used for evil
>purposes (in which case it's more difficult to crack)

It's still more secure than your solutions.

>> This chain of trust is useful for people that have to work with a
>> computer and data in an untrusted environnement, and that's how and what
>> it was designed for.
>Then this design is fundamentaly flawed. You just can't trust hardware
>in untrusted environment.
>Claiming to achieve impossible is an advantage proprietary security
>suites have over free ones.

Yes it's impossible, but TPM moves it a lot closer.

--=20
http://michael.gorven.za.net/
PGP Key ID 6612FE85
S/MIME Key ID AAF09E0E

--qFgkTsE6LiHkLPZw
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAEBAgAGBQJKjFqlAAoJEIOxIz1l+Omh4F4QAIv+bH8dG5BHanHwm9HyBGF+
3golKVb+E3t0bDb/vzgLCMnRSkRvGpV6g2dMy3dUIom/Gima5AkLfixcaK1YYecv
yFiHroIp3T+NhfBICfVYleAlKu9ri5fuoJzyONx5Uwhmo/fHdZYApvIm34dXJf0D
4V+z74OL/AHOZpc5HWoimvoO3p30nbBMALVKoH5du9vKtnRsL9uypqCBhP9tKe+L
j2JdY5ZLZaAFMOCgnrkZ7kS1s6gQ74LD0kYRgW9idvdvRkH4t6vqqf8PRVLKAJJQ
q/dL6WfLjlfkWwdH0HFOn4m7zvIvX3d5qTUrToSOgAJXuSWpW4vDlLwldepjlyfF
72pYDbFWHg3cMjQ46oQebCbA5dDogfQ+uNVh/8jwHzXr7rCArhpVwNBmuwIw3k9v
hwljr4lsLtjg+8x0km3zGo7dS7vkStjVslPCp/XRz/3QwSYJETWZgwvGUAlxmIw0
V5Ju7qxAKB3AowCe7RpLIy95LpRnjRmJZjLoVJwkf2BVJNte7yeQhSU6U5N59EEC
PHlDuxbEWqzYXTmcOTjPu/2vBWdPysIUC7RpkisB592SJ8Zkr4iZtGEg/xmWWDLT
wu9DphdcDaE62ePFlfouedOoDOl1ZUV1dGwuWXND55UJjlgzLEBegR1Sg6qoup3L
NAjC4pUJowcsfog9vlY5
=hJYM
-----END PGP SIGNATURE-----

--qFgkTsE6LiHkLPZw--


