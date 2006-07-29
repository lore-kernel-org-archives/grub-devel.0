Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G6oyD-0000L6-Ai
	for mharc-grub-devel@gnu.org; Sat, 29 Jul 2006 09:35:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G6oyB-0000KC-Km
	for grub-devel@gnu.org; Sat, 29 Jul 2006 09:35:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G6oy9-0000Hv-VP
	for grub-devel@gnu.org; Sat, 29 Jul 2006 09:35:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G6oy9-0000Hm-QF
	for grub-devel@gnu.org; Sat, 29 Jul 2006 09:35:05 -0400
Received: from [69.90.100.5] (helo=titanium.v3.ca)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1G6p0N-0001si-CR
	for grub-devel@gnu.org; Sat, 29 Jul 2006 09:37:23 -0400
Received: from titanium.v3.ca (localhost [127.0.0.1])
	by titanium.v3.ca (8.13.2/8.13.2/Debian-1) with ESMTP id k6TDZ2lG018283
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Sat, 29 Jul 2006 06:35:03 -0700
Received: (from jbailey@localhost)
	by titanium.v3.ca (8.13.2/8.13.2/Submit) id k6TDZ2kl018280
	for grub-devel@gnu.org; Sat, 29 Jul 2006 06:35:02 -0700
X-Authentication-Warning: titanium.v3.ca: jbailey set sender to
	jbailey@raspberryginger.com using -f
Date: Sat, 29 Jul 2006 06:35:02 -0700
From: Jeff Bailey <jbailey@raspberryginger.com>
To: grub-devel@gnu.org
Message-ID: <20060729133502.GA16439@titanium.v3.ca>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.6+20040907i
Subject: porting to hppa-ipl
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
X-List-Received-Date: Sat, 29 Jul 2006 13:35:07 -0000

Hi!  I started working on the port to hppa-ipl and have run into three things:

1) Dependancy generation seems to skip out on files that don't exist. 
This means that in the Makefile, hello.c doesn't wind up depending on
grub_script.tab.h.  "make grub_script.tab.h" works fine, and then the
build can proceed.  Current ports work around this by defining _HEADERS
lines, apparently, but this dependancy should probalby be explicitely
declared somewhere, or this file should be forcibly generated.

2) When hacking on the build env, how do I force things to be
regenerated?  When I do "make conf/hppa-ipl.mk", it doesn't generate the
file for me.

3) The files for grub-emu and others seems to be copied into each file
in conf.  Should these be refactored out into common.mk?  It seems a
waste for me to just copy them into hppa-ipl for yet another time.

Tks,
Jeff Bailey

-- 
I do not agree with a word you say, but I will defend to the death your
right to say it. 
 - Voltaire


