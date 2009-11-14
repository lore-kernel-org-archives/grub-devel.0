Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N9Hlh-0008QL-Nr
	for mharc-grub-devel@gnu.org; Sat, 14 Nov 2009 07:30:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N9Hlb-0008PB-7f
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:30:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N9HlZ-0008OK-J0
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:30:10 -0500
Received: from [199.232.76.173] (port=39457 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N9HlZ-0008O1-5v
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:30:09 -0500
Received: from ey-out-1920.google.com ([74.125.78.148]:62739)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N9HlY-00015I-N2
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:30:08 -0500
Received: by ey-out-1920.google.com with SMTP id 3so1163737eyh.34
	for <grub-devel@gnu.org>; Sat, 14 Nov 2009 04:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=0tzoAaXV50hKHThJ35xFsPiXLrayGOLDXUhfQvnP2oU=;
	b=POYk6B4lqKlVYwmdOqEFIcnzS+VkxpkP1oGvVjA3VdfETw05B9gkOys6byw/Rgz7fM
	0t7VPM/R2MGJ1AP3dZxYhG2+qNgHYUcIxGnf4GgCKwhIdOPyprQA1Bm5SAp9kycQPVNV
	V010t1pacWK+BP7gNzPN74uDzXkEGGL6/rlMc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=N80AClo8Yd7Lh81GdXHm9/1sa3bJ1zpvurss63GxqqifGd1vaw8dmOlQav9mVTZwcX
	T9TIlhqJyIiO7H0JQyEfY/4dDMaW8DWSCKnnjBNFv2qmwWbaU4UnZ19XasDoMItKno6W
	cd2Q0v1FWJ/qyL9s2Z4KKTNmowNOlYoBjtPVQ=
Received: by 10.213.99.134 with SMTP id u6mr739984ebn.66.1258201807437;
	Sat, 14 Nov 2009 04:30:07 -0800 (PST)
Received: from debian.bg45.phnet (125-69.1-85.cust.bluewin.ch [85.1.69.125])
	by mx.google.com with ESMTPS id 10sm1940277eyd.23.2009.11.14.04.30.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 14 Nov 2009 04:30:06 -0800 (PST)
Message-ID: <4AFEA2C1.3030506@gmail.com>
Date: Sat, 14 Nov 2009 13:29:53 +0100
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>	<20091112103856.GA27359@thorin>	<e763acc10911130008u42bf8c08wb39a5967af34e4ee@mail.gmail.com>	<4AFD48DA.2050903@gmail.com>	<e763acc10911130734vdf74ce3l2f604ce35e8b842a@mail.gmail.com>	<ca0f59980911131012i139fd72bs11fc15a6fc261683@mail.gmail.com>	<20091113190629.GA7123@thorin>	<ca0f59980911131134x4ff1d1a4qb625d8431afc428c@mail.gmail.com>	<4AFDBFEB.6060702@gmail.com>
	<ca0f59980911140011i7a8a988dxe594b6b3f2e357e4@mail.gmail.com>
In-Reply-To: <ca0f59980911140011i7a8a988dxe594b6b3f2e357e4@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig063E8D92F692AECAFDCAAF40"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Roadmap for LUA support in GRUB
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
X-List-Received-Date: Sat, 14 Nov 2009 12:30:12 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig063E8D92F692AECAFDCAAF40
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Bean wrote:
> On Sat, Nov 14, 2009 at 4:22 AM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>  =20
>>> And as they have two revision system, this make
>>> it difficult to track previous bug. For example, it's hard to tell
>>> which revision of grub-extra can compile with which main stream
>>> revision.
>>>      =20
>> It's always latest-to-latest. And it's how it's done in Debian.
>>    =20
>
> Hi,
>
> Consider this problem. I've made some patch on LUA that uses
> experimental feature. I can't commit it to grub-extra as it would
> break the building of grub-pc, I can't commit to my branch either as
> LUA is not in it, so where do I commit the patch ?
>
>  =20
We already discussed this problem and solution was straightforward: we
migrate grub-extras to bazaar too and we create experimental branches
there too


--=20
Regards
Vladimir 'phcoder' Serbinenko



--------------enig063E8D92F692AECAFDCAAF40
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkr+os0ACgkQNak7dOguQglFUQD8CpIIoNwh+puOapZFv1rHtTH6
k0+5PQwxr+Qrh4jNOyEA/iWoArCETFxc3kHpVdtsdXCPTGnmq/70gmWibg/YicWs
=5DqD
-----END PGP SIGNATURE-----

--------------enig063E8D92F692AECAFDCAAF40--


