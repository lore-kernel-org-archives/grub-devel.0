Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CEFGs-0005ny-7b
	for mharc-grub-devel@gnu.org; Sun, 03 Oct 2004 18:56:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CEFGo-0005md-Os
	for grub-devel@gnu.org; Sun, 03 Oct 2004 18:56:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CEFGn-0005lH-3A
	for grub-devel@gnu.org; Sun, 03 Oct 2004 18:55:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CEFGm-0005ks-PU
	for grub-devel@gnu.org; Sun, 03 Oct 2004 18:55:56 -0400
Received: from [207.217.120.254] (helo=invasion.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CEFA9-0008Pk-E1
	for grub-devel@gnu.org; Sun, 03 Oct 2004 18:49:05 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by invasion.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1CEFA8-0002WU-MV
	for grub-devel@gnu.org; Sun, 03 Oct 2004 15:49:04 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <413DB568-06C8-11D9-9FA6-000A95A0560C@penguinppc.org>
References: <0DAD4FE3-05EC-11D9-8F77-000A95A0560C@penguinppc.org>
	<87y8jcq2z1.fsf@marco.marco-g.com>
	<413DB568-06C8-11D9-9FA6-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <6AA20768-158E-11D9-8D2A-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 3 Oct 2004 17:49:00 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec797a9036d45c3e464e552bf18e2dfdc452350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [ppc patch] fix grub_ofconsole_cls on Old World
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
X-List-Received-Date: Sun, 03 Oct 2004 22:56:00 -0000

  static void
  grub_ofconsole_cls (void)
  {
   /* Clear the screen.  */
-  grub_ofconsole_writeesc ("^L");
+  grub_ofconsole_writeesc ("\e[2J");
+  grub_gotoxy (0, 0);
  }

I've verified that this patch does not break video console on my New 
World Mac, and it fixes serial console with some terminal emulators. We 
already depend on ANSI escape sequences for gotoxy(), so can we commit 
this patch now and worry about termcap later?

-Hollis



