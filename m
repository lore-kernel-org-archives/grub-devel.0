Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZ1xJ-0004V3-Qw
	for mharc-grub-devel@gnu.org; Fri, 29 Aug 2008 07:15:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZ1xG-0004Ql-OM
	for grub-devel@gnu.org; Fri, 29 Aug 2008 07:15:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZ1xE-0004Oe-Cf
	for grub-devel@gnu.org; Fri, 29 Aug 2008 07:15:49 -0400
Received: from [199.232.76.173] (port=43594 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZ1xD-0004ON-Uk
	for grub-devel@gnu.org; Fri, 29 Aug 2008 07:15:47 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:38274)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KZ1xD-0006V7-DX
	for grub-devel@gnu.org; Fri, 29 Aug 2008 07:15:47 -0400
Received: by ti-out-0910.google.com with SMTP id u5so509457tia.10
	for <grub-devel@gnu.org>; Fri, 29 Aug 2008 04:15:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=vnRGNNMqQ1+ZSxVJsE/r9GGVkxsSHTIGSeMywl/lZAY=;
	b=UX+KdHrueJdpK+FyBmO8dWQvNUdezKOAaXvOgt1yHimEE3B6e8Te459KHDBZ2qLikN
	gxW3HE8NLdi5XD32ErLq9jBNQEN75tZgpjmkC83o3yPj+39+RNPFUJiSjG1vGcw9+c64
	apyrOm14rponkyRgWYbaAXwgO98C706pYydlQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=FVpdDp75ZHTpsZjcrXTCK7ovuv9iP1S/1uYhKnkq7s4h2qIlKGGnWuFIOXpDzGvMWt
	trJAr2G1vRgpWL0p1ZGq6B1B6Gu2T+mEiECX/1aqObDRdSzVv0by5T7jFjPazdNWMsRW
	3ZGx6+KtGeHU6Yk02Zw1eiJ0fmJkTEfbzOLGM=
Received: by 10.110.70.17 with SMTP id s17mr1033070tia.5.1220008543575;
	Fri, 29 Aug 2008 04:15:43 -0700 (PDT)
Received: by 10.110.57.17 with HTTP; Fri, 29 Aug 2008 04:15:43 -0700 (PDT)
Message-ID: <ca0f59980808290415t38abcb1n5f068e68853161f4@mail.gmail.com>
Date: Fri, 29 Aug 2008 19:15:43 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Idea: Move kernel to upper memory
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
X-List-Received-Date: Fri, 29 Aug 2008 11:15:51 -0000

Hi,

The traditional memory is quite small, and is used by real mode apps.
By moving grub2 kernel to upper memory, it's possible to keep it after
dos started, and we can invoke grub2 service using interrupts. One
important usage is to provide disk related function to dos via int 13,
for example, loopback device, ata/usb disk or linux software raid. It
would also be possible to reenter grub2 at any time.

I have thought of a method to implement this. First, we put kernel
code in a module kernel.mod. The platform initialization code is
separated and placed in startup.img. Startup.img would do things like
getting memory map, relocate real mode trunk and save the information
in a platform dependent structure. It then pass it to the first
module, which would be kernel.mod. kernel.mod relocates itself and
other embedded modules to upper memory, then calls the entry point for
further tasks.

One advantage of this scheme is that symlist.c is not longer needed.
Kernel is a module, other module can use its exported function. And
platform dependent data and function, such as efi system table, x86
interrupt call, etc, can be passed using a structure.

-- 
Bean


