Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TdHDX-0004Fl-UZ
	for mharc-grub-devel@gnu.org; Tue, 27 Nov 2012 04:12:35 -0500
Received: from eggs.gnu.org ([208.118.235.92]:53012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <crosvia@gmail.com>) id 1TdBw1-0005V4-Va
	for grub-devel@gnu.org; Mon, 26 Nov 2012 22:34:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <crosvia@gmail.com>) id 1TdBw0-0003oG-Ro
	for grub-devel@gnu.org; Mon, 26 Nov 2012 22:34:09 -0500
Received: from mail-vc0-f169.google.com ([209.85.220.169]:45763)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <crosvia@gmail.com>) id 1TdBw0-0003o1-Lc
	for grub-devel@gnu.org; Mon, 26 Nov 2012 22:34:08 -0500
Received: by mail-vc0-f169.google.com with SMTP id gb30so6313507vcb.0
	for <grub-devel@gnu.org>; Mon, 26 Nov 2012 19:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=58P0j1QJBmYvQswhDFT2BPF9KB+U1JHLZ82VZ3r3L1g=;
	b=RK5kppl0uaJLqEJoQ8eeSfFXzQRootkh89xDHTXnJSecbpMgsOcdF4VHpmJiGeITIB
	rL4hh6gFOb1jxb/0M20DEvQtCKZjzCXe4831YSAJnGQ8LfVxekBd8C5CDd2IeEq9LpHJ
	/PWCF72+IUs6DszT57xu2/W0cmG0veaXBZYQjigyg3F67Jp+fb/VpZZ8vvSuHPpeGLZJ
	7nejeSSZ4iAUJTfAr4T63zvDg+myC/zy+IXorlxV2htC4sFSW1U5kkR9VrtgVC0kAMSz
	KzI0/X1/jIg8BAY2A93CVo/AM6BFhEGK+1YiMeU+ALaE3I8fdUkLJhFHUoYuY8kTiefe
	HsZQ==
MIME-Version: 1.0
Received: by 10.58.243.166 with SMTP id wz6mr23193183vec.28.1353987247392;
	Mon, 26 Nov 2012 19:34:07 -0800 (PST)
Received: by 10.221.3.66 with HTTP; Mon, 26 Nov 2012 19:34:07 -0800 (PST)
Date: Tue, 27 Nov 2012 11:34:07 +0800
Message-ID: <CAKFMwHg_1AQ6ZHUXtCmyfaxyu1B0Qk0jfSBYLVWm=3=g6aj4Cg@mail.gmail.com>
Subject: (request) grub2 v1.97 how to debug and what is the real implement of
	b->allocate_pages.
From: cr os <crosvia@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=047d7b86f4b2e9482904cf71b8d7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.220.169
X-Mailman-Approved-At: Tue, 27 Nov 2012 04:12:34 -0500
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
X-List-Received-Date: Tue, 27 Nov 2012 03:34:11 -0000

--047d7b86f4b2e9482904cf71b8d7
Content-Type: text/plain; charset=ISO-8859-1

Dears,
I'm pulzzed with some problems when reading grub2 v1.97 source code. Could
you please help me?

Q1: About grub2 debug. Where does the grub2 log file(exist?) locate? Such
as grub_dprintf, grub_fatal, grub_error function calls. Grub2 is a
bootloader, it will load OS later, so the file system still not ready for
grub2 creating a log file at that time, does it? Then how to debug grub2?

Q2: About efi_call_4 function call. For an example, grub2 v1.97, in
grub2\kern\efi\mm.c  grub_efi_allocate_pages function:
efi_call_4 (b->allocate_pages, type, GRUB_EFI_LOADER_DATA, pages, &address);
I couldn't find the real function define of the pointer
"b->allocate_pages", what will be call after the efi_call_4(as below)
function been called?

Thanks! Wating for your kind feedback.

crosvia

--047d7b86f4b2e9482904cf71b8d7
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div>Dears,</div><div>I&#39;m pulzzed with some=A0problems when reading gru=
b2 v1.97 source code. Could you please help me?</div><div>=A0</div><div>Q1:=
 About grub2 debug. Where does the grub2 log file(exist?)=A0locate? Such as=
 grub_dprintf, grub_fatal, grub_error function calls. Grub2 is a bootloader=
, it will load OS later, so the file system still not ready for grub2 creat=
ing a log file at that time, does it? Then how to debug grub2?</div>

<div>=A0</div><div>Q2: About efi_call_4 function call. For an example, grub=
2 v1.97, in grub2\kern\efi\mm.c=A0 grub_efi_allocate_pages function:</div><=
div>efi_call_4 (b-&gt;allocate_pages, type, GRUB_EFI_LOADER_DATA, pages, &a=
mp;address);</div>

<div>I couldn&#39;t find the real function define of the pointer &quot;b-&g=
t;allocate_pages&quot;, what will be call after the efi_call_4(as below) fu=
nction been called?</div><div>=A0</div><div>Thanks! Wating for your kind fe=
edback.</div>

<div>=A0</div><div>crosvia</div>

--047d7b86f4b2e9482904cf71b8d7--

