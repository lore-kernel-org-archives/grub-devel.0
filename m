Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PL7h2-0008Qt-T4
	for mharc-grub-devel@gnu.org; Wed, 24 Nov 2010 00:14:56 -0500
Received: from [140.186.70.92] (port=39455 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PL7h0-0008Pc-LH
	for grub-devel@gnu.org; Wed, 24 Nov 2010 00:14:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PL7gz-0004sr-Lm
	for grub-devel@gnu.org; Wed, 24 Nov 2010 00:14:54 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:63037)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PL7gz-0004sQ-Hc
	for grub-devel@gnu.org; Wed, 24 Nov 2010 00:14:53 -0500
Received: by wwi17 with SMTP id 17so2094246wwi.30
	for <grub-devel@gnu.org>; Tue, 23 Nov 2010 21:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=WG4xDQ4HsAybLn3NXEAjkvNhWCkdxjbQ3jmO2SqaH3o=;
	b=HYnUIGv491OJoj+GwgDgkFRs8twHe0ic5DaY0ROmzFb6FKMCyjiOYgDCqF3Cx+iwYL
	jsCgSwi4rSmhR3Xcjcs3iKpt21PXWp+3pTRo0aZKDq8MZF7V0vztcLHW0C4JB2Ya6T+Y
	IxBD6KkNLwCZLz7hgBZN8F3QQak8LpmUhT4us=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=xkAPV+HY7c+UewnhRxEXlNShRw/0a2I6/N5VkTrFObV3LxTPA+OiZZwSymVZ8mcXi5
	ItPTHuNpR/ZZ6AT6pgtr6bXjfmTIsPpRAEd24vHbHkoJFENjLWlvsi/IcUbJUuWwnAPI
	bnUFyFm3K6dSRs0Ld54rnTfB6P0lX0YBFeryI=
Received: by 10.216.191.210 with SMTP id g60mr7637572wen.5.1290575691735; Tue,
	23 Nov 2010 21:14:51 -0800 (PST)
MIME-Version: 1.0
Received: by 10.216.178.78 with HTTP; Tue, 23 Nov 2010 21:14:31 -0800 (PST)
From: Gnanasekar Loganathan <l.gnanasekar@gmail.com>
Date: Wed, 24 Nov 2010 10:44:31 +0530
Message-ID: <AANLkTi=dO6dkWZKPKiMw5vkWm1CHB5rEa8LdLncX43Kt@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0016e65ae420a978ac0495c591f3
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grubenv file format
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 24 Nov 2010 05:14:55 -0000

--0016e65ae420a978ac0495c591f3
Content-Type: text/plain; charset=UTF-8

Hi All,

What is the grubenv format?

I'm try to saving an environment variable in file, i'm getting "invalid
environment variable" or "environment block too small".

*grubenv file contains:*

# GRUB Environment block
############################# --> continues.....

Please advice me...

Thanks,
Gnana

--0016e65ae420a978ac0495c591f3
Content-Type: text/html; charset=UTF-8

<div dir="ltr">Hi All,<br><br>What is the grubenv format?<br><br>I&#39;m try to saving an environment variable in file, i&#39;m getting &quot;invalid environment variable&quot; or &quot;environment block too small&quot;.<br>

<br><u>grubenv file contains:</u><br><br># GRUB Environment block<br>############################# --&gt; continues.....<br><br>Please advice me...<br><br clear="all">Thanks,<br>Gnana<br><br>
</div>

--0016e65ae420a978ac0495c591f3--

