Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RObPE-00079Q-Sd
	for mharc-grub-devel@gnu.org; Thu, 10 Nov 2011 15:39:28 -0500
Received: from eggs.gnu.org ([140.186.70.92]:59720)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RObPB-00077f-Tz
	for grub-devel@gnu.org; Thu, 10 Nov 2011 15:39:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RObPA-0006xk-Pi
	for grub-devel@gnu.org; Thu, 10 Nov 2011 15:39:25 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:57996)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>)
	id 1RObPA-0006xd-Ji; Thu, 10 Nov 2011 15:39:24 -0500
Received: by faas10 with SMTP id s10so889948faa.0
	for <multiple recipients>; Thu, 10 Nov 2011 12:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=V/eM2e8fDTa0VyX+uahHFPXjT2Dn1q0NqNem3VxNw6k=;
	b=jBq5ir5W8yX3CfPKvcgJF7V9XO2IVJGPL9akxWVXY6kySemyP5+2eRXutu3A2UkUxi
	rO4fO11aN3FbkeBdGBDYeJ3uUrGVuKTdKPKWyCEmmPRfaRfwt3dKwaRZksYglW+51NfD
	vJ2TgQcO1C/pqZ1tzewcxAGz0olNfGq0TVz50=
Received: by 10.223.76.135 with SMTP id c7mr14263130fak.14.1320957563659;
	Thu, 10 Nov 2011 12:39:23 -0800 (PST)
Received: from debian.x201.phnet (gprs09.swisscom-mobile.ch. [193.247.250.9])
	by mx.google.com with ESMTPS id d3sm12619419fad.2.2011.11.10.12.39.21
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 10 Nov 2011 12:39:22 -0800 (PST)
Message-ID: <4EBC3678.8070702@gmail.com>
Date: Thu, 10 Nov 2011 21:39:20 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [Patch] Enable libzfs detection on Linux
References: <37B025F9-45D9-4424-8458-6B40D2D5A249@gmail.com>	<4E4D42A8.4000503@gmail.com>	<DC3AA724-559C-4129-BFFC-5AA148E9BAC4@gmail.com>
	<CAOfDtXP6xNJuEfck7hRskdXJAD0WNpfOqJUc_tnvfhW_qvyf0Q@mail.gmail.com>
In-Reply-To: <CAOfDtXP6xNJuEfck7hRskdXJAD0WNpfOqJUc_tnvfhW_qvyf0Q@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7C7C3FD0A45430B49032B3A7"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
Cc: Robert Millan <rmh@gnu.org>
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
X-List-Received-Date: Thu, 10 Nov 2011 20:39:27 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7C7C3FD0A45430B49032B3A7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.11.2011 21:02, Robert Millan wrote:
> Hi Zachary,
>
> 2011/9/14 Zachary Bedell <pendorbound@gmail.com>:
>> FWIW, my commit comment locally for this was:
>>  * Adjusts autoconf logic to properly detect libzfs on Linux.
>>  * Includes additional headers necessary for libspl.
> Excuse me if I missed something, but weren't you holding the position
> that libzfs ABI was too unstable and relying on it from external
> programs was a bad idea?
>
> Recently Debian has had severe problems in this area because of this.
> C.f. http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D645305
>
> Last month I sent a proof of concept patch that implements this idea
> (in "getroot for ZFS without libzfs?" thread).  Did you see this part
> of the thread?
And I dislike this pseudo device.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7C7C3FD0A45430B49032B3A7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk68NngACgkQNak7dOguQgnG1gEAt90xbsx9aPtNaiESx/deMV6f
cb1J0Rm+QPN9tcMjIKUBAIjWBXjpnUJLTGfoBs3JO14p+QuYfiVbbPqWPBna8ZRm
=+WMr
-----END PGP SIGNATURE-----

--------------enig7C7C3FD0A45430B49032B3A7--

