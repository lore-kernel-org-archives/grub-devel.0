Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkOca-0005E5-7C
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2005 11:27:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkOcU-0005Cy-Iv
	for grub-devel@gnu.org; Thu, 08 Dec 2005 11:27:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkOcQ-0005C9-Dr
	for grub-devel@gnu.org; Thu, 08 Dec 2005 11:27:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkOcO-0005Bo-Kq
	for grub-devel@gnu.org; Thu, 08 Dec 2005 11:27:41 -0500
Received: from [66.187.233.31] (helo=mx1.redhat.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EkOdR-0003ne-HL
	for grub-devel@gnu.org; Thu, 08 Dec 2005 11:28:45 -0500
Received: from int-mx1.corp.redhat.com (int-mx1.corp.redhat.com
	[172.16.52.254])
	by mx1.redhat.com (8.12.11/8.12.11) with ESMTP id jB8GRFJY003875
	for <grub-devel@gnu.org>; Thu, 8 Dec 2005 11:27:15 -0500
Received: from devserv.devel.redhat.com (devserv.devel.redhat.com
	[172.16.58.1])
	by int-mx1.corp.redhat.com (8.11.6/8.11.6) with ESMTP id jB8GRFV24345
	for <grub-devel@gnu.org>; Thu, 8 Dec 2005 11:27:15 -0500
Received: from localhost.localdomain (vroomfondel.boston.redhat.com
	[172.16.80.154])
	by devserv.devel.redhat.com (8.12.11/8.12.11) with ESMTP id
	jB8GRFfd008799
	for <grub-devel@gnu.org>; Thu, 8 Dec 2005 11:27:15 -0500
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by localhost.localdomain (8.13.5/8.13.4) with ESMTP id jB8GRFXa017152
	for <grub-devel@gnu.org>; Thu, 8 Dec 2005 11:27:15 -0500
From: Peter Jones <pjones@redhat.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <878xuvsrl1.fsf@xs4all.nl>
References: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
	<878xuvsrl1.fsf@xs4all.nl>
Content-Type: text/plain
Organization: Red Hat, Inc.
Date: Thu, 08 Dec 2005 11:27:13 -0500
Message-Id: <1134059234.15370.23.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.4.2 (2.4.2-2) 
Content-Transfer-Encoding: 7bit
Subject: Re: GRUB2 Build on Mac OS X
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
X-List-Received-Date: Thu, 08 Dec 2005 16:27:48 -0000

On Thu, 2005-12-08 at 13:26 +0100, Marco Gerards wrote:

> It's not acceptable to me to just remove the nested functions because
> someone broke some unofficial build of gcc.  When an executable stack
> is not available, there are the following options (as I see them):

I could be wrong, but GCC appears not to have official builds.  For any
platform.

That being said, what's the reasoning for using this uncommon and
lossely defined extension in the first place?  The way GRUB (both 2 and
Legacy) uses nested functions, it's no better than just having a method
vector, and certainly not easier to read.   Not only that, but the trend
going forward is towards *less* support of executable stacks, not more.
I wouldn't expect that to stop with us and for Apple, especially now
that there's widespread support for non-executable pages on Intel
hardware.

For that matter, is there a specific intent to use GNU C rather than
ANSI/ISO C?  I haven't extensively read the list archives, so feel free
to point me at them if this has been widely discussed.

Are you saying you don't want Would you be amicable to patches which
change code from using nested functions to a more C-like implementation?
(I don't mean like the patch in my current GRUB Legacy package;
something cleaner than that hacky approach.)

> Enable the executable stack using:
> 1) Set some bit in the ELF file so the OS knows we want this
>   (that's what linux does).
> 2) Enable it using some function.
> 3) Creating our own stack.

There's a major point of contention being ignored here.  OS vendors
don't want to ship executables which require an executable stack.  Full
stop.

> So on the apple the right thing to do would be:
> 
> 1) Fix gcc so nested functions are not fatal.

From many points of view, this would not be "fixing" GCC.

> 2) fix GRUB using the methods I described above.

Likewise.

Currently in RHEL and Fedora Core, we (somewhat kludgedly) fix GRUB not
to need an executable stack for the normal operations that happen during
grub-install.  If we're ever to move to GRUB 2, it'll either need to not
use nested functions, or I'm going to wind up doing the same
modifications to it.

I really hope you're willing to entertain patches that remove use of
nested functions.  If so, I'll certainly put some effort that direction
when next I look at moving RHEL and Fedora to GRUB 2.

-- 
  Peter



