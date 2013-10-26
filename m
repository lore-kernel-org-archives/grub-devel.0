Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VaAuh-0003Ue-EE
	for mharc-grub-devel@gnu.org; Sat, 26 Oct 2013 16:56:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34849)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hwpeters@jamadots.com>) id 1VaAuZ-0003UT-VH
	for grub-devel@gnu.org; Sat, 26 Oct 2013 16:56:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hwpeters@jamadots.com>) id 1VaAuT-0005mV-Pm
	for grub-devel@gnu.org; Sat, 26 Oct 2013 16:56:43 -0400
Received: from iprelaysmtp2.zcorum.com ([69.60.177.17]:39106)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hwpeters@jamadots.com>) id 1VaAuT-0005mR-KP
	for grub-devel@gnu.org; Sat, 26 Oct 2013 16:56:37 -0400
Received: from dsl-pool6-132.jamadots.com ([74.221.57.132] helo=[192.168.1.64])
	by iprelaysmtp2.zcorum.com with esmtp (Exim 4.63)
	(envelope-from <hwpeters@jamadots.com>) id 1VaANw-0005no-AZ
	for grub-devel@gnu.org; Sat, 26 Oct 2013 16:23:01 -0400
Message-ID: <526C23FA.1090202@jamadots.com>
Date: Sat, 26 Oct 2013 16:20:10 -0400
From: "Henry W. Peters" <hwpeters@jamadots.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: grub2 & uefi
Content-Type: multipart/alternative;
	boundary="------------020206070300010704070207"
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 69.60.177.17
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
X-List-Received-Date: Sat, 26 Oct 2013 20:56:50 -0000

This is a multi-part message in MIME format.
--------------020206070300010704070207
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

I am currently running Sabayon 3.10.0 with Grub2 on an external usb hd,
dual booting with Windows 8... (I believe Grub2 is on my mbr on usb hd),
& the "new" uefi bios. I am able to boot by turning off (disabling)
"secure boot," & enabling "legacy." My cpu is an AMD64, HP Pavillion
desktop, with 8GB ram, 2TB hd (which I have shrunk the Windows 8 os
partition to 1 TB, in the hopes of installing Gentoo on the other TB
partition (which has not yet transpired).

I have been trying to research ways to simplify the boot process...
there is a wiki article, specific to uefi & Sabayon... but it starts of
with:

"*This content is outdated! Sabayon now supports UEFI and UEFI Secure
Boot out of the box."
*
http://wiki.sabayon.org/index.php?title=UEFI_Boot*

*When I installed Sabayon, from the liveDVD, it would not (apparently)
install Grub (it may be possible that the initial install was not Grub
2, that is I think it's possible Grub2 was brought to me by a recent
"update" of my software) on to the efi partition (in my case /dev/sda2).

So, though I may need to go to other sources for further reference in
these regards, wondering if any one in the Grub community has any
pointer, advice, links, etc. that may help clarify... (i.e., is Grub
relevant to uefi, etc.?).

Thanks much,

Henry

--------------020206070300010704070207
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=ISO-8859-1">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    I am currently running Sabayon 3.10.0 with Grub2 on an external usb
    hd, dual booting with Windows 8... (I believe Grub2 is on my mbr on
    usb hd), &amp; the "new" uefi bios. I am able to boot by turning off
    (disabling) "secure boot," &amp; enabling "legacy." My cpu is an
    AMD64, HP Pavillion desktop, with 8GB ram, 2TB hd (which I have
    shrunk the Windows 8 os partition to 1 TB, in the hopes of
    installing Gentoo on the other TB partition (which has not yet
    transpired).<br>
    <br>
    I have been trying to research ways to simplify the boot process...
    there is a wiki article, specific to uefi &amp; Sabayon... but it
    starts of with: <br>
    <br>
    "<b>This content is outdated! Sabayon now supports UEFI and UEFI
      Secure Boot out of the box." <br>
    </b><br>
    <a class="moz-txt-link-freetext" href="http://wiki.sabayon.org/index.php?title=UEFI_Boot">http://wiki.sabayon.org/index.php?title=UEFI_Boot</a><b><br>
      <br>
    </b>When I installed Sabayon, from the liveDVD, it would not
    (apparently) install Grub (it may be possible that the initial
    install was not Grub 2, that is I think it's possible Grub2 was
    brought to me by a recent "update" of my software) on to the efi
    partition (in my case /dev/sda2). <br>
    <br>
    So, though I may need to go to other sources for further reference
    in these regards, wondering if any one in the Grub community has any
    pointer, advice, links, etc. that may help clarify... (i.e., is Grub
    relevant to uefi, etc.?).<br>
    <br>
    Thanks much,<br>
    <br>
    Henry <br>
  </body>
</html>

--------------020206070300010704070207--

