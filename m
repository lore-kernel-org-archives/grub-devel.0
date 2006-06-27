Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fv7b4-0005nE-2L
	for mharc-grub-devel@gnu.org; Tue, 27 Jun 2006 03:02:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fv7b2-0005me-Tp
	for grub-devel@gnu.org; Tue, 27 Jun 2006 03:02:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fv7b1-0005mR-PO
	for grub-devel@gnu.org; Tue, 27 Jun 2006 03:02:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fv7b1-0005mM-MJ
	for grub-devel@gnu.org; Tue, 27 Jun 2006 03:02:51 -0400
Received: from [217.72.192.234] (helo=fmmailgate03.web.de)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fv7n4-0002Ve-8c
	for grub-devel@gnu.org; Tue, 27 Jun 2006 03:15:18 -0400
Received: from smtp08.web.de (fmsmtp08.dlan.cinetic.de [172.20.5.216])
	by fmmailgate03.web.de (Postfix) with ESMTP id D3A6951EAF1
	for <grub-devel@gnu.org>; Tue, 27 Jun 2006 09:02:49 +0200 (CEST)
Received: from [87.78.67.228] (helo=xdsl-87-78-67-228.netcologne.de)
	by smtp08.web.de with esmtp (TLSv1:EXP1024-RC4-SHA:128)
	(WEB.DE 4.107 #114) id 1Fv7az-0007D7-00
	for grub-devel@gnu.org; Tue, 27 Jun 2006 09:02:49 +0200
From: Anes Lihovac <anes.lihovac@web.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 27 Jun 2006 09:02:48 +0200
User-Agent: KMail/1.9.3
References: <623379195@web.de> <200606270836.48738.okuji@enbug.org>
In-Reply-To: <200606270836.48738.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-15"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200606270902.48306.anes.lihovac@web.de>
Sender: anes.lihovac@web.de
X-Sender: anes.lihovac@web.de
Subject: Re: initrd in menu and command line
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
X-List-Received-Date: Tue, 27 Jun 2006 07:02:53 -0000

Am Dienstag, 27. Juni 2006 08:36 schrieb Yoshinori K. Okuji:
> On Sunday 25 June 2006 22:23, Christian Demmer wrote:
> > uups ... sorry, while copy&pasting my grub.cfg it seems, I have lost some
> > lines ....
>
> OK. Can you try the CVS version? I've already fixed some initrd issues.

Sorry, for jumping in this discussion so late.
I am using initrd heavily with grub 1.94 and here is my grub.cfg file:


set timeout=1

insmod font
insmod terminal
insmod vbe
insmod gfxterm

menuentry "Linux" {
        linux /bzImage root=/dev/ram splash=silent vga=791 quiet
        initrd /loader.img
        boot
}

menuentry "Reset to Factory defaults" {
        linux /bzImage root=/dev/ram splash=silent vga=791 quiet 
custom=reset-defaults
        initrd /loader.img
        boot
}

menuentry "Reset to Factory Video defaults" {
        linux /bzImage root=/dev/ram splash=silent vga=791 quiet 
custom=reset-video
        initrd /loader.img
        boot
}

menuentry "Complete Firmware upgrade ! ATTENTION ! ALL DATA WILL BE ERASED" {
        linux /bzImage root=/dev/ram splash=silent vga=791 quiet 
custom=firmware
        initrd /loader.img
        boot
}


The initrd is about ~15MB big,so Kernel is setup to be able to handle this big 
initrd files.
Best regards
Anes


