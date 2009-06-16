Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGVmm-0005nK-4P
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2009 06:21:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGVmj-0005mh-B6
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:20:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGVme-0005kn-E7
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:20:56 -0400
Received: from [199.232.76.173] (port=42650 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGVme-0005kV-4U
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:20:52 -0400
Received: from tac.ki.iif.hu ([193.6.222.43]:42052)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <wferi@niif.hu>) id 1MGVmd-0002Y3-Ft
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:20:51 -0400
Received: from wferi by tac.ki.iif.hu with local (Exim 4.69)
	(envelope-from <wferi@niif.hu>) id 1MGVmO-0007Sk-Cs
	for grub-devel@gnu.org; Tue, 16 Jun 2009 12:20:36 +0200
From: Ferenc Wagner <wferi@niif.hu>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87ab5ap7wr.fsf@tac.ki.iif.hu>
	<d7ead6de0905181236wf533e40l860506e79c8b765c@mail.gmail.com>
	<87zld9l1il.fsf@tac.ki.iif.hu>
	<d7ead6de0906030233s33354e8esbe8bb0a2bbe73a34@mail.gmail.com>
	<87prdibhg4.fsf@tac.ki.iif.hu>
	<d7ead6de0906091136s5209349cx10de0af5b8870104@mail.gmail.com>
Date: Tue, 16 Jun 2009 12:20:36 +0200
In-Reply-To: <d7ead6de0906091136s5209349cx10de0af5b8870104@mail.gmail.com>
	(Vladimir Serbinenko's message of "Tue, 9 Jun 2009 20:36:27 +0200")
Message-ID: <87ocso32ff.fsf@tac.ki.iif.hu>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Tue, 16 Jun 2009 10:20:57 -0000

"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> writes:

> On Fri, Jun 5, 2009 at 9:37 PM, Ferenc Wagner<wferi@niif.hu> wrote:
>> "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> writes:
>>
>>>> Neither have I, but xen-devel says MiniOS is BSD, and should be
>>>> acceptable for Grub.
>>>
>>> If it's under MIT or new BSD license it is. However no code with
>>> unclear licensing can be used in grub2
>>
>> The mini-os code has been reviewed and gained an explicit BSD license
>> just now to clear this issue up.
>
> Can you post the link? There are different BSD licenses and we need to
> check that it's really compatible.

xen-unstable.hg/extras/minios/COPYING contains the following:

Copyright (c) 2009 Citrix Systems, Inc. All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions
are met:
1. Redistributions of source code must retain the above copyright
   notice, this list of conditions and the following disclaimer.
2. Redistributions in binary form must reproduce the above copyright
   notice, this list of conditions and the following disclaimer in the
   documentation and/or other materials provided with the distribution.

THIS SOFTWARE IS PROVIDED BY AUTHOR AND CONTRIBUTORS ``AS IS'' AND
ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
ARE DISCLAIMED.  IN NO EVENT SHALL AUTHOR OR CONTRIBUTORS BE LIABLE
FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY
OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
SUCH DAMAGE.

> Even if the license is ok I feel however against making a whole port
> depending on non-FSF code. If someone agrees to make is from scratch
> I would prefer it. If noone does then I would be ok with you making
> this port based on stubdom.  However I don't want grub2 to depend on
> stubdom (this could be discussed). Then all files based on stubdom
> will have to be separated from the main code and correctly
> aknowledged where it comes from. We will need a copyright assignment
> from you. Also we need a permission from Yoshinori K Okuji or Marco
> Gerards

I can't really comment on the above apart from that I've already
signed a copyright assignment to FSF.

>> Neither have I, but I'm willing to dig up info on this, just provide
>> some explicit questions, please. =C2=A0Anyway, I've got the IRC logs of =
nyu
>> promising to get Grub going on Xen for me. :) =C2=A0On the other hand, G=
rub
>> 0.97 has been ported to Xen already, the code is available in the Xen
>> tree under stubdom/grub{.patches}, if you are willing to take a look.
>
> They can be used only if they didn't drop "or later" clause of grub1's
> license and only under same terms as BSD code.

OMG.  Who/what are the two "they"s above?  But only if it's really
important.  This legal stuff is such a drag...
--=20
Thanks,
Feri.


