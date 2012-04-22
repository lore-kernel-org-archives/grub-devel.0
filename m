Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SM6kI-00047X-PC
	for mharc-grub-devel@gnu.org; Sun, 22 Apr 2012 20:03:10 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39895)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <karthikkrishna2012@gmail.com>) id 1SM1qg-0005ie-HG
	for grub-devel@gnu.org; Sun, 22 Apr 2012 14:49:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <karthikkrishna2012@gmail.com>) id 1SM1qe-00043v-KD
	for grub-devel@gnu.org; Sun, 22 Apr 2012 14:49:26 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:37650)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <karthikkrishna2012@gmail.com>) id 1SM1qe-00043k-CF
	for grub-devel@gnu.org; Sun, 22 Apr 2012 14:49:24 -0400
Received: by iajr24 with SMTP id r24so19507565iaj.0
	for <grub-devel@gnu.org>; Sun, 22 Apr 2012 11:49:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=KCjpoSwaHbAL29kKWtA/MH4aY/dNIp1s7DShZfUOI8E=;
	b=ZMyQE0Difg1H/5TlIdBfM1PGz4fFdVtjGX6J8jXzMEYp8GFOLLveT0HBDSv7C4xnX2
	lnyJfmzXnZ+NnmRVXNhrSftMl5yjVorPTG1vD4YJKjVWa7gjSjh0F2OHXfu3p9WfAc0C
	77XsdaF5++9Rxa2Bps9znuKWA3eyqVlOSngclvjlBuJXS8wotKxHmxDJa1OVW13Mndju
	VLwZjKOmY55g/K/zCO3yaT6hlKpbZgr4Obe9vH6Q12Ak0b797Ajo3caSPCJMHfBQ1B4B
	3GEagcQQEjmBgeKhNjooYRkwiFqn0vLup3OzedfRsddZcH4QFvQ+iD8jnwD95pARRewR
	wAzg==
Received: by 10.50.157.164 with SMTP id wn4mr4439014igb.2.1335120561579; Sun,
	22 Apr 2012 11:49:21 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.231.138.74 with HTTP; Sun, 22 Apr 2012 11:49:01 -0700 (PDT)
From: Karthik Krishna <karthikkrishna2012@gmail.com>
Date: Mon, 23 Apr 2012 00:19:01 +0530
Message-ID: <CAAHgbjqi-e2yKwu9UnarWi1rEnU4LXC7nkDgoghRjuWO8gB1oA@mail.gmail.com>
Subject: Some suggestions for improvements in GRUB
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=e89a8f235a27ce283204be48fa49
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.210.169
X-Mailman-Approved-At: Sun, 22 Apr 2012 20:03:07 -0400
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
X-List-Received-Date: Sun, 22 Apr 2012 18:49:28 -0000

--e89a8f235a27ce283204be48fa49
Content-Type: text/plain; charset=ISO-8859-1

Hi there,

I am an engineering student from India. I have been using Linux Distros for
some time. With its varied uses i have come to like GRUB very much. But i
wish to say that there are certain things that are not user friendly and
needs a bit of change.

First of all, if a drive is deleted or edited using any partition manager,
GRUB does not know anything about it. And so in the ensuing part of
booting, it shows a boot error. i have been seeing this as my friends keep
coming to me to "FIX" their boot. The problem lies in GRUB's steep learning
curve in the  fixing department. when the grub error screen comes up, one
has to come up with a plan to go to the internet and see the required grub
error codes and relevant data to fix it. Thereby restoring grubs working.
But the thing is you need an another PC/laptop with a working internet to
see the codes or relevant data. i have been doing this for some time. i see
that people who wish to use Linux have a hard time using it fully,
especially when it comes to its boot-loader.

The onset of boot-loader problems really bogs down the motivation to move
forward.

So I wish to develop GRUB a bit so that it may be easy to use even in the
case of error handling. I just dont know where to start. I know assembly, a
bit of c and c++. I have heard of nasm and used gcc. So how do i develop
it? I wanted to make a code that automatically detects partitions and
checks it with a library of partitions to see if it has been changed or
not. So that way the user is given the freedom of not doing anything rather
letting GRUB doing the work for the user. i can develop the code using a
simple algorithm. i want to make grub more smarter when it comes to
handling errors and freeing the user.

Karthik Krishna

--e89a8f235a27ce283204be48fa49
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi there,<br><br>I am an engineering student from India. I have been using =
Linux Distros for some time. With its varied uses i have come to like GRUB =
very much. But i wish to say that there are certain things that are not use=
r friendly and needs a bit of change.<br>

<br>First of all, if a drive is deleted or edited using any partition manag=
er, GRUB does not know anything about it. And so in the ensuing part of boo=
ting, it shows a boot error. i have been seeing this as my friends keep com=
ing to me to &quot;FIX&quot; their boot. The problem lies in GRUB&#39;s ste=
ep learning curve in the=A0 fixing department. when the grub error screen c=
omes up, one has to come up with a plan to go to the internet and see the r=
equired grub error codes and relevant data to fix it. Thereby restoring gru=
bs working.=A0 But the thing is you need an another PC/laptop with a workin=
g internet to see the codes or relevant data. i have been doing this for so=
me time. i see that people who wish to use Linux have a hard time using it =
fully, especially when it comes to its boot-loader.<br>

<br>The onset of boot-loader problems really bogs down the motivation to mo=
ve forward.<br><br>So I wish to develop GRUB a bit so that it may be easy t=
o use even in the case of error handling. I just dont know where to start. =
I know assembly, a bit of c and c++. I have heard of nasm and used gcc. So =
how do i develop it? I wanted to make a code that automatically detects par=
titions and checks it with a library of partitions to see if it has been ch=
anged or not. So that way the user is given the freedom of not doing anythi=
ng rather letting GRUB doing the work for the user. i can develop the code =
using a simple algorithm. i want to make grub more smarter when it comes to=
 handling errors and freeing the user.<br>

<br clear=3D"all">Karthik Krishna <br><br>

--e89a8f235a27ce283204be48fa49--

