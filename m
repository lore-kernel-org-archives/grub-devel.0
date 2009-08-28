Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh0TZ-0004J7-Jt
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 08:22:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh0TX-0004IQ-A2
	for grub-devel@gnu.org; Fri, 28 Aug 2009 08:22:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh0TS-0004Fb-Kx
	for grub-devel@gnu.org; Fri, 28 Aug 2009 08:22:38 -0400
Received: from [199.232.76.173] (port=35436 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh0TR-0004FE-Uq
	for grub-devel@gnu.org; Fri, 28 Aug 2009 08:22:34 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:37398)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1Mh0TR-0007Jo-7K
	for grub-devel@gnu.org; Fri, 28 Aug 2009 08:22:33 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id E96604C8089
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 14:22:29 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 973C54C80E7
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 14:22:26 +0200 (CEST)
Message-Id: <894C77D2-2C31-46C5-86B7-4A0590048BFD@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Fri, 28 Aug 2009 14:22:25 +0200
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [Bug Report] loadenv module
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
X-List-Received-Date: Fri, 28 Aug 2009 12:22:39 -0000

Hi,

i have compiled the current version of grub2 under OSX. I have an  
error when using the loadenv module:
I don't have any grub.cfg file. When i was at the prompt i do a  
save_env timeout and grub return me an "out of partition" error.

I have created a newly grubenv with grub-editenv command before the  
test.

I have check under qemu and OSX: same error. I was using a GPT drive  
and the grubenv file is in a hfsplus partition.

If i set a value with grub-editenv and try to load it from grub with  
the load_env command, all is working well and the variable is import  
in the environement.

Best regards,
Yves Blusseau



