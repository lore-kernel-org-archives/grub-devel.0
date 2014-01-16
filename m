Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W3ppS-0005iV-EN
	for mharc-grub-devel@gnu.org; Thu, 16 Jan 2014 11:30:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38263)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1W3ppI-0005fx-Qr
	for grub-devel@gnu.org; Thu, 16 Jan 2014 11:30:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1W3ppB-0000sp-Gm
	for grub-devel@gnu.org; Thu, 16 Jan 2014 11:29:52 -0500
Received: from mout.gmx.net ([212.227.17.20]:49663)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1W3ppB-0000sj-6M
	for grub-devel@gnu.org; Thu, 16 Jan 2014 11:29:45 -0500
Received: from scdbackup.webframe.org ([87.167.175.77]) by mail.gmx.com
	(mrgmx002) with ESMTPSA (Nemesis) id 0MQiB3-1VuJHR0Tvh-00U5sc for
	<grub-devel@gnu.org>; Thu, 16 Jan 2014 17:29:44 +0100
Date: Thu, 16 Jan 2014 17:28:32 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: grub-shell: Pass -no-pad to xorriso when building floppy images
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
References: <280626457381791014728@scdbackup.webframe.org>
In-Reply-To: <280626457381791014728@scdbackup.webframe.org>
Message-Id: <20038645735308116880@scdbackup.webframe.org>
X-Provags-ID: V03:K0:uJ+mcPNCF4VLi3tGEZBLJ+ANuPfH7jpyQkkiI6hLn8LjUz6m8mw
	MihR7/XhLuHW7ipgQObB9WSpbeuEUkQKb6uQf48aIoCHaTL/wCWamFOvWIrPpvN8lOefSpy
	nR6YH9yVo6IXENA3bPwnioWyJlyjrZDgUguR3hvFzB+arvFFnEpHPiTPTQv07GGgOF5tr+x
	77BKmaR+ludvcGppkNBGw==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 212.227.17.20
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
X-List-Received-Date: Thu, 16 Jan 2014 16:30:00 -0000

Hi,

>   xorriso -list_delimiter +xorriso-native+

It comes to me that it would be easier to document that the
first "--" brings you out of grub-mkrescue option interpretation
and that the second "--" brings you into xorriso native command
mode.
I.e. no change in grub-mkrescue, no -list_delimiter +xorriso-native+.

... if my perception of what's going on is correct at all.


Have a nice day :)

Thomas


