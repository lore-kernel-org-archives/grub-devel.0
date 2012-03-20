Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SA0Ax-00034h-Qq
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 10:36:39 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43447)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SA0Av-00034N-PD
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:36:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SA0AX-0000Yt-6J
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:36:37 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:50304)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SA0AW-0000Ye-U3
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:36:13 -0400
Received: by eaal1 with SMTP id l1so46026eaa.0
	for <grub-devel@gnu.org>; Tue, 20 Mar 2012 07:36:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=8+lz6zEtQI3UMa08SvhD1gIVjXs+Gu0GSQHTy2jb8t4=;
	b=GGsEtW8fxutzwNEDAqeQLQbA5xVXj+dnYwaa4jf3XTfk6+mQYQvWLYvAA9zoaPhg11
	J7o8FrCORt8BgWRZUNTUAh2rKh0Izbjr9r+THMVyXkXVVUOrVVLft/k7WEEjj4DOR9Tk
	pGj+95T8Vn65t3qLA7PfgnwuB2lee00nhvE94hsCtQbtKLRc+nOSYNebKEAxIEsnow2z
	5HOd3K0HyaZ4xzS3oIDHcOxLfZ1Gel9SYcamaTjw08+Usan4NVPIyJWpRQf0NfTgJRkH
	YSk8Vqcb1sxlC/nnnKkQSVQXKQetfkuQBCk9f+ZysU88WdRTWA6Y82fa4B7lt1lOHcuF
	0XZg==
Received: by 10.14.123.202 with SMTP id v50mr5972eeh.95.1332254170754;
	Tue, 20 Mar 2012 07:36:10 -0700 (PDT)
Received: from fedora.x201.phnet (vpn-global-145-dhcp.ethz.ch.
	[129.132.211.145])
	by mx.google.com with ESMTPS id v15sm5879702eem.1.2012.03.20.07.36.08
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 20 Mar 2012 07:36:09 -0700 (PDT)
Message-ID: <4F6895D7.2010402@gmail.com>
Date: Tue, 20 Mar 2012 15:36:07 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.1) Gecko/20120216 Thunderbird/10.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Configure options questions
References: <1293880540.240707.1332252964638.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
In-Reply-To: <1293880540.240707.1332252964638.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFDC1BB7BAE04732893BBD9A8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.215.169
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
X-List-Received-Date: Tue, 20 Mar 2012 14:36:39 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFDC1BB7BAE04732893BBD9A8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 20.03.2012 15:16, jlcenter@comcast.net wrote:
>
> ----- Original Message -----
> From: "Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com>
> To: grub-devel@gnu.org
> Sent: Tuesday, March 20, 2012 6:33:56 AM
> Subject: Re: Configure options questions
>
> On 20.03.2012 03:59, jlcenter@comcast.net wrote:
>> various modules
> Exact error message?
>
> Unfortunately, the messages scrolled by so quickly I wasn't able to see=
 which ones.  In /etc/default/grub, I had added:
>
> GRUB_PRELOAD_MODULES=3D"raid mdraid1x part_gpt btrfs"
>
> I think it was these.  They were added to grub.cfg by the 00_header whe=
n I ran grub-mkconfig.  Is there a way to get grub to pause on error, or =
to step through its execution at boot, so that I can capture which ones e=
xactly?
The most likely reason is either lack of fonts or of language (e.g.
there is no en_US)
>
> Thanks.
>
>     -John
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigFDC1BB7BAE04732893BBD9A8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9oldcACgkQNak7dOguQgnSOwEAoOV1NPkyd57uBn9ADSF6WUV5
vDE+HTLvkkedASihCZ8BAJ/O3DbOSmyZ6uPwWDyZ2mFVsA2eaYMMHgI4fYFCgDKK
=Pf7f
-----END PGP SIGNATURE-----

--------------enigFDC1BB7BAE04732893BBD9A8--

