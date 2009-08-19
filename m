Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdrbl-0007wb-UN
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:18:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdrbj-0007vr-Lg
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:18:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mdrbf-0007uT-TU
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:18:07 -0400
Received: from [199.232.76.173] (port=57231 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mdrbf-0007uO-RC
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:18:03 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:55454)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mdrbf-0007Mx-8u
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:18:03 -0400
Received: by fxm26 with SMTP id 26so3729784fxm.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 13:18:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=gvz0AE8J0QZMPpYh/xuUKsuiEjLaJpZgSKsIBmsoMxY=;
	b=Y/o9jLWD31DMN8b7E4nNEsC6fefyeMSuhsNS48e/r+Qm03agvBd9Yhpztmwwqs10bZ
	fb0sGDh4ZdzKC/A01pw7NowkKIi0kZvxcGKEExsLHPo0IM8v9YWN/g42dT1hp20Rqrsq
	NIPzx4eMiCS3FuXn7pMzM01lz3rTuv/NKDQYA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=dcloA2l+99Elrh8Ky6XP3uCkIvZNJUvJ0l2oBgu9wx7bG/mKTjeox1tdqi+KpHnQnB
	7Qp44OPLrzZo1if4qVGVRkYUEZ4KSEKJA5jhb8fVhNUKRLtZABa8kSr+jPypchYLr8P8
	FaDXNG1qKUGmjT0MJceqiuMahSKxg3ABfTTok=
MIME-Version: 1.0
Received: by 10.204.10.135 with SMTP id p7mr5315478bkp.69.1250713081960; Wed, 
	19 Aug 2009 13:18:01 -0700 (PDT)
In-Reply-To: <20090819200349.GF3561@mammon.mene.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908191425.29202.michael@gorven.za.net>
	<d7ead6de0908190542n43cf75aas7f69a5863666ef6c@mail.gmail.com>
	<200908191524.42432.michael@gorven.za.net>
	<4A8C1DED.7030501@isaac.cedarswampstudios.org>
	<4A8C3577.2060104@duboucher.eu>
	<d7ead6de0908191101t2960f683lf960673228263378@mail.gmail.com>
	<20090819200349.GF3561@mammon.mene.za.net>
Date: Wed, 19 Aug 2009 22:18:01 +0200
Message-ID: <d7ead6de0908191318h352c890i42216303d1c7aef2@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Wed, 19 Aug 2009 20:18:07 -0000

>>>> - Lock down via proprietary crypto chip (TPM). =A0Different software c=
an
>>>> happen if "attacker" figured out how to break into your TPM, which is
>>>> actually quite possibly easier, not harder, than replacing hardware
>>>> because the TPMs are closed systems that don't disclose their design a=
nd
>>>> flaws...
>>>
>>> Wow! Software hacked TPM? Software breaking into TPM? I must be missing
>>> something. :|
>>
>> It's possible that using some kind of obscure power control sequence
>> you can reset tpm to its boot state and then nicely ask it to do
>> whatever you want.
>
> Yes, and then the decryption key is gone and my data is safe.
Reset tpm to boot state means put it in the state as it is on boot.
Not "wipe TPM"
>
> It's still more secure than your solutions.
Not a lot.
>
>>> This chain of trust is useful for people that have to work with a
>>> computer and data in an untrusted environnement, and that's how and wha=
t
>>> it was designed for.
>>
>> Then this design is fundamentaly flawed. You just can't trust hardware
>> in untrusted environment.
>> Claiming to achieve impossible is an advantage proprietary security
>> suites have over free ones.
>
> Yes it's impossible, but TPM moves it a lot closer.
>
infinity-$15=3Dinfinity
> --
> http://michael.gorven.za.net/
> PGP Key ID 6612FE85
> S/MIME Key ID AAF09E0E
>
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v1.4.9 (GNU/Linux)
>
> iQIcBAEBAgAGBQJKjFqlAAoJEIOxIz1l+Omh4F4QAIv+bH8dG5BHanHwm9HyBGF+
> 3golKVb+E3t0bDb/vzgLCMnRSkRvGpV6g2dMy3dUIom/Gima5AkLfixcaK1YYecv
> yFiHroIp3T+NhfBICfVYleAlKu9ri5fuoJzyONx5Uwhmo/fHdZYApvIm34dXJf0D
> 4V+z74OL/AHOZpc5HWoimvoO3p30nbBMALVKoH5du9vKtnRsL9uypqCBhP9tKe+L
> j2JdY5ZLZaAFMOCgnrkZ7kS1s6gQ74LD0kYRgW9idvdvRkH4t6vqqf8PRVLKAJJQ
> q/dL6WfLjlfkWwdH0HFOn4m7zvIvX3d5qTUrToSOgAJXuSWpW4vDlLwldepjlyfF
> 72pYDbFWHg3cMjQ46oQebCbA5dDogfQ+uNVh/8jwHzXr7rCArhpVwNBmuwIw3k9v
> hwljr4lsLtjg+8x0km3zGo7dS7vkStjVslPCp/XRz/3QwSYJETWZgwvGUAlxmIw0
> V5Ju7qxAKB3AowCe7RpLIy95LpRnjRmJZjLoVJwkf2BVJNte7yeQhSU6U5N59EEC
> PHlDuxbEWqzYXTmcOTjPu/2vBWdPysIUC7RpkisB592SJ8Zkr4iZtGEg/xmWWDLT
> wu9DphdcDaE62ePFlfouedOoDOl1ZUV1dGwuWXND55UJjlgzLEBegR1Sg6qoup3L
> NAjC4pUJowcsfog9vlY5
> =3DhJYM
> -----END PGP SIGNATURE-----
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

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


