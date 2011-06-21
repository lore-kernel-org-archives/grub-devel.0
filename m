Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QZk9o-0000Cu-0a
	for mharc-grub-devel@gnu.org; Thu, 23 Jun 2011 09:41:20 -0400
Received: from eggs.gnu.org ([140.186.70.92]:36369)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1QZ6DK-0006YS-6G
	for grub-devel@gnu.org; Tue, 21 Jun 2011 15:02:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1QZ6DI-0004Ii-74
	for grub-devel@gnu.org; Tue, 21 Jun 2011 15:02:17 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:59425)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1QZ6DH-0004ID-Q3
	for grub-devel@gnu.org; Tue, 21 Jun 2011 15:02:15 -0400
Received: by iwn8 with SMTP id 8so82544iwn.0
	for <grub-devel@gnu.org>; Tue, 21 Jun 2011 12:02:14 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.231.62.200 with SMTP id y8mr6329175ibh.89.1308682934137; Tue,
	21 Jun 2011 12:02:14 -0700 (PDT)
Sender: schauba@g.clemson.edu
Received: by 10.231.36.75 with HTTP; Tue, 21 Jun 2011 12:02:14 -0700 (PDT)
Date: Tue, 21 Jun 2011 15:02:14 -0400
X-Google-Sender-Auth: r7NU2u5pFuoKAIEsN3Abk29cfIE
Message-ID: <BANLkTi=Pz2DNDYPze_Zgjwz3bqNNzGi=_g@mail.gmail.com>
Subject: Mounting a virtual hard-disk and booting from it
From: Swapnesh Chaubal <schauba@clemson.edu>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd4b40e69b22f04a63d7d1e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
X-Mailman-Approved-At: Thu, 23 Jun 2011 09:41:18 -0400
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
X-List-Received-Date: Tue, 21 Jun 2011 19:02:21 -0000

--000e0cd4b40e69b22f04a63d7d1e
Content-Type: text/plain; charset=ISO-8859-1

Hey folks,

I use a script from VMWare to read a virtual hard-disk and then mount it to
a drive in Linux. How can I boot from this mounted drive using grub (I need
to mount the drive before booting to any OS). I could have all the mounting
stuff written in a python/bash script. However, is there a way to run that
script from GRUB or a GRUB module?

Thanks,
Swapnesh

--000e0cd4b40e69b22f04a63d7d1e
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hey folks,<br><br>I use a script from VMWare to read a virtual hard-disk an=
d then mount it to a drive in Linux. How can I boot from this mounted drive=
 using grub (I need to mount the drive before booting to any OS). I could h=
ave all the mounting stuff written in a python/bash script. However, is the=
re a way to run that script from GRUB or a GRUB module?<br>
<br>Thanks,<br>Swapnesh <br>

--000e0cd4b40e69b22f04a63d7d1e--

