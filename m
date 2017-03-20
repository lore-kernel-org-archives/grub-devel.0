Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cpuqy-0001lw-Qw
	for mharc-grub-devel@gnu.org; Mon, 20 Mar 2017 06:47:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36857)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cpuqw-0001kJ-IQ
	for grub-devel@gnu.org; Mon, 20 Mar 2017 06:47:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cpuqv-00086t-JV
	for grub-devel@gnu.org; Mon, 20 Mar 2017 06:47:54 -0400
Received: from mail-vk0-x229.google.com ([2607:f8b0:400c:c05::229]:36545)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cpuqv-00086k-Es
	for grub-devel@gnu.org; Mon, 20 Mar 2017 06:47:53 -0400
Received: by mail-vk0-x229.google.com with SMTP id j64so53078310vkg.3
	for <grub-devel@gnu.org>; Mon, 20 Mar 2017 03:47:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=4u1Ta1/yiCoANDu7YDwrsTdeUrONIMUXQviLMDcQLSw=;
	b=KzCNq4+kBhEo5wK0zpQACw/LtkUNHLFzRG69/HdsxtQr4hhkrlDVbFtXg/isuArgz8
	9wg9q//gz0zprFZA6qQAjmEL7wxnS2eeUD6kNtMGgEYL/BXjqAti5RVQK2qO2mxUihv9
	sB2NUjjd1yOhDlkdh+ehRvAM6Mot2+G2jiE09VAtkxCRgsSlvBRI531+o31qUmnbgGWQ
	bNTlLfdtgoQeW7nc6Fw3uT6qdnEQ8Yc6jFfNk5IJRLLtPfUJAvJkjN9cW7VeQd7PID60
	8vYbFQugGsTUDm0AJ1iphgQalgT+yRJG3GOBKB9xYSVW3wUgX6k3AtZlmoq11ETTFWgt
	Lb3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=4u1Ta1/yiCoANDu7YDwrsTdeUrONIMUXQviLMDcQLSw=;
	b=aFov/WQiTXsR91u06V4QqrprGky8C1BNUOUEaQPx8Xcfyvep6TrxsTeUzKiKoVcspl
	EkT/a82k+jjxBJmzCfjDzTVBCCeBZ8jOjtxXGXm3XVsFOXVd3QhDh72etZjXljRQZ3aL
	6lOM9WTN47JTTFTEMtrbYmwPvoYnCyFwv/ajbz0w+Ww6wu622qd6F9GVxk7X2u/AXnXl
	pmJFUP+n1y75isc01E9StkJxwgIWA3ZshrfjLO8glEmb+gIKzQHrubj2bSMYV48aI941
	hJeFvEosddi2VopAFF5QGjHHEtRJJCsxuHjbt1BW/zO4y3WDQaS5fly+q3AiJbjsw8ji
	Ggmg==
X-Gm-Message-State: AFeK/H3R0P1wv7FSRjzLhaiYwZxpgsJlk0aI2Kq1wM9XnETJc4AqCjAk0fXQSYIHOTzyzBGFhJ1UR09yOIV2oA==
X-Received: by 10.31.198.133 with SMTP id w127mr11416247vkf.115.1490006872742; 
	Mon, 20 Mar 2017 03:47:52 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Mon, 20 Mar 2017 03:47:52 -0700 (PDT)
In-Reply-To: <20170320103631.GA17308@router-fw-old.local.net-space.pl>
References: <CAOifn+3Be1+dvdw5kzoqPKt1dVhEt0XAOiLCGxQXoW_U+O62dg@mail.gmail.com>
	<20170320103631.GA17308@router-fw-old.local.net-space.pl>
From: Gailu Singh <gailu96@gmail.com>
Date: Mon, 20 Mar 2017 16:17:52 +0530
Message-ID: <CAOifn+03+v791x4nCYksKi5oDO33DWtgyJ+fC5SjhCJX+1w3Xg@mail.gmail.com>
Subject: Re: Disable graphics completly
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114db4325ce2fb054b274254
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::229
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 20 Mar 2017 10:47:55 -0000

--001a114db4325ce2fb054b274254
Content-Type: text/plain; charset=UTF-8

Thanks Daniel.

I do not see video specific modules in the below list (guessing based on
the names though, so may be wrong)

./grub-mkstandalone --grub-mkimage=./grub-mkimage -O i386-coreboot -o
default_payload.elf --modules='ls ahci pata ehci uhci ohci usb_keyboard
usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
--install-modules='linux search configfile normal cbtime cbls memrw iorw
minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain
test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu affs
afs bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs
minix minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc
procfs reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs
password_pbkdf2 ' --fonts= --themes= --locales= -d grub-core/
/boot/grub/grub.cfg=./coreboot.cfg

On Mon, Mar 20, 2017 at 4:06 PM, Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Mar 20, 2017 at 02:58:01PM +0530, Gailu Singh wrote:
> > Hi Experts,
> >
> > We are using coreboot + grub to load Linux. We display splash screen in
> > coreboot but this splash screen is wiped out by GRUB. Our requirement is
> to
> > continue same splash screen (loaded by coreboot) on display until Linux
> > booting is completed. Grub console/menu is needed on on serial port but
> not
> > on display
> >
> > Is this possible? If yes how can I achieve it in grub.cfg.
>
> I am not sure but you can try to not load any of video modules
> and fiddle with terminal_input and terminal_output commands.
>
> Daniel
>

--001a114db4325ce2fb054b274254
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks Daniel.<div><br></div><div>I do not see video speci=
fic modules in the below list (guessing based on the names though, so may b=
e wrong)</div><div><br></div><div>./grub-mkstandalone --grub-mkimage=3D./gr=
ub-mkimage -O i386-coreboot -o default_payload.elf --modules=3D&#39;ls ahci=
 pata ehci uhci ohci usb_keyboard usbms part_msdos ext2 fat at_keyboard par=
t_gpt usbserial_usbdebug cbfs&#39; --install-modules=3D&#39;linux search co=
nfigfile normal cbtime cbls memrw iorw minicmd lsmmap lspci halt reboot hex=
dump pcidump regexp setpci lsacpi chain test serial multiboot cbmemc linux1=
6 gzio echo help syslinuxcfg xnu affs afs bfs btrfs cbfs cpio cpio_be exfat=
 ext2 fat hfs hfsplus iso9660 jfs minix minix2 minix2_be minix3 minix3_be m=
inix_be newc nilfs2 ntfs odc procfs reiserfs romfs sfs squash4 tar udf ufs1=
 ufs1_be ufs2 xfs zfs password_pbkdf2 &#39; --fonts=3D --themes=3D --locale=
s=3D -d grub-core/ /boot/grub/grub.cfg=3D./coreboot.cfg<br></div></div><div=
 class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Mon, Mar 20, 2017 =
at 4:06 PM, Daniel Kiper <span dir=3D"ltr">&lt;<a href=3D"mailto:dkiper@net=
-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt;</span> wrote:<br><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex"><span class=3D"">On Mon, Mar 20, 2017 at 02:5=
8:01PM +0530, Gailu Singh wrote:<br>
&gt; Hi Experts,<br>
&gt;<br>
&gt; We are using coreboot + grub to load Linux. We display splash screen i=
n<br>
&gt; coreboot but this splash screen is wiped out by GRUB. Our requirement =
is to<br>
&gt; continue same splash screen (loaded by coreboot) on display until Linu=
x<br>
&gt; booting is completed. Grub console/menu is needed on on serial port bu=
t not<br>
&gt; on display<br>
&gt;<br>
&gt; Is this possible? If yes how can I achieve it in grub.cfg.<br>
<br>
</span>I am not sure but you can try to not load any of video modules<br>
and fiddle with terminal_input and terminal_output commands.<br>
<span class=3D"HOEnZb"><font color=3D"#888888"><br>
Daniel<br>
</font></span></blockquote></div><br></div>

--001a114db4325ce2fb054b274254--

