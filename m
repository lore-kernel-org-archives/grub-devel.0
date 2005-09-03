Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EBXdt-0000U5-7K
	for mharc-grub-devel@gnu.org; Sat, 03 Sep 2005 09:01:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EBXdp-0000P6-A1
	for grub-devel@gnu.org; Sat, 03 Sep 2005 09:01:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EBXdl-0000M5-9u
	for grub-devel@gnu.org; Sat, 03 Sep 2005 09:01:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EBXdi-0000LB-Db
	for grub-devel@gnu.org; Sat, 03 Sep 2005 09:01:00 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EBXc6-0006rD-4l
	for grub-devel@gnu.org; Sat, 03 Sep 2005 08:59:18 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 6663CFF94DA3
	for <grub-devel@gnu.org>; Sat,  3 Sep 2005 14:55:47 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	3 Sep 05 12:55:47 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Sat, 3 Sep 2005 14:54:31 +0200
User-Agent: KMail/1.7.2
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200509031454.31833.okuji@enbug.org>
Subject: graphics mode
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
X-List-Received-Date: Sat, 03 Sep 2005 13:01:07 -0000

Today I checked the graphic console patch by Mandriva to get some idea. Their 
patch looks very similar to a patch by Conectiva or Red Hat (not surprising, 
as Mandriva = Mandrake + Conectiva).

Basically, they add these functions into GRUB Legacy:

- Set the VGA mode to 0x12 (640x480x16).

- Get font data from BIOS and attach shades to glyphs optionally.

- Put a background image and tweak the palette according to the image.

- Set the font color.

- Blink the cursor by an interrupt handler.

- Specify a viewport where the contents of a menu are shown.

I guess there is no reason that we cannot use the mode 0x12 instead of 0x10 
(640x350x16), if they can. Since the height 350 is very small, I'm willing to 
go back to 0x12. Marco, do you agree?

I don't know how important to use shades. Maybe the readability becomes too 
bad when drawing a colorful background without this kind of trick.

The palette optimization is dirty, but required when the color depth is very 
small.

Personally, I don't think cursor blinking is required. I rather prefer a 
static, reverse-color cursor, as in Emacs.

The concept of a viewport is really good, and we should implement this in GRUB 
2.


Another thing. Now I'm considering that it might be better to merge the vga 
terminal and the vesafb terminal from users' point of view. After all, 
ordinary users don't know what VGA is or what VBE is, and they do not want to 
specify such a complex thing. They just want to see a graphical interface.

So, one way is to make a graphics terminal and somehow automatically choose a 
valid mode, while still allowing an expert to specify detailed information 
via options. For example, when the user specifies nothing, GRUB can first try 
VBE and fall back to VGA.

Okuji


