Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S624Q-00070b-4y
	for mharc-grub-devel@gnu.org; Fri, 09 Mar 2012 10:49:30 -0500
Received: from eggs.gnu.org ([208.118.235.92]:57829)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S624I-0006hT-AM
	for grub-devel@gnu.org; Fri, 09 Mar 2012 10:49:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S624B-0007rE-Tf
	for grub-devel@gnu.org; Fri, 09 Mar 2012 10:49:21 -0500
Received: from mail-ey0-f169.google.com ([209.85.215.169]:55180)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S624B-0007qo-Ka
	for grub-devel@gnu.org; Fri, 09 Mar 2012 10:49:15 -0500
Received: by eaal1 with SMTP id l1so517516eaa.0
	for <grub-devel@gnu.org>; Fri, 09 Mar 2012 07:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=3crzLPOxV/MFiwJr47ka/JutSOTTAm8CClCDURsBaLI=;
	b=OwWG0ii4ssW7ZpwSRSnokvyfnoVL4+FDBCbmGOGbGzhGxZtbngAUqQ9JV6MwXmd2Mk
	WXT3y82qdHB8kDcDcK/3/7iq6WlhAl9yNReyTDFgkci7uspZpUDf96c/1D7nvttlH8AC
	gTLEhBn3t5/b0zkA+5Rgr2y0iziCbDbuoeUFu4g5M1XW7GV+YVPB6Bnd4hbzKhfztU1O
	vgzq8XJ+/ocE9VK6DY0YSB7nTKCccJMVBTI0mK33v+5REOl+Zx30Cabm3O1Lzm1pwjku
	tmK7Hxfrfu/XHf7repP47uBkG2q7G4xZjKjPtJpHPzLtTtghSB+iL3Klpwd5YQeGq+d5
	rdcA==
Received: by 10.14.32.139 with SMTP id o11mr554206eea.10.1331308152132;
	Fri, 09 Mar 2012 07:49:12 -0800 (PST)
Received: from fedora.x201.phnet (57-234.197-178.cust.bluewin.ch.
	[178.197.234.57])
	by mx.google.com with ESMTPS id s48sm19466718eem.0.2012.03.09.07.49.07
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 09 Mar 2012 07:49:11 -0800 (PST)
Message-ID: <4F5A2667.1000908@gmail.com>
Date: Fri, 09 Mar 2012 16:48:55 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0) Gecko/20120131 Thunderbird/10.0
MIME-Version: 1.0
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: grub-probe seems to be having problems
References: <20120301194758.GE22241@caffeine.csclub.uwaterloo.ca>
	<4F52947C.3010500@gmail.com>
	<20120305200729.GE14853@caffeine.csclub.uwaterloo.ca>
	<4F58F082.1090504@gmail.com>
	<20120308190102.GT14853@caffeine.csclub.uwaterloo.ca>
	<4F590500.3040101@gmail.com>
	<20120308201506.GU14853@caffeine.csclub.uwaterloo.ca>
	<4F594A95.9060103@gmail.com>
	<20120309153907.GX14853@caffeine.csclub.uwaterloo.ca>
	<20120309154342.GY14853@caffeine.csclub.uwaterloo.ca>
In-Reply-To: <20120309154342.GY14853@caffeine.csclub.uwaterloo.ca>
X-Enigmail-Version: 1.3.5
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig9FF0F0D9B1E278B0B0F10FFD"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.215.169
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
X-List-Received-Date: Fri, 09 Mar 2012 15:49:28 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9FF0F0D9B1E278B0B0F10FFD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.03.2012 16:43, Lennart Sorensen wrote:
> On Fri, Mar 09, 2012 at 10:39:07AM -0500, Lennart Sorensen wrote:
> [snip]
>> /usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk ho=
stdisk//dev/sdd.
>> /usr/sbin/grub-probe: info: no LVM signature found.
>> /usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
>> /usr/sbin/grub-probe: info: no LDM signature found.
>> /usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk ho=
stdisk//dev/sdd.
>> /usr/sbin/grub-probe: info: no LVM signature found.
>> /usr/sbin/grub-probe: info: scanning hostdisk//dev/sdd for LDM.
>> /usr/sbin/grub-probe: info: no LDM signature found.
>> /usr/sbin/grub-probe: info: Scanning for DISKFILTER devices on disk md=
/1.
>> /usr/sbin/grub-probe: info: no LVM signature found.
>> /usr/sbin/grub-probe: info: scanning md/1 for LDM.
>> /usr/sbin/grub-probe: info: no LDM signature found.
>> /usr/sbin/grub-probe: error: Couldn't find physical volume `(null)'. C=
heck your device.map.
> I keep wondering why it says it adds sda and sdb to md/0 and md/1 but
> never adds sdd to them.  Why does it hate sdd?
That's exactly the question. Can you send the raw dump of metadata block
on sdd partitions? (fdisk -lu output as well as first and last 64K of
partitions would do it)


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig9FF0F0D9B1E278B0B0F10FFD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9aJm4ACgkQNak7dOguQgnToAD+MGwQLbTN/ysiKg/o882e2kM+
xmK8Nyc/pKqEeG6LbLYBAJdZqmCbnrBEW2ReoCgdD+RdIy+Apg72UXPEF2bL0T6H
=dLFb
-----END PGP SIGNATURE-----

--------------enig9FF0F0D9B1E278B0B0F10FFD--

