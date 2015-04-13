Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yhhdz-0007xB-53
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2015 12:55:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33270)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yhhdw-0007wC-OC
	for grub-devel@gnu.org; Mon, 13 Apr 2015 12:55:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yhhdr-0000UD-LY
	for grub-devel@gnu.org; Mon, 13 Apr 2015 12:55:28 -0400
Received: from mail-lb0-x231.google.com ([2a00:1450:4010:c04::231]:36089)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yhhdr-0000Tb-DO
	for grub-devel@gnu.org; Mon, 13 Apr 2015 12:55:23 -0400
Received: by lbbqq2 with SMTP id qq2so64224948lbb.3
	for <grub-devel@gnu.org>; Mon, 13 Apr 2015 09:55:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=MJRGnj/dUfcGebrHeUFfchwUOh/mBp5/d13fKWJN8mY=;
	b=of2IDAXK64uKNxH3tHy43i/uJVoT1z96l7LVQuwCHdjAW/cnRWqyRQx9P7m6/QozqL
	ygZ4rPtamzTmaTowBbViOezy//rhbWK5bqX/NYx/RQofP+4E4aqCcOnvvRQMppmWI9Vo
	b89fOzlrFZOMa3ZD09hWyXVoLtPAJhFfGUZJtWDCQ+wahOgEXoY2e/nzGHeX9LaDlthL
	I6EQV2+++BEo/OXbRsu3ygiQBkpVXJhqjAEDo0+wh52L38aRn7FtsFm0W+jwjMFQryr4
	L1QL+BHo9pOrMcTukOdaUpb5RXB7Qohh2mdR5JaY5eqB94abySkEBxC23ZbWCUBYUpyo
	Ti7Q==
X-Received: by 10.152.116.11 with SMTP id js11mr14209093lab.106.1428944122300; 
	Mon, 13 Apr 2015 09:55:22 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	kb5sm1790069lbc.16.2015.04.13.09.55.20
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 13 Apr 2015 09:55:21 -0700 (PDT)
Date: Mon, 13 Apr 2015 19:55:18 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Toomas Soome <tsoome@me.com>
Subject: Re: [PATCH] grub-core/osdep/unix/geroot.c needs to include mkdev.h
Message-ID: <20150413195518.4a012c0a@opensuse.site>
In-Reply-To: <FCD316B8-FEB5-4DFD-9200-B2C47F1636DD@me.com>
References: <FCD316B8-FEB5-4DFD-9200-B2C47F1636DD@me.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::231
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 13 Apr 2015 16:55:29 -0000

=D0=92 Mon, 13 Apr 2015 13:37:52 +0300
Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

>=20
> hi!
>=20
> Pushing some fixes for problems I have found while building grub2 in illu=
mos based system.=20
>=20
> Solaris (like) systems need to include sys/mkdev.h for makedev() function=
 in grub-core/osdep/unix/getroot.c (fix for compiler warning).
>=20
> diff attached.
>=20
> rgds,
> toomas
>=20
>=20

yes, that's probably the most simple fix. Thanks!

