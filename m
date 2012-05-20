Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SW9Ou-0004sE-P5
	for mharc-grub-devel@gnu.org; Sun, 20 May 2012 12:54:36 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42032)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <raziebe@gmail.com>) id 1SW7XR-0003Tu-7u
	for grub-devel@gnu.org; Sun, 20 May 2012 10:55:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <raziebe@gmail.com>) id 1SW7XP-0000lk-Cv
	for grub-devel@gnu.org; Sun, 20 May 2012 10:55:16 -0400
Received: from mail-ee0-f41.google.com ([74.125.83.41]:45817)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <raziebe@gmail.com>) id 1SW7XP-0000lI-2F
	for grub-devel@gnu.org; Sun, 20 May 2012 10:55:15 -0400
Received: by eekb47 with SMTP id b47so1200835eek.0
	for <grub-devel@gnu.org>; Sun, 20 May 2012 07:55:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=RH6CeoLRgHhzXqbnKNT16mQlEqlQTN5uFgWT2X/Ohk8=;
	b=zTJxsyMF0YWdAW+esTM1hrYL+3PwLM0NB11SmfVnwn5qsx2dj3VyiTYPM6C40hIPdJ
	hhm0BkUxFNxQFqQA+f1c3sX4JwgbsDTQECl93+LCZ7Yn8gemTLzHbC5wvkOwMzVl+cnL
	/bKQt7BNpRji984okdGsFG4/1nykt/NFY95/bx6S01LYnOZgjHxZkTd2YrPNHFYEMne3
	NXsBEv3YxrKqMUUjTvfTguMbaZx5D005oOLG6HDismL4GcTae7E0EKoIjEHQ1uUMYyy4
	mUGgyxaPzAl7RqMlQqt1u+4+Zp5MbXtJAO8W2J3AO60nliyCWTIJzgBQmTxCVACqeqw6
	xMjg==
Received: by 10.14.45.3 with SMTP id o3mr3235696eeb.24.1337525712384; Sun, 20
	May 2012 07:55:12 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.14.220.72 with HTTP; Sun, 20 May 2012 07:54:52 -0700 (PDT)
From: Raz <raziebe@gmail.com>
Date: Sun, 20 May 2012 17:54:52 +0300
Message-ID: <CAPB=Z-oostzWmX10kS24cNMZttrzODYiF4hGjLfr2jcvWm1GdA@mail.gmail.com>
Subject: accessing card memory from grub
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=90e6ba5bbaeff6f33b04c078f840
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.83.41
X-Mailman-Approved-At: Sun, 20 May 2012 12:54:36 -0400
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
X-List-Received-Date: Sun, 20 May 2012 14:55:18 -0000

--90e6ba5bbaeff6f33b04c078f840
Content-Type: text/plain; charset=ISO-8859-1

Hello

I have a device that has a dip switch. This dip switch controlls
the way the computer boots ( Intel processor );
I need to read the dip switch setting from grub.
I assume that grub use physical memory mappings and not virtual addressing
is done.
So, Question:
Given the fact that I know what is this memory location , how can i access
it from grub ?

thank you

--90e6ba5bbaeff6f33b04c078f840
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello<br><br>I have a device that has a dip switch. This d=
ip switch controlls<br>the way the computer boots ( Intel processor );<br>I=
 need to read the dip switch setting from grub. <br>I assume that grub use =
physical memory mappings and not virtual addressing is done.<br>

So, Question:<br>Given the fact that I know what is this memory location , =
how can i access it from grub ?<br><br>thank you<br>=A0=A0 <br></div>

--90e6ba5bbaeff6f33b04c078f840--

