Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QI8SJ-00054Y-7b
	for mharc-grub-devel@gnu.org; Thu, 05 May 2011 19:59:39 -0400
Received: from eggs.gnu.org ([140.186.70.92]:49536)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QI8SE-00051p-Is
	for grub-devel@gnu.org; Thu, 05 May 2011 19:59:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QI8SD-0000Cb-HE
	for grub-devel@gnu.org; Thu, 05 May 2011 19:59:34 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:45691)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QI8SD-0000CJ-AX
	for grub-devel@gnu.org; Thu, 05 May 2011 19:59:33 -0400
Received: by wyf19 with SMTP id 19so2501368wyf.0
	for <grub-devel@gnu.org>; Thu, 05 May 2011 16:59:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=oeHFhKfAIE8fUyfi1YtAzcghy+L9flSMy0aFU28w/RI=;
	b=LArs4FTU2uU/xnPw4dhshUY3DW677iNuckLJXUREBkSGPNhQF/mx6zfxvtAxsawk4X
	xMTz4PM66/jXP0V9re1bYs25nLRkOl705hOv3uQCFDWeINJ5QsA3+JLoemDX9d2ONMkr
	enzBdhdm5ZFyYAHp4rHF9AEsSkrGK1ZMzk4B8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=XtjbDQjf7Zm7ycPOHiHAKHr4mnqj888+8GzSPmPI1RgJWe5EIVrSa36ymVNe30QI1G
	5ULwnpc7ekqJQudgpPrBOz7+mNXhBLafeyWaDgiuS1kZkGlCcHM1knH1DGCKafG94d3V
	X9VhyvBDZh6CG0WLucOFQm7j4GUQvTzagv83U=
Received: by 10.216.230.153 with SMTP id j25mr7002642weq.22.1304639972343;
	Thu, 05 May 2011 16:59:32 -0700 (PDT)
Received: from debian.x201.phnet (gprs21.swisscom-mobile.ch [193.247.250.21])
	by mx.google.com with ESMTPS id
	j49sm1344740wer.38.2011.05.05.16.59.30
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 05 May 2011 16:59:31 -0700 (PDT)
Message-ID: <4DC339E0.1010709@gmail.com>
Date: Fri, 06 May 2011 01:59:28 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: Feiran Zheng <famcool@gmail.com>
Subject: Re: [PATCH] MINIX file system version 3 support
References: <AANLkTik2U7FRO=+Wy9R9PFakOdeNG7Xftoor=gxXPGPe@mail.gmail.com>
	<4DA1F948.4020506@gmail.com>
	<BANLkTikUruaW6dJ2uAo94fwY-4UGdv4-+w@mail.gmail.com>
	<BANLkTi=1oCvkjNVP3=o24f0BK_3F=q5K9Q@mail.gmail.com>
	<4DC32D2A.6020801@gmail.com>
	<BANLkTi=0xZeoJk7-meAc=x8OGGFj-re1UQ@mail.gmail.com>
In-Reply-To: <BANLkTi=0xZeoJk7-meAc=x8OGGFj-re1UQ@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig08CBA7CB376E3FF8475DF879"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 05 May 2011 23:59:38 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig08CBA7CB376E3FF8475DF879
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.05.2011 01:34, Feiran Zheng wrote:
> 2011/5/6 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>=
:
>> On 06.05.2011 00:59, Feiran Zheng wrote:
>>> Hi Vladimir,
>>>
>>> What's the status of minix3 fs patch now, please? Anything else I can=
 do?
>>>
>> it's to be applied after 1.99 is released. Does grub compiles and work=
s
>> well under minix?
> OK, thanks.
>
> As MINIX has emerged experimental ELF support now, I'm in progress of
> porting grub.
> Haven't tried latest trunk yet, I read from wiki it's easier to port
> pkgsrc version, so I'm trying that one.
> I have successfully compiled/installed grub from pkgsrc-wip. But
> grub-probe crashes, I have to debug this before it can do any real
> work.
Enable executable stack.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig08CBA7CB376E3FF8475DF879
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk3DOeAACgkQNak7dOguQgn1CAD5AZuSNdMI3iSTXpeRFRszABbS
1Nv36N2idD1TRZvXcMUBAIwTWorKoleZR0+7EW0Ep3gFVYaauX+YqD7MHQeHS8uw
=xWex
-----END PGP SIGNATURE-----

--------------enig08CBA7CB376E3FF8475DF879--

