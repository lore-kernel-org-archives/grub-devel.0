Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HdnmI-0005WX-Md
	for mharc-grub-devel@gnu.org; Tue, 17 Apr 2007 09:31:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HdnmG-0005UW-Ay
	for grub-devel@gnu.org; Tue, 17 Apr 2007 09:31:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HdnmD-0005Rp-6h
	for grub-devel@gnu.org; Tue, 17 Apr 2007 09:31:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HdnmC-0005Rl-Sl
	for grub-devel@gnu.org; Tue, 17 Apr 2007 09:31:20 -0400
Received: from mail.freedom.ind.br ([201.35.65.90] helo=freedom.ind.br)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <otavio@freedom.ind.br>) id 1HdnhT-0004Hu-66
	for grub-devel@gnu.org; Tue, 17 Apr 2007 09:26:27 -0400
Received: from freedom.ind.br (localhost [127.0.0.1])
	by freedom.ind.br (Postfix) with ESMTP id 5EF3B91A74
	for <grub-devel@gnu.org>; Tue, 17 Apr 2007 10:26:25 -0300 (BRT)
Received: from lab.ossystems.com.br (localhost [127.0.0.1])
	by freedom.ind.br (Postfix) with SMTP id 1DA0891A5F
	for <grub-devel@gnu.org>; Tue, 17 Apr 2007 10:26:25 -0300 (BRT)
Received: from 10.1.0.243 ([10.1.0.243] helo=lab.ossystems.com.br) by
	mail.freedom.ind.br; 17 Apr 2007 10:26:24 -0300
Received: (nullmailer pid 5177 invoked by uid 1000);
	Tue, 17 Apr 2007 13:26:24 -0000
From: Otavio Salvador <otavio@debian.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Organization: O.S. Systems Ltda.
References: <20061015101842.GC4265@khazad.dyndns.org>
	<20061127170016.GA5132@aragorn> <200611280826.48370.okuji@enbug.org>
	<20070411155040.GA6722@aragorn> <20070417124954.GA28437@aragorn>
X-URL: http://www.debian.org/~otavio/
X-Attribution: O.S.
Date: Tue, 17 Apr 2007 10:26:24 -0300
In-Reply-To: <20070417124954.GA28437@aragorn> (Robert Millan's message of
	"Tue, 17 Apr 2007 14:49:54 +0200")
Message-ID: <87lkgrb08v.fsf@lab.ossystems.com.br>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/22.0.95 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-kernel: Linux 2.6 (newer, 3)
Subject: Re: update-grub2 patch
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
X-List-Received-Date: Tue, 17 Apr 2007 13:31:24 -0000

Robert Millan <rmh@aybabtu.com> writes:

> Here's my patch.  Let me know if it's ok for commit.

It looks OK. After commiting it we can start to try to push "plugins"
for others like Xen.

-- 
        O T A V I O    S A L V A D O R
---------------------------------------------
 E-mail: otavio@debian.org      UIN: 5906116
 GNU/Linux User: 239058     GPG ID: 49A5F855
 Home Page: http://otavio.ossystems.com.br
---------------------------------------------
"Microsoft sells you Windows ... Linux gives
 you the whole house."


