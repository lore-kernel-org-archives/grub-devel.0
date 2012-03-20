Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SA0Oz-0003Kv-7u
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 10:51:09 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43895)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SA0Os-0003JW-Dz
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:51:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SA0OT-0003cF-7z
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:51:01 -0400
Received: from mail-ee0-f41.google.com ([74.125.83.41]:63513)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SA0OS-0003bk-Vc
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:50:37 -0400
Received: by eeke53 with SMTP id e53so56454eek.0
	for <grub-devel@gnu.org>; Tue, 20 Mar 2012 07:50:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=mSooRXVugHSEBeWLtK3ekts06MFcBTkLk/q6jKmh0s0=;
	b=MbsV0oCKNGdI/awmSjbOzceKc49Pecgkx2DHZN50s1qLkFfQcldwr10IEDmel5p9f3
	cq0R30OmaACG4kLbg55Zd39+k4wRU8C+UkiDn+z9+DSpghkyabN5+os3pTtpFtI/uumi
	opb6gf56KIzyvyN1HG7WVfmDLEedVVa4GYegE+l6LqE6wllxzlx3cbo4Q3i4YmFQ+Noh
	SLdcD0ncGt+8ydrwCsfXijXie/fzLnZck+II0NG6HAc8oZcFN2levvc5+TWUPl0gsWkW
	ZxjAHiMjyectu2/Hl8X/ntP/KUA6I+9f4NaqULeivVB3lOyCXzBiL7qEZoSGZWQEndUy
	s54A==
Received: by 10.213.8.79 with SMTP id g15mr66019ebg.108.1332255034732;
	Tue, 20 Mar 2012 07:50:34 -0700 (PDT)
Received: from fedora.x201.phnet (vpn-global-145-dhcp.ethz.ch.
	[129.132.211.145])
	by mx.google.com with ESMTPS id y11sm5986305eem.3.2012.03.20.07.50.32
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 20 Mar 2012 07:50:33 -0700 (PDT)
Message-ID: <4F689937.7040407@gmail.com>
Date: Tue, 20 Mar 2012 15:50:31 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.1) Gecko/20120216 Thunderbird/10.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Configure options questions
References: <176341909.242462.1332254500553.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
In-Reply-To: <176341909.242462.1332254500553.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3420A137121A2CC31442B10F"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Tue, 20 Mar 2012 14:51:08 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3420A137121A2CC31442B10F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 20.03.2012 15:41, jlcenter@comcast.net wrote:
>
> ----- Original Message -----
> From: "Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com>
> To: grub-devel@gnu.org
> Sent: Tuesday, March 20, 2012 10:31:49 AM
> Subject: Re: Configure options questions
>
> On 20.03.2012 15:16, jlcenter@comcast.net wrote:
>> Unfortunately, the messages scrolled by so quickly I wasn't able to se=
e which ones.  In /etc/default/grub, I had added:
>>
>> GRUB_PRELOAD_MODULES=3D"raid mdraid1x part_gpt btrfs"
> Very unlikely.
>> I think it was these.  They were added to grub.cfg by the 00_header wh=
en I ran grub-mkconfig.  Is there a way to get grub to pause on error, or=
 to step through its execution at boot, so that I can capture which ones =
exactly?
> Do you have any real problem?
>
> Thanks for responding.  Yes, at boot, I got these errors, then it dropp=
ed to the initramfs prompt.  I was trying to eliminate the errors first, =
to determine if these were the cause of the boot failure.
If you get as far as initramfs prompt at all, it's very unlikely that
GRUB has done anything wrong
> HTH
>
>     -John
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig3420A137121A2CC31442B10F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9omTcACgkQNak7dOguQgmo3wD/ZXyzMS8fnAC49WEj0ip6VpBE
8z0ANkSFen/FDRd0LoEA/RVd/91zy/N6HiYOIhdika4C6abmif6o8PUPh41/D/Pn
=zcK2
-----END PGP SIGNATURE-----

--------------enig3420A137121A2CC31442B10F--

