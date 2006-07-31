Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G7bqs-00033j-HQ
	for mharc-grub-devel@gnu.org; Mon, 31 Jul 2006 13:46:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G7bqq-00030q-O9
	for grub-devel@gnu.org; Mon, 31 Jul 2006 13:46:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G7bqm-0002uU-OL
	for grub-devel@gnu.org; Mon, 31 Jul 2006 13:46:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G7bqm-0002uN-JA
	for grub-devel@gnu.org; Mon, 31 Jul 2006 13:46:44 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1G7btU-0000OR-IM
	for grub-devel@gnu.org; Mon, 31 Jul 2006 13:49:32 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id DE5B93CA92131
	for <grub-devel@gnu.org>; Mon, 31 Jul 2006 21:47:49 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 9A44C3CA9212E
	for <grub-devel@gnu.org>; Mon, 31 Jul 2006 21:47:49 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 31 Jul 2006 19:46:37 +0200
User-Agent: KMail/1.8.2
References: <20060729133502.GA16439@titanium.v3.ca>
	<200607301806.15452.okuji@enbug.org>
	<20060730172950.GA22812@titanium.v3.ca>
In-Reply-To: <20060730172950.GA22812@titanium.v3.ca>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200607311946.38787.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.499796, version=0.17.2
Subject: Re: porting to hppa-ipl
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
X-List-Received-Date: Mon, 31 Jul 2006 17:46:49 -0000

On Sunday 30 July 2006 19:29, Jeff Bailey wrote:
> set -e;           gcc -Ihello -I./hello -I. -Iinclude -I./include -Wall -W
> -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes                 
> -Wundef -Wstrict-prototypes -g -Os -fno-builtin  -M hello/hello.c      |
> sed 's,hello\.o[ :]*,hello_mod-hello_hello.o hello_mod-hello_hello.d : ,g'
> > hello_mod-hello_hello.d;         [ -s hello_mod-hello_hello.d ] || rm -f
> hello_mod-hello_hello.d In file included from include/grub/normal.h:28,
>                  from hello/hello.c:27:
> include/grub/script.h:27:29: error: grub_script.tab.h: No such file or
> directory
>
> Generates a zero-byte file which is promptly deleted.  So this file is
> never generated.

I took a look at the log. It says that the dependency generation fails at the 
first time, as grub_script.tab.h does not exist, but it is performed again 
after grub_script.tab.h is generated. Doesn't this happen in your 
environment?

> Do you accept GNU make-isms, or are you restricting yourself to POSIX
> make?

We use GNU make, no problem.

Okuji


