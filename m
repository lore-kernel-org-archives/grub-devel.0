Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDnZa-00089G-67
	for mharc-grub-devel@gnu.org; Thu, 26 Nov 2009 18:16:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDnZY-00084I-9R
	for grub-devel@gnu.org; Thu, 26 Nov 2009 18:16:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDnZX-00081r-0Y
	for grub-devel@gnu.org; Thu, 26 Nov 2009 18:16:23 -0500
Received: from [199.232.76.173] (port=49249 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDnZW-00081j-Th
	for grub-devel@gnu.org; Thu, 26 Nov 2009 18:16:22 -0500
Received: from ey-out-1920.google.com ([74.125.78.148]:65518)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <robpwr@gmail.com>) id 1NDnZW-00011S-D5
	for grub-devel@gnu.org; Thu, 26 Nov 2009 18:16:22 -0500
Received: by ey-out-1920.google.com with SMTP id 3so313369eyh.34
	for <grub-devel@gnu.org>; Thu, 26 Nov 2009 15:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	bh=JOcCQ56LyhoOQqnGq1gKqV2JoV5tAKSj1TBFEib/auo=;
	b=CTTxUUMI4qUTJW8qj62YYPZlbN2Q5KqLYTTgepis48532sHB37cjPB9KaRy4Ov5VeV
	ELmvOCPW4PHFvevVSk/ZOifpO65otjDMF4pJhhfYWLMc8j4eY/nCE0+x4aGC1ZrtegwS
	lOrgtQrQE05sx/EwFN1NCWDVH/dgAmLjqNvhs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:from:date:x-google-sender-auth:message-id
	:subject:to:content-type;
	b=j3OSrCVIDKYQnOmXLEZ9juSP48O+OWY7QO7xc5K+qAYvgiZ1YLV4FrIEag1IPFdZSV
	u9YJztB5MbOcbOVK6GyK5eUbSGfztjjUYiv1Rrb9cJ8H/7egRsJ/DN0T8mqgmMVXx2Qf
	WNk+fM5mfA9e2Cc/sWu/BgDjfeqO0DBIeSuuU=
MIME-Version: 1.0
Sender: robpwr@gmail.com
Received: by 10.213.24.28 with SMTP id t28mr324129ebb.92.1259277380413; Thu, 
	26 Nov 2009 15:16:20 -0800 (PST)
From: Rob Power <robpwr+dev@gmail.com>
Date: Fri, 27 Nov 2009 00:15:58 +0100
X-Google-Sender-Auth: 82eabf841a0627ed
Message-ID: <d3f40dd70911261515w384114b5l732754dba6372c83@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0ce0d636eeeadb04794e5cda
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
X-List-Received-Date: Thu, 26 Nov 2009 23:16:25 -0000

--000e0ce0d636eeeadb04794e5cda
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

--000e0ce0d636eeeadb04794e5cda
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
--------------<div id=3D":7m" class=3D"ii gt">-----------------------------=
-<br><br>Now, all what I get from Truecrypt boot loader is this message:<br=
>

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
d the solution.<br>Thanks in advance.<br><font color=3D"#888888">Rob</font>=
</div>

--000e0ce0d636eeeadb04794e5cda--


