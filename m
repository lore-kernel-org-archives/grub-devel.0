Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CotrT-00084r-EL
	for mharc-grub-devel@gnu.org; Wed, 12 Jan 2005 20:33:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cotpu-0007Sh-5q
	for grub-devel@gnu.org; Wed, 12 Jan 2005 20:31:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cotpf-0007M7-IS
	for grub-devel@gnu.org; Wed, 12 Jan 2005 20:31:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cotpd-0007H2-UE
	for grub-devel@gnu.org; Wed, 12 Jan 2005 20:31:25 -0500
Received: from [209.86.89.63] (helo=smtpauth03.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CotJ0-0005t7-Nv
	for grub-devel@gnu.org; Wed, 12 Jan 2005 19:57:42 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth03.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CotIz-0005aT-A7
	for grub-devel@gnu.org; Wed, 12 Jan 2005 19:57:41 -0500
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <1D080FCA-64FE-11D9-B21C-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 12 Jan 2005 18:57:35 -0600
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79a9cba8ea18adfdc552c6e85b50b17660350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: device syntax again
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
X-List-Received-Date: Thu, 13 Jan 2005 01:33:12 -0000

I'd like to discuss device syntax again. Let me start by giving an 
example. When a client is booted on an OF-based machine, it can find 
out what the booted device and path was. This is the /chosen/bootpath 
property. Here is the bootpath property from a briQ I just booted:
	ok > boot net:,grubof.chrp
	bootpath = /pci@FF500000/ethernet@7
I would like to load a config file from the same location, so I should 
set the GRUB environment variable "prefix".

(Remember: the original problem I had regarding device syntax was use 
of the comma in device paths. OF paths sometime contain commas, but 
that confuses GRUB's parser, which was written when all it had to worry 
about was the devices on a PC.)

What should I set prefix to if the bootpath property has a comma in it? 
It is not possible to ask the user to reboot and create a devalias for 
this device. Aside from the obvious usability issues, the devalias is 
actually expanded to its true path for the bootpath property. You'll 
notice above I used the alias "net", but bootpath was the full 
"/pci@FF500000/ethernet@7".

-Hollis



