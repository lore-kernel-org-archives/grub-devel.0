Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M6BUB-0004WX-05
	for mharc-grub-devel@gnu.org; Mon, 18 May 2009 18:39:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M6BU8-0004W9-Qg
	for grub-devel@gnu.org; Mon, 18 May 2009 18:39:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M6BU4-0004UH-4T
	for grub-devel@gnu.org; Mon, 18 May 2009 18:39:04 -0400
Received: from [199.232.76.173] (port=57759 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M6BU3-0004UB-Rb
	for grub-devel@gnu.org; Mon, 18 May 2009 18:38:59 -0400
Received: from tac.ki.iif.hu ([193.6.222.43]:53024)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <wferi@niif.hu>) id 1M6BU3-0008UH-Do
	for grub-devel@gnu.org; Mon, 18 May 2009 18:38:59 -0400
Received: from wferi by tac.ki.iif.hu with local (Exim 4.69)
	(envelope-from <wferi@niif.hu>) id 1M6BU0-00074W-CM
	for grub-devel@gnu.org; Tue, 19 May 2009 00:38:56 +0200
From: Ferenc Wagner <wferi@niif.hu>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87ab5ap7wr.fsf@tac.ki.iif.hu>
Date: Tue, 19 May 2009 00:38:56 +0200
In-Reply-To: <87ab5ap7wr.fsf@tac.ki.iif.hu> (Ferenc Wagner's message of "Mon, 
	18 May 2009 20:45:08 +0200")
Message-ID: <87k54e594v.fsf@tac.ki.iif.hu>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: porting Grub to Xen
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
X-List-Received-Date: Mon, 18 May 2009 22:39:05 -0000

Ferenc Wagner <wferi@niif.hu> writes:

> my misguided attempts to go through grub-emu and kexec.

Just to clear up a possible miscommunication: the above kexec doesn't
have too much to do with the Linux kexec mechanism.  Rather, it's a
separate implementation to fully replace some software running in a
paravirtual domain with another.  It isn't necessarily Linux specific,
though there aren't too many paravitual OS-es yet.  Its author
explicitly suggested its use in Grub, so relicensing shouldn't be a
problem (similarly for MiniOS), but I asked for clarification.
-- 
Thanks,
Feri.


