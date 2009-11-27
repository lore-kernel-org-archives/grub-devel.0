Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDzDk-0002GC-E8
	for mharc-grub-devel@gnu.org; Fri, 27 Nov 2009 06:42:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDzDh-0002Dy-NU
	for grub-devel@gnu.org; Fri, 27 Nov 2009 06:42:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDzDb-00029p-Vj
	for grub-devel@gnu.org; Fri, 27 Nov 2009 06:42:36 -0500
Received: from [199.232.76.173] (port=57105 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDzDb-00029g-Mr
	for grub-devel@gnu.org; Fri, 27 Nov 2009 06:42:31 -0500
Received: from mail-ew0-f224.google.com ([209.85.219.224]:42936)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <robpwr@gmail.com>) id 1NDzDb-0002mB-7Z
	for grub-devel@gnu.org; Fri, 27 Nov 2009 06:42:31 -0500
Received: by ewy24 with SMTP id 24so1693976ewy.26
	for <grub-devel@gnu.org>; Fri, 27 Nov 2009 03:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:from:date:message-id
	:subject:to:content-type;
	bh=9MRKasS1UjKJ7YkwbWA8zA9AnNEu6u3zQlkBioujHvE=;
	b=yHa42HUqJpmmLTjpcw66vwqpLg5/a8TWR+Aa3LrUQWpoes55VbzFnWrlDxhJSXGWYz
	h3PNl4QAd8Cm7z8pBClpzBIE8T6cUTYaCE3tbMGFLiRo+BtLosz0tBeCqpgKV2cQURoP
	iZvQnRBt53wCqU4DddXXoN9/Pv9ls9uihMHPs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=IJyVuB2ttNM9uCIFhPQyiP8Nkr7vDwB97OdJUQFnJQInrsHwo4iCVMszqaTl+5Q5jm
	ktDZhiuBRS6qyyjNYa9+xzMegFbPThlIApb6STVVUCaPK7J1DHnCjOZQzD6KDGv3WoxI
	DFa44mTo+lHIfxIiZd1mj0AqFlyO6du27A/Eo=
MIME-Version: 1.0
Received: by 10.213.1.25 with SMTP id 25mr717432ebd.65.1259322150121; Fri, 27 
	Nov 2009 03:42:30 -0800 (PST)
From: Rob Power <robpwr@gmail.com>
Date: Fri, 27 Nov 2009 12:42:10 +0100
Message-ID: <d3f40dd70911270342k1f7e1e17r35511c148471d97e@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cdfd21a6a7237047958c999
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
X-List-Received-Date: Fri, 27 Nov 2009 11:42:38 -0000

--000e0cdfd21a6a7237047958c999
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

--000e0cdfd21a6a7237047958c999
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi to all!<br>I have a similar problem with this configuration:<br>sda1 : U=
buntu boot Partition<br>sda2 : Ubuntu Encrypted root<br>sda3 : Windows XP (=
other people have same problem with Vista) encrypted with Truecrypt.<br>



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

--000e0cdfd21a6a7237047958c999--


