Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CP0IH-00055H-6H
	for mharc-grub-devel@gnu.org; Tue, 02 Nov 2004 10:09:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CP0IE-000539-Ue
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:09:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CP0IE-00052i-9a
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:09:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CP0IE-00052f-6H
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:09:54 -0500
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CP0A2-0003Is-5D
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:01:26 -0500
Received: from [63.246.184.92] (helo=[10.0.0.2])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CP0A1-00006L-Tj
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:01:25 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87u0s8eh6f.fsf@marco.marco-g.com>
References: <238F4F30-2C82-11D9-8335-000A95A0560C@penguinppc.org>
	<87u0s8eh6f.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <0FDCEB40-2CE0-11D9-8335-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 2 Nov 2004 09:01:23 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec791653079ba5104ef77238b6d13e0a2f9b350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: partition map reorganization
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
X-List-Received-Date: Tue, 02 Nov 2004 15:09:55 -0000

On Nov 2, 2004, at 3:25 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> I'm working on supporting more than one partition map per
>> architecture. Currently, x86 builds use disk/i386/pc/partition.c, and
>> PPC builds use disk/powerpc/ieee1275/partition.c. Both provide
>> identically-named functions for architecture-neutral code
>> (e.g. grub_partition_iterate). Additionally, Apple partition code
>> deals with things it shouldn't (e.g. dos_type), so we can see that
>> some abstraction is needed here.
>
> Thanks for working on this.  I planned to do this, but as you might
> have noticed I did not have much time for working on GRUB 2 lately.
> At the moment I do not have time to read your entire email and comment
> on that, I will do that this evening.

No problem, just wanted to get it out there now so everyone would have 
time for comments.

> Please make sure that for every partition type the endian is converted
> to the host endian.

I'm actually not writing any partition map code, just rearranging the 
code that's already present.

>> In order to support both partition types (and potentially more, should
>> the need arise) in the same binary, I'm introducing a "partition_ops"
>> structure to struct grub_disk, which contains a couple function
>> pointers that are set as appropriate at grub_disk_open time. There is
>> one ops structure per partition map type (i.e. DOS and Apple right
>> now).
>
> Does this mean it will be possible to create modules for partitions?
> For example applepartmap.mod or so.  This is really important to me.

Why is that important?

Also, please describe how a partition map or filesystem module can be 
loaded at runtime when that partition map or filesystem would be needed 
to load anything from the disk in the first place?

I was not initially planning to support a register/unregister model for 
partition map support. But that should be easy enough as a follow-on 
patch.

-Hollis



