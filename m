Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7F3y-0001cy-MC
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 11:17:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7F3x-0001bg-Qc
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:17:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7F3v-0001al-IE
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:17:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7F3v-0001ab-GF
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:17:43 -0400
Received: from [207.217.120.227] (helo=starling.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7Ey7-0001EX-KL
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:11:43 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by starling.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C7Ey4-0004Fk-TM; Tue, 14 Sep 2004 08:11:41 -0700
In-Reply-To: <20040914145738.GA27474@bubble.modra.org>
References: <5001D8BF-05E9-11D9-8F77-000A95A0560C@penguinppc.org>
	<20040914111736.GB27081@openbios.org>
	<6FB8B4B1-0656-11D9-981C-000A95A0560C@penguinppc.org>
	<10C08A88-065D-11D9-981C-000A95A0560C@penguinppc.org>
	<20040914145738.GA27474@bubble.modra.org>
Mime-Version: 1.0 (Apple Message framework v619)
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <61814543-0660-11D9-981C-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 14 Sep 2004 10:11:40 -0500
To: Alan Modra <amodra@bigpond.net.au>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7937d59453ccb33d9120a984aeb23e2486350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [ppc patch] shrink grubof build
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
X-List-Received-Date: Tue, 14 Sep 2004 15:17:46 -0000

On Sep 14, 2004, at 9:57 AM, Alan Modra wrote:

> On Tue, Sep 14, 2004 at 09:47:56AM -0500, Hollis Blanchard wrote:
>> grubof -S: 166131 bytes; objcopy -O binary: 146224 bytes
>>   Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg
>> Align
>>   LOAD           0x010000 0x00200000 0x00200000 0x13d68 0x13d68 R E
>> 0x10000
>>   LOAD           0x023d68 0x00223d68 0x00223d68 0x001b0 0x08bd4 RW
>> 0x10000
>
> From the above, I'd say the wasted space is the nearly 64k between the
> end of elf headers and start of .text.  You have a section alignment of
> 64k for some reason..  If you changed .text to start at
> 0x10000+SIZEOF_HEADERS, you'd find the image packed into the file
> better.

However, objcopy -O binary will omit that space. So even in the case 
above, with the text segment offset 64K into the file, I would still 
expect objcopy to emit a file 0x13d68 + 0x001b0 bytes long (objcopy 
does not insert zeros for BSS).

That file would be 81688 bytes, but here we see objcopy emitting 146224 
bytes.

-Hollis



