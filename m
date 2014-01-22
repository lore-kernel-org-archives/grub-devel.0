Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5zs0-00084J-3l
	for mharc-grub-devel@gnu.org; Wed, 22 Jan 2014 10:37:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38026)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1W5zrs-00083d-5Y
	for grub-devel@gnu.org; Wed, 22 Jan 2014 10:37:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1W5zrl-0007nu-Ik
	for grub-devel@gnu.org; Wed, 22 Jan 2014 10:37:28 -0500
Received: from mout.gmx.net ([212.227.17.22]:54166)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1W5zrl-0007ng-9R
	for grub-devel@gnu.org; Wed, 22 Jan 2014 10:37:21 -0500
Received: from scdbackup.webframe.org ([87.167.181.51]) by mail.gmx.com
	(mrgmx102) with ESMTPSA (Nemesis) id 0MLR30-1W5Rtt0JZy-000YwA for
	<grub-devel@gnu.org>; Wed, 22 Jan 2014 16:37:19 +0100
Date: Wed, 22 Jan 2014 16:36:05 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: grub-shell: Pass -no-pad to xorriso when building floppy images
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
References: <52DFDFDA.7030703@gmail.com>
In-Reply-To: <52DFDFDA.7030703@gmail.com>
Message-Id: <1160645582425600955@scdbackup.webframe.org>
X-Provags-ID: V03:K0:qDSUgXITzSWwcaKkKdvghNWFvSLj7ldjKIgBJcH/4q7qlN4r6ql
	1ne5QkWcSYkD8ohWEPrhfB4UNYrtya2vDT/HsF7sM+cGBB3jcwdyzYZ5ccylgatU7BILyxb
	iTsjWoBbH4SjFdJTIX73TKxaEGJot5zNKr8GwQ+b2irBpHhR8KBNPCGBx3ax4WMwYbgmuva
	slUW5+8Z6mtcBdpy6BRHA==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 212.227.17.22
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
X-List-Received-Date: Wed, 22 Jan 2014 15:37:34 -0000

Hi,

Vladimir Serbinenko:
> Hm, that's annoying that xorrisofs has single-dash long parameters.

Inherited from mkisofs for the emulation.
(xorriso native commands are recognized with as many dashes
 as you want.)

I could make it tolerate double-dash if this is desired.


> Perhaps we shouldn't use argp for parsing arguments in mkrescue but own,
> simpler code.

My main question is whether you want the user interface of
grub-mkrescue to change between GRUB2 versions 2.00 and 2.02.

If so, then let's make a plan for a new user documentation
and determine what xorrisofs needs to learn in order to
implement its share of that documentation.

If the user interface shall not change, then i propose to
implement the semantics of the arguments loop of grub-mkrescue.in
inside grub-mkrescue.c.


Have a nice day :)

Thomas 


