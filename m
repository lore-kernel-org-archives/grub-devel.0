Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZ6YJ-0007sh-V6
	for mharc-grub-devel@gnu.org; Thu, 25 Feb 2016 19:46:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35140)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dev@dettori.io>) id 1aZ6YH-0007s2-6G
	for grub-devel@gnu.org; Thu, 25 Feb 2016 19:46:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dev@dettori.io>) id 1aZ6YD-0004yR-Ve
	for grub-devel@gnu.org; Thu, 25 Feb 2016 19:46:37 -0500
Received: from relay3-d.mail.gandi.net ([217.70.183.195]:59967)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dev@dettori.io>) id 1aZ6YD-0004yL-LV
	for grub-devel@gnu.org; Thu, 25 Feb 2016 19:46:33 -0500
Received: from mfilter15-d.gandi.net (mfilter15-d.gandi.net [217.70.178.143])
	by relay3-d.mail.gandi.net (Postfix) with ESMTP id 4B937A80C6
	for <grub-devel@gnu.org>; Fri, 26 Feb 2016 01:46:31 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at mfilter15-d.gandi.net
Received: from relay3-d.mail.gandi.net ([IPv6:::ffff:217.70.183.195])
	by mfilter15-d.gandi.net (mfilter15-d.gandi.net [::ffff:10.0.15.180])
	(amavisd-new, port 10024)
	with ESMTP id WXTgxFeAkqRh for <grub-devel@gnu.org>;
	Fri, 26 Feb 2016 01:46:29 +0100 (CET)
X-Originating-IP: 213.152.161.149
Received: from [10.4.18.216] (unknown [213.152.161.149])
	(Authenticated sender: dev@dettori.io)
	by relay3-d.mail.gandi.net (Postfix) with ESMTPSA id 7FA41A80AA
	for <grub-devel@gnu.org>; Fri, 26 Feb 2016 01:46:28 +0100 (CET)
To: grub-devel@gnu.org
From: Antonello Dettori <dev@dettori.io>
Subject: [PATCH] coreboot: fix "make default_payload.elf"
Message-ID: <56CFA06D.6050808@dettori.io>
Date: Fri, 26 Feb 2016 00:46:37 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.6.0
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="------------080705080408040904070807"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 217.70.183.195
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 Feb 2016 00:46:38 -0000

This is a multi-part message in MIME format.
--------------080705080408040904070807
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit

When building grub as a payload for coreboot the compiling stops at this 
line:
"rm: cannot remove 'default_payload.elf': No such file or directory" 
(Full log <http://pastebin.com/vwjycq82>)
It seems like it's trying to delete default_payload.elf before it is 
even created without any apparent reason or explanation.

Tested, "make default_payload.elf" now works and the final executable 
works as expected.

Signed-off-by: Antonello Dettori <dev@dettori.io>

---

  Makefile.am | 1 -
  1 file changed, 1 deletion(-)

diff --git a/Makefile.am b/Makefile.am
index 288e621..82154d8 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -410,7 +410,6 @@ bootcheck: $(BOOTCHECKS)

  if COND_i386_coreboot
  default_payload.elf: grub-mkstandalone grub-mkimage FORCE
-    rm $@
      pkgdatadir=. ./grub-mkstandalone --grub-mkimage=./grub-mkimage -O 
i386-coreboot -o $@ --modules='ahci pata ehci uhci ohci usb_keyboard 
usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs' 
--install-modules='ls linux search configfile normal cbtime cbls memrw 
iorw minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci 
lsacpi chain test serial multiboot cbmemc linux16 gzio echo help 
syslinuxcfg xnu $(shell cat grub-core/fs.lst) password_pbkdf2 
$(EXTRA_PAYLOAD_MODULES)' --fonts= --themes= --locales= -d grub-core/ 
/boot/grub/grub.cfg=$(srcdir)/coreboot.cfg
  endif

--------------080705080408040904070807
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: 8bit

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=utf-8">
  </head>
  <body bgcolor="#FFFFFF" text="#000000">
    When building grub as a payload for coreboot the compiling stops at
    this line:<br>
    "rm: cannot remove 'default_payload.elf': No such file or directory"
    (<a href="http://pastebin.com/vwjycq82">Full log</a>)<br>
    It seems like it's trying to delete default_payload.elf before it is
    even created without any apparent reason or explanation.<br>
    <br>
    Tested, "make default_payload.elf" now works and the final
    executable works as expected.<br>
    <br>
    Signed-off-by: Antonello Dettori <a class="moz-txt-link-rfc2396E" href="mailto:dev@dettori.io">&lt;dev@dettori.io&gt;</a><br>
    <br>
    ---<br>
    <br>
     Makefile.am | 1 -<br>
     1 file changed, 1 deletion(-)<br>
    <br>
    diff --git a/Makefile.am b/Makefile.am<br>
    index 288e621..82154d8 100644<br>
    --- a/Makefile.am<br>
    +++ b/Makefile.am<br>
    @@ -410,7 +410,6 @@ bootcheck: $(BOOTCHECKS)<br>
     <br>
     if COND_i386_coreboot<br>
     default_payload.elf: grub-mkstandalone grub-mkimage FORCE<br>
    -    rm $@<br>
         pkgdatadir=. ./grub-mkstandalone --grub-mkimage=./grub-mkimage
    -O i386-coreboot -o $@ --modules='ahci pata ehci uhci ohci
    usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gpt
    usbserial_usbdebug cbfs' --install-modules='ls linux search
    configfile normal cbtime cbls memrw iorw minicmd lsmmap lspci halt
    reboot hexdump pcidump regexp setpci lsacpi chain test serial
    multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu $(shell cat
    grub-core/fs.lst) password_pbkdf2 $(EXTRA_PAYLOAD_MODULES)' --fonts=
    --themes= --locales= -d grub-core/
    /boot/grub/grub.cfg=$(srcdir)/coreboot.cfg<br>
     endif<br>
  </body>
</html>

--------------080705080408040904070807--

