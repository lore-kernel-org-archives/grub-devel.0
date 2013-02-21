Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U8eC6-00008f-Ji
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2013 17:00:46 -0500
Received: from eggs.gnu.org ([208.118.235.92]:33899)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U8eBz-00007W-P8
	for grub-devel@gnu.org; Thu, 21 Feb 2013 17:00:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U8eBj-00060W-B5
	for grub-devel@gnu.org; Thu, 21 Feb 2013 17:00:39 -0500
Received: from mail-oa0-f54.google.com ([209.85.219.54]:33268)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U8eBj-0005x8-5n
	for grub-devel@gnu.org; Thu, 21 Feb 2013 17:00:23 -0500
Received: by mail-oa0-f54.google.com with SMTP id n12so13085oag.13
	for <grub-devel@gnu.org>; Thu, 21 Feb 2013 14:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	bh=afNvp9F9hoisfwYBWnFVye25yaHXiW9tweNJuOwrews=;
	b=ZPwgDeH2MCIZ2XVLlPQduynkito2pkEbHmV3KFX7DNk1aU6nD5wO5w0TTJGU13tpA9
	2xb4te/BDibepFyVVSKaWrrkKvZxfpIU70/+FwwHIm36FWgES//6LT1tRDbvU2dLo2Q6
	qltZvlok4Pa+dc+u6vrIeTw9xE+Zvq7kypmozx1z1PC+H+B4JJzV31TFQwkcUtdbBQ+L
	zaRzwQPbv6MNyzh07fz8od6Qt1i5DHHMs1ueS1mUsa5CBhrcYrwDhjstHl5dz2b0qUAk
	YJoyiojgea7MyU0gBgFGN04sX6NewrS89OZBGzqYp0FMzy0emS/btoYoV3JMjJojkqVW
	HPMw==
X-Received: by 10.182.17.70 with SMTP id m6mr11397757obd.39.1361484018563;
	Thu, 21 Feb 2013 14:00:18 -0800 (PST)
MIME-Version: 1.0
Sender: djringjr@gmail.com
Received: by 10.76.171.202 with HTTP; Thu, 21 Feb 2013 13:59:38 -0800 (PST)
In-Reply-To: <CADO5Rbh_-CkZCco-iC3XFE-xGVbA30HUrU-pJuvY6zLfhCLdsA@mail.gmail.com>
References: <CADO5Rbh-=WhzRaJ3kX8KPNcoOwQDnWQ-9vUykOPYPYmRn9b55w@mail.gmail.com>
	<7BA83AD3-3A95-48E9-A48D-32A2EA555D7C@colorremedies.com>
	<5110B696.6040705@gmail.com>
	<CADO5Rbhi5Z80MeDv5X58f8r1VBqG9pGr1PnZMMaCw6wZ=g4KpQ@mail.gmail.com>
	<CADO5Rbi_0sC33nSfohfFFALRVHPoftPmNx7FAbtWmSwoxiYoUw@mail.gmail.com>
	<CADO5RbjxQpxaJStfYva47UP3RFWvS0+V-P-T7GzWscgfT4RRUw@mail.gmail.com>
	<5112DCBA.2070003@catcity.dyndns.org>
	<CADO5Rbh_-CkZCco-iC3XFE-xGVbA30HUrU-pJuvY6zLfhCLdsA@mail.gmail.com>
From: "D.J.J. Ring, Jr." <n1ea@arrl.net>
Date: Thu, 21 Feb 2013 16:59:38 -0500
X-Google-Sender-Auth: QcgPMvJUukxBlSsL7q4uwVVq6zY
Message-ID: <CADO5Rbhh27+AzN3ZdPeokPWHfwRO179n7LpytYz7rgAgfd-CiA@mail.gmail.com>
Subject: Re: Console Resolution with GRUB2
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d044473ef4b44de04d6433399
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.219.54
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
X-List-Received-Date: Thu, 21 Feb 2013 22:00:45 -0000

--f46d044473ef4b44de04d6433399
Content-Type: text/plain; charset=UTF-8

Hello Peter and the rest of the group.

I appreciate Peter's efforts to help.

However, nothing so far works as needed.

With the old grub users who needed larger size characters simply added a
vga= line to the boot code.  It was simple.

Now it seems to be very complex.

In fact all the answers I can find on the various newsgroups no longer
work.  Also there is no one answer, but many answers, and then there are
comments like "this no longer works".
font
Would someone make it so that users can make large fonts in the console?
There are those of us who are nearly blind but still like to see the
characters on the screen.  We are comfortable using 640 x 480 configuration.

Completely blind people of course have no need to change the font size.  I
understand and have changed the font size in the grub menu, but unless I
can keep that resolution in the console, it is not what I want and need.

If I could keep that character size in console while running the screen at
high resolution it would be perfect.

However, the problem still remains:  It is very difficult to do for a new
user who wishes to use a console only system as many blind users wish to.

I am disappointed that I cannot find an answer to this question, if there
is a better place to ask, I would be most happy to know of it, and I will
ask there.

Thank you for your work.

David
One of the www.vinuxproject.org team

--f46d044473ef4b44de04d6433399
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello Peter and the rest of the group.<div><br></div><div>I appreciate Pete=
r&#39;s efforts to help.</div><div><br></div><div>However, nothing so far w=
orks as needed.</div><div><br></div><div>With the old grub users who needed=
 larger size characters simply added a vga=3D line to the boot code. =C2=A0=
It was simple.</div>


<div><br></div><div>Now it seems to be very complex.</div><div><br></div><d=
iv>In fact all the answers I can find on the various newsgroups no longer w=
ork.=C2=A0 Also there is no one answer, but many answers, and then there ar=
e comments like &quot;this no longer works&quot;.<br>

font<br>Would someone make it so that users can make large fonts in the con=
sole?=C2=A0 There are those of us who are nearly blind but still like to se=
e the characters on the screen.=C2=A0 We are comfortable using 640 x 480 co=
nfiguration.<br>

<br>Completely blind people of course have no need to change the font size.=
=C2=A0 I understand and have changed the font size in the grub menu, but un=
less I can keep that resolution in the console, it is not what I want and n=
eed.<br>

<br>If I could keep that character size in console while running the screen=
 at high resolution it would be perfect.<br><br>However, the problem still =
remains:=C2=A0 It is very difficult to do for a new user who wishes to use =
a console only system as many blind users wish to.<br>

<br>I am disappointed that I cannot find an answer to this question, if the=
re is a better place to ask, I would be most happy to know of it, and I wil=
l ask there.<br><br>Thank you for your work.<br><br>David<br>One of the <a =
href=3D"http://www.vinuxproject.org">www.vinuxproject.org</a> team<br>

<br></div>

--f46d044473ef4b44de04d6433399--

