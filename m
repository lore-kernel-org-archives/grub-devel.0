Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XyPVq-0004S6-Ef
	for mharc-grub-devel@gnu.org; Tue, 09 Dec 2014 13:27:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54998)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XyPVk-0004RZ-1G
	for grub-devel@gnu.org; Tue, 09 Dec 2014 13:27:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XyPVf-0003cW-LD
	for grub-devel@gnu.org; Tue, 09 Dec 2014 13:27:47 -0500
Received: from mail-la0-x22e.google.com ([2a00:1450:4010:c03::22e]:34611)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XyPVf-0003cQ-Dg
	for grub-devel@gnu.org; Tue, 09 Dec 2014 13:27:43 -0500
Received: by mail-la0-f46.google.com with SMTP id q1so1036916lam.5
	for <grub-devel@gnu.org>; Tue, 09 Dec 2014 10:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=oSNjwa4pjS8IvZ+R7fVC1At6EnM6TY/VcF819MjAuQk=;
	b=XMrlfg0PGVXrYIhKNRHFMHdwbtSEARmBfPga85kQMkWvDRzAUam0mxzRf6PBtkSfGo
	Tz+Wjj4RRs1VdYIVpmy7UbW1zOHzpLBn4cvgcXGMAN4Y7DjStyseQgeLAph4mljW5UTP
	eaZSq0Mu0MEuQjcwGces4v9ASGCfejiTibXz2YQkEdNIOyOiH71MVodFbArOOpKS1Uty
	RXSF1R63kJXzXB7jse/0euvcwYjC52OwIhueWS5QgOM+qwyuEjarBf8Ha2clU71sxx8c
	xabPZ2086R1r+XLiJ4V17m4IgIdz+jIF2jkezcH8hQANZqWmH12FeTc0orHtVbyP3/Gg
	yAxQ==
X-Received: by 10.153.11.170 with SMTP id ej10mr1039832lad.24.1418149662689;
	Tue, 09 Dec 2014 10:27:42 -0800 (PST)
Received: from opensuse.site (ppp91-76-15-25.pppoe.mtu-net.ru. [91.76.15.25])
	by mx.google.com with ESMTPSA id w3sm40403law.36.2014.12.09.10.27.41
	for <multiple recipients>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 09 Dec 2014 10:27:41 -0800 (PST)
Date: Tue, 9 Dec 2014 21:27:40 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Barry Jackson <zen25000@zen.co.uk>
Subject: Re: Query about GRUB_ENABLE_CRYPTODISK
Message-ID: <20141209212740.4d1f3ded@opensuse.site>
In-Reply-To: <5486EC88.1010908@zen.co.uk>
References: <5486EC88.1010908@zen.co.uk>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.25; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22e
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Tue, 09 Dec 2014 18:27:52 -0000

=D0=92 Tue, 09 Dec 2014 12:35:20 +0000
Barry Jackson <zen25000@zen.co.uk> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> Hello,
> In Mageia it has been proposed that GRUB_ENABLE_CRYPTODISK=3Dy be made th=
e=20
> default setting in /etc/default/grub for all installations, whether they=
=20
> use encryption or not.

The discussion happens every now and then.

http://lists.gnu.org/archive/html/grub-devel/2013-12/msg00112.html

> The bug report is here:
>=20
> https://bugs.mageia.org/show_bug.cgi?id=3D14741
>=20
> I already had a useful reply on IRC from Jordan (copied in report) who=20
> suggested asking here as well in case this raises other issues.
>=20
> This is fairly urgent as we are in version freeze for the next release=20
> of the distro.
>=20
> Any comments would be appreciated.
>=20
> Barry
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


