Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JM7bx-0002IR-9O
	for mharc-grub-devel@gnu.org; Mon, 04 Feb 2008 15:08:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JM7bv-0002GA-Gb
	for grub-devel@gnu.org; Mon, 04 Feb 2008 15:08:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JM7bs-0002Cn-MU
	for grub-devel@gnu.org; Mon, 04 Feb 2008 15:08:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JM7bs-0002CN-Cy
	for grub-devel@gnu.org; Mon, 04 Feb 2008 15:08:08 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fpiat@bigfoot.com>) id 1JM7br-0007Zo-W2
	for grub-devel@gnu.org; Mon, 04 Feb 2008 15:08:08 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 846B818046D
	for <grub-devel@gnu.org>; Mon,  4 Feb 2008 21:05:58 +0100 (CET)
Received: from [192.168.0.20] (klabs.be [82.224.65.140])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 772E8181897
	for <grub-devel@gnu.org>; Mon,  4 Feb 2008 21:05:43 +0100 (CET)
From: Franklin PIAT <fpiat@bigfoot.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <64fb0d6c0802041145i2edfbf22pb2434cb254abc019@mail.gmail.com>
References: <64fb0d6c0802041145i2edfbf22pb2434cb254abc019@mail.gmail.com>
Content-Type: text/plain
Date: Mon, 04 Feb 2008 21:05:43 +0100
Message-Id: <1202155543.5889.12.camel@solid.paris.klabs.be>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Exploring Grub Wifi/Bluetooth Bootup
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
X-List-Received-Date: Mon, 04 Feb 2008 20:08:11 -0000

Hello,

Even though I'm not a grub developer, here are some clues :

On Tue, 2008-02-05 at 01:15 +0530, gopi wrote:
> We have some basic questions, 
> a. Can be design bluetooth booting, on the lines of boot using
> ethernet?
To actually "boot from" something, you are really limited to what the
computer firmware (BIOS) can do.
I don't know any computer (or specification) that allow netbooting over
wireless NICs. The first and most obvious reason is that you want a
secure connection.... that has to be configured (WEP, WPA...).
You could have a look at Intel's AMT management engine, but I don't
think it includes this feature (not in version 3.0, at least).

Still, you could have an embedded compact flash disk (or SSD), with some
minimalist stuffs to setup the wireless devices. You may have some luck
with LTSP or similar project.

Franklin



