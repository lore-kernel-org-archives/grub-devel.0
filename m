Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YNfgf-0002Gq-JB
	for mharc-grub-devel@gnu.org; Tue, 17 Feb 2015 05:47:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40858)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <n.movahedi67@gmail.com>) id 1YNfge-0002GR-1b
	for grub-devel@gnu.org; Tue, 17 Feb 2015 05:47:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <n.movahedi67@gmail.com>) id 1YNfgX-0004c5-KT
	for grub-devel@gnu.org; Tue, 17 Feb 2015 05:47:27 -0500
Received: from mail-la0-f49.google.com ([209.85.215.49]:45761)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <n.movahedi67@gmail.com>) id 1YNfgX-0004bu-D0
	for grub-devel@gnu.org; Tue, 17 Feb 2015 05:47:21 -0500
Received: by labge10 with SMTP id ge10so34839686lab.12
	for <grub-devel@gnu.org>; Tue, 17 Feb 2015 02:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=7MVpsb71xA4iks9CkiUQjBlwRJB6TPUy2hyUWDu0Dmw=;
	b=vtFxC/avXeRe4BiiwkcvKdsEMpq54MLdzSjaMy9uuylNa92cXcMSjiPHxtZtkrI4g6
	0CQjM4nn3kw7gmDCAvAISrnxtw9+u2z+4Jo8Cdwco9GMkqmBUK6xMHNH9Fux9dNnqV4h
	ZHi66FXZ1EaypIccZURb4vq0GfVc3ZbmwvJa+ZBUR7XAvtt7tSiLIhK4CDS77+1jvcjS
	E1gJxkZ7GU5xNI78Z3r7gkReTReUWhyVcZft4jscSbbS/pIAaDfOG0oNrh/UT5HzIXfK
	vdqqyzVjSJJ3SBS8i0O+P1kNcC6SBYUeqs6N4UYRkV8LhQHI80+mSaSbL5w0dQT47/tm
	uyUw==
MIME-Version: 1.0
X-Received: by 10.152.234.43 with SMTP id ub11mr17749254lac.42.1424170040653; 
	Tue, 17 Feb 2015 02:47:20 -0800 (PST)
Received: by 10.112.155.8 with HTTP; Tue, 17 Feb 2015 02:47:20 -0800 (PST)
In-Reply-To: <CAA91j0UH74DtpCzaK5ruKHo9knKM_8Dr7ZEavYC5mhNH8kCfhw@mail.gmail.com>
References: <CAECFOThbwH4W2jx+RJ6KNt7ZBStKYD3WZ9+-5SqPLyw4iFibRQ@mail.gmail.com>
	<CAA91j0UH74DtpCzaK5ruKHo9knKM_8Dr7ZEavYC5mhNH8kCfhw@mail.gmail.com>
Date: Tue, 17 Feb 2015 14:17:20 +0330
Message-ID: <CAECFOTh2joVVh9MOM7Bp1xjNW5RuM8XoZhz7W=FiKYNF2Xoycg@mail.gmail.com>
Subject: Re: How to hook bios function?!
From: Navid Movahedi <n.movahedi67@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11341fb85f7953050f466d8d
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.49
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
X-List-Received-Date: Tue, 17 Feb 2015 10:47:28 -0000

--001a11341fb85f7953050f466d8d
Content-Type: text/plain; charset=UTF-8

Thanks Andrei

I have systems with windows partition encrypted and i want to patch grub2
to boot windows from this partition. as you know in order to boot windows,
bootmgr and winload use int 0x13 to load windows kernel from disk, so i
need to hook interrupt 0x13 to decrypt disk on the fly.

Another question: After the bios hooking is done i need to do this process
for UEFI, Does grub2 support UEFI disk routines hooking? and How?

--001a11341fb85f7953050f466d8d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks Andrei<div><br><div>I have systems with windows par=
tition encrypted and i want to patch grub2 to boot windows from this partit=
ion. as you know in order to boot windows, bootmgr and winload use int 0x13=
 to load windows kernel from disk, so i need to hook interrupt 0x13 to decr=
ypt disk on the fly.=C2=A0</div><div><br></div><div>Another question: After=
 the bios hooking is done i need to do this process for UEFI, Does grub2 su=
pport UEFI disk routines hooking? and How?=C2=A0</div></div></div>

--001a11341fb85f7953050f466d8d--

