Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YhyBS-0001B3-SG
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2015 06:35:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45868)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1YhyBQ-00019K-Uz
	for grub-devel@gnu.org; Tue, 14 Apr 2015 06:35:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1YhyBL-0003LN-8a
	for grub-devel@gnu.org; Tue, 14 Apr 2015 06:35:08 -0400
Received: from mout.gmx.net ([212.227.17.21]:52273)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1YhyBK-0003KX-V6
	for grub-devel@gnu.org; Tue, 14 Apr 2015 06:35:03 -0400
Received: from scdbackup.webframe.org ([79.192.89.235]) by mail.gmx.com
	(mrgmx103) with ESMTPSA (Nemesis) id 0LtZfc-1ZOceQ0JN6-010sjH;
	Tue, 14 Apr 2015 12:35:02 +0200
Date: Tue, 14 Apr 2015 12:34:37 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: grub-mkrescue problems in argp_parse
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
References: <19041573.46.1429006076069.JavaMail.open-xchange@ronja.mits.lan>
In-Reply-To: <19041573.46.1429006076069.JavaMail.open-xchange@ronja.mits.lan>
Message-Id: <22647562677249144618@scdbackup.webframe.org>
X-Provags-ID: V03:K0:56JoW2CFYKYb/yJXoN3aPOzdl2S6B/j+xYPbsHpFMkEeq4YfT5/
	kT9wv0cyzQ5PCZPeg85qLSBca8ZiyRvDebhZIbFCrdRcGlfTW3SNubN3JICFrsA8RvYOWzo
	7ZSHpBiuIvIhqmWz6DIq+ZSDDkY2xBVsuQ14VUQMIhCBg09VXKwg6Pwr/rkEn/DT0Uz4ZKl
	4Q/oDu9XSqDC6HmdHFxgg==
X-UI-Out-Filterresults: notjunk:1;
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 212.227.17.21
Cc: dietmar@proxmox.com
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
X-List-Received-Date: Tue, 14 Apr 2015 10:35:09 -0000

Hi,

> Would it help if you use '---' as separator?

grub-mkrescue could execute xorriso command
  -list_delimiter ---
before command -as.
But that would not solve the problem of old ambiguous
and new unambigous CLI which are not compatible.

Further it would make it even more difficult to understand
what scripts around grub-mkrescue and xorriso do.


Have a nice day :)

Thomas


