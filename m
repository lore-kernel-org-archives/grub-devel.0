Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CaFMe-0001Ja-Jl
	for mharc-grub-devel@gnu.org; Fri, 03 Dec 2004 10:28:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CaFMd-0001J2-1X
	for grub-devel@gnu.org; Fri, 03 Dec 2004 10:28:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CaFMb-0001IO-UH
	for grub-devel@gnu.org; Fri, 03 Dec 2004 10:28:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CaFMb-0001IL-04
	for grub-devel@gnu.org; Fri, 03 Dec 2004 10:28:53 -0500
Received: from [32.97.110.133] (helo=e35.co.us.ibm.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CaFCd-0001kT-VA
	for grub-devel@gnu.org; Fri, 03 Dec 2004 10:18:36 -0500
Received: from westrelay01.boulder.ibm.com (westrelay01.boulder.ibm.com
	[9.17.195.10])
	by e35.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id iB3FIYQf554788
	for <grub-devel@gnu.org>; Fri, 3 Dec 2004 10:18:35 -0500
Received: from d03av03.boulder.ibm.com (d03av03.boulder.ibm.com [9.17.195.169])
	by westrelay01.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	iB3FIYoY236360
	for <grub-devel@gnu.org>; Fri, 3 Dec 2004 08:18:34 -0700
Received: from d03av03.boulder.ibm.com (loopback [127.0.0.1])
	by d03av03.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	iB3FIYfk018564
	for <grub-devel@gnu.org>; Fri, 3 Dec 2004 08:18:34 -0700
Received: from [10.0.0.2] (sig-9-65-60-112.mts.ibm.com [9.65.60.112])
	by d03av03.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	iB3FIVH7018428
	for <grub-devel@gnu.org>; Fri, 3 Dec 2004 08:18:34 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87mzwvlf4o.fsf@marco.marco-g.com>
References: <20041203053646.GA22463@miracle> <87mzwvlf4o.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <95B8E280-453E-11D9-A999-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Fri, 3 Dec 2004 09:18:28 -0600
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
X-List-Received-Date: Fri, 03 Dec 2004 15:28:55 -0000

On Dec 3, 2004, at 6:50 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> Use the -n/--note switch to add the CHRP NOTE segment on CHRP 
>> platforms
>> (e.g. briQ and Pegasos). NEVER use this switch on Power Macintosh. I
>> guess that should be documented better in the help text, but 
>> anyways...
>
> Oh, weird.  For me grubof worked on the PegasosII without doing this.

Ah, my mistake then, good to know. The NOTE segment is still needed on 
briQ, RS/6000, and pSeries of course.

>> It may be possible to place module variables into their own section
>> containing nothing else, yet still in a LOAD segment.  Then 
>> grub-mkimage
>> could parse the *section* table (right now it only does segments) and
>> overwrite the contents of this section to inform the runtime of the
>> module location. I'm not convinced it's worth the effort.
>
> Whatever is the most flexible seems the best to me...

I was aiming for simplicity really... What's the simplest possible way 
we can inform grubof of the location of its modules? :)

> AS Hollis said, I'm working on the relocator for PPC at the moment.
> It is quite easy, but PPC_REL24 is a bit more complex.  It is used for
> relative jumps.  That means the module should be loaded close to
> grubof, which IMHO really sucks...

24-bit offsets give you a 16 MiB range, is that really a problem?

> I am now trying to get option 2 to work first (by using black magic to
> get everything loaded at the right address ;)) and when module loading
> works for me I will try to make 3 work.

I agree this makes sense. I'm not sure that option 3 will end up being 
necessary, but option 2 is obviously needed.

> Does someone else think I
> try to do something else, or can someone help a bit somehow?  As you
> might have noticed I really suck at this stuff and doing it just
> because no one else does. ;)

I've never seen relocation code before, but if it's still not working 
when I get back I'd be happy to take a look...

-Hollis



