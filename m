Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MCfER-0005Vh-Rh
	for mharc-grub-devel@gnu.org; Fri, 05 Jun 2009 15:37:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MCfEP-0005UV-4M
	for grub-devel@gnu.org; Fri, 05 Jun 2009 15:37:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MCfEI-0005Ps-Vj
	for grub-devel@gnu.org; Fri, 05 Jun 2009 15:37:35 -0400
Received: from [199.232.76.173] (port=41462 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MCfEI-0005Pg-Q2
	for grub-devel@gnu.org; Fri, 05 Jun 2009 15:37:30 -0400
Received: from tac.ki.iif.hu ([193.6.222.43]:45417)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <wferi@niif.hu>) id 1MCfEI-0000Yi-Dn
	for grub-devel@gnu.org; Fri, 05 Jun 2009 15:37:30 -0400
Received: from wferi by tac.ki.iif.hu with local (Exim 4.69)
	(envelope-from <wferi@niif.hu>) id 1MCfE3-0003Ks-RG
	for grub-devel@gnu.org; Fri, 05 Jun 2009 21:37:15 +0200
From: Ferenc Wagner <wferi@niif.hu>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87ab5ap7wr.fsf@tac.ki.iif.hu>
	<d7ead6de0905181236wf533e40l860506e79c8b765c@mail.gmail.com>
	<87zld9l1il.fsf@tac.ki.iif.hu>
	<d7ead6de0906030233s33354e8esbe8bb0a2bbe73a34@mail.gmail.com>
Date: Fri, 05 Jun 2009 21:37:15 +0200
In-Reply-To: <d7ead6de0906030233s33354e8esbe8bb0a2bbe73a34@mail.gmail.com>
	(Vladimir Serbinenko's message of "Wed, 3 Jun 2009 11:33:55 +0200")
Message-ID: <87prdibhg4.fsf@tac.ki.iif.hu>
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
X-List-Received-Date: Fri, 05 Jun 2009 19:37:37 -0000

"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> writes:

>> Neither have I, but xen-devel says MiniOS is BSD, and should be
>> acceptable for Grub.
>
> If it's under MIT or new BSD license it is. However no code with
> unclear licensing can be used in grub2

The mini-os code has been reviewed and gained an explicit BSD license
just now to clear this issue up.

>> Actually, I wonder if Grub could do any better booting paravirtual
>> domains: you said Grub already knows how to boot Linux, it's even
>> multiboot compliant, but I'm not sure that really helps much in this
>> situation, where it has to replace a PV image with another.
>
> It really depends on how much xen is similar to normal environment.
> Unfortunately I have no deep knowledge of xen

Neither have I, but I'm willing to dig up info on this, just provide
some explicit questions, please.  Anyway, I've got the IRC logs of nyu
promising to get Grub going on Xen for me. :)  On the other hand, Grub
0.97 has been ported to Xen already, the code is available in the Xen
tree under stubdom/grub{.patches}, if you are willing to take a look.
-- 
Regards,
Feri.


