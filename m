Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TvAce-0005DA-KX
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2013 12:48:28 -0500
Received: from eggs.gnu.org ([208.118.235.92]:47163)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1TvAca-0005Bl-Mz
	for grub-devel@gnu.org; Tue, 15 Jan 2013 12:48:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1TvAcY-0007Gf-24
	for grub-devel@gnu.org; Tue, 15 Jan 2013 12:48:24 -0500
Received: from mail-vc0-f177.google.com ([209.85.220.177]:60350)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1TvAcX-0007GJ-Uo
	for grub-devel@gnu.org; Tue, 15 Jan 2013 12:48:22 -0500
Received: by mail-vc0-f177.google.com with SMTP id fo14so171586vcb.22
	for <grub-devel@gnu.org>; Tue, 15 Jan 2013 09:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=uSnrCsUmKkb3152gnRf9p54ckZnwKwo/YW0OPulSKx8=;
	b=vNiFNQE6cM9f9WmFeXhlkHBMYFOYDBbaEuHLsnum6G794JQ/Na1yqCVDDUy2o3uX0Q
	kxsqs+73u2R5ZYw9VcuDVHt+l+0HI20NE6r9vJOY3201ozxHREZthEMlfgXJure3apgy
	EWfcfxBlLFBNk2n+KpBPfA1fgcG9xfV+JOifxW/cqbOMTkjl1l0ew24fDxUEfODl2mD5
	XS3tpxre4t3gpd+9+rOUd1Cl+79LjpR5uYgfaPKimlNwQbFVdX2sCuC4ihKNGPOQuekg
	V99sfaanOGDtVji68XicJXkqOb6a3VnJRvYAUSeeqzUKU+h6i8BzwIychAPBbOzMkLKQ
	HWew==
MIME-Version: 1.0
Received: by 10.52.20.108 with SMTP id m12mr93021038vde.11.1358272100719; Tue,
	15 Jan 2013 09:48:20 -0800 (PST)
Received: by 10.52.24.140 with HTTP; Tue, 15 Jan 2013 09:48:20 -0800 (PST)
Date: Tue, 15 Jan 2013 18:48:20 +0100
Message-ID: <CAG=dCO0h9+4hej27PGG-2nVTNud11e5K4HE1p_x00LnbmMgjqg@mail.gmail.com>
Subject: Enabling DragonFly BSD disklabel64 read support
From: =?UTF-8?Q?Rados=C5=82aw_Szymczyszyn?= <lavrin@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.220.177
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
X-List-Received-Date: Tue, 15 Jan 2013 17:48:27 -0000

Hello everyone,

I'd like to extend GRUB to be able to read the DragonFly BSD's
disklabel64 format. On my way there, adding support for disklabel32 -
unreadable by GRUB now, but similar to Free/Open/NetBSD disklabel - is
an option, too.

I've already played with GRUB a bit, run its test suite and prepared
some disk images with MBR and FBSD disklabel, DFly disklabel and DFly
disklabel64. I've also extended the build system to build and link
with libgrubmods.a a new module placed in grub-core/partmap/dfly.c.
These changes aren't available anywhere on the net, yet.

One thing I've found lacking in the documentation is the grub-shell's
requirement for xorriso. It's nothing fancy, but the program is used
on a script line whose both outputs are redirected to /dev/null, so
finding out what's missing might not be that straightforward.

On, to my questions:
- Is there any up-to-date git mirror of GRUB available? Learning bzr
isn't a showstopper, but staying with the tool I know would be
preferable.
- The source code includes some grub_dprintf diagnostics, but neither
the tests nor running grub_shell shows any of this output. What's the
proper way of enabling these diagnostic messages?

Thanks in advance.

Regards,
Rados=C5=82aw Szymczyszyn

