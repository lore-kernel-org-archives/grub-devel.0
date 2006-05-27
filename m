Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fk1yf-0001RG-Rm
	for mharc-grub-devel@gnu.org; Sat, 27 May 2006 12:49:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fk1ye-0001Pb-1Y
	for grub-devel@gnu.org; Sat, 27 May 2006 12:49:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fk1yc-0001Ns-2H
	for grub-devel@gnu.org; Sat, 27 May 2006 12:49:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fk1yb-0001No-Ob
	for grub-devel@gnu.org; Sat, 27 May 2006 12:49:21 -0400
Received: from [207.152.70.127] (helo=baz.foobar-qux.org)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1Fk23l-0001vn-0v
	for grub-devel@gnu.org; Sat, 27 May 2006 12:54:41 -0400
Received: from baz.foobar-qux.org (localhost.foobar-qux.org [127.0.0.1])
	by baz.foobar-qux.org (8.13.3/8.13.3) with ESMTP id k4RMxLev042867
	for <grub-devel@gnu.org>; Sat, 27 May 2006 17:59:21 -0500 (CDT)
	(envelope-from hde@gnu.org)
Received: (from hde@localhost)
	by baz.foobar-qux.org (8.13.3/8.13.3/Submit) id k4RMxK5a042864;
	Sat, 27 May 2006 17:59:20 -0500 (CDT) (envelope-from hde@gnu.org)
X-Authentication-Warning: baz.foobar-qux.org: hde set sender to hde@gnu.org
	using -f
Sender: hde@baz.foobar-qux.org
Mail-Copies-To: hde@gnu.org
To: grub-devel@gnu.org
From: hde@gnu.org (Harley D. Eades III)
Date: 27 May 2006 17:59:19 -0500
Message-ID: <86d5dzkraw.fsf@baz.foobar-qux.org>
User-Agent: Gnus/5.09 (Gnus v5.9.0) Emacs/21.3
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Subject: RE: 226 F May 26 Yoshinori K. Okuji ( 25) [ configure host and
	target 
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
X-List-Received-Date: Sat, 27 May 2006 16:49:24 -0000

> According to a suggestion by an autoconf developer, I think we should change 
> the build system in this way:
> 
> - Use "host" to represent an environment in which utilities (tools) run. This 
> is a natural interpretation of the meaning of "host" in autoconf.
> 
> - Use "target" to represent a native environment in which the grub kernel and 
> modules run. This is not very natural, but a bit easier to understand.
>
> - Use CPPFLAGS, CFLAGS, LDFLAGS, etc. for the "host". This is more intuitive.
>
> - Use TARGET_CPPFLAGS, TARGET_CFLAGS, etc. for the "target". Usually, the user 
> does not need to tweak these flags manually, so they are not necessary to be 
> very intuitive.
>
> If there is no objection, I will work on this issue very soon.
I like this design, it makes the build system a lot easier to
understand.  It will also make porting to other OS's less painful. :)

Nice job.
Harley


