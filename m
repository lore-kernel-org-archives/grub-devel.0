Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Whhlk-0006Do-Ls
	for mharc-grub-devel@gnu.org; Tue, 06 May 2014 11:59:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54792)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samjnaa@gmail.com>) id 1Whhlh-0006CK-PK
	for grub-devel@gnu.org; Tue, 06 May 2014 11:58:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samjnaa@gmail.com>) id 1Whhld-0002W8-3L
	for grub-devel@gnu.org; Tue, 06 May 2014 11:58:57 -0400
Received: from mail-qg0-x22f.google.com ([2607:f8b0:400d:c04::22f]:53219)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samjnaa@gmail.com>) id 1Whhlc-0002W4-VE
	for grub-devel@gnu.org; Tue, 06 May 2014 11:58:53 -0400
Received: by mail-qg0-f47.google.com with SMTP id j107so2545469qga.20
	for <grub-devel@gnu.org>; Tue, 06 May 2014 08:58:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=CJ0pNkTw9nb5DWxBn6ezrkRWsB/o3AUcsSvLSFBQQLI=;
	b=vj9JCLPqAGFISuvMOIvYmZMrpvfzbyfkjeojrgGut2pJEzzEvgN8BGD7TdPaXMKjzD
	ejle+nh/l5Am4EZmLfYWKRk1m3C08VeAdhQYYB0Dix+qtj3kefon9+nywvyF2QPiNiuU
	Y1V2CAtecWGgn7cx8MzaHFGZ6M47kLXa3zDlZHMlq8xAsfCSyqT4gZDjCkBVQ0dBD98Z
	G8DCYCDaXjiNAGs36J82zG5+XROhNwBAMOnDOH+isnPscdCqXIxJtq5C33HjyPgBrvu7
	LdUfaZedl18NEqPJnibJFjLIp8vJgIjwc8vIrn15IiAPb7R47XCP2zuOFVJYdebtNH7q
	H5ag==
X-Received: by 10.224.26.71 with SMTP id d7mr36464924qac.29.1399391932133;
	Tue, 06 May 2014 08:58:52 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.229.42.132 with HTTP; Tue, 6 May 2014 08:58:31 -0700 (PDT)
From: Shriramana Sharma <samjnaa@gmail.com>
Date: Tue, 6 May 2014 21:28:31 +0530
Message-ID: <CAH-HCWXyd2+FEU5rJm9pwrsYYO=ULsGt9=_Twa4Uqry6W9W5NQ@mail.gmail.com>
Subject: A few questions about GRUB 2
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::22f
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
X-List-Received-Date: Tue, 06 May 2014 15:58:58 -0000

Hello. I am asking this here since I intend to submit a patch for GRUB
(in the scripting and documentation, not the C code) and wanted to
clear up a few things before that.

1) What is the JPEG support status of GRUB?
https://help.ubuntu.com/community/Grub2/Displays says JPEGs should be
only 256 color. Is that true still?

2) For some JPEG images I get an error saying "too many huffman
tables" -- is this related to the above limitation? If not what is it
related to? (I am not knowledgeable about JPEG internals.)

With the GRUB 2 coming with Kubuntu Trusty, I observe that
menu_color_* only apply to the primary menu and not to the secondary
menu, where only color_* are applied.

3) Is this behaviour intentional? Calling it "menu_*" seems to
indicate that the colors should apply to menu entries in general. The
info page nodes on menu_color_* also refer to only menu entries in
general.

4) Is there a case *outside* the primary and any secondary menus (i.e.
in GRUB commandline or otherwise) where the color_highlight would be
meaningful?

Thanks.

--=20
Shriramana Sharma =E0=AE=B6=E0=AF=8D=E0=AE=B0=E0=AF=80=E0=AE=B0=E0=AE=AE=E0=
=AE=A3=E0=AE=B6=E0=AE=B0=E0=AF=8D=E0=AE=AE=E0=AE=BE =E0=A4=B6=E0=A5=8D=E0=
=A4=B0=E0=A5=80=E0=A4=B0=E0=A4=AE=E0=A4=A3=E0=A4=B6=E0=A4=B0=E0=A5=8D=E0=A4=
=AE=E0=A4=BE

