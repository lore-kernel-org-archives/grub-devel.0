Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXfy4-0000Fj-R7
	for mharc-grub-devel@gnu.org; Wed, 20 Jan 2010 14:11:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXfy2-0000DN-6h
	for grub-devel@gnu.org; Wed, 20 Jan 2010 14:11:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXfxx-000090-Bc
	for grub-devel@gnu.org; Wed, 20 Jan 2010 14:11:49 -0500
Received: from [199.232.76.173] (port=54884 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1NXfxx-00008b-3O; Wed, 20 Jan 2010 14:11:45 -0500
Received: from mail-px0-f192.google.com ([209.85.216.192]:55693)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nando4eva@gmail.com>)
	id 1NXfxw-0007X0-PV; Wed, 20 Jan 2010 14:11:44 -0500
Received: by pxi30 with SMTP id 30so3614879pxi.14
	for <multiple recipients>; Wed, 20 Jan 2010 11:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=pRCPD5CSHssHjMcyJQbwWLb7HqhZVIrib1buVuHpD5w=;
	b=DygAnDzst9D27PcQbZYDpOM8xl7IbZYtDVAJKamSLnDHiGMHCdFWIgI30RPP01UsvY
	hwb62th1vfRlGhN2lP73vQ/oJneMsjkXyQc88jlbmHwoWNBA8HiiRKADJ+SaGbiWUfla
	mvIAlaYuJue0kUQvcUb12MEmp4iJ6+rXLBTvE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=dGxE8k9KrA5E7m6sx4Q5t9pi9FfiAd6SMxX5K2ES0lycvFLgwa8J43PtJAnIiUehDp
	pDOUyRGvoeIORy8lj5cUC4om/ubxZ996u/Uut9/KL/o9iiPCwEed2cdDr7W/lc4jMIFt
	hEE3UlZKiZFFQ35Ryu66VPONhXo3D9BQ+agXw=
MIME-Version: 1.0
Received: by 10.142.151.40 with SMTP id y40mr251200wfd.170.1264014702428; Wed, 
	20 Jan 2010 11:11:42 -0800 (PST)
Date: Thu, 21 Jan 2010 06:11:42 +1100
Message-ID: <4116f8731001201111n32870797mb84bc2b2102c146a@mail.gmail.com>
From: Nando <nando4eva@gmail.com>
To: help-grub@gnu.org, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=000e0cd2116654426a047d9d5b11
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Assistance with non-bios found HDD/cdrom booting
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
X-List-Received-Date: Wed, 20 Jan 2010 19:11:50 -0000

--000e0cd2116654426a047d9d5b11
Content-Type: text/plain; charset=ISO-8859-1

Hi Grub team,

I have connected a HDD to my optical drive port and find that Ubuntu can see
and mount that HDD. However, I'd like to be able to boot from it. If I do:
'ls'
-> shows hd0..
'insmod ata_pthru'
'insmod ntfs'
'ls'
-> shows ata0.. + additional partitions
set prefix=(ata0,1)/boot/grub

Problem is the sequence required to boot the Ubuntu or Windows partitions
off the shown ataxx partitions. I understand that Windows may need bios
INT10/INT13 services to boot, but Ubuntu does not. Can anyone list the
command sequence to boot Ubuntu off an ataxx ('insmod ata' or 'insmod
ata_pthru') non bios found IDE device?

I have also tried sbootmgr.dsk finding it sees the devices but upon
selecting the Ubuntu drive/partition off the optical port, it reboots the
system.

Any advice on how this can be done using grub2?

Nando

--000e0cd2116654426a047d9d5b11
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi Grub team,<br><br>I have connected a HDD to my optical drive port and fi=
nd that Ubuntu can see and mount that HDD. However, I&#39;d like to be able=
 to boot from it. If I do:<br>&#39;ls&#39;<br>-&gt; shows hd0..<br>&#39;ins=
mod ata_pthru&#39;<br>
&#39;insmod ntfs&#39;<br>&#39;ls&#39;<br>-&gt; shows ata0.. + additional pa=
rtitions<br>set prefix=3D(ata0,1)/boot/grub<br><br>Problem is the sequence =
required to boot the Ubuntu or Windows partitions off the shown ataxx parti=
tions. I understand that Windows may need bios INT10/INT13 services to boot=
, but Ubuntu does not. Can anyone list the command sequence to boot Ubuntu =
off an ataxx (&#39;insmod ata&#39; or &#39;insmod ata_pthru&#39;) non bios =
found IDE device?<br>
<br>I have also tried sbootmgr.dsk finding it sees the devices but upon sel=
ecting the Ubuntu drive/partition off the optical port, it reboots the syst=
em. <br><br>Any advice on how this can be done using grub2?<br><br>Nando<br=
>

--000e0cd2116654426a047d9d5b11--


