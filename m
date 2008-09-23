Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KiEZu-0002oo-8t
	for mharc-grub-devel@gnu.org; Tue, 23 Sep 2008 16:33:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KiEZr-0002oJ-Qq
	for grub-devel@gnu.org; Tue, 23 Sep 2008 16:33:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KiEZq-0002o1-7D
	for grub-devel@gnu.org; Tue, 23 Sep 2008 16:33:43 -0400
Received: from [199.232.76.173] (port=51789 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KiEZq-0002ny-3g
	for grub-devel@gnu.org; Tue, 23 Sep 2008 16:33:42 -0400
Received: from c60.cesmail.net ([216.154.195.49]:8883)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KiEZq-0003Wc-5N
	for grub-devel@gnu.org; Tue, 23 Sep 2008 16:33:42 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 23 Sep 2008 16:33:41 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id E8CEB618FDE;
	Tue, 23 Sep 2008 16:33:40 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <A86190B3654A4CF4B5318C9A53244713@hp2003>
References: <A86190B3654A4CF4B5318C9A53244713@hp2003>
Content-Type: text/plain
Date: Tue, 23 Sep 2008 16:33:38 -0400
Message-Id: <1222202018.11624.6.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Felix Zielcke <fzielcke@z-51.de>
Subject: Re: Compiling error since rev 1850
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 Sep 2008 20:33:44 -0000

On Tue, 2008-09-23 at 08:06 +0800, y.volta wrote:
> On my build system ( Slackware 10, gcc: 3.3.4, autoconf: 2.61 ), ./configure will show
> 
> 
> "checking build system type... configure: error: cannot guess build type; you must specify one"

Revision 1850 updated config.guess and config.sub with the latest
versions.  Please check whether "sh config.guess" works, what it outputs
and what config.sub does it.  That is, if "sh config.guess" outputs
i686-unknown-linux, please try "sh config.sub i686-unknown-linux"

> when i specify the target with " ../grub2/configure --target=i686-pc-elf" it shows the last message again.

The error message is about the build type, i.e. the machine you are
building for.  "target" describes the machine that GRUB will boot.

> So, what's wrong with me when using the lastest svn version?

There is nothing wrong with you.  Testing the latest version is useful
for the project.

-- 
Regards,
Pavel Roskin


