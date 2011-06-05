Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QTBrx-0007NF-WE
	for mharc-grub-devel@gnu.org; Sun, 05 Jun 2011 07:51:50 -0400
Received: from eggs.gnu.org ([140.186.70.92]:41814)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1QTBru-0007Mh-Dl
	for grub-devel@gnu.org; Sun, 05 Jun 2011 07:51:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1QTBrs-0000pf-B1
	for grub-devel@gnu.org; Sun, 05 Jun 2011 07:51:46 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:34285)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1QTBrr-0000np-UJ
	for grub-devel@gnu.org; Sun, 05 Jun 2011 07:51:44 -0400
Received: by bwz17 with SMTP id 17so3451238bwz.0
	for <grub-devel@gnu.org>; Sun, 05 Jun 2011 04:51:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:subject:from:to:in-reply-to:references
	:content-type:date:message-id:mime-version:x-mailer;
	bh=6iL2Wt2h0KDxbeypQAUM7YBMu0KWrl2RihFT7FfuyBI=;
	b=jvMZ96yUv8nn6oVnvTzbz5SLykF/KDLQ5X2MihNycff+oWWwlp2R9YQHy49FqxzX4F
	mEmXe0r9CNVdSxodftkMIRYaqPYCsVLJhEc8KbuypdPsaMkqc+t1pBeKkBAIXHIIBcm8
	4m+Wh6y52X8U0n10qbqPYu4nxxGjTj67CvJHU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=esp2Dv1t6DtpW/tJ1HDuOjLNsSXZflp2+SiAKhizwo4JvW+RT0DJ8rglD4iKHdPim6
	8jWQOEshbd+HqG1Mvix6jlJOFpkSH+KRBSTj8Dupc2uEgqJ7hzRo4NjErS+5XNWaXavV
	7MBFBpKgUFrG7/88ueWGgvD62JASVox/hqYcI=
Received: by 10.204.47.18 with SMTP id l18mr1148853bkf.31.1307274701909;
	Sun, 05 Jun 2011 04:51:41 -0700 (PDT)
Received: from [192.168.2.2] (p5499CB0E.dip.t-dialin.net [84.153.203.14])
	by mx.google.com with ESMTPS id k10sm2557910bkq.22.2011.06.05.04.51.40
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 05 Jun 2011 04:51:40 -0700 (PDT)
Subject: Re: [MERGE] * util/grub-mkconfig_lib.in: Add some more missing quotes.
From: Alexander Kurtz <kurtz.alex@googlemail.com>
To: grub-devel@gnu.org
In-Reply-To: <1306349564.16077.3.camel@localhost>
References: <1306349564.16077.3.camel@localhost>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-ufO+Ff40F56c56Iu2jof"
Date: Sun, 05 Jun 2011 13:51:39 +0200
Message-ID: <1307274699.11465.5.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Sun, 05 Jun 2011 11:51:47 -0000


--=-ufO+Ff40F56c56Iu2jof
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2011-05-25 at 20:52 +0200, Alexander Kurtz wrote:
> please merge the attached patch adding some more quoting to
> grub-mkconfig_lib. This should really fix Debian bug #612417.

Ping? Is there anything wrong with the patch?

Best regards

Alexander Kurtz

--=-ufO+Ff40F56c56Iu2jof
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iQIcBAABAgAGBQJN623LAAoJECmUnEL6df6R/DkP/jFBmYa2qfkt+Vr/dt5lE8lf
odNFVwg/aUBbYjLJgU0C9u7yNvwkpxNggLBPgiLcrJrb8akKqOiPUnipiqVwfOE/
+xLf4rUBCKD3/6J/XPSAaWKMu4yo+JjauElo4WRSfzMyeRFt1O4iwUzGHc6TMCuV
XJam8CYEQuB3O1LSY6jd/4yXC/+1OXko/wS7xPkhitsp0EOlLt5Pc3E8Rbf/bQAg
s2LMzIYuoDhUTXbfdGAL5CasAtYN8cpAS0g/3jmsX+woxY0dijsCbMKdZbGWhplz
kgHt8RQn6oJ1mjXslVreimzKY8W0tZRjS3PH/HAKzjpZa2y5IvGKmQjeStu4CJdl
tM5PGT6h73vcRGq3wAU2B8cl7zV3FFWtc4rclDgfbdATOdUJm7GYCRnukoIFmaik
SbSwJ53Tpr7e5luKE3vEDOnUy41bwR4qXCgRGnqSk49b68kcyzJ5Zwa/1s89s7wr
svxiSaueVRabUEhH1he5iJXlHHcdLZZQ3yS5u0muCMOddE/Fgl+rpqXqunCPBJyk
nZ6e0TLzjutgsfQyd9KfsBp7Of8jJSD9ArGx9oSrvDT935vT9bwAhHLO3F7k8iES
s/b3iAqakUexTHTIo/C58auAw+gRxLmCMSnPk+HuX/EJGF/o8OzIaRWH0OgxpDUj
Uh0IeHimRMrlsUe8u46G
=qBTO
-----END PGP SIGNATURE-----

--=-ufO+Ff40F56c56Iu2jof--


