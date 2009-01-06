Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKJhC-0003o6-6w
	for mharc-grub-devel@gnu.org; Tue, 06 Jan 2009 16:42:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKJh9-0003np-V0
	for grub-devel@gnu.org; Tue, 06 Jan 2009 16:42:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKJh8-0003nZ-WF
	for grub-devel@gnu.org; Tue, 06 Jan 2009 16:42:39 -0500
Received: from [199.232.76.173] (port=34266 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKJh8-0003nV-Pf
	for grub-devel@gnu.org; Tue, 06 Jan 2009 16:42:38 -0500
Received: from yw-out-1718.google.com ([74.125.46.157]:57611)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <zilingzhao@gmail.com>) id 1LKJh8-0005HV-BR
	for grub-devel@gnu.org; Tue, 06 Jan 2009 16:42:38 -0500
Received: by yw-out-1718.google.com with SMTP id 9so2691434ywk.66
	for <grub-devel@gnu.org>; Tue, 06 Jan 2009 13:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=+jrXxzaNBi6prFu2FN/K4sEl2opstSw6JbbSEaty62M=;
	b=RuyoMK0ki48uRsXuANq3C46WpTtxpOqX3CrLNnE0H2AADTa4IZO3phUTBwhjkW8HFU
	HlBY5gIoslyynoDdPcaWfFghusJ4e23kF+Rx43x4h4q+Mu6iUWjRE7/Woly00VwSOFzV
	KnvQVJ/bI/xHqt85J+8pwg0tdST1JlHWenkrw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=MdqYw7bGHuK0bkNDDt28KzANFfBkmN8cimZ1ZM1d6JiN7XDX4P745P25SY/A1KgpXU
	b0094dTuyeiC9YDyIrJinif6HG2bHDIeLczBmIkAA61fQe0mSd5pQ0Fs5qwHgcjtD/ix
	r/GJAMjhn08RSfhWHS0L721fH7ZAbpHJTjqus=
Received: by 10.150.123.18 with SMTP id v18mr3310102ybc.85.1231278157252;
	Tue, 06 Jan 2009 13:42:37 -0800 (PST)
Received: by 10.151.117.7 with HTTP; Tue, 6 Jan 2009 13:42:37 -0800 (PST)
Message-ID: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
Date: Tue, 6 Jan 2009 13:42:37 -0800
From: "Ziling Zhao" <zilingzhao@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_123441_13110967.1231278157246"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: EFI Boot on MacPro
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
X-List-Received-Date: Tue, 06 Jan 2009 21:42:40 -0000

------=_Part_123441_13110967.1231278157246
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I'm trying to get grub2 working on a Mac Pro using pure EFI.

So, I've mucked around a bit and grub is loading. I can have it load the
linux image as well, but it freezes soon after.

Output is:

  Booting 'Gentoo'

     [Linux-bzImage, setup=0x2c00, size=0x2ff4701]
Video mode: 180x1050-32@0
Video frame buffer: f0000000

-- Then it freezes --

I seeded a bunch of grub_printf statements to see where it dies, and it
seems like it calls grub_machine_fini() (grub_loader_noreturn) is set to 1.
However, it doesn't seem to get back to grub_cmd_boot, which is calling
grub_loader_boot.

Anybody know what this is doing?

I've heard that people have successfully gotten non rEFItted makes to boot
Linux, can anybody confirm this?


I compiled the grub2 stuff with "./configure --with-platform=efi
--target=i386", this is grub trunk.



-- 
~Ziling Zhao

------=_Part_123441_13110967.1231278157246
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div class="gmail_quote">I&#39;m trying to get grub2 working on a Mac Pro using pure EFI. <br>
<br>
So, I&#39;ve mucked around a bit and grub is loading. I can have it load the linux image as well, but it freezes soon after.<br><br>Output is:<br><br>&nbsp; Booting &#39;Gentoo&#39;<br>&nbsp;&nbsp;&nbsp; <br>&nbsp;&nbsp;&nbsp;&nbsp; [Linux-bzImage, setup=0x2c00, size=0x2ff4701]<br>

Video mode: 180x1050-32@0<br>Video frame buffer: f0000000<br><br>-- Then it freezes --<br><br>I
seeded a bunch of grub_printf statements to see where it dies, and it
seems like it calls grub_machine_fini() (grub_loader_noreturn) is set
to 1. However, it doesn&#39;t seem to get back to grub_cmd_boot, which is
calling grub_loader_boot.<br>
<br>Anybody know what this is doing?<br><br>I&#39;ve heard that people have successfully gotten non rEFItted makes to boot Linux, can anybody confirm this?<br>
<br><br>I compiled the grub2 stuff with &quot;./configure --with-platform=efi --target=i386&quot;, this is grub trunk.</div><br><br clear="all"><br>-- <br>~Ziling Zhao<br> <br>
<br>

------=_Part_123441_13110967.1231278157246--


