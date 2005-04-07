Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJYfF-0004LR-Ow
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2005 11:11:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJYf4-0004GD-5h
	for grub-devel@gnu.org; Thu, 07 Apr 2005 11:11:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJYf3-0004AD-1j
	for grub-devel@gnu.org; Thu, 07 Apr 2005 11:11:13 -0400
Received: from [32.97.110.129] (helo=e31.co.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DJZ0Y-00071r-CY
	for grub-devel@gnu.org; Thu, 07 Apr 2005 11:33:26 -0400
Received: from westrelay02.boulder.ibm.com (westrelay02.boulder.ibm.com
	[9.17.195.11])
	by e31.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id j37FWgua482916
	for <grub-devel@gnu.org>; Thu, 7 Apr 2005 11:32:42 -0400
Received: from d03av02.boulder.ibm.com (d03av02.boulder.ibm.com [9.17.195.168])
	by westrelay02.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j37FWgwX201950
	for <grub-devel@gnu.org>; Thu, 7 Apr 2005 09:32:42 -0600
Received: from d03av02.boulder.ibm.com (loopback [127.0.0.1])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j37FVto2020147
	for <grub-devel@gnu.org>; Thu, 7 Apr 2005 09:31:55 -0600
Received: from [192.168.0.101] (sig-9-65-60-150.mts.ibm.com [9.65.60.150])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j37FVtCW020081
	for <grub-devel@gnu.org>; Thu, 7 Apr 2005 09:31:55 -0600
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <87k6p9y2s7.fsf@marco.marco-g.com>
References: <200502150115.56867.okuji@enbug.org>
	<87k6p9y2s7.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <b7cd8e7c27103002c4fc846c9fe5e2b4@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 7 Apr 2005 10:31:53 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
Subject: Re: grub_machine_fini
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
X-List-Received-Date: Thu, 07 Apr 2005 15:11:18 -0000

On Feb 15, 2005, at 2:41 PM, Marco Gerards wrote:

> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>
>> I added a new function grub_machine_fini which is an arch-specific
>> function. This function is not called automatically, and used only for
>> grub-emu at the moment. I implemented this function for grub-emu and
>> PC.
>>
>> This function should be implemented for all architectures, and should 
>> be
>> called before GRUB exits. I think it is unnecessary to call this
>> function from reboot or halt, because the machine should be reset
>> completely in this case. So this should be called maybe only from 
>> boot.
>
> This sounds useful.  On the PPC this should be used to free memory, I
> think.  I don't think this is required for linux, so it is not
> implemented yet.

I discovered that this was the source of my boot failures. This is 
PPC's grub_machine_fini:
void
grub_machine_fini (void)
{
   grub_ofdisk_fini ();
   grub_console_fini ();

   grub_ieee1275_release (grub_heap_start, grub_heap_len);
   /* XXX Release memory claimed for Old World firmware.  */
}

The thing is, modules were loaded into heap memory. When we "release" 
that memory, Apple OF (remember, running in translated mode) unmaps it 
or makes it otherwise inaccessible. The very next function called after 
grub_machine_fini is the boot function pointer, which points into a 
module. Some sort of exception occurs (probably a "missing instruction 
mapping"), causing OF to fall over (and it's impossible to get any 
debug info).

In other words, either:
- the boot function must be part of the core, not in a module
- or we cannot release heap memory

If we remove the release call, then all that's left are those two _fini 
calls, which do almost nothing themselves. Also, we may want to print 
debug messages after this point, so grub_console_fini doesn't make 
sense here (luckily it doesn't actually stop grub_printf from 
working)...

So I'm not sure how to use grub_machine_fini properly...?

The good news is that when I comment out the release call, I can boot 
Linux again.

-Hollis


