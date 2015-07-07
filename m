Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZCZUk-0000zG-Hp
	for mharc-grub-devel@gnu.org; Tue, 07 Jul 2015 16:29:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56682)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <luccons@gmail.com>) id 1ZCWTU-0000TC-NU
	for grub-devel@gnu.org; Tue, 07 Jul 2015 13:16:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <luccons@gmail.com>) id 1ZCWTT-0005hc-UG
	for grub-devel@gnu.org; Tue, 07 Jul 2015 13:16:04 -0400
Received: from mail-ig0-x22f.google.com ([2607:f8b0:4001:c05::22f]:37200)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <luccons@gmail.com>) id 1ZCWTT-0005h4-GH
	for grub-devel@gnu.org; Tue, 07 Jul 2015 13:16:03 -0400
Received: by igau2 with SMTP id u2so42149684iga.0
	for <grub-devel@gnu.org>; Tue, 07 Jul 2015 10:16:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=aBOYkqjYLkYL2ubhs1kI2huiIra5Qje8bfm1/9SHmMU=;
	b=zxYp9RxdZBItGwD7VsruCd2R5/NDMwbA5sRCeJX3WK/ME6Du7UlADkPAKbuYxcSwTJ
	yDpRh0NWYlMJH2Fj7ZEvwSS7mBYB4L4c8eCgA4ZKpcdFBlKDH9O5xFDMjLDYzH8hVsMZ
	CwNn1ahUBEj516Kf8nPi7mS40fkqbyk5yPXEATfgLJ7KD189G8kHKEPt9Ox+fQS+3Cbv
	GLQzeSSTXoH4y8zXcQ2513Ab5kPAmEN3xv1o7J7+vpH2SDbabWDGNwQkI9Wy0/0yuWW6
	DHusmnWtgKlCjBFw+NCxd0dvzp7eN0jzm/ORYf993Us8jegZeA+RE5EGVkqHb3rI0nKR
	tmEg==
MIME-Version: 1.0
X-Received: by 10.107.26.203 with SMTP id a194mr8078423ioa.62.1436289362143;
	Tue, 07 Jul 2015 10:16:02 -0700 (PDT)
Received: by 10.107.134.91 with HTTP; Tue, 7 Jul 2015 10:16:02 -0700 (PDT)
Date: Tue, 7 Jul 2015 19:16:02 +0200
Message-ID: <CAKauJMr3Q7Fc0EVqEcngf12UVKPKce3nLeJ=1UX8HQ=VfskXEg@mail.gmail.com>
Subject: how-to build ethernet drivers
From: Francesco Lucconi <luccons@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a113fd44839b15a051a4c2d8c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c05::22f
X-Mailman-Approved-At: Tue, 07 Jul 2015 16:29:33 -0400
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
X-List-Received-Date: Tue, 07 Jul 2015 17:16:08 -0000

--001a113fd44839b15a051a4c2d8c
Content-Type: text/plain; charset=UTF-8

Hi guys,
I'm working with grub bootloader (version 2.00) for target i386-pc and I
can compile and install it without any errors.
Now I want to enable ethernet drivers within grub but I haven't found yet
the configure options that I need for the activation. Furtermore using the
command "net_ls_cards" the grub shows me nothing.
Can you give me any tips to solve that?

Regards,
Francesco

--001a113fd44839b15a051a4c2d8c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div><div><div>Hi guys,<br></div>I&#39;m working=
 with grub bootloader (version 2.00) for target i386-pc and I can compile a=
nd install it without any errors.<br></div>Now I want to enable ethernet dr=
ivers within grub but I haven&#39;t found yet the configure options that I =
need for the activation. Furtermore using the command &quot;net_ls_cards&qu=
ot; the grub shows me nothing.<br></div>Can you give me any tips to solve t=
hat?<br><br></div>Regards,<br></div>Francesco<br></div>

--001a113fd44839b15a051a4c2d8c--

