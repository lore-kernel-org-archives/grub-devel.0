Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CHEFM-00074I-PP
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2004 00:26:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CHEFL-00074C-Rf
	for grub-devel@gnu.org; Tue, 12 Oct 2004 00:26:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CHEFL-000740-Ee
	for grub-devel@gnu.org; Tue, 12 Oct 2004 00:26:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CHEFL-00073x-Bj
	for grub-devel@gnu.org; Tue, 12 Oct 2004 00:26:47 -0400
Received: from [207.217.120.131] (helo=asmtp-a063f29.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CHE7r-00015U-E4
	for grub-devel@gnu.org; Tue, 12 Oct 2004 00:19:03 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by asmtp-a063f29.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1CHE7q-0003l7-Oc
	for grub-devel@gnu.org; Mon, 11 Oct 2004 21:19:02 -0700
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <D718362E-1C05-11D9-AD2F-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 11 Oct 2004 23:18:59 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec794beadf31ab0dd7bd20d40259d7ec0ac9350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: [ppc] ASFLAGS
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
X-List-Received-Date: Tue, 12 Oct 2004 04:26:48 -0000

I'm noticing that COMMON_ASFLAGS in conf/powerpc-ieee1275.rmk is never 
used (in the .mk file). crt0.S is compiled using CFLAGS just like all 
the .c files. genmk.rb seems to have code to account for .c vs .S, but 
it's not working.

It currently reads like this:
	COMMON_ASFLAGS = -nostdinc -fno-builtin -D__ASSEMBLY__

The first two flags are inappropriate for assembly files, and nothing 
uses __ASSEMBLY__ at all... Should COMMON_ASFLAGS be removed entirely?

-Hollis



