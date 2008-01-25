Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JIKU1-0004gv-SY
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2008 04:04:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JIKTp-0004eI-Bb
	for grub-devel@gnu.org; Fri, 25 Jan 2008 04:04:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JIKTm-0004dP-Ep
	for grub-devel@gnu.org; Fri, 25 Jan 2008 04:04:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JIKTl-0004d4-Jl
	for grub-devel@gnu.org; Fri, 25 Jan 2008 04:04:05 -0500
Received: from smtp-vbr1.xs4all.nl ([194.109.24.21])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JIKTk-0000xJ-W1
	for grub-devel@gnu.org; Fri, 25 Jan 2008 04:04:05 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr1.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0P943tt024859
	for <grub-devel@gnu.org>; Fri, 25 Jan 2008 10:04:04 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980801111514r7198c934h2b6bafd1465bb4f@mail.gmail.com>
	<ca0f59980801112145o7dd6de5fy3972092ad201080b@mail.gmail.com>
	<ca0f59980801140912o56231ba1m370624854d132039@mail.gmail.com>
	<87d4rssu9h.fsf@xs4all.nl>
	<ca0f59980801231012y684cc181k712cb423c13d2064@mail.gmail.com>
	<87r6g7zkx3.fsf@xs4all.nl>
	<ca0f59980801240402g7b725aa0p463aefa24c95252b@mail.gmail.com>
	<87ve5j4e0k.fsf@xs4all.nl>
	<ca0f59980801240459k4f01b18elc231e05eb3e06d2e@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Fri, 25 Jan 2008 10:05:25 +0100
In-Reply-To: <ca0f59980801240459k4f01b18elc231e05eb3e06d2e@mail.gmail.com>
	(bean123ch@gmail.com's message of "Thu, 24 Jan 2008 20:59:27 +0800")
Message-ID: <877ihyl1gq.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] PNG image reader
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
X-List-Received-Date: Fri, 25 Jan 2008 09:04:12 -0000

Bean <bean123ch@gmail.com> writes:

> On Jan 24, 2008 8:14 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
>> It would be nice, not required.  I don't expect too much problems
>> here...
>>
>> Perhaps a better approach would be possible to do a check after
>> reading a size:
>>
>> int size = foo();
>>
>> Check the size of the file here
>>
>> while (size--)
>> {
>>   read pixels;
>> }
>>
>>
> png is compressed, it's not easy to separate the pixels.

I know.  With size, I meant on disk data.  In many formats, compressed
data is stored like this:

struct foo
{
  int width;
  int height;
  int on_disk_size;
  char data[];
}

Some decompressors have to be initialized by this size.  It's an
optimization, so zeros that follow do not have to be stored:

3A 3E AA 00 4E 00 00 00 00

on_disk_size = 5

>> Or just check for grub_errno or so after reading the picture?
>
> yes, after the picture is decoded, grub_errno is checked, if it's non
> zero, the bitmap image will be deallocated.

Ok.

(this wouldn't have worked if grub_errno was zero'ed, like it was
discussed yesterday ;-))

--
Marco



