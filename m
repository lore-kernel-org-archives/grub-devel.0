Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I3ubh-0001pt-0t
	for mharc-grub-devel@gnu.org; Thu, 28 Jun 2007 10:04:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I3ubf-0001p8-DB
	for grub-devel@gnu.org; Thu, 28 Jun 2007 10:04:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I3ubb-0001nI-Ic
	for grub-devel@gnu.org; Thu, 28 Jun 2007 10:04:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I3ubb-0001nA-6d
	for grub-devel@gnu.org; Thu, 28 Jun 2007 10:04:19 -0400
Received: from wr-out-0506.google.com ([64.233.184.226])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1I3uba-0001kr-JR
	for grub-devel@gnu.org; Thu, 28 Jun 2007 10:04:18 -0400
Received: by wr-out-0506.google.com with SMTP id 55so429466wri
	for <grub-devel@gnu.org>; Thu, 28 Jun 2007 07:04:17 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=lT/0oxUg8BAKuQ9mRXADm563j1frzkH1U8ebM75dUSggqwohxc7CG09s38k2X5wC0/YtMN9wCLEracsiN6gwk+rf0qipMBOvrp0EBpRiexA/lqmmV5uUbhkq79Pnfu7fIAZswQ+rjdJmBq8phhi2xTzZIFwrPiBinyIjVP7dSLE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=QvJADSYAks72bNYuWwSDuuUgYhtYX3rYxLqatuf+Ik7bxFeO0MRMeWmX2YkMDmPOnxadbIcfdKFtt1jhXkmUt6DLElsYoOy4ZUUoHe1+sJLEvjbqVwVgRUhhhGckwkoEQe0WvgE4MnypriXNi/Xi21mUokYsbqiUFSHtHjGgZV0=
Received: by 10.78.166.7 with SMTP id o7mr929562hue.1183039452996;
	Thu, 28 Jun 2007 07:04:12 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Thu, 28 Jun 2007 07:04:12 -0700 (PDT)
Message-ID: <8c0c43de0706280704v2481f636kcec12debeafbbf55@mail.gmail.com>
Date: Thu, 28 Jun 2007 10:04:12 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <8c0c43de0706261836j84bdc88q59d166036741e3f5@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0706261836j84bdc88q59d166036741e3f5@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: CD-ROM booting staus update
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
X-List-Received-Date: Thu, 28 Jun 2007 14:04:23 -0000

On 26/06/07, Alex Roman <alex.roman@gmail.com> wrote:
> Thought I'd write a little status update on this project.

All right, I took a look at the Bochs BIOS source code, and they seem
to be implementing just one Int 13h function that is specified in the
Eltorito specification: the 4B01h that isolinux needs to boot.

Next, I started to use Bochs' internal debugger and I noticed that the
grub_gate_a20 function clobbers %edx which was what was causing me the
grief, since I was holding the number of bytes to copy from my buffer
(that I read into from the CD) to 7c00h. So, instead of copying at
least 2k which is what ISOLINUX expects, it was copying only 224 bytes
(or something like that, the leftover value in %edx).

Now that I figured that out, *I managed to get the FreeDOS CD to boot! :)*

However, this relies on a little trick: my grub_eltorito_boot()
function in startup.S is placed at the very end of the file. It takes
in 3 parameters:
 * the BIOS drive we're booting from (to be later placed in %dl)
 * a pointer (linear address) to a buffer which stores the boot image
read from the CD
 * the number of bytes to copy from the buffer to 7c00h

The function will then turn off the a20 gate, switch to real mode.

Then it will copy however many bytes I tell it from the buffer to
7c00h, overwriting parts of GRUB (including the functions needed to
gate a20 and go to real mode, which is why we do it early on).

After that it will clear all segments and perform a long jump (to set
%cs) to 0:7c00h and the boot process is completed.

The issues with this are:
 * As soon as we enter the grub_eltorito_boot() function, there's no
chance of returning
 * Other boot codes (not isolinux) may expect that more than 2k will
be copied to 7c00h, which means we may end up overwriting code in this
grub_eltorito_boot() function

A possible solution is to figure out a place where this function could
copy itself, high in memory so that it will be able to copy more than
2k, without overwriting itself, or the buffer I use to copy data into
from the CD.

That being said, I will clean up the code I have so far and send it as
a patch for review ASAP (tonight or tomorrow latest)...

I'd like any comments or objections on the current solution... Also,
sorry for the long email :)


Thanks!

-- 
Alex Roman <alex.roman@gmail.com>


