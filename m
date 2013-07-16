Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Uz07Y-0005o2-05
	for mharc-grub-devel@gnu.org; Tue, 16 Jul 2013 03:56:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42670)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1Uz07V-0005nt-V2
	for grub-devel@gnu.org; Tue, 16 Jul 2013 03:56:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1Uz07U-0000wz-P9
	for grub-devel@gnu.org; Tue, 16 Jul 2013 03:56:25 -0400
Received: from collab.rosalab.ru ([195.19.76.181]:34873)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1Uz07U-0000vk-Hd
	for grub-devel@gnu.org; Tue, 16 Jul 2013 03:56:24 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id EDC3029C23A;
	Tue, 16 Jul 2013 11:56:22 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id p-05pHNZO4DH; Tue, 16 Jul 2013 11:56:22 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [217.199.216.178])
	by collab.rosalab.ru (Postfix) with ESMTPSA id 369FA29C234;
	Tue, 16 Jul 2013 11:56:22 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org
Subject: Re: [PATCH] [3/?] grub-core/gfxmenu/gui_list.c - some code cleaning
Date: Tue, 16 Jul 2013 11:56:21 +0400
Message-ID: <19630202.OHDlV7RLlE@icedphoenix>
User-Agent: KMail/4.10.2 (Linux/3.8.0-19-generic; KDE/4.10.2; x86_64; ; )
In-Reply-To: <51E416C2.50902@gmail.com>
References: <8981891.3POqYUAcJJ@icedphoenix> <51E416C2.50902@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 195.19.76.181
Cc: Vladimir =?utf-8?B?J8+GLWNvZGVyL3BoY29kZXIn?= Serbinenko
	<phcoder@gmail.com>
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
X-List-Received-Date: Tue, 16 Jul 2013 07:56:27 -0000

Like that? :)

2013-07-16  Vladimir Testov <vladimir.testov@rosalab.ru>

=09* grub-core/gfxmenu/gui_list.c: Code cleaning. Create colors only
=09once. Define selected_item_font and selected_item_color so these
=09values won't be recount multiple times on each redrawing.

On Monday, July 15, 2013 05:35:30 PM Vladimir '=CF=86-coder/phcoder' Se=
rbinenko=20
wrote:
> On 15.07.2013 15:31, Vladimir Testov wrote:
> > First. The structure should be changed a little to apply the 4th pa=
tch and
> > some of the following patches.
> > Second. After applying the patch GRUB won't count some values durin=
g every
> > redrawing of the boot menu.
> > Third. For me, source code became a little more human-readable.
>=20
> Attach Changelog entries.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
--=20
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru

