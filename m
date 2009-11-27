Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDzNX-00021d-Ci
	for mharc-grub-devel@gnu.org; Fri, 27 Nov 2009 06:52:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDzNV-00020E-Ou
	for grub-devel@gnu.org; Fri, 27 Nov 2009 06:52:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDzNS-0001yx-3t
	for grub-devel@gnu.org; Fri, 27 Nov 2009 06:52:45 -0500
Received: from [199.232.76.173] (port=42604 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDzNR-0001yT-FE
	for grub-devel@gnu.org; Fri, 27 Nov 2009 06:52:41 -0500
Received: from mail-ew0-f224.google.com ([209.85.219.224]:46105)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <robpwr@gmail.com>) id 1NDzNQ-0003hI-R6
	for grub-devel@gnu.org; Fri, 27 Nov 2009 06:52:41 -0500
Received: by ewy24 with SMTP id 24so1702368ewy.26
	for <grub-devel@gnu.org>; Fri, 27 Nov 2009 03:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:content-type;
	bh=V+vQEnwEf3UEuqR0ZuZEzzI7M3+cg9LNkrleJFEGfu8=;
	b=U0v7oSYh5dw20xPwnblv3hWRFEb7vwW4cwOF1K4cHHjd7ZUgBfbZiXTTZ8CeoIIUnI
	zrDnFFf+dGmbfZ7U75eXngygKI/eHS1ZHKaklHByw6TO76Av5elF6F0UomMJ7LYuhPX9
	DTWN6vJ1pxbSB0A2p+2L35YiczutMdKEzUjbA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=ASVeVY+b8AAJs7zf5RYGGMGoR55pqi2MWmoPjBD2XeIrI+KA67WKGev7ttzUthmLOY
	UsU/XgNtHJ/tT5gY7XFGBEYsWRnkc/NRLPKY1l9ydkBkPcz4IZ7ByjsvtYA4ssbJ7ImS
	pDnnA0z9H0x7dk7oaTDQFlj0Q4fZFuOjvmU8o=
MIME-Version: 1.0
Received: by 10.213.23.151 with SMTP id r23mr1059086ebb.63.1259322759162; Fri, 
	27 Nov 2009 03:52:39 -0800 (PST)
In-Reply-To: <d3f40dd70911270342k1f7e1e17r35511c148471d97e@mail.gmail.com>
References: <d3f40dd70911270342k1f7e1e17r35511c148471d97e@mail.gmail.com>
From: Rob Power <robpwr@gmail.com>
Date: Fri, 27 Nov 2009 12:52:19 +0100
Message-ID: <d3f40dd70911270352u242a9c13hda1d50281d30069f@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cdf93e8b7acba047958edc4
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Booting TrueCrypt Windows Hard Drive
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Nov 2009 11:52:46 -0000

--000e0cdf93e8b7acba047958edc4
Content-Type: text/plain; charset=ISO-8859-1

Hi to all!
I have a similar problem with this configuration:
sda1 : Ubuntu boot Partition
sda2 : Ubuntu Encrypted root
sda3 : Windows XP (other people have same problem with Vista) encrypted with
Truecrypt.
There's a bug report related to this problem here (
https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/484102 ) opened by
another user.

With grub-legacy everything works well: It chainloads the XP Truecrypt boot
manager from a dump file. Here's the old menu.lst.
------------------- menu.lst ---------------------------
title Windows XP
rootnoverify (hd0,2)
makeactive
chainloader (hd0,0)/truecrypt.mbr
boot
------------------------------
------------------------------

Now, all what I get from Truecrypt boot loader is this message:
"TrueCrypt Boot Loader: Load damaged! Use Rescue Disk: Repair > Options >
Restore Truecrypt Boot Loader"
Here is my actual grub.cfg entry.
-------------------- grub.cfg ---------------------------
menuentry "Windows XP" {
        insmod chain
        set root=(hd0,3)
    parttool (hd0,3) boot+
        chainloader (hd0,1)/truecrypt.mbr
-------------------------------------------------------------

How did you succeed to make it boot?
I mean, you find a way using drivemap to swap hd0 and hd1: is there a way to
use drivemap for partitions? I suppose it's only for drives.
Is there another workaround? I'll be glad to try it on my system to find the
solution.
Thanks in advance.
Rob

--000e0cdf93e8b7acba047958edc4
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><div class=3D"gmail_quote">Hi to all!<br><div><div class=3D"h5">I have =
a similar problem with this configuration:<br></div></div><div><div class=
=3D"h5">sda1 : Ubuntu boot Partition<br>sda2 : Ubuntu Encrypted root<br>sda=
3 : Windows XP (other people have same problem with Vista) encrypted with T=
ruecrypt.<br>




There&#39;s a bug report related to this problem here (<a href=3D"https://b=
ugs.launchpad.net/ubuntu/+source/grub2/+bug/484102" target=3D"_blank">https=
://bugs.launchpad.net/ubuntu/+source/grub2/+bug/484102</a> ) opened by anot=
her user.<br>



<br>
With grub-legacy everything works well: It chainloads the XP Truecrypt boot=
 manager from a dump file. Here&#39;s the old menu.lst.<br>----------------=
--- menu.lst ---------------------------<br>title Windows XP<br>rootnoverif=
y (hd0,2)<br>




makeactive<br>chainloader (hd0,0)/truecrypt.mbr<br>boot<br>----------------=
--------------<div>------------------------------<br><br>Now, all what I ge=
t from Truecrypt boot loader is this message:<br>
&quot;TrueCrypt Boot Loader: Load damaged! Use Rescue Disk: Repair &gt; Opt=
ions &gt; Restore Truecrypt Boot Loader&quot;<br>
Here is my actual grub.cfg entry.<br>-------------------- grub.cfg --------=
-------------------<br>menuentry &quot;Windows XP&quot; {<br>=A0=A0=A0=A0=
=A0=A0=A0 insmod chain<br>=A0=A0=A0=A0=A0=A0=A0 set root=3D(hd0,3)<br>=A0=
=A0=A0 parttool (hd0,3) boot+<br>=A0=A0=A0=A0=A0=A0=A0 chainloader (hd0,1)/=
truecrypt.mbr<br>




-------------------------------------------------------------<br><br>How di=
d you succeed to make it boot?<br>I
mean, you find a way using drivemap to swap hd0 and hd1: is there a way
to use drivemap for partitions? I suppose it&#39;s only for drives.<br>
Is there another workaround? I&#39;ll be glad to try it on my system to fin=
d the solution.<br>Thanks in advance.<br><font color=3D"#888888"><font colo=
r=3D"#888888">Rob</font></font></div>
</div></div></div><br>

--000e0cdf93e8b7acba047958edc4--


