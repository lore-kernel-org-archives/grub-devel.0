Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M6WfC-000201-L1
	for mharc-grub-devel@gnu.org; Tue, 19 May 2009 17:15:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M6WfB-0001y2-3Q
	for grub-devel@gnu.org; Tue, 19 May 2009 17:15:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M6Wf6-0001vQ-IW
	for grub-devel@gnu.org; Tue, 19 May 2009 17:15:52 -0400
Received: from [199.232.76.173] (port=39499 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M6Wf6-0001vI-DE
	for grub-devel@gnu.org; Tue, 19 May 2009 17:15:48 -0400
Received: from c60.cesmail.net ([216.154.195.49]:17030)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1M6Wf5-0004MM-LC
	for grub-devel@gnu.org; Tue, 19 May 2009 17:15:47 -0400
Received: from unknown (HELO webmail1) ([192.168.1.181])
	by c60.cesmail.net with ESMTP; 19 May 2009 17:15:46 -0400
Received: from 72-165-98-67.dia.static.qwest.net
	(72-165-98-67.dia.static.qwest.net [72.165.98.67]) by
	webmail.spamcop.net
	(Horde MIME library) with HTTP; Tue, 19 May 2009 17:15:46 -0400
Message-ID: <20090519171546.w87rp6ly0wcw480k-cebfxv@webmail.spamcop.net>
Date: Tue, 19 May 2009 17:15:46 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Vladimir 'phcoder'
	Serbinenko <phcoder@gmail.com>
References: <20090517053338.32177.43678.stgit@ct.roinet.com>
	<d7ead6de0905170313n52cc457cr47897be47db68b19@mail.gmail.com>
In-Reply-To: <d7ead6de0905170313n52cc457cr47897be47db68b19@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: [PATCH] Use common linker script for all i386-pc systems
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
X-List-Received-Date: Tue, 19 May 2009 21:15:53 -0000

Quoting Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:

> Hello.
>
> On Sun, May 17, 2009 at 7:33 AM, Pavel Roskin <proski@gnu.org> wrote:
>> This allows us to remove checks for the linker symbols for the beginning
>> and the end of the .bss section. =A0Instead, we use the names from the
>> linker script. =A0Another benefit is a better unification of the build
>> system.
>>
> I have nothing against this patch. However it modifies similar parts
> of build system as my Apple's CC patch. Could we perhaps get my patch
> in first? Also Apple's LD has no support for  linker scripts so
> unification will not be complete.

I appreciate a lot of work you put into the Apple CC support, but your =20
patch complicates the code a lot.  All features have a maintenance =20
cost.  Somebody will need to fix your code when it breaks.  =20
Considering that it can only be tested on Darwin, I'm afraid it will =20
be vulnerable to bitrot.

My patch simplifies things and allows further simplifications, some of =20
which could be beneficial to your effort.

Perhaps it would be better if you split uncontroversial or simple =20
parts of your patch and submit them.  Also, maybe it would be better =20
to limit Apple support to the EFI platforms?  That would make your =20
patch less intrusive.

>> =A0VARIABLE(grub_end_addr)
>> - =A0 =A0 =A0 .long =A0 END_SYMBOL
>> + =A0 =A0 =A0 .long =A0 __bss_end__
> This variable isn't used at all. In my Apple's CC patch I just remove it

That change doesn't need to be in the Apple patch.  Let's do the =20
simplifications first.

I, for one, didn't push support for compiling GRUB for i386-pc on pure =20
x86_64 Linux because it wasn't ready.  But I committed the simple =20
parts that remove unnecessary tests and simplify the code.

--=20
Regards,
Pavel Roskin


