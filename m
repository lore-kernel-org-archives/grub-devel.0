Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K22he-0001GZ-IG
	for mharc-grub-devel@gnu.org; Fri, 30 May 2008 07:23:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K22hd-0001GI-AK
	for grub-devel@gnu.org; Fri, 30 May 2008 07:23:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K22hb-0001G4-SW
	for grub-devel@gnu.org; Fri, 30 May 2008 07:23:20 -0400
Received: from [199.232.76.173] (port=41971 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K22hb-0001G1-NP
	for grub-devel@gnu.org; Fri, 30 May 2008 07:23:19 -0400
Received: from horsea.3ti.be ([62.213.193.164]:39388)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dag@wieers.com>) id 1K22hb-00055w-8s
	for grub-devel@gnu.org; Fri, 30 May 2008 07:23:19 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by horsea.3ti.be (Postfix) with ESMTP id 69A8C2A806B;
	Fri, 30 May 2008 13:23:18 +0200 (CEST)
X-Virus-Scanned: amavisd-new at 3ti.be
Received: from horsea.3ti.be ([127.0.0.1])
	by localhost (horsea.3ti.be [127.0.0.1]) (amavisd-new, port 10024)
	with LMTP id tiguZLArEx3V; Fri, 30 May 2008 13:23:17 +0200 (CEST)
Received: by horsea.3ti.be (Postfix, from userid 546)
	id 7B5FE2A8108; Fri, 30 May 2008 13:23:17 +0200 (CEST)
Received: from localhost (localhost [127.0.0.1])
	by horsea.3ti.be (Postfix) with ESMTP id 6626A2A806B;
	Fri, 30 May 2008 13:23:17 +0200 (CEST)
Date: Fri, 30 May 2008 13:23:16 +0200 (CEST)
From: Dag Wieers <dag@wieers.com>
Sender: dag@horsea.3ti.be
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080530110656.GA29946@thorin>
Message-ID: <alpine.LRH.1.10.0805301316290.27348@horsea.3ti.be>
References: <alpine.LRH.1.10.0805301224580.27348@horsea.3ti.be>
	<20080530110656.GA29946@thorin>
User-Agent: Alpine 1.10 (LRH 962 2008-03-14)
Organization: DAGIT Linux Solutions
X-Extra: We know Linux is the best. It can do infinite loops in five seconds.
	- Linus Torvalds
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: Tim Verhoeven <tim.verhoeven.be@gmail.com>,
	Alasdair Kergon <agk@redhat.com>
Subject: Re: LVM and LVM2 support in Grub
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
X-List-Received-Date: Fri, 30 May 2008 11:23:21 -0000

On Fri, 30 May 2008, Robert Millan wrote:

> On Fri, May 30, 2008 at 12:52:24PM +0200, Dag Wieers wrote:
>> Hi guys,
>>
>> Today I met Alasdair Kergon again and Tim brought up the question when we
>> can expect LVM support in Grub. This is a feature that is now missing for
>> some time and a lot of people are waiting for this.
>
> LVM is already supported, although it's a bit buggy and some rare use cases
> don't work well yet.
>
> If you find bugs, reports are welcome.  As for unsupported use case, it doesn't
> work if you're booting from the LVM device itself.  We already know why this
> happens, but nobody had time to fix it (help is welcome, I can give more
> details if desired).

I asked the question because Alasdair mentioned that the current 
implementation doesn't use the existing LVM framework and he would prefer 
that, instead of having the functionality as a whole included in Grub, it 
relies on the LVM infrastructure that is maintained by the LVM developers.
And as a result would be a much more complete (and 
maintained) implementation than is currently offered.

To me it looks like it could just compile and link against the LVM API. 
That would certainly provide for a much better implementation than the 
current as it would be maintained by the LVM developers directly.

Now, I much more prefer Alasdair to join the discussion as I am just an 
incapable user :-) but since we are at LinuxTag it may take some time.

I promised I would ignite the discussion, so my job is over ;-)
-- 
--   dag wieers,  dag@wieers.com,  http://dag.wieers.com/   --
[Any errors in spelling, tact or fact are transmission errors]


