Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CKIQT-00020N-Ns
	for mharc-grub-devel@gnu.org; Wed, 20 Oct 2004 11:30:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CKIQR-0001yC-BD
	for grub-devel@gnu.org; Wed, 20 Oct 2004 11:30:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CKIQQ-0001xl-NA
	for grub-devel@gnu.org; Wed, 20 Oct 2004 11:30:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CKIQQ-0001xS-JH
	for grub-devel@gnu.org; Wed, 20 Oct 2004 11:30:54 -0400
Received: from [207.217.120.220] (helo=asmtp-a063f35.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CKIIG-0004PO-OZ
	for grub-devel@gnu.org; Wed, 20 Oct 2004 11:22:29 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[10.0.0.2])
	by asmtp-a063f35.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1CKIIF-0007nD-PV
	for grub-devel@gnu.org; Wed, 20 Oct 2004 08:22:27 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <1098283465.417679c90a494@webmail.han.nl>
References: <BA753978-223D-11D9-AB55-000A95A0560C@penguinppc.org>
	<87zn2hrcj3.fsf@marco.marco-g.com>
	<FCC87996-22A0-11D9-AB55-000A95A0560C@penguinppc.org>
	<1098283465.417679c90a494@webmail.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <D7B7CD2C-22AB-11D9-AB55-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 20 Oct 2004 10:22:23 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79ae1c5b04c81254d2cc9e83992523264c350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: Re: device syntax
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
X-List-Received-Date: Wed, 20 Oct 2004 15:30:55 -0000

On Oct 20, 2004, at 9:44 AM, M. Gerards wrote:

> Quoting Hollis Blanchard <hollis@penguinppc.org>:
>
>> On Oct 20, 2004, at 3:58 AM, Marco Gerards wrote:
>>
>>> Hollis Blanchard <hollis@penguinppc.org> writes:
>>>
>>>> I was thinking about how GRUB specifies device paths using
>>>> "(device,partition)/path" syntax. That's a problem because Open
>>>> Firmware device paths can contain commas. The legal character list 
>>>> is
>>>> the alphanumerics plus ", . _ + -". My Mac's video card is named
>>>> "ATY,Rage128y", and I'm pretty sure I've seen disks with commas in
>>>> their names.
>>>
>>> Does this problem occur for disks as well in practice?
>>
>> On my briQ, the hda devalias is 
>> "/pci@FF500000/isa@6/ide@i1f0/disk@0,0".
>
> But in that case you could use (hda,0), right?

Yes. But are you suggesting we will never see a comma in a device name 
in practice? It should be clear that on systems with more disks, not 
all of them will have devaliases.

The unit address of device nodes is represented in a bus-specific 
encoding, often including a comma as we have seen. Further, it is 
stated convention to encode the name of the device manufacturer into 
the node name with a comma. Have a look at IEEE1275's section on path 
names: the example they give is 
"/sbus@1,f8000000/SUNW,esp@0,800000/sd@1,0".

-Hollis



