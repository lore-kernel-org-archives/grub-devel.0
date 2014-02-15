Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WEs7w-0002JG-Vt
	for mharc-grub-devel@gnu.org; Sat, 15 Feb 2014 22:10:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36603)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jacadenac@unal.edu.co>) id 1WElbr-0006jJ-AC
	for grub-devel@gnu.org; Sat, 15 Feb 2014 15:13:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jacadenac@unal.edu.co>) id 1WElbl-0005G7-W4
	for grub-devel@gnu.org; Sat, 15 Feb 2014 15:13:11 -0500
Received: from mail-vc0-f179.google.com ([209.85.220.179]:63841)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jacadenac@unal.edu.co>) id 1WElbl-0005Ec-Sh
	for grub-devel@gnu.org; Sat, 15 Feb 2014 15:13:05 -0500
Received: by mail-vc0-f179.google.com with SMTP id lh14so10200430vcb.24
	for <grub-devel@gnu.org>; Sat, 15 Feb 2014 12:13:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=15QNJ0bLMm1D2LAXekJuwrvXTCe0v5IYBYO6kPFAtrM=;
	b=h5b0Ik8j6gyjDQ1ygM3xZBgfUOGKwtDWOss8EyH9iRTRJrg3OioxX03N8hE7dHo7fd
	plLON55dgqhNo4EEQ03DTqGfJBl9jbaPa2epx68pQZwwzgCfhjeHctXwopUy7NQ+hVoW
	iS6FqYsk2I5fA2KOHI9MKtac92QEcVzxl/U46XEEuMv7Fjf4r2OoLdwvmmIzOh2WM6Ya
	M6XgbXzuIJzt4jfPBOAqzCAJoU0UpvCN/OFFQMR2bsIvUhSKNlvq9HoZ/qJ62iP09L0g
	WvF8e0DSw+tpxTRrfUn93+udel82OdIjnX9TpfT4bEkC4HEgeGeCJOssE5PjGp9cwDTn
	zNTA==
X-Gm-Message-State: ALoCoQmiLfeyKdHtyE9trT1bD7TxaeTGtNlaCZK0R5VDCW2vBzRd5DBFvTykUkdRHBRkX0uMzKrH
MIME-Version: 1.0
X-Received: by 10.52.170.241 with SMTP id ap17mr8843197vdc.13.1392495183475;
	Sat, 15 Feb 2014 12:13:03 -0800 (PST)
Received: by 10.58.1.6 with HTTP; Sat, 15 Feb 2014 12:13:03 -0800 (PST)
Date: Sat, 15 Feb 2014 15:13:03 -0500
Message-ID: <CAP0tArCJ4HynAs-dstEFasE4AYZs2Om+WtdwEv4VkLDqG9xrSQ@mail.gmail.com>
Subject: Help me please!
From: Juan David Alejandro Cadena Cedano <jacadenac@unal.edu.co>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=047d7b33d050c34d3e04f2778cce
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.220.179
X-Mailman-Approved-At: Sat, 15 Feb 2014 22:10:44 -0500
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
X-List-Received-Date: Sat, 15 Feb 2014 20:13:16 -0000

--047d7b33d050c34d3e04f2778cce
Content-Type: text/plain; charset=ISO-8859-1

Hi!


I want to enable usb serial ... as it appears on the page:
http://www.coreboot.org/GRUB2, but the terminal_output command print it:


"Active output Terminals:

vga_text

Available output terminals:

gfxterm spkmodem serial_ * mda_text cbmemc serial audio"



then ls command print it:

"(usb0) (memdisk)"



but when I write "serial --speed=115200 --word=8 --parity=no --stop=1 usb0"
this print it:

"serial port 'usb0' is not found"



My computer is an Acer c710-2847 and it has a chromium OS, I wanted to add
the seaBios to install Ubuntu from USB, but I overwrote the flash ROM and
now my computer will not start, the seaBios not working. Not even shows me
the options to choose... therefore I can't read the USB. I don't know what
to do; I don't know how to come back to "Chrome OS" and I can't boot from
the USB ...the only option is to use the GRUB2 command-line but I don't
know how to use the serial usb on grub2

I thank you so much

-- 
*Juan David Alejandro Cadena Cedano*

--047d7b33d050c34d3e04f2778cce
Content-Type: text/html; charset=ISO-8859-1

<div dir="ltr"><div><p class="MsoNormal"><span lang="EN-US">Hi! </span></p><p class="MsoNormal"><span lang="EN-US"><br></span></p>

<p class="MsoNormal"><span lang="EN-US">I want to
enable usb serial ... as it appears on the page: <a href="http://www.coreboot.org/GRUB2">http://www.coreboot.org/GRUB2</a>,
but the terminal_output command print it: </span></p>

<p class="MsoNormal" style="margin-bottom:0.0001pt"><span lang="EN-US"><br></span></p><p class="MsoNormal" style="margin-bottom:0.0001pt"><span lang="EN-US">&quot;Active output Terminals: </span></p>

<p class="MsoNormal" style="margin-bottom:0.0001pt"><span lang="EN-US">vga_text </span></p>

<p class="MsoNormal" style="margin-bottom:0.0001pt"><span lang="EN-US">Available output terminals: </span></p>

<p class="MsoNormal" style="margin-bottom:0.0001pt"><span lang="EN-US">gfxterm spkmodem serial_ * mda_text
cbmemc serial audio&quot;</span></p>

<p class="MsoNormal"><span lang="EN-US">&nbsp;</span></p>

<p class="MsoNormal"><span lang="EN-US">then ls command
print it:</span></p>

<p class="MsoNormal"><span lang="EN-US">&quot;(usb0)
(memdisk)&quot;</span></p>

<p class="MsoNormal"><span lang="EN-US">&nbsp;</span></p>

<p class="MsoNormal"><span lang="EN-US">but when I
write &quot;serial --speed=115200 --word=8 --parity=no --stop=1
usb0&quot; this print it:</span></p>

<p class="MsoNormal"><span lang="EN-US">&quot;serial
port &#39;usb0&#39; is not found&quot;</span></p>

<p class="MsoNormal"><span lang="EN-US">&nbsp;</span></p>

<p class="MsoNormal"><span lang="EN-US">My computer
is an Acer c710-2847 and it has a chromium OS, I wanted to add the seaBios to
install Ubuntu from USB, but I overwrote the flash ROM and now my computer will
not start, the seaBios not working. Not even shows me the options to choose...
therefore I can&rsquo;t read the USB. I don&rsquo;t know what to do; I don&rsquo;t know how to
come back to &quot;Chrome OS&quot; and I can&rsquo;t boot from the USB ...the only
option is to use the GRUB2 command-line but I don&rsquo;t know how to use the serial
usb on grub2</span></p><div><br></div><div>I thank you so much<br></div><div><br></div>-- <br><div dir="ltr"><i><font face="times new roman, serif">Juan David Alejandro Cadena Cedano</font></i></div>
</div></div>

--047d7b33d050c34d3e04f2778cce--

