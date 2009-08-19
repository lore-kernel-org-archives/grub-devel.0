Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdrXX-0004m5-36
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:13:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdrXV-0004lW-IU
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:13:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdrXU-0004l7-UX
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:13:45 -0400
Received: from [199.232.76.173] (port=57233 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdrXU-0004kw-Ms
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:13:44 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:36121 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1MdrXT-0006Q7-6o
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:13:43 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 152BB7E270;
	Wed, 19 Aug 2009 22:13:41 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=date:from
	:to:subject:message-id:references:mime-version:content-type
	:in-reply-to; s=alpha; bh=f69ICxxKgtZ1vy5VsjkoBr0ytAU=; b=FUiF/3
	LrBTDhNNXcAJMBOce3XieGL2pYrh6bWjWHRlKJjyJInDjZWJ4uGgShIoshmfpdvs
	b9pUpGMee/M1U4vi4VZu0U0PnTWF/CHAm8uazsWdBRzRWSjjb6NpmVX+MPbFVO5Q
	bAaZjcg2mxv7Eo5Yii9Y06t81aw+2ZBYwru5s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=date:from
	:to:subject:message-id:references:mime-version:content-type
	:in-reply-to; q=dns; s=alpha; b=N3BwI/EC/aBYwsmJkBc3gZEyA0qb4B+H
	/893IYahWRqOXcO5UGPmoJzaZsAnt/rdSQEgTYEiPHCR263uN1jnleoVLEf9S8LV
	Fo3XuOv7oqfp7h/gHHSBGtsttyDtyRXtw75UInk0iHA9edjrGFOme6etEHbZYbQx
	nSFJTmkBT4s=
Received: by mail.mene.za.net (Postfix, from userid 1000)
	id 0842D7E41C; Wed, 19 Aug 2009 22:13:40 +0200 (SAST)
Date: Wed, 19 Aug 2009 22:13:40 +0200
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090819201340.GG3561@mammon.mene.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908191425.29202.michael@gorven.za.net>
	<d7ead6de0908190542n43cf75aas7f69a5863666ef6c@mail.gmail.com>
	<200908191524.42432.michael@gorven.za.net>
	<4A8C1DED.7030501@isaac.cedarswampstudios.org>
	<4A8C3577.2060104@duboucher.eu>
	<d7ead6de0908191101t2960f683lf960673228263378@mail.gmail.com>
	<4A8C4645.1040301@duboucher.eu>
	<d7ead6de0908191148vf8b02dese1fd323c8ff4add3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="O98KdSgI27dgYlM5"
Content-Disposition: inline
In-Reply-To: <d7ead6de0908191148vf8b02dese1fd323c8ff4add3@mail.gmail.com>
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
X-List-Received-Date: Wed, 19 Aug 2009 20:13:46 -0000


--O98KdSgI27dgYlM5
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Aug 19, 2009 at 08:48:13PM +0200, Vladimir 'phcoder' Serbinenko wro=
te:
>> Since the BIOS can be "easily" replaced, it cannot be trusted, hence you
>> can't build a chain of trust starting from your BIOS. It is a "little"
>> more difficult to replace a TPM, even more if it's holding a shared
>> secret. :)
>Write wire? Concrete around the chip? Concrete is more resistant than
>silicon as last studies have shown.

99% of people with this use case are not going to put their BIOS chip in=20
concrete. Configuring a TPM chip a lot easier.

>> I keep trusting it because
>> the TPM tells me it hasn't been altered on my computer by nasty people.
>>
>Suppose even that TPM or XYZ can ensure software isn't tampered at
>all. Attacker can alter your hardware instead. It just changes the way
>your computer is attacked, not the result. As a matter of fact
>hardware attacks are now more widespread in these considerations.

Yes -- the whole point is to make it more difficult and require more=20
resources.

>>> TPM claims to e.g. protect your hd encryption keys. But what a hacker
>>> would do is to boot computer, wait that it retrieves the keys and then
>>> execute cold boot attack (in most cases it's enough to just cool RAM
>>> down and reboot with a USB key which will dump the memory). I don't
>>> spend my time on implementing a "security" which increases hacking
>>> cost by $15, claims to be unbreakable and can be used for evil
>>> purposes (in which case it's more difficult to crack)
>>
>> Uh, wait! There's something I don't understand there. What's the point
>> in puting the whole secret in the TPM? It's like writing your passphrase
>> on a paper and put it under your keyboard. A clever implementation would
>> be using the ownership capabilities of the TPM so that the secret can be
>> protected by system integrity _and_ password.
>Then I wait that you enter you password and leave machine unattended
>and execute my cold boot attack. If you never left machine unattended
>you don't need a chip to ensure the integrity.

That's a completely different issue which you don't have a solution to=20
either.

-- http://michael.gorven.za.net/
PGP Key ID 6612FE85
S/MIME Key ID AAF09E0E

--O98KdSgI27dgYlM5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAEBAgAGBQJKjFz0AAoJEIOxIz1l+Omh2/kP/1b261lp0MSE76hBsSTu9x8K
leVpoBHtizFjEhb83uVsbKtm6m7zzfxdRHbO3KgQt6J2viKfW+2U9ic0ag40n0kj
LcmLEbo7vsgtg+Ey++vd2j+n4vhxoEqC8h8IAV3zrGjUz+CjKchu2QHdipRPAS8j
q25jklOdbBJAzKKDfxE9Nlo9VpA/ck8/QmI/4uegNF2ow2dFEo9grBGIz2x0NY1b
G4fMRUMcvKDTGbzHxgehMI7HTLTQljFTHVMBDhdUohSXS2ghx33miHFaJeKpRTN7
3JU1Iwhyz+KnrjiPl82dZu/RlqXOmy4C71LG4jXKnFRsz5lImSArppZ06hlgGeUJ
8DQAQQcCBg4c3rBKq9X8FoQDFmPM6X0deMKg5BqoWiVgq+7B6MMdokZrWoNKnh/2
CHGkRBTc/i61gTFuYtTwxBdxPDQXu44P+tuPKVyBTyMAq3nXYT38v5Ibzmj54Vcs
5B7YadBADbpn/hrvzOepD9DO5iagc5pl4zB6GJvFphDtZo+kN78vbMqt/3uu3h1t
fXq4O0riE6b+ObVv/6JeBi/VC0l8m16js3evA/gzWyZ4dJfA0D4REeYLxxHf0OVq
Y9CH9M0O3DSfMXipn6/tQu5eqQJKKdjKRaIqVjOngpmQJyvBcfqKE56HYek501LD
nngkwo3cmlSah/1l3PSz
=UkBo
-----END PGP SIGNATURE-----

--O98KdSgI27dgYlM5--


