Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CaGjK-0005DW-MW
	for mharc-grub-devel@gnu.org; Fri, 03 Dec 2004 11:56:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CaGjJ-0005D2-35
	for grub-devel@gnu.org; Fri, 03 Dec 2004 11:56:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CaGjH-0005Cb-TX
	for grub-devel@gnu.org; Fri, 03 Dec 2004 11:56:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CaGjH-0005CH-P2
	for grub-devel@gnu.org; Fri, 03 Dec 2004 11:56:23 -0500
Received: from [32.97.110.131] (helo=e33.co.us.ibm.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CaGZX-0003E6-Dy
	for grub-devel@gnu.org; Fri, 03 Dec 2004 11:46:19 -0500
Received: from westrelay03.boulder.ibm.com (westrelay03.boulder.ibm.com
	[9.17.195.12])
	by e33.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id iB3GkHDr422982
	for <grub-devel@gnu.org>; Fri, 3 Dec 2004 11:46:17 -0500
Received: from d03av01.boulder.ibm.com (d03av01.boulder.ibm.com [9.17.195.167])
	by westrelay03.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	iB3Gk2jl217470
	for <grub-devel@gnu.org>; Fri, 3 Dec 2004 09:46:17 -0700
Received: from d03av01.boulder.ibm.com (loopback [127.0.0.1])
	by d03av01.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	iB3Gk245015867
	for <grub-devel@gnu.org>; Fri, 3 Dec 2004 09:46:02 -0700
Received: from [10.0.0.2] (sig-9-65-60-112.mts.ibm.com [9.65.60.112])
	by d03av01.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	iB3Gk1A7015852
	for <grub-devel@gnu.org>; Fri, 3 Dec 2004 09:46:02 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <871xe7l5ve.fsf@marco.marco-g.com>
References: <20041203053646.GA22463@miracle> <87mzwvlf4o.fsf@marco.marco-g.com>
	<95B8E280-453E-11D9-A999-000A95A0560C@penguinppc.org>
	<871xe7l5ve.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <CEBF73DC-454A-11D9-A999-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Fri, 3 Dec 2004 10:45:58 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
Subject: Re: [ppc patch] grub-mkimage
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
X-List-Received-Date: Fri, 03 Dec 2004 16:56:25 -0000

On Dec 3, 2004, at 10:10 AM, Marco Gerards wrote:
>
>>> AS Hollis said, I'm working on the relocator for PPC at the moment.
>>> It is quite easy, but PPC_REL24 is a bit more complex.  It is used 
>>> for
>>> relative jumps.  That means the module should be loaded close to
>>> grubof, which IMHO really sucks...
>>
>> 24-bit offsets give you a 16 MiB range, is that really a problem?
>
> The modules are loaded into the free memory of grubof.  And grubof is
> loaded to where it is linked, IIRC.  So I think that would cause
> problems. :)

I don't understand this. By "free memory of grubof" do you mean the 
heap? Right now, grubof is linked and loaded at 0x200000 (size is 
~100KiB right now), and uses memory from 0x4000 to 0x200000 as heap 
space. That means the heap is well within the 16MiB 24-bit offset 
range.

Above grubof, we don't have much to worry about (on any system I know 
of) until 0x400000, which leaves about 1.5 MiB of totally unused space 
just above us. That space also falls well within the 24-bit offset 
range.

So why is there a problem finding a place to put modules that's close 
to grubof?

-Hollis



