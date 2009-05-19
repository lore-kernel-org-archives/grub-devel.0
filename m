Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M6ORa-0004mK-QX
	for mharc-grub-devel@gnu.org; Tue, 19 May 2009 08:29:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M6ORX-0004l3-Cc
	for grub-devel@gnu.org; Tue, 19 May 2009 08:29:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M6ORS-0004jI-5o
	for grub-devel@gnu.org; Tue, 19 May 2009 08:29:14 -0400
Received: from [199.232.76.173] (port=49561 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M6ORR-0004jA-Re
	for grub-devel@gnu.org; Tue, 19 May 2009 08:29:09 -0400
Received: from tac.ki.iif.hu ([193.6.222.43]:50352)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <wferi@niif.hu>) id 1M6ORR-0006XQ-8t
	for grub-devel@gnu.org; Tue, 19 May 2009 08:29:09 -0400
Received: from wferi by tac.ki.iif.hu with local (Exim 4.69)
	(envelope-from <wferi@niif.hu>) id 1M6ORO-0005pj-Hj
	for grub-devel@gnu.org; Tue, 19 May 2009 14:29:06 +0200
From: Ferenc Wagner <wferi@niif.hu>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87ab5ap7wr.fsf@tac.ki.iif.hu>
	<d7ead6de0905181236wf533e40l860506e79c8b765c@mail.gmail.com>
Date: Tue, 19 May 2009 14:29:06 +0200
In-Reply-To: <d7ead6de0905181236wf533e40l860506e79c8b765c@mail.gmail.com>
	(Vladimir Serbinenko's message of "Mon, 18 May 2009 21:36:06 +0200")
Message-ID: <87zld9l1il.fsf@tac.ki.iif.hu>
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
X-List-Received-Date: Tue, 19 May 2009 12:29:16 -0000

"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> writes:

> On Mon, May 18, 2009 at 8:45 PM, Ferenc Wagner <wferi@niif.hu> wrote:
>
>> Last week we had a very interesting chat on #grub, discussing various
>> possibilities to run Grub in a Xen paravirtual domain. =C2=A0You showed
>> some interest in properly porting Grub to this architecture instead of
>> my misguided attempts to go through grub-emu and kexec. =C2=A0You asked =
for
>> the interface docs to be able to assess the task. =C2=A0Please find it u=
nder
>>
>> http://www.cl.cam.ac.uk/research/srg/netos/xen/documentation.html
>>
>> referenced as "Developer Manual" in HTML and PDF. =C2=A0I put online the
>> current MiniOS source at http://apt.niif.hu/minios.tgz,
>
> Xen is under GPLv2. Unless otherwise stated minios is under GPLv2 too.
> In quick look I haven't found a separate license for minios.

Neither have I, but xen-devel says MiniOS is BSD, and should be
acceptable for Grub.

> Also it's much better in licensing and technical point of view to do
> it from scratch: it usually results in a much cleaner code and it's
> not encumbered by additional clauses

Like I said, realistically I'm rather far from being able to implement
this from scratch.  Unless a low-level expert lays down the
groundwork, I'll have to go back bolting the "kexec" code unto
grub-emu and running that.

Actually, I wonder if Grub could do any better booting paravirtual
domains: you said Grub already knows how to boot Linux, it's even
multiboot compliant, but I'm not sure that really helps much in this
situation, where it has to replace a PV image with another.
--=20
Thanks,
Feri.


