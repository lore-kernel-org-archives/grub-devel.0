Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K0i6V-00015h-WB
	for mharc-grub-devel@gnu.org; Mon, 26 May 2008 15:11:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K0i6T-00014i-6z
	for grub-devel@gnu.org; Mon, 26 May 2008 15:11:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K0i6S-00014H-H5
	for grub-devel@gnu.org; Mon, 26 May 2008 15:11:28 -0400
Received: from [199.232.76.173] (port=46752 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K0i6S-00014D-9c
	for grub-devel@gnu.org; Mon, 26 May 2008 15:11:28 -0400
Received: from mta31.charter.net ([216.33.127.82]:55024)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K0i6S-0006B9-5s
	for grub-devel@gnu.org; Mon, 26 May 2008 15:11:28 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080526191119.ZTDT2641.mta31.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Mon, 26 May 2008 15:11:19 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080526191118.XXYS3194.aarprv06.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Mon, 26 May 2008 15:11:18 -0400
Message-ID: <483B0B53.1090001@isaac.cedarswampstudios.org>
Date: Mon, 26 May 2008 15:11:15 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>	<48398A66.5010902@isaac.cedarswampstudios.org>	<ca0f59980805250944h31c183a6lfe0cbb09007b6aa9@mail.gmail.com>	<483ABA62.6080308@isaac.cedarswampstudios.org>
	<ca0f59980805260723r12e3b828y7a45b89c48786fe7@mail.gmail.com>
In-Reply-To: <ca0f59980805260723r12e3b828y7a45b89c48786fe7@mail.gmail.com>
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
X-List-Received-Date: Mon, 26 May 2008 19:11:29 -0000

Bean wrote:
>> And I meant that if I had to compile anything grub2, I wasn't sure if a
>> 32bit Linux could make a 64bit grub efi image.. but if you can make the
>> image, then no problem at all!
> 
> With the cross compilation tool, it's possible to create 64bit image
> in 32bit environment. In debian, all you need to do is install the
> grub-multilib package and use the -m64 compile option in gcc.

I'm using Ubuntu (the newest version, Hardy 8.04).  Perhaps you meant 
gcc-multilib?

-Isaac



