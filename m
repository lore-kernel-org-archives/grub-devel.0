Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JhPUq-0008Mv-Pa
	for mharc-grub-devel@gnu.org; Thu, 03 Apr 2008 09:28:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JhPUo-0008Ly-BL
	for grub-devel@gnu.org; Thu, 03 Apr 2008 09:28:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JhPUm-0008LP-Nx
	for grub-devel@gnu.org; Thu, 03 Apr 2008 09:28:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JhPUm-0008LL-J2
	for grub-devel@gnu.org; Thu, 03 Apr 2008 09:28:48 -0400
Received: from mailout08.t-online.de ([194.25.134.20])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1JhPUm-0001HD-6N
	for grub-devel@gnu.org; Thu, 03 Apr 2008 09:28:48 -0400
Received: from fwd35.aul.t-online.de by mailout08.sul.t-online.de with smtp 
	id 1JhPUk-0005mX-01; Thu, 03 Apr 2008 15:28:46 +0200
Received: from localhost
	(Ef6H6YZXZh90m9f4LIHJBGSKYUD42K2WXFOD9Ffse6x6RCZqF-VKJIRHnMbhzpZZM1@[172.20.101.250])
	by fwd35.aul.t-online.de
	with esmtp id 1JhPUa-0XNW4m0; Thu, 3 Apr 2008 15:28:36 +0200
MIME-Version: 1.0
Date: Thu, 03 Apr 2008 15:28:36 +0200
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-Priority: 3
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-2-4
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1JhPUa-0XNW4m0@fwd35.aul.t-online.de>
X-ID: Ef6H6YZXZh90m9f4LIHJBGSKYUD42K2WXFOD9Ffse6x6RCZqF-VKJIRHnMbhzpZZM1@t-dialin.net
X-TOI-MSGID: 5f6534bd-8ec7-46c8-9765-3ffb82317a7d
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] grub2 for Cygwin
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
X-List-Received-Date: Thu, 03 Apr 2008 13:28:50 -0000

Bean wrote:
> On Thu, Apr 3, 2008 at 6:07 AM, Christian Franke
>  wrote:
> > ...
> > Just for info: GRUB2 is now available as an experimental package in
> > the Cygwin distribution.
> > 
> 
> Hi,
> 
> That's nice, but how do you create elf file in cygwin, use cross
> compilation tools ?
> 

The cygwin distro does not include any cross compilation tools. A
package that require tools not in the distro would not be accepted.

The package is actually build with native cygwin gcc+binutils.

The related discussion+patches are already on this list, e.g:
http://lists.gnu.org/archive/html/grub-devel/2007-11/msg00238.html
http://lists.gnu.org/archive/html/grub-devel/2007-11/msg00237.html
http://lists.gnu.org/archive/html/grub-devel/2007-11/msg00174.html
http://lists.gnu.org/archive/html/grub-devel/2007-11/msg00161.html
http://lists.gnu.org/archive/html/grub-devel/2007-11/msg00160.html

> ... Also, are tools like grub-setup working in cygwin
> environment ?
> 

Yes, grub-setup builds and works OOTB. "grub-install /dev/sda",
grub-emu, grub-mkrescue, ... all work as expected. I use the cygwin
version of GRUB2 on two Windows+Linux work PC. It is IMO useful to
install+maintain boot manager from cygwin bash when Windows is the main
work OS.

Christian





