Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkRA2-0004QW-Qu
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2005 14:10:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkR9z-0004Oh-3h
	for grub-devel@gnu.org; Thu, 08 Dec 2005 14:10:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkR9x-0004NK-Ae
	for grub-devel@gnu.org; Thu, 08 Dec 2005 14:10:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkR9x-0004NC-4y
	for grub-devel@gnu.org; Thu, 08 Dec 2005 14:10:29 -0500
Received: from [64.233.162.206] (helo=zproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EkRB1-0008TF-9m
	for grub-devel@gnu.org; Thu, 08 Dec 2005 14:11:35 -0500
Received: by zproxy.gmail.com with SMTP id v1so747187nzb
	for <grub-devel@gnu.org>; Thu, 08 Dec 2005 11:10:08 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:x-gpgmail-state:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=dQAX+Jx7RUb57GRVe+q7L0HZuCDK7DsMjpLH8hXm9+P2p8zrSVSsNJQV1vCYn8KYQMvECEKX9BfvjE4L7uCgQkz556IBaQyLSKoJ7vh77VzwTzBvxgIz9MgEwKjZdprB5eAD6+4wvlDgyA7k85erAYiCkr9aviULEY6vVi9B6CM=
Received: by 10.36.221.45 with SMTP id t45mr2828106nzg;
	Thu, 08 Dec 2005 11:10:08 -0800 (PST)
Received: from ?192.168.198.55? ( [69.219.51.131])
	by mx.gmail.com with ESMTP id 15sm3601440nzo.2005.12.08.11.10.08;
	Thu, 08 Dec 2005 11:10:08 -0800 (PST)
Mime-Version: 1.0 (Apple Message framework v746.2)
In-Reply-To: <1134059234.15370.23.camel@localhost.localdomain>
References: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
	<878xuvsrl1.fsf@xs4all.nl>
	<1134059234.15370.23.camel@localhost.localdomain>
X-Gpgmail-State: !signed
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <97E8A861-43DC-47CD-AE89-10BD586C9CFD@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Thu, 8 Dec 2005 13:10:08 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.746.2)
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
X-List-Received-Date: Thu, 08 Dec 2005 19:10:32 -0000

Hello,

There is another issue with GRUB2 on OS X which I am not sure has  
been brought up yet.
Right now, AFAIK (but I haven't tested it), GRUB2 (the part that runs  
from OpenFrimware) can be built
with a bootstrap powerpc-elf-targetted GCC hosted on OS X. However,  
the local GRUB2 binary (one that can run
from OS X and perform installation and some such) needs to be  
compiled with the OS X compiler. Why? OS X doesn't use ELF -
it uses Mach-O. If you want to be able to build GRUB2 in OS X with  
purely the OS X GCC, then the build procedure must take into account  
the Mach-O
output format. AFAIK, new OpenFirmware versions (3.x) can boot Mach-O  
binaries but I haven't had a chance to experiment with this yet.

On Dec 8, 2005, at 10:27 AM, Peter Jones wrote:

> On Thu, 2005-12-08 at 13:26 +0100, Marco Gerards wrote:
>
>> It's not acceptable to me to just remove the nested functions because
>> someone broke some unofficial build of gcc.  When an executable stack
>> is not available, there are the following options (as I see them):
>
> I could be wrong, but GCC appears not to have official builds.  For  
> any
> platform.
>
> That being said, what's the reasoning for using this uncommon and
> lossely defined extension in the first place?  The way GRUB (both 2  
> and
> Legacy) uses nested functions, it's no better than just having a  
> method
> vector, and certainly not easier to read.   Not only that, but the  
> trend
> going forward is towards *less* support of executable stacks, not  
> more.
> I wouldn't expect that to stop with us and for Apple, especially now
> that there's widespread support for non-executable pages on Intel
> hardware.
>
> For that matter, is there a specific intent to use GNU C rather than
> ANSI/ISO C?  I haven't extensively read the list archives, so feel  
> free
> to point me at them if this has been widely discussed.
>
> Are you saying you don't want Would you be amicable to patches which
> change code from using nested functions to a more C-like  
> implementation?
> (I don't mean like the patch in my current GRUB Legacy package;
> something cleaner than that hacky approach.)
>
>> Enable the executable stack using:
>> 1) Set some bit in the ELF file so the OS knows we want this
>>   (that's what linux does).
>> 2) Enable it using some function.
>> 3) Creating our own stack.
>
> There's a major point of contention being ignored here.  OS vendors
> don't want to ship executables which require an executable stack.   
> Full
> stop.
>
>> So on the apple the right thing to do would be:
>>
>> 1) Fix gcc so nested functions are not fatal.
>
>> From many points of view, this would not be "fixing" GCC.
>
>> 2) fix GRUB using the methods I described above.
>
> Likewise.
>
> Currently in RHEL and Fedora Core, we (somewhat kludgedly) fix GRUB  
> not
> to need an executable stack for the normal operations that happen  
> during
> grub-install.  If we're ever to move to GRUB 2, it'll either need  
> to not
> use nested functions, or I'm going to wind up doing the same
> modifications to it.
>
> I really hope you're willing to entertain patches that remove use of
> nested functions.  If so, I'll certainly put some effort that  
> direction
> when next I look at moving RHEL and Fedora to GRUB 2.
>
> -- 
>   Peter
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



