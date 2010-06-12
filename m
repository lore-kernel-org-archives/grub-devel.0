Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ONRWx-0002dn-AC
	for mharc-grub-devel@gnu.org; Sat, 12 Jun 2010 10:17:51 -0400
Received: from [140.186.70.92] (port=41753 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ONRWo-0002XP-EG
	for grub-devel@gnu.org; Sat, 12 Jun 2010 10:17:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1ONRWQ-00023R-Mc
	for grub-devel@gnu.org; Sat, 12 Jun 2010 10:17:22 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:30903)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1ONRWQ-00023J-Cb
	for grub-devel@gnu.org; Sat, 12 Jun 2010 10:17:18 -0400
Received: by fg-out-1718.google.com with SMTP id d23so538450fga.12
	for <grub-devel@gnu.org>; Sat, 12 Jun 2010 07:17:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=RJW2wDi+xa1YdD/b0eUqOsCQh8dkwiy/UwLJNZzSdR4=;
	b=UTfgH84kz6aN1qmi14p7Vv+0aSpEX5V8oYkjsmqD+YHSb+tdgJchk3P6jzDrB1Z7e1
	CynOa0dTp7h+ODPwulZVZ6BRUU+N8iB0/aU5WqsuxdKvx2QjAzAFbMs6w1C80SmXfDW4
	1G5LLgx0upUkRjbft9w2JquU/C2F92f2bpG3E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=b2Ijj7bokwRoHL/YKqGzBKBPyWzAgVIDiCl/ifExtdUFCfPR990I1yBsEeq0mQheZI
	lRZwNErJxHi0Q0N4+1j7WcQh1+KCZZ+VOmkG2bOqh9e/hh6jrIHVcy2QyipNTPVX1lRA
	//qaQvynhYe3k/CwRub2NujKwCwuI7iJM1L+Y=
Received: by 10.87.58.22 with SMTP id l22mr5467386fgk.56.1276352237295;
	Sat, 12 Jun 2010 07:17:17 -0700 (PDT)
Received: from debian.bg45.phnet (94-73.203-62.cust.bluewin.ch [62.203.73.94])
	by mx.google.com with ESMTPS id
	e11sm4039612fga.23.2010.06.12.07.17.15
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 12 Jun 2010 07:17:16 -0700 (PDT)
Message-ID: <4C1396E4.9060608@gmail.com>
Date: Sat, 12 Jun 2010 16:17:08 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20100607210904.GM21862@riva.ucam.org>
In-Reply-To: <20100607210904.GM21862@riva.ucam.org>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig714BA95CA976E317F36DCAF2"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Web site redesign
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
X-List-Received-Date: Sat, 12 Jun 2010 14:17:47 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig714BA95CA976E317F36DCAF2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/07/2010 11:09 PM, Colin Watson wrote:
> Hi Bruce,
>
> I just committed a couple of typo fixes to the website, and suddenly th=
e
> redesign you committed back in February went live, rather to my surpris=
e
> when the page I was editing vanished.  I guess the GNU admins fixed the=

> commit trigger!
>
> Now people are reporting some dead links.  I fixed up
> http://www.gnu.org/software/grub/grub-legacy.en.html by restoring
> grub-legacy-support.en.html, but Jordan Uggla reported a link to
> grub-2.en.html on the front page which is now dead.  I wasn't actually
> intending to get involved in a web site redesign.  Now that changes
> appear to be going live in a timely fashion, do you think you could fix=

> this up?
>  =20
Apparently Bruce is busy right now. Could you then revert the changes
that broke website and send the patch of changes you reverted to ML?
This way we keep a record of it but it doesn't stall you.
> Thanks,
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig714BA95CA976E317F36DCAF2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwTluQACgkQNak7dOguQgnJ4wEAwE1sJ6vt74p9/iCauJzv/f5W
5Jq4LvE2Q1if3uFSl+YBAJZnkO8r5kHV+7+7AClaAhzb2IWOnc4UbTPj4ZWA4Cgh
=u5b+
-----END PGP SIGNATURE-----

--------------enig714BA95CA976E317F36DCAF2--

