Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EIDfy-0001oD-LX
	for mharc-grub-devel@gnu.org; Wed, 21 Sep 2005 19:06:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EIDfv-0001mT-7t
	for grub-devel@gnu.org; Wed, 21 Sep 2005 19:06:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EIDfs-0001k9-0M
	for grub-devel@gnu.org; Wed, 21 Sep 2005 19:06:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EIDfr-0001jo-J6
	for grub-devel@gnu.org; Wed, 21 Sep 2005 19:06:47 -0400
Received: from [66.163.179.104] (helo=web35310.mail.mud.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EIDcQ-0007AD-Ug
	for grub-devel@gnu.org; Wed, 21 Sep 2005 19:03:15 -0400
Received: (qmail 67305 invoked by uid 60001); 21 Sep 2005 23:03:14 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=rVhXkLqFXx/qAtFANkDYz0FPMJxSZgErRgKebLo/Ni94LaToJcrMNAGR780srDuEGgdHpxPA6Q/xGpJzUHrGNjfYAMvJlj8rUwpdyuB3DhFLm3h1bHOH+n2ecwTkdcD0xIe27Aw3FajuWCi5iz7V/GllBIw5bJNbD9n/8OrDe3M=
	; 
Message-ID: <20050921230314.67303.qmail@web35310.mail.mud.yahoo.com>
Received: from [84.53.202.16] by web35310.mail.mud.yahoo.com via HTTP;
	Wed, 21 Sep 2005 16:03:14 PDT
Date: Wed, 21 Sep 2005 16:03:14 -0700 (PDT)
From: Ruslan Nikolaev <nruslan_devel@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200509211338.20190.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-95805984-1127343794=:66532"
Content-Transfer-Encoding: 8bit
Subject: Re: 2Yoshinori K. Okuji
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
X-List-Received-Date: Wed, 21 Sep 2005 23:06:53 -0000

--0-95805984-1127343794=:66532
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

> I have no idea which patch is better, so please decide it with Marco.

I also can't say what is better. However my patch already works perfectly on my x86_64 machine with Linux w/o 32-bit binaries support. All compiled utilities are 64-bit. Chainloading, multiboot and linux loading working. The patch is smaller and very simple. It also doesn't change build system just for x86_64.
 
> However, your assignment is not finished, right? How much time does it take?
I hope it will be soon. But who knows...
This is a very small patch; I can write "copyright disclaimer" if it would be easily... Does it requires any signs on real papers?

__________________________________________________
Do You Yahoo!?
Tired of spam?  Yahoo! Mail has the best spam protection around 
http://mail.yahoo.com 
--0-95805984-1127343794=:66532
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

<DIV>&gt; I have no idea which patch is better, so please decide it with Marco.<BR></DIV>
<DIV>I also can't say what is better. However my patch already works perfectly on my x86_64 machine with Linux w/o 32-bit binaries support. All compiled utilities are 64-bit. Chainloading, multiboot and linux loading working. The patch is smaller and very simple. It also doesn't change build system just for x86_64.</DIV>
<DIV>&nbsp;</DIV>
<DIV>&gt; However, your assignment is not finished, right? How much time does it take?</DIV>
<DIV>I hope it will be soon. But who knows...</DIV>
<DIV>This is a very small patch; I&nbsp;can write "copyright disclaimer" if it would be easily... Does it requires any signs&nbsp;on real papers?</DIV><p>__________________________________________________<br>Do You Yahoo!?<br>Tired of spam?  Yahoo! Mail has the best spam protection around <br>http://mail.yahoo.com 
--0-95805984-1127343794=:66532--


