Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NN8bM-0000Mu-I4
	for mharc-grub-devel@gnu.org; Tue, 22 Dec 2009 12:32:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NN8bL-0000ME-1L
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:32:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NN8bG-0000LJ-NZ
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:32:50 -0500
Received: from [199.232.76.173] (port=43172 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NN8bG-0000LG-IJ
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:32:46 -0500
Received: from moutng.kundenserver.de ([212.227.17.9]:65332)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NN8bF-0000zf-Br
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:32:46 -0500
Received: from [85.180.10.23] (e180010023.adsl.alicedsl.de [85.180.10.23])
	by mrelayeu.kundenserver.de (node=mrbap2) with ESMTP (Nemesis)
	id 0M9N4I-1NIEVO0WRa-00Ctju; Tue, 22 Dec 2009 18:32:44 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4B30FCCA.1000304@labri.fr>
References: <d019d53c0912220809o18495db4paef3c035f334503f@mail.gmail.com>
	<d019d53c0912220828o7c61fd1boe67982efb494837c@mail.gmail.com>
	<4B30FCCA.1000304@labri.fr>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 22 Dec 2009 18:32:43 +0100
Message-ID: <1261503163.3138.14.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.29.3.2 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1/NtT1LlskiYM+1CG7EQDDmmDUGfUC3Veh2U8a
	q/76808k81xAFxHsNB84qCjnpgH0GpaD+XMZ7oqsw59RBMsza0
	Xu49ra0WmNiBw53WQYSgHYyyvG8gK4c
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Fix for grub_assert_fail undefined on NetBSD and other platforms
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Dec 2009 17:32:51 -0000

Am Dienstag, den 22.12.2009, 18:07 +0100 schrieb Gr=C3=A9goire Sutre:
> This is on NetBSD 5.0 with gcc 4.1.3 (the default).=20
> If I use gcc 4.4 instead, then I do not get any warning.=20

It looks like gcc 4.3 introduced the error attribute.
But this isn't documented at the gcc.gnu.org/gcc-4.X/changes.html pages.
Only the gcc-4.3 manual avaible there explains it but not the gcc-4.2
one.
--=20
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



