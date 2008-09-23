Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ki522-00036i-Qg
	for mharc-grub-devel@gnu.org; Tue, 23 Sep 2008 06:22:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ki520-00036d-Lc
	for grub-devel@gnu.org; Tue, 23 Sep 2008 06:22:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ki51y-00035w-1c
	for grub-devel@gnu.org; Tue, 23 Sep 2008 06:22:07 -0400
Received: from [199.232.76.173] (port=37222 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ki51x-00035l-Mm
	for grub-devel@gnu.org; Tue, 23 Sep 2008 06:22:05 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:60676)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Ki51x-0005Og-4K
	for grub-devel@gnu.org; Tue, 23 Sep 2008 06:22:05 -0400
Received: from [85.180.37.238] (e180037238.adsl.alicedsl.de [85.180.37.238])
	by mrelayeu.kundenserver.de (node=mrelayeu7) with ESMTP (Nemesis)
	id 0ML2xA-1Ki51v44sm-0002nS; Tue, 23 Sep 2008 12:22:04 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <466EF8CFA5904F6F93D061C84247065D@WINSERVER2008>
References: <466EF8CFA5904F6F93D061C84247065D@WINSERVER2008>
Content-Type: text/plain
Date: Tue, 23 Sep 2008 12:22:02 +0200
Message-Id: <1222165322.4118.7.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX192SeNAu2K6NQ+toVJfPPB15gV220+wqis9GZm
	1AaEX5R3rTmrNoVcp6U15aNsksnMr/uAovobGkseoHG5Ofjhmg
	JKDkxDi8GGuo3p4Yzxe2sLgn7BXZAX8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6? (barebone, rare!)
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
X-List-Received-Date: Tue, 23 Sep 2008 10:22:09 -0000

Am Dienstag, den 23.09.2008, 17:46 +0800 schrieb y.volta:
>  
>     sorry, this is something wrong with the EOL style. if we use the
> proper EOL, i mean the 'LF', this issue will be solved.
>  
> svn export --native-eol LF grub2 grub2_dev

I just did now a clean `svn co', ran `./configure' and it worked fine.
I'm running Debian sid (unstable) + partly experimental.
Just for guessing the build system gcc, autoconf etc. version shouldn't
matter.
I don't know slackware but gcc 3.3.4 sounds rather old.
If I export it with `svn export --native-eol LF' and compare it with
diff `-ur' then it's showing me only missing .svn directory nothing
else.
So the problem seems more at your end.



