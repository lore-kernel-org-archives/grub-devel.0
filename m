Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pi4lP-0003lW-AK
	for mharc-grub-devel@gnu.org; Wed, 26 Jan 2011 07:46:19 -0500
Received: from [140.186.70.92] (port=57660 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pi4lM-0003l5-0Q
	for grub-devel@gnu.org; Wed, 26 Jan 2011 07:46:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pi4lG-0001Sd-VJ
	for grub-devel@gnu.org; Wed, 26 Jan 2011 07:46:15 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:40016)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pi4lG-0001Rs-J3
	for grub-devel@gnu.org; Wed, 26 Jan 2011 07:46:10 -0500
Received: by bwz16 with SMTP id 16so1375545bwz.0
	for <grub-devel@gnu.org>; Wed, 26 Jan 2011 04:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=o6UqL6fAwpeftDc7zgyV2i2Yn+UtPxUZyw3vDub2DtU=;
	b=GSWaV60D1nfc+sTWPB75AcuV47xTQV1jP80C0C7i6HQfyCZQQ6MOMiMWmEhrk32fZO
	rybomWOo+oZvQeCHObtG9lI0pgAFdSTiyAjXT8wEB5/DecuPiBqHFrSWkhdFNNP0dUTz
	nf1yRA7pvXKCQogZkmfpB59h/g1jMYL/xwGkQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=BoP5kBGRBJfxtDlxDpgt6XDDSDvaiRotD8XJ1Kw6weO3TQkdIE4BiQOs2TtikPle6F
	V1+rta/RauTwo08TG8jIh6NhSgtgP0vtbGPLrFssvS55XDDzU/1msEAlAQak9sRU8dJN
	YGzqqX+Y+SQPiJBVQgutMLGIvWae/oRbPIzSQ=
Received: by 10.204.117.10 with SMTP id o10mr342898bkq.10.1296045969289;
	Wed, 26 Jan 2011 04:46:09 -0800 (PST)
Received: from debian.x201.phnet (gprs27.swisscom-mobile.ch [193.247.250.27])
	by mx.google.com with ESMTPS id
	f20sm7452539bkf.16.2011.01.26.04.46.07
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 26 Jan 2011 04:46:08 -0800 (PST)
Message-ID: <4D40174C.1070100@gmail.com>
Date: Wed, 26 Jan 2011 13:45:00 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTimVNo5GNY8m6b6cAFtSAt0HVithfy2tPOWQB+2P@mail.gmail.com>	<4D3DB112.2000008@gmail.com>	<AANLkTim=PT0CxvxjLXqa6BJa+SQcUp3_kFGnweBvrtiW@mail.gmail.com>	<4D3DC48F.20906@gmail.com>	<AANLkTim9Gv9pE27oqp0XExU9wG09Z=waJ3UqvEmLrwE+@mail.gmail.com>	<AANLkTinbYuH4UapeAH0LsoxS12oaEL125DGb+zB4E1Fr@mail.gmail.com>	<AANLkTi=Zpiqom5sB+1ZeoKT5Vt3xpAPdbtBv9aCCE0Ca@mail.gmail.com>	<4D3EC007.3060500@gmail.com>	<AANLkTi=SSPFtk+GuOkhzfRvbiNA0LpxFwFwqEBrH8NJe@mail.gmail.com>
	<AANLkTinftCvdmueJeWauBt6NQwdMjpPRcR8rygrfRSa8@mail.gmail.com>
In-Reply-To: <AANLkTinftCvdmueJeWauBt6NQwdMjpPRcR8rygrfRSa8@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC1BF6581DBB4E59F6F02B548"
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
X-List-Received-Date: Wed, 26 Jan 2011 12:46:18 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC1BF6581DBB4E59F6F02B548
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/26/2011 01:34 PM, Alberich de megres wrote:
> Anyone can help me?
>
> I still couldn't get nothing more than a black screen usin the full pro=
to theme.
> Also i tried i file with only 3 lines (those for the title and ots
> color) but nothing.
>  =20
> What am i doing wrong?
>
>  =20
There may be trouble with autodetected video mode. Try explicitly
setting GRUB_GFXPAYLOAD. Also if you attach grub.cfg (rather than
vaguely describe it) it could be helpful
> Thanks!
>
> On Tuesday, January 25, 2011, Alberich de megres <alberich2k5@gmail.com=
> wrote:
>  =20
>> I'm not sure it worked.
>> I only can see a black screen.
>>
>> To test gfxmenu, can i use a dummy theme.txt like:
>>
>> title-text: "Boot Menu"
>> title-font: "Helvetica Regular 18"
>> title-color: "40, 40, 40"
>>
>> With only this lines, should I be able to see at least the title on th=
e screen?
>>
>> How could i debug grub to see if there are any error while loading the=
 theme?
>> (i'm using qemu to test it)
>>
>> Thanks!
>>
>>
>> 2011/1/25 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m>:
>>    =20
>>> On 01/25/2011 01:10 PM, Alberich de megres wrote:
>>>      =20
>>>> Using gfxterm, is now booting with a 800x600 resolution.
>>>>
>>>> But i still could not change menu layout using a theme file:
>>>> http://www.gnu.org/software/grub/manual/html_node/Theme-file-format.=
html
>>>>
>>>> I put GRUB_THEME=3D/path/to/theme.txt on etc/default/grub file, did
>>>> grub-mkconfig but nothing happens, not even  a single line is added =
to
>>>> grub.cfg file referencing the theme.txt file.
>>>>
>>>>
>>>>        =20
>>> Usually means that you have 2 GRUBs in your system: in /usr and
>>> /usr/local and the one you launch is in /usr/local which uses
>>> /usr/local/etc/default/grub
>>>      =20
>>>> Also i tried manually add set theme=3D/path/to/theme.txt and set
>>>> menuviewer=3Dgfxmenu + insmod gfxmenu, but it didn't worked.
>>>>
>>>>
>>>>        =20
>>> menuviewer variable isn't used anymore. Be sure to use path the way h=
ow
>>> GRUB sees it. Also check that all theme components are present. If ev=
en
>>> a single file is missing, the theme won't be loaded.
>>>      =20
>>>> I'm using grub 1.99 rc1 (and also the bzr version).
>>>>
>>>> any suggestion?
>>>> thanks!!!
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>>
>>>>        =20
>>>
>>> --
>>> Regards
>>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>>      =20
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



--------------enigC1BF6581DBB4E59F6F02B548
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk1AF1IACgkQNak7dOguQglsDgD/Q9qsxuvSNjYkVADz6h9TmcCO
Ey9Q3RirFpV8vHEYYUwA/3+LEF1Wm7MTK95UDHDoEklrxtOSM3kPwZXL3cuOrj+G
=NOnD
-----END PGP SIGNATURE-----

--------------enigC1BF6581DBB4E59F6F02B548--

