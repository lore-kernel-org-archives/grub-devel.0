Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EAHL5-0002q5-71
	for mharc-grub-devel@gnu.org; Tue, 30 Aug 2005 21:24:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EAHL1-0002nw-98
	for grub-devel@gnu.org; Tue, 30 Aug 2005 21:24:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EAHKw-0002lJ-2M
	for grub-devel@gnu.org; Tue, 30 Aug 2005 21:24:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EAHKv-0002gJ-R0
	for grub-devel@gnu.org; Tue, 30 Aug 2005 21:24:21 -0400
Received: from [209.86.89.66] (helo=smtpauth06.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EAH6s-0005mm-Sh
	for grub-devel@gnu.org; Tue, 30 Aug 2005 21:09:50 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth06.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EAH4M-0003Uv-QZ
	for grub-devel@gnu.org; Tue, 30 Aug 2005 21:07:14 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <0be140c7461e4d4ba744e16bcc42476b@penguinppc.org>
References: <0be140c7461e4d4ba744e16bcc42476b@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <579c29d977329c5bc41730b8f75a50be@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 30 Aug 2005 20:07:12 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79e91dc51126c39291f43848a46263efb3350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: configs that make my Mac crash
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
X-List-Received-Date: Wed, 31 Aug 2005 01:24:28 -0000

On Aug 29, 2005, at 9:32 PM, Hollis Blanchard wrote:

> Steps to reproduce:
>
> 1. cat > small.cfg << EOF
> linux (hd,2)/vmlinuz-2.6.12-1.1447_FC4 root=/dev/VolGroup00/LogVol00
> initrd (hd,2)/initrd-2.6.12-1.1447_FC4.img
> EOF
>
> 2. cat > title.cfg << EOF
> title linux
>         linux (hd,2)/vmlinuz-2.6.12-1.1447_FC4 
> root=/dev/VolGroup00/LogVol00
>         initrd (hd,2)/initrd-2.6.12-1.1447_FC4.img
> EOF

Turns out this was an easy one, made difficult by Open Firmware being 
annoying: nobody had ever implemented getcharwidth for ofconsole.c...

I have now. title.cfg above is much happier, though I suspect small.cfg 
is still broken.

-Hollis



