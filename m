Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K0ci6-0007mR-W8
	for mharc-grub-devel@gnu.org; Mon, 26 May 2008 09:25:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K0ci4-0007la-L8
	for grub-devel@gnu.org; Mon, 26 May 2008 09:25:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K0ci2-0007l1-Vg
	for grub-devel@gnu.org; Mon, 26 May 2008 09:25:56 -0400
Received: from [199.232.76.173] (port=36542 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K0ci2-0007ky-QW
	for grub-devel@gnu.org; Mon, 26 May 2008 09:25:54 -0400
Received: from mta11.charter.net ([216.33.127.80]:54386)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K0ci2-0005IJ-QO
	for grub-devel@gnu.org; Mon, 26 May 2008 09:25:54 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta11.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080526132554.HMAV5653.mta11.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Mon, 26 May 2008 09:25:54 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080526132554.NIXU4495.aarprv04.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Mon, 26 May 2008 09:25:54 -0400
Message-ID: <483ABA62.6080308@isaac.cedarswampstudios.org>
Date: Mon, 26 May 2008 09:25:54 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>	<48398A66.5010902@isaac.cedarswampstudios.org>
	<ca0f59980805250944h31c183a6lfe0cbb09007b6aa9@mail.gmail.com>
In-Reply-To: <ca0f59980805250944h31c183a6lfe0cbb09007b6aa9@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: x86_64 EFI support for grub2 ?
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
X-List-Received-Date: Mon, 26 May 2008 13:25:57 -0000

Bean wrote:
> On Sun, May 25, 2008 at 11:48 PM, Isaac Dupree
> <id@isaac.cedarswampstudios.org> wrote:
>> (oh, since I'm running a 32-bit Linux on my 64-bit machine right now, I'm
>> not sure if I'll actually be a useful tester?)
> 
> BTW, it's really easy to test efi image with the latest refit. Just
> install refit 0.11 in OS X, and it would be used as the default boot
> manager. Then, copy an efi image to / or /efi/xxxx/ of any
> fat/ext2/ext3/hfs+/reiserfs partition (remember to install the fs
> module, though), and it show up automatically in the boot menu.
> 
> You can verify it with refit 0.9 which use ia32 image. Download the
> binary package, extract refit.efi to the root directory, and it should
> be in the menu. When you choose it, it would say unsupported image.

(refit 0.9 worked for me in OSX, I don't remember whether I'm using 0.9 
or 0.10 right now)

But I'm sure I was building an ia32 grub2, and refit quite happily 
loaded that image -- it was just was in grub2 "rescue mode" for that old 
efi grub2.

And I meant that if I had to compile anything grub2, I wasn't sure if a 
32bit Linux could make a 64bit grub efi image.. but if you can make the 
image, then no problem at all!

-Isaac


