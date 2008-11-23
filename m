Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L44mj-000825-Dj
	for mharc-grub-devel@gnu.org; Sat, 22 Nov 2008 21:33:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L44mh-000820-4i
	for grub-devel@gnu.org; Sat, 22 Nov 2008 21:33:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L44mf-00081o-N4
	for grub-devel@gnu.org; Sat, 22 Nov 2008 21:33:13 -0500
Received: from [199.232.76.173] (port=51992 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L44mf-00081l-IJ
	for grub-devel@gnu.org; Sat, 22 Nov 2008 21:33:13 -0500
Received: from ey-out-1920.google.com ([74.125.78.148]:49518)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gregg.drwho8@gmail.com>) id 1L44mf-0000ew-8A
	for grub-devel@gnu.org; Sat, 22 Nov 2008 21:33:13 -0500
Received: by ey-out-1920.google.com with SMTP id 4so740409eyg.24
	for <grub-devel@gnu.org>; Sat, 22 Nov 2008 18:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Zz62bKq0sa9qmbuDcibXQ1Kjrphn+IsYDzj3ipAaWK4=;
	b=EaHk2w5m5pIcc4jT+pvorl117LwoqQ2Y/CoDvECRkev3YcSkYMMUephd71Ymv19tbp
	AGgRnHtkr+6x9vXiIdW5sY8O157sMyBIOuxQk8IyppIIpGnIw6Y0CCQFnv26/JRpV0uv
	wu9Yg7zsxLf5j5bzuh+ZH5WWmS+y3tBXre2Aw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Fd5tu1o2c47SHreaLecnDCwE1DRkhqVEf6hkukvpgisnGLmqODcG5JAhIKmVLYTL69
	Z/cLx6uI8Zs1cMCkjxWnXrgDy5hcSdyykYHevTBmUhzzjzgGDo7nDULyfAp052rHtLgu
	vheacKakoGLK8o3pSW12TIlVkZJzrmYYQ6CDc=
Received: by 10.210.37.11 with SMTP id k11mr2244789ebk.153.1227407591615;
	Sat, 22 Nov 2008 18:33:11 -0800 (PST)
Received: by 10.210.122.16 with HTTP; Sat, 22 Nov 2008 18:33:11 -0800 (PST)
Message-ID: <18d205ed0811221833v5c4ef19sc350e9ac9abaf2a7@mail.gmail.com>
Date: Sat, 22 Nov 2008 21:33:11 -0500
From: "Gregg Levine" <gregg.drwho8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20081122195819.GC7779@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <30AC019EF05045F0AD1A52918F8BFC7A@who8>
	<20081112075726.GA24075@thorin>
	<18d205ed0811121705g3375f1f5i9d1884ff3b47bc38@mail.gmail.com>
	<20081122195819.GC7779@thorin>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.elf? As in "How do I create that?"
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
X-List-Received-Date: Sun, 23 Nov 2008 02:33:15 -0000

On Sat, Nov 22, 2008 at 2:58 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Wed, Nov 12, 2008 at 08:05:24PM -0500, Gregg Levine wrote:
>>
>> Hello!
>> You did reply on the coreboot list, however I am still working out how
>> to build the grub.elf kernel.
>>
>> First I need to know how to translate the kernel.img file into
>> kernel.elf since there is a kernel.img file but not a kernel.elf one.
>
> Did you pass --with-platform=coreboot to configure?
>
> --
> Robert Millan

Hello!
And that did work. Is this selection part of a wiki page some place?
If not it should be.

I simply created a boot disk using the available 0.97 boot images,
then copied the resultant elf image to the disk, and then stuck an
appropriately created menu file on that disk. Then booted the result
using Bochs. It, ah. worked.

Since this is GRUB2 not Coreboot, I'll save asking about the payload
library for there.
-----
Gregg C Levine gregg.drwho8@gmail.com
"This signature was once found posting rude
 messages in English in the Moscow subway."


