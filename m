Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FmsNZ-0001ZF-6S
	for mharc-grub-devel@gnu.org; Sun, 04 Jun 2006 09:10:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FmsNX-0001Xp-Qt
	for grub-devel@gnu.org; Sun, 04 Jun 2006 09:10:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FmsNW-0001Vv-9q
	for grub-devel@gnu.org; Sun, 04 Jun 2006 09:10:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1FmsNU-0001SQ-Cf; Sun, 04 Jun 2006 09:10:48 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52)
	id 1FmsUP-0001qU-Jp; Sun, 04 Jun 2006 09:17:57 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 223563CAD2FF8;
	Sun,  4 Jun 2006 16:47:06 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id D11783CAD2FF7;
	Sun,  4 Jun 2006 16:47:04 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org, bug-grub@gnu.org
Date: Sun, 4 Jun 2006 15:10:44 +0200
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200606041510.45080.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.500000, version=0.17.2
Cc: 
Subject: GRUB 1.94 is released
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
X-List-Received-Date: Sun, 04 Jun 2006 13:10:52 -0000

I'm happy to announce the release of GRUB 1.94. This is the fifth of
our prereleases leading up to GRUB 2.0. We encourage you to try it, as
we have done a significant amount of work towards GRUB 2. Note that this 
release is mainly for developers who are willing to contribute to our 
project. If you need a working solution immediately, you'd better to stick to 
GRUB Legacy at the moment.

The source distribution is available from <ftp://alpha.gnu.org/gnu/grub/>.

Send any questions, ideas, bug reports to <grub-devel@gnu.org>.

Here is the relevant NEWS:

New in 1.94 - 2006-06-04:

* Fix several serious bugs in HFS+.

* Add experimental EFI support. Chainloading and Linux loading are
  supported at the moment.

* Add a new command "blocklist" to show a block list.

* Use --with-platform to specify a boot environment. For now, efi,
  ieee1275 and pc are supported.

* Use the filename "kernel.elf" instead of "grubof" on ieee1275.

* Install GRUB into pkglibdir instead of pkgdatadir.

* Support environmental variables. You can export variables by the
  command "export".

* Remove the commands "default" and "timeout". They are now variables.

* Add the commands "source" and "." to include a file.

* Implement experimental Video API and a new terminal "gfxterm" based
  on the Video API.

Thanks,
Okuji


