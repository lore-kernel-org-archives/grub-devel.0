Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VobD2-00035R-Gh
	for mharc-grub-devel@gnu.org; Thu, 05 Dec 2013 10:51:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36307)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VobCr-0002kI-Fp
	for grub-devel@gnu.org; Thu, 05 Dec 2013 10:51:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VobCj-0007Nl-0a
	for grub-devel@gnu.org; Thu, 05 Dec 2013 10:51:13 -0500
Received: from mail-ee0-x231.google.com ([2a00:1450:4013:c00::231]:58998)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VobCi-0007NW-Px
	for grub-devel@gnu.org; Thu, 05 Dec 2013 10:51:04 -0500
Received: by mail-ee0-f49.google.com with SMTP id c41so3212203eek.8
	for <grub-devel@gnu.org>; Thu, 05 Dec 2013 07:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=s8d8DpY+8DVXA9a3LrR0poiNevzCMsXfjfsFHphQErs=;
	b=OLHb+ENC7Mx2tOcWM0vMqTlSwwnvlN5prklgax6fnRX9SiPyh2Kzw9vYZic+HJQq3T
	tjaRARO0trJe2u21zvmZmLp8NgQopVIT9AW+TmYj64qJIAbkM8h05DwtCXjZWdKZh2/L
	CJIWp3RuC9/HRtxEaAAcJpemB0etaIqYQ6JExixjadv8NxDTIk5WGy1xCIQ8l7AHE3BG
	+dBio17fn6nlIdRNqEPDRQRlrJRlBkymqKav7CNuHlipu6zek9jjtlDR6pG7E08TbaJa
	tV92CHK9En4L+hg3WiYR746IoBKELFyuLZRTQ7FceqPPl+C+K6/gXnV4JwuF82O1WFJU
	XBwg==
X-Received: by 10.14.208.199 with SMTP id q47mr1327519eeo.77.1386258663803;
	Thu, 05 Dec 2013 07:51:03 -0800 (PST)
Received: from [10.2.56.203] (public-docking-pat-hg-mapped-0039.ethz.ch.
	[195.176.110.104])
	by mx.google.com with ESMTPSA id p45sm17361661eeg.1.2013.12.05.07.51.00
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 05 Dec 2013 07:51:02 -0800 (PST)
Message-ID: <52A0A0E2.6030906@gmail.com>
Date: Thu, 05 Dec 2013 16:50:58 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: Fabio Fantoni <fabio.fantoni@m2r.biz>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>	<20131110084753.540b0107@opensuse.site>	<alpine.DEB.2.00.1311131848160.27356@procyon.dur.ac.uk>	<5283DD8F.5080103@gmail.com>	<alpine.DEB.2.00.1311141213350.11266@procyon.dur.ac.uk>	<alpine.DEB.2.00.1311141657530.28334@procyon.dur.ac.uk>	<52850918.1040406@gmail.com>	<alpine.DEB.2.00.1311141835430.28334@procyon.dur.ac.uk>	<52851D28.1090905@gmail.com>	<52851D77.6060203@gmail.com>	<alpine.DEB.2.00.1311142058000.23922@procyon.dur.ac.uk>	<5285440B.2040301@gmail.com>	<5293733B.3090604@m2r.biz>	<alpine.DEB.2.00.1311251913210.16022@procyon.dur.ac.uk>	<5294E157.90708@m2r.biz>	<20131126221221.3fe316e3@opensuse.site>	<5295D867.9050306@m2r.biz>	<5295DCA0.2010805@gmail.com>	<529616EA.4000504@m2r.biz>	<529617B7.2020507@gmail.com>	<52961CD5.1040009@m2r.biz>
	<20131127213552.3120f5e5@opensuse.site>
	<52973FF8.7040502@m2r.biz> <52974D98.3090608@gmail.com>
	<5297508C.40607@m2r.biz> <52987A43.9070806@m2r.biz>
In-Reply-To: <52987A43.9070806@m2r.biz>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2APLRIVHVTFGGHECEKFES"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::231
Cc: Andrey Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	M A Young <m.a.young@durham.ac.uk>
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
X-List-Received-Date: Thu, 05 Dec 2013 15:51:22 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2APLRIVHVTFGGHECEKFES
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 29.11.2013 12:28, Fabio Fantoni wrote:
> I updated git to commit 69ca97c820a623f85baf2db1627e19bef9c24e44 and th=
e
> regression persist.
I've just tested it here and it works perfectly. Are you sure you don't
have a typo in variable name?


------enig2APLRIVHVTFGGHECEKFES
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKgoOIACgkQmBXlbbo5nOuipgD/ds/ngYC3E3sRFVCxoDcSzQPr
uI6DR0dEsZW1FRRbjW0A/2E2A8j6UBnUi/3s26cUOcsDtQK9SNdcqQyB3TFIg5o4
=r2v2
-----END PGP SIGNATURE-----

------enig2APLRIVHVTFGGHECEKFES--

