Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHxV7-0001dt-2Y
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 03:31:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHxV4-0001aO-S6
	for grub-devel@gnu.org; Thu, 24 Jan 2008 03:31:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHxV3-0001Y8-9A
	for grub-devel@gnu.org; Thu, 24 Jan 2008 03:31:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHxV3-0001Y1-2I
	for grub-devel@gnu.org; Thu, 24 Jan 2008 03:31:53 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <mgerards@xs4all.nl>) id 1JHxV2-00012Z-Of
	for grub-devel@gnu.org; Thu, 24 Jan 2008 03:31:52 -0500
Received: from smtp-vbr2.xs4all.nl ([194.109.24.22])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JHxV2-0001JO-11
	for grub-devel@gnu.org; Thu, 24 Jan 2008 03:31:52 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0O8VmvF012824
	for <grub-devel@gnu.org>; Thu, 24 Jan 2008 09:31:49 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080119170105.GJ1341@kirkkit.kollasch.net>
	<fmtfdf$ano$1@ger.gmane.org>
	<ca0f59980801221058u7472148g236121871a0d40db@mail.gmail.com>
	<fn7p5q$77r$1@ger.gmane.org>
	<ca0f59980801230831y118c9064hb394f264d49509db@mail.gmail.com>
	<fn8ga3$urg$1@ger.gmane.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 24 Jan 2008 09:33:07 +0100
In-Reply-To: <fn8ga3$urg$1@ger.gmane.org> (wa1ter@myrealbox.com's message of
	"Wed, 23 Jan 2008 14:49:55 -0800")
Message-ID: <87myqvzkqk.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by mx20.gnu.org: FreeBSD 4.6-4.9
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: UFS (FFS) support seems broken in grub2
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
X-List-Received-Date: Thu, 24 Jan 2008 08:31:55 -0000

walt <wa1ter@myrealbox.com> writes:

> Bean wrote:
>> On Jan 24, 2008 12:15 AM, walt<wa1ter@myrealbox.com>  wrote:
>>> Bean wrote:
>>>> This patch should fix the problem...
>>> Yes, thanks!  I had to use the -l flag before patch would use it,
>>> and even then the last hunk needed increased fuzz.
>>>
>>> Are you going to commit it today?
>>
>> thanks for the testing, if you have ufs2, please check it as well...
>
> I see you have already commited, thank you!  I did test both UFS1/2
> and both work nicely.  I can list and cat any files on a UFS fs now.
>
> Unfortunately, I don't know how to boot any of the BSD kernels with
> grub2 :o(

I am not sure about BSD, one way is to load the BSD loader.  But a
more direct approach (as in loading the BSD kernel) would be nice.  Do
you want to work on this?

> I recompiled my NetBSD kernel with the MULTIBOOT option enabled, but
> I still get a 'magic broken' error when doing 'multiboot /netbsd'.

Can it be loaded from GRUB Legacy using its multiboot capabilities?

> On FreeBSD I use grub0.95 to load /boot/loader as 'the kernel' and
> everything just works.  Using grub2, I can't tell exactly what I am
> supposed to use, e.g. insmod, module, or [whatever].  There is no
> 'kernel' command any more, right?

No.  I think there is no loader yet for BSD.

> I can use 'linux' to boot linux with no problems, which is the easy
> part.
>
> I can use chainload on any BSD as long as the boot record is installed
> properly (which is a bit tricky and dangerous for the BSD newbie).
>
> Any hints would be most welcome, and thanks again.

Do you want to work on a loader for BSD?  That would be the ideal
solution and a nice opportunity for you to learn :-)

--
Marco



