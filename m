Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhMBx-0002K6-Cg
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 07:06:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhMBv-0002Jn-8v
	for grub-devel@gnu.org; Tue, 16 Feb 2010 07:06:11 -0500
Received: from [140.186.70.92] (port=47513 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhMBu-0002Jd-K2
	for grub-devel@gnu.org; Tue, 16 Feb 2010 07:06:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NhMBu-0007iK-35
	for grub-devel@gnu.org; Tue, 16 Feb 2010 07:06:10 -0500
Received: from fg-out-1718.google.com ([72.14.220.153]:59988)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NhMBt-0007iE-UI
	for grub-devel@gnu.org; Tue, 16 Feb 2010 07:06:10 -0500
Received: by fg-out-1718.google.com with SMTP id e12so814709fga.12
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 04:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=RCi2NmXTX0IXDfq8jX+sGD/zqrAEqmr3W87RKmZ3j5M=;
	b=hTxOPnAk9g5/fk+8b9hEjvcDnSeew4mvCOS/ZWDrkvMyMABNf3VuUHYP0TwTit2mWf
	THE+j6w0sKRM/TtZMAnJlhLYHwidGWFX1QTj8oEREUjsC6WBz+8IWqaXKvm3JzWoooBr
	Qc6Clcy6Ox1qd21A9v4oDogpaqhNcsAlbJlPo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=SX2IMyfap8U1pS45ejbC1Sp/wddW7AkFj1USKlgCLaywK3USpSiZLSfm3hrzGLTC5D
	u3yePLA2FnRvUHH1ZE2GJw/IU0Yz1pQ2tROJY6J8lEx2N0l7tdZlkrEe7mYaAd3nVDD0
	qMYOKG4ziOlk2mdCWaFnjbR8xD6urYBcTWTR8=
Received: by 10.87.73.15 with SMTP id a15mr11361121fgl.50.1266321967482;
	Tue, 16 Feb 2010 04:06:07 -0800 (PST)
Received: from debian.bg45.phnet ([81.62.76.105])
	by mx.google.com with ESMTPS id 12sm10658865fgg.17.2010.02.16.04.06.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 16 Feb 2010 04:06:07 -0800 (PST)
Message-ID: <4B7A8A23.602@gmail.com>
Date: Tue, 16 Feb 2010 13:05:55 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <14375743.01266321340223.JavaMail.root@wombat>
In-Reply-To: <14375743.01266321340223.JavaMail.root@wombat>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig43146556DCE405A900094E86"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Contributing patches (Re: freeze announcement)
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
X-List-Received-Date: Tue, 16 Feb 2010 12:06:11 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig43146556DCE405A900094E86
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

gburanov@gmail.com wrote:
>> Hi,
>> trunk repository is now frozen in preparation for GRUB 1.98, which wil=
l be
>> released soon, most likely this month.
>> I leave Vladimir in charge of this freeze process.  Please ask him for=

>> approval when in doubt.
>>    =20
>
> Hello,
> I am really newbie to the process of reviewing/comming code to GNU repo=
sitaries (or, more specifically, to GRUB2). I got sevelar patches and I w=
ant them to be integrated, and I really think they can be helpful, howeve=
r I am worried they can be lost.
>
> Can smb please explain me the process of commiting code? Can everybody =
to it or just special people? How can I "push" my path to commit?
>
>  =20
Only people listed here:
https://savannah.gnu.org/project/memberlist.php?group=3Dgrub have commit
access. Patches should be sent to mailing list. For big patches we ask
contributors to sign some legal papers. Now as of freeze only
non-intrusive patches are accepted. All others are either postponed or
applied to experimental which isn't affected by freeze
> Regards,
> Georgy
>
> --
> This message was sent on behalf of gburanov@gmail.com at openSubscriber=
=2Ecom
> http://www.opensubscriber.com/message/grub-devel@gnu.org/13434141.html
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig43146556DCE405A900094E86
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkt6iikACgkQNak7dOguQglRNwD+OpIxdMAXAr07XX5orhIml5Uj
zCXgsQyrGF+qktEyC1MA/0EyjogxLH71fNVYqO9gTOTEtJAGbdcxuOthcAWttcLS
=XGM+
-----END PGP SIGNATURE-----

--------------enig43146556DCE405A900094E86--


