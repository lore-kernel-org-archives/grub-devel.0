Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7Egp-0003qu-Mo
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 10:53:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7Ego-0003qC-0X
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:53:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7Egm-0003pP-17
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:53:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7Egl-0003pM-Uq
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:53:47 -0400
Received: from [207.217.120.227] (helo=starling.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7Eb7-00052z-Qd
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:47:58 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by starling.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C7Eb7-00006N-Ir; Tue, 14 Sep 2004 07:47:57 -0700
In-Reply-To: <6FB8B4B1-0656-11D9-981C-000A95A0560C@penguinppc.org>
References: <5001D8BF-05E9-11D9-8F77-000A95A0560C@penguinppc.org>
	<20040914111736.GB27081@openbios.org>
	<6FB8B4B1-0656-11D9-981C-000A95A0560C@penguinppc.org>
Mime-Version: 1.0 (Apple Message framework v619)
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <10C08A88-065D-11D9-981C-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 14 Sep 2004 09:47:56 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7926f0a593757d097843924a3b85f59748350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Cc: Alan Modra <amodra@bigpond.net.au>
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
X-List-Received-Date: Tue, 14 Sep 2004 14:53:50 -0000

On Sep 14, 2004, at 9:00 AM, Hollis Blanchard wrote:

> On Sep 14, 2004, at 6:17 AM, Stefan Reinauer wrote:
>
>> * Hollis Blanchard <hollis@penguinppc.org> [040914 02:59]:
>>> This patch shrinks the size of the 'grubof' binary from >300K to ~60K
>>>
>>> 2004-09-13	Hollis Blanchard	<hollis@penguinppc.org>
>>>
>>> 	* conf/powerpc-ieee1275.rmk (grubof_LDFLAGS): add -N and -S
>>
>> I see that -S makes sense (stripping debugger symbols), but -N 
>> (setting
>> text sections to writable) I don't fully understand...
>
> That's what Marco and I said as well. :) However, that flag is used in 
> the i386 build, and shrinks the PPC binary significantly as well.

grubof: 351219 bytes
grubof -S: 166131 bytes; objcopy -O binary: 146224 bytes
   Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg 
Align
   LOAD           0x010000 0x00200000 0x00200000 0x13d68 0x13d68 R E 
0x10000
   LOAD           0x023d68 0x00223d68 0x00223d68 0x001b0 0x08bd4 RW  
0x10000
grubof -S -N: 100723 bytes; objcopy -O binary: 81688 bytes
   Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg 
Align
   LOAD           0x000080 0x00200000 0x00200000 0x13f18 0x1c93c RWE 0x10

I'm noticing the offset changed significantly, while obviously the 
in-memory size didn't. The ppc ABI (32- and 64-bit) say "Virtual 
addresses and file offsets for the 64-bit PowerPC processor family 
segments are congruent modulo 64 Kbytes (0x10000) or larger powers of 
2." Apparently -N means "ignore the ABI" here, which is fine for us.

(Aside: Old World Open Firmware won't read a filesystem on a partition 
(only on a whole volume like a floppy disk), so OF can't load an ELF 
for me. To work around that I have a dumb stage1 (from the quik 
bootloader) that loads a blocklist into memory. So I objcopy -O binary 
and record that blocklist.)

I still can't fully explain why there is such a drastic difference in 
the binary output size (rather than the ELF size).

-Hollis



