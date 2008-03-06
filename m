Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JXPyb-00014L-KJ
	for mharc-grub-devel@gnu.org; Thu, 06 Mar 2008 18:58:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JXPyZ-00011I-Bd
	for grub-devel@gnu.org; Thu, 06 Mar 2008 18:58:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JXPyX-0000zP-OX
	for grub-devel@gnu.org; Thu, 06 Mar 2008 18:58:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JXPyX-0000zM-Jr
	for grub-devel@gnu.org; Thu, 06 Mar 2008 18:58:13 -0500
Received: from wx-out-0506.google.com ([66.249.82.233])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1JXPyX-0003gw-Au
	for grub-devel@gnu.org; Thu, 06 Mar 2008 18:58:13 -0500
Received: by wx-out-0506.google.com with SMTP id s7so208286wxc.24
	for <grub-devel@gnu.org>; Thu, 06 Mar 2008 15:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=14Z+kpKBpG7qPnM8DX4X2lJYv2we2ETgEdnFHkHSC3A=;
	b=plUpBSe7Cm43sSGkLpKrxQLEX7V3jKpn0FRkgC0wkLIWnJL0k+xQ665aOmsgpC5uDGJk3oL+01Z9BaIMm29VlJsgYMt4UotftrsMEPZ182rHgzY5KOz5+vgDMGfbO5npJvvcuC0D7FhQff6MY3YWY9y+W3K0In41RAgEMkG2HJs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=LN8cZ3JfTC70mtEae1tuk5/4P5FtL1i4jUX8VXdTv8N3lK15Fuhei8zVpnHE5qLqQee60QPdPENH7lrgBn9R3nbwNvdPjqzjWFvHFJlS/U2EOwoG6pkje+avtPBHJ6rU8XP4qM1GNplA73p0uXBladhsf26yH+BKBC/6PTqbDs4=
Received: by 10.70.39.18 with SMTP id m18mr487379wxm.50.1204847889946;
	Thu, 06 Mar 2008 15:58:09 -0800 (PST)
Received: by 10.70.16.20 with HTTP; Thu, 6 Mar 2008 15:58:09 -0800 (PST)
Message-ID: <5cc84b460803061558h195389b2v2a880aa0fb67b500@mail.gmail.com>
Date: Thu, 6 Mar 2008 23:58:09 +0000
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_11285_4375219.1204847889941"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] cdrom access patch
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
X-List-Received-Date: Thu, 06 Mar 2008 23:58:15 -0000

------=_Part_11285_4375219.1204847889941
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Bean wrote ..
>This patch use int 13 func 4B01 to detect cdrom. It also change the
>name of the cd device to (hdN), where N is the bios drive number.

Ah great .. just tried it and now VMWare detects the cdrom correctly

LS now lists (fd0) (hd0) and (hd31)

though the naming does seem odd

in Qemu it also works and is listed as (hd96)

Thanks for all your great work so far .. =)

------=_Part_11285_4375219.1204847889941
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>Bean wrote ..</div>
<div>&gt;This patch use int 13 func 4B01 to detect cdrom. It also change the<br>&gt;name of the cd device to (hdN), where N is the bios drive number.<br>&nbsp;</div>
<div>Ah great .. just tried it and now VMWare detects the cdrom correctly</div>
<div><br>LS&nbsp;now lists (fd0) (hd0) and (hd31)</div>
<div>&nbsp;</div>
<div>though the naming does seem odd</div>
<div>&nbsp;</div>
<div>in Qemu it also works and is listed as (hd96)</div>
<div>&nbsp;</div>
<div>Thanks for all your great work so far .. =)</div>

------=_Part_11285_4375219.1204847889941--


