Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YEbHZ-0003qm-Mb
	for mharc-grub-devel@gnu.org; Fri, 23 Jan 2015 05:16:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39938)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1YEbHX-0003qg-JU
	for grub-devel@gnu.org; Fri, 23 Jan 2015 05:16:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1YEbHT-0006W9-Jx
	for grub-devel@gnu.org; Fri, 23 Jan 2015 05:16:03 -0500
Received: from mout.gmx.net ([212.227.17.20]:61077)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1YEbHT-0006VW-Ay
	for grub-devel@gnu.org; Fri, 23 Jan 2015 05:15:59 -0500
Received: from scdbackup.webframe.org ([91.63.102.157]) by mail.gmx.com
	(mrgmx102) with ESMTPSA (Nemesis) id 0MdoR7-1Y50sR1Dbx-00PapG for
	<grub-devel@gnu.org>; Fri, 23 Jan 2015 11:15:54 +0100
Date: Fri, 23 Jan 2015 11:14:03 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: Does grub-mkrescue support UEFI hybrid USB/DVD images?
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
References: <54C21824.6060407@gmail.com>
In-Reply-To: <54C21824.6060407@gmail.com>
Message-Id: <234545436349031000250@scdbackup.webframe.org>
X-Provags-ID: V03:K0:ZQd4udz6Z67HHgJhyZLRjjZ3XTr6Iu6crRUAnX+szZhd8Jt0T2o
	W+HuUBqn6N9pKYVY+vozWvhjiJ5WykfXBmHavSMut+96SxnIHuhUaBQBWdxqsdveqlMK42C
	2ppmrw68BamspLJKDbsL47AjuJRaie76/e5CF8aZJWNrZXbWqXGjNA9JLnZapd+puun72HD
	r643b2jX9vMyPkOqULfBw==
X-UI-Out-Filterresults: notjunk:1;
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Fri, 23 Jan 2015 10:16:04 -0000

Hi,

Vladimir wrote:
> I think his EFI uses eltorito even from the stick. In that case we end
> up in exactly the same scenario as CD-ROM.

This contradicts all my beliefs about El Torito
(and several wikis where i published them).

I would like to see this theory verified:

The first experiment would be to remove MBR and GPT.
If the theory is right, then it should still boot.
Next one should remove the El Torito catalog entry
for the EFI boot image and check whether it does not
boot any more.
Finally it would be interesting to see whether it
boots if the EFI boot image is only represented by
MBR+GPT but not by El Torito.

-----------------------------------------------------
To Kris Moore:

If Vladimir's patch does fix the problem, then i would
be willing to patch such an improved ISO to the
experimental forms mentioned above. Just give me a
download URL. I will then determine the necessary dd
commands for you to execute. (Small ISO preferred.)


Have a nice day :)

Thomas


