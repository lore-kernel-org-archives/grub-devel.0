Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFH7j-0004pv-Sp
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 19:24:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFH7i-0004pk-DD
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:24:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFH7g-0004pJ-Vq
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:24:58 -0400
Received: from [199.232.76.173] (port=33590 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFH7g-0004pG-Qx
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:24:56 -0400
Received: from mta31.charter.net ([216.33.127.82]:45758)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KFH7g-0005Xn-FN
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:24:56 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080705232456.IFVC2641.mta31.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Sat, 5 Jul 2008 19:24:56 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080705232456.SIPY3194.aarprv06.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Sat, 5 Jul 2008 19:24:56 -0400
Message-ID: <487002C8.3030307@isaac.cedarswampstudios.org>
Date: Sat, 05 Jul 2008 19:24:56 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: "GRUB Loading kernel..." message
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
X-List-Received-Date: Sat, 05 Jul 2008 23:24:58 -0000

I thought I remembered somewhere a discussion how the message
"GRUB Loading kernel"
is confusing, because it doesn't say what kernel it's loading, and grub 
loads lots of kernels (this message means that the "kernel" is a core 
part of GRUB, and the subject "GRUB" the message mentions is different: 
it's some early loading code.)  There is an argument that "kernel" does 
not mean the same thing as "Linux kernel", which is quite right: that's 
why the message is not at all incorrect, just highly ambiguous.  It 
seems like it should be
"Loading GRUB kernel"
.  Although, looking at the files, boot/i386/pc/boot.S outputs "GRUB " 
and boot/i386/pc/diskboot.S outputs "Loading kernel", so the parts 
actually mean different things: maybe it's important that it prints 
"GRUB " first in case it never prints anything else?  perhaps there are 
other possible code-paths?  In any case, then maybe it should say
"GRUB Loading GRUB kernel", or, "GRUB Loading itself" :-)
to preserve the usefulness and increase the clarity. (Albeit, someone 
who doesn't know how GRUB works might be confused by how it can be 
loading itself: it's actually one part of GRUB loading a bigger part of 
GRUB.  But we'll never be able to properly explain that to a 
nontechnical person :-)

(Am I missing something, since this is my first time looking at GRUB code?)

-Isaac


