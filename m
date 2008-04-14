Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JlEoM-000819-QB
	for mharc-grub-devel@gnu.org; Sun, 13 Apr 2008 22:52:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JlEoL-0007z5-By
	for grub-devel@gnu.org; Sun, 13 Apr 2008 22:52:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JlEoJ-0007w9-Io
	for grub-devel@gnu.org; Sun, 13 Apr 2008 22:52:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JlEoJ-0007w6-Fv
	for grub-devel@gnu.org; Sun, 13 Apr 2008 22:52:47 -0400
Received: from idcmail-mo1so.shaw.ca ([24.71.223.10]
	helo=pd2mo2so.prod.shaw.ca)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <julian.salazar@shaw.ca>) id 1JlEoJ-00045u-Ei
	for grub-devel@gnu.org; Sun, 13 Apr 2008 22:52:47 -0400
Received: from pd3mr1so.prod.shaw.ca
	(pd3mr1so-qfe3.prod.shaw.ca [10.0.141.177]) by l-daemon
	(Sun ONE Messaging Server 6.0 HotFix 1.01 (built Mar 15 2004))
	with ESMTP id <0JZA0090MNYX0R10@l-daemon> for grub-devel@gnu.org; Sun,
	13 Apr 2008 20:52:09 -0600 (MDT)
Received: from pn2ml10so.prod.shaw.ca ([10.0.121.80])
	by pd3mr1so.prod.shaw.ca (Sun Java System Messaging Server 6.2-7.05
	(built Sep
	5 2006)) with ESMTP id <0JZA00LBQNYW6B60@pd3mr1so.prod.shaw.ca> for
	grub-devel@gnu.org; Sun, 13 Apr 2008 20:52:09 -0600 (MDT)
Received: from JerryPC ([68.144.163.175])
	by l-daemon (Sun ONE Messaging Server 6.0 HotFix 1.01 (built Mar 15
	2004))
	with ESMTP id <0JZA00GBFNYW0N40@l-daemon> for grub-devel@gnu.org; Sun,
	13 Apr 2008 20:52:08 -0600 (MDT)
Date: Sun, 13 Apr 2008 20:52:03 -0600
From: Julian Salazar <julian.salazar@shaw.ca>
In-reply-to: <1208139234.5319.44.camel@dv>
To: 'The development of GRUB 2' <grub-devel@gnu.org>
Message-id: <7EFCC64C5EDA4A2189B87856219D5FAB@JerryPC>
MIME-version: 1.0
X-MIMEOLE: Produced By Microsoft MimeOLE V6.0.6001.18000
X-Mailer: Microsoft Office Outlook 11
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
Thread-index: Acid1U51a3kPFhncSdeTs5+H8FetKQABKNpQ
References: <D9ABFF67D4DD4866BF5E002A7BDEA530@JerryPC>
	<1208139234.5319.44.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: RE: GRUB2 and Multiboot?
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
X-List-Received-Date: Mon, 14 Apr 2008 02:52:49 -0000

Sorry if I wasn't more specific, but I was talking about the multiboot draft
at http://grub.enbug.org/MultibootDraft, specifically the Multiboot
Information Format.

> Or maybe you mean that the kernel should tell the bootloader whether the
> control should be passed to it in the 64-bit mode?

Exactly what I mean - maybe there should a flag of some kind, or a
parameter...

-----Original Message-----
From: grub-devel-bounces+julian.salazar=shaw.ca@gnu.org
[mailto:grub-devel-bounces+julian.salazar=shaw.ca@gnu.org] On Behalf Of
Pavel Roskin
Sent: April-13-08 8:14 PM
To: The development of GRUB 2
Subject: Re: GRUB2 and Multiboot?

On Fri, 2008-04-11 at 13:55 -0600, Julian Salazar wrote:
> Hello,
> 
> I've got some questions about GRUB2 relating to the Multiboot Draft:
> 
> It seems like GRUB2 passes the start tag with a key of 1, bootloader name
> with a key of 2, etc.
> But the Multiboot draft says that the start tag has a key of 0, bootloader
> name has a key of 1, etc.
> Which one is right? One or the other has to be changed...

You may get a better answer if you quote the specification (and where
you found it) and the piece of code that appears wrong to you.

I looked into multiboot.texi in GRUB 1 CVS, and I don't see the word
"tag" there.

> Suggestions:
> I think that the multiboot tags should be explicitly (in the multiboot
spec)
> passed in order (i.e. that a tag with a key of 5 should always go before
one
> with a key of 7) Maybe a bootloader should give an x86-64 kernel the
option
> to either boot it into 32 or 64 bit mode? Or is that asking for too much?

I don't think having a dual-mode kernel would be a good idea.  Either it
would be two kernels glued together, or it would be essentially a 32-bit
kernel with option 64-bit extensions - hardly a good idea for a kernel.
And in the later case, it would be better to use a parameter, like
"enable-64bit".

Or maybe you mean that the kernel should tell the bootloader whether the
control should be passed to it in the 64-bit mode?

-- 
Regards,
Pavel Roskin


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel



