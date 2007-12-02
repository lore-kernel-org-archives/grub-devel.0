Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IyvHa-00070D-Ss
	for mharc-grub-devel@gnu.org; Sun, 02 Dec 2007 15:19:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IyvHZ-000707-9h
	for grub-devel@gnu.org; Sun, 02 Dec 2007 15:19:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IyvHW-0006zv-Rn
	for grub-devel@gnu.org; Sun, 02 Dec 2007 15:19:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IyvHW-0006zs-O3
	for grub-devel@gnu.org; Sun, 02 Dec 2007 15:19:14 -0500
Received: from py-out-1112.google.com ([64.233.166.178])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1IyvHW-0007Vk-Hh
	for grub-devel@gnu.org; Sun, 02 Dec 2007 15:19:14 -0500
Received: by py-out-1112.google.com with SMTP id a73so6254927pye
	for <grub-devel@gnu.org>; Sun, 02 Dec 2007 12:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=pRzFpFbqVrxTG13HpgrMmkflM7UfX9zPweJVp2jNcCM=;
	b=g0VFuUMqH2BNyr9qUoUkPbHhhVX7sddajYyLCVdZSKXn/oFeNM/UVR5l1T4uzpUkX0uD16zb1O6BUVOI7em+xdt4Z9Sj9oNUBvhJxc+yBy1aGfsBpGlfgD8SMwgQq4ZD969m/mWcJ324h7KxZLuZwdhLMTJSdzNbAmbGhPPn4ss=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=eQdFXc2tjVSaGzCtWlG0h5wQpko8zYKiq50ojyeMUvGnBBGGclYEskAypdFOiL6h1sMAFjS7QupWMI9tpowihMhH9MkwGxK/5NtHlq5JsvnPHuGQd4j1W6vFOT7hhVCp0M3jvVRunz43p7YH+LnG0EGayvI48UOM9TFSO7IaeTw=
Received: by 10.35.103.6 with SMTP id f6mr12043987pym.1196626753059;
	Sun, 02 Dec 2007 12:19:13 -0800 (PST)
Received: by 10.35.123.19 with HTTP; Sun, 2 Dec 2007 12:19:12 -0800 (PST)
Message-ID: <ca0f59980712021219u195c437aj4eb33a09ef32005e@mail.gmail.com>
Date: Mon, 3 Dec 2007 04:19:12 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_4430_18779700.1196626753039"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: My implementation of the grub2 boot rom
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
X-List-Received-Date: Sun, 02 Dec 2007 20:19:17 -0000

------=_Part_4430_18779700.1196626753039
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

I've written my own code for grub2 boot rom, the steps are:

1, Use make to compile romboot.S and grub-mkrom.c, it will generate
romboot.img and grub-mkrom.
2, Create kernel image core.img with grub-mkimage
3, Create rom image with grub-mkrom, like this:

grub-mkrom romboot.img core.img output_file

grub-mkrom support the following options:

 -m message         Boot message
 -t timeout            Timeout in seconds
 -k key                Hotkey
 -x edx                Value of EDX

default hotkey is SPACE, default timeout is 2 seconds.

The new code is much smaller than the romos version (only 240 bytes),
and it runs grub2 after POST, so that int 13 can be used to access the
disk.

-- 
Bean

------=_Part_4430_18779700.1196626753039
Content-Type: application/zip; name=romgrub.zip
Content-Transfer-Encoding: base64
X-Attachment-Id: f_f9q0lhrn0
Content-Disposition: attachment; filename=romgrub.zip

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
bS5jUEsFBgAAAAAFAAUAFwEAAE0WAAAAAA==
------=_Part_4430_18779700.1196626753039--


