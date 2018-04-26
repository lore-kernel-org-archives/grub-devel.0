Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fBhkb-00049r-K5
	for mharc-grub-devel@gnu.org; Thu, 26 Apr 2018 10:19:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59971)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fBhkW-00049a-3o
	for grub-devel@gnu.org; Thu, 26 Apr 2018 10:19:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fBhkS-0001Pt-U7
	for grub-devel@gnu.org; Thu, 26 Apr 2018 10:19:52 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:48747)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fBhkS-0001Oj-IZ
	for grub-devel@gnu.org; Thu, 26 Apr 2018 10:19:48 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1837766AbeDZOTp (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 26 Apr 2018 16:19:45 +0200
Date: Thu, 26 Apr 2018 16:19:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrew Jeddeloh <andrew.jeddeloh@redhat.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, mchang@suse.com,
	grub-devel@gnu.org
Subject: Re: What is this grub_disk_read doing in the i386 linux loader?
Message-ID: <20180426141945.GA2406@router-fw-old.local.net-space.pl>
References: <CAK=WzwcneSkrgmOGG2LayQU2+B1dW+k=Gk_mdzXfgJKNuhOPRw@mail.gmail.com>
	<20180424125654.GD13459@router-fw-old.local.net-space.pl>
	<CAK=WzwfhaLEFnwGK6KnmJ9V7GXRG_6UbidFnTpetTFmkks88VQ@mail.gmail.com>
	<20180425085950.GA23202@router-fw-old.local.net-space.pl>
	<CAK=Wzwf5+tSKC9O92E4jndNb4PM5csuGEaRdyMy2N17RW-pYBA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAK=Wzwf5+tSKC9O92E4jndNb4PM5csuGEaRdyMy2N17RW-pYBA@mail.gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Apr 2018 14:19:56 -0000

On Wed, Apr 25, 2018 at 12:45:15PM -0700, Andrew Jeddeloh wrote:
> > As Michael said, "0x0202 + byte value at offset 0x0201" is your friend.
>
> I think Michael's message got lost; I think he replied to just you? I
> didn't receive it and I don't see it in the archives.
>
> > AIUI it is. Please look above.
>
> I don't know what you're refering to here by "above".

I am referring to the math above and in general to 32-bit BOOT PROTOCOL
paragraph from https://www.kernel.org/doc/Documentation/x86/boot.txt

> > This is wrong due to grub_e820_mmap.
>
> My understanding is wrong or grub's behavior is wrong? Can you elaborate please?

GRUB behavior is wrong due to grub_e820_mmap.

> > This read is needed
>
> I don't understand why. Again, looking at the zero page documentation,
> there's nothing after the 16 bit boot params that the linux image

I am not sure what do you mean by "16 bit boot params". Anyway, again 32-bit
BOOT PROTOCOL paragraph is pretty clear: ... Then the setup header from
offset 0x01f1 of kernel image on should be loaded into struct boot_params
and examined. The end of setup header can be calculated as follow:
0x0202 + byte value at offset 0x0201 ...

> could know ahead of time. Is your concern that future fields could be
> added that do need to be read?

Exactly.

> Regardless, we can't calculate then length then blindly use it reading
> into a struct. If the length grows larger than the size of the struct
> we'll start corrupting memory when doing the read. Assuming the read

Yep, the end of linux_params.pad2 is the limit. We should not go
over it. So, just simply check that we are not going to read more
than that. Otherwise fail and print an error message.

> is needed, we'll need to malloc the amount that still needs to be read
> then probably copy that into a struct to modify (and ignore the bits
> we don't understand in the case of a new Linux release adding fields
> grub doesn't have yet).
>
> Sorry for all the questions, I want to ensure that I understand what's

No problem.

> supposed to be happening first.

That is good way to go.

Daniel

