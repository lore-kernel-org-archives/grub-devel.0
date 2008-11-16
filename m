Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L1bre-0002VL-Bd
	for mharc-grub-devel@gnu.org; Sun, 16 Nov 2008 02:16:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L1brb-0002Uw-Sq
	for grub-devel@gnu.org; Sun, 16 Nov 2008 02:16:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L1bra-0002Uk-Kj
	for grub-devel@gnu.org; Sun, 16 Nov 2008 02:16:06 -0500
Received: from [199.232.76.173] (port=48102 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L1bra-0002Uh-FS
	for grub-devel@gnu.org; Sun, 16 Nov 2008 02:16:06 -0500
Received: from yx-out-1718.google.com ([74.125.44.154]:39944)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jonnybal@googlemail.com>) id 1L1brY-0005Yk-Oa
	for grub-devel@gnu.org; Sun, 16 Nov 2008 02:16:05 -0500
Received: by yx-out-1718.google.com with SMTP id 34so934630yxf.66
	for <grub-devel@gnu.org>; Sat, 15 Nov 2008 23:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=ylDIuvwwqwGxouPzvyVboFLKbSuuNbmz/WDwkF67vEk=;
	b=FvkZYlGAf05zBOpmRtM/sVUwtJkGv5YvOz911Ff5nRS2g30LkR41pG0cSENxhDddVg
	9wFBaV+p3y6PNX4K31uWTqFDI8fkh33g3eXQk4XKI8MaOwQL1EBM06xITBS6vTL7rkbg
	RBsMhAMsP/f8bQlYstCD2r7LHwcfBsDBhL11Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=BBEZTEIk0DiqG0UcIRPKH4FmZ4mItK0bf3dSDYPVwdh1G7iwYRCWdi0tBouRUncU+c
	zII/u+OBO3iE10kYluiUBn+AI6c35tv9RfejL9qHhekSVtYgq1zMcR85z3nbnNnEFKQf
	A7+jfd4QF9MgI6V01U/DQH7CaRSInQuBY17zQ=
Received: by 10.64.213.8 with SMTP id l8mr2610867qbg.3.1226819763264;
	Sat, 15 Nov 2008 23:16:03 -0800 (PST)
Received: by 10.64.97.4 with HTTP; Sat, 15 Nov 2008 23:16:03 -0800 (PST)
Message-ID: <ba4ed8ea0811152316r49b8d761ve2e42314a56d1ecc@mail.gmail.com>
Date: Sun, 16 Nov 2008 07:16:03 +0000
From: "Jonathan Ellis" <jonnybal@googlemail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_31162_22700708.1226819763238"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Use of root LABEL=mylabel in menu.lst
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
X-List-Received-Date: Sun, 16 Nov 2008 07:16:08 -0000

------=_Part_31162_22700708.1226819763238
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,
I had to reorganise my partitions and it was necessary to copy my root
partition and then delete the original (I won't bore you with the reasons
for this). This meant that the device id for the root partition changed
(/dev/sda1 to /dev/sda2 or something similar).

To make it easier in future I now refer to all my partitions by volume label
instead of by number. This has the advantage of making the menu.lst and
fstab (in Linux) more easily human-readable. Unfortunately it seems that the
following statements in menu.lst will not work
     groot=LABEL=mylabel
     root     LABEL=mylabel

and at boot grub gives
     *Error 11: Unrecognized device string*

This is rather odd because the following statements (from menu.lst) work
correctly
     kopt=root=LABEL=ubuntu8-04 ro
     kernel        /boot/vmlinuz-2.6.24-20-generic root=LABEL=ubuntu8-04 ro
quiet splash

so I have had to change these to
     groot=(hd0,3)
     root        (hd0,3)

Is there any way I can make these work with labels instead of numbers?
I have attached an extract from menu.lst below and fstab below.

Kind regards,
Jonathan Ellis


---------- Extract from menu.lst ---------------------

## ## Start Default Options ##
## default kernel options
## default kernel options for automagic boot options
## If you want special options for specific kernels use kopt_x_y_z
## where x.y.z is kernel version. Minor versions can be omitted.
## e.g. kopt=root=/dev/hda1 ro
##      kopt_2_6_8=root=/dev/hdc1 ro
##      kopt_2_6_8_2_686=root=/dev/hdc2 ro
# kopt=root=LABEL=ubuntu8-04 ro

####### Irrelevant lines deleted in this email for clarity ######

## default grub root device
## e.g. groot=(hd0,0)
# groot=(hd0,3)

####### Irrelevant lines deleted in this email for clarity ######

## ## End Default Options ##

title        Ubuntu 8.04.1, kernel 2.6.24-20-generic
root        (hd0,3)
kernel        /boot/vmlinuz-2.6.24-20-generic root=LABEL=ubuntu8-04 ro quiet
splash
initrd        /boot/initrd.img-2.6.24-20-generic
quiet

####### Irrelevant lines deleted in this email for clarity ######

----------------- Linux fstab file -----------------------

# /etc/fstab: static file system information.
#
# <file system>     <mount point>           <type>      <options>
    <dump>  <pass>
proc                /proc                   proc        defaults
    0    0
LABEL=ubuntu8-04    /                ext3
relatime,errors=remount-ro    0    1
LABEL=grub        /boot/grub            ext3        nodev,nosuid
0    2
LABEL=home        /home                ext3        nodev,nosuid
0    2
LABEL=swap2        none                    swap        sw
    0    0

LABEL=extraspace    /media/extraspace        ext3        nodev,nosuid
        0    2
LABEL=spare        /media/spare            ext3        nodev,nosuid
    0    2
LABEL=winxp        /mnt/winxp            ntfs        nodev,nosuid
    0     2

/dev/scd0           /media/cdrom0           udf,iso9660
user,noauto,exec,utf8        0    0
/dev/fd0            /media/floppy0          auto
rw,user,noauto,exec,utf8    0    0

------=_Part_31162_22700708.1226819763238
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,<br>I had to reorganise my partitions and it was necessary to copy my root partition and then delete the original (I won&#39;t bore you with the reasons for this). This meant that the device id for the root partition changed (/dev/sda1 to /dev/sda2 or something similar).<br>
<br>To make it easier in future I now refer to all my partitions by volume label instead of by number. This has the advantage of making the menu.lst and fstab (in Linux) more easily human-readable. Unfortunately it seems that the following statements in menu.lst will not work<br>
&nbsp;&nbsp;&nbsp;&nbsp; groot=LABEL=mylabel<br>&nbsp;&nbsp;&nbsp;&nbsp; root&nbsp;&nbsp;&nbsp;&nbsp; LABEL=mylabel<br><br>and at boot grub gives <br>&nbsp;&nbsp;&nbsp;&nbsp; <strong>Error 11: Unrecognized device string</strong><br><br>This is rather odd because the following statements (from menu.lst) work correctly<br>
&nbsp;&nbsp;&nbsp;&nbsp; kopt=root=LABEL=ubuntu8-04 ro<br>&nbsp;&nbsp;&nbsp;&nbsp; kernel&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/vmlinuz-2.6.24-20-generic root=LABEL=ubuntu8-04 ro quiet splash<br><br>so I have had to change these to <br>&nbsp;&nbsp;&nbsp;&nbsp; groot=(hd0,3)<br>&nbsp;&nbsp;&nbsp;&nbsp; root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,3)<br>
<br>Is there any way I can make these work with labels instead of numbers?<br>I have attached an extract from menu.lst below and fstab below.<br><br>Kind regards,<br>Jonathan Ellis<br><br><br>---------- Extract from menu.lst ---------------------<br>
<br>## ## Start Default Options ##<br>## default kernel options<br>## default kernel options for automagic boot options<br>## If you want special options for specific kernels use kopt_x_y_z<br>## where x.y.z is kernel version. Minor versions can be omitted.<br>
## e.g. kopt=root=/dev/hda1 ro<br>##&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; kopt_2_6_8=root=/dev/hdc1 ro<br>##&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; kopt_2_6_8_2_686=root=/dev/hdc2 ro<br># kopt=root=LABEL=ubuntu8-04 ro<br><br>####### Irrelevant lines deleted in this email for clarity ######<br>
<br>## default grub root device<br>## e.g. groot=(hd0,0)<br># groot=(hd0,3)<br><br>####### Irrelevant lines deleted in this email for clarity ######<br><br>## ## End Default Options ##<br><br>title&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; Ubuntu 8.04.1, kernel 2.6.24-20-generic<br>
root&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; (hd0,3)<br>kernel&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/vmlinuz-2.6.24-20-generic root=LABEL=ubuntu8-04 ro quiet splash<br>initrd&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/initrd.img-2.6.24-20-generic<br>quiet<br><br>####### Irrelevant lines deleted in this email for clarity ######<br>
<br>----------------- Linux fstab file -----------------------<br><br># /etc/fstab: static file system information.<br>#<br># &lt;file system&gt; &nbsp;&nbsp;&nbsp; &lt;mount point&gt;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &lt;type&gt;&nbsp; &nbsp;&nbsp;&nbsp; &lt;options&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &lt;dump&gt;&nbsp; &lt;pass&gt;<br>
proc&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /proc&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; proc&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; defaults&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp; 0<br>LABEL=ubuntu8-04&nbsp;&nbsp;&nbsp; /&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; ext3&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; relatime,errors=remount-ro&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp; 1<br>LABEL=grub&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /boot/grub&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; ext3&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; nodev,nosuid&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp; 2<br>
LABEL=home&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /home&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; ext3&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; nodev,nosuid&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp; 2<br>LABEL=swap2&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; none&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; swap&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; sw&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp; 0<br><br>LABEL=extraspace&nbsp;&nbsp;&nbsp; /media/extraspace&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; ext3&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; nodev,nosuid &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp; 2<br>
LABEL=spare&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /media/spare&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; ext3&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; nodev,nosuid&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp; 2<br>LABEL=winxp&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /mnt/winxp&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; ntfs&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; nodev,nosuid &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 0 &nbsp;&nbsp;&nbsp; 2<br><br>/dev/scd0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /media/cdrom0&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; udf,iso9660 &nbsp;&nbsp;&nbsp; user,noauto,exec,utf8&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp; 0<br>
/dev/fd0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /media/floppy0&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; auto&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; rw,user,noauto,exec,utf8&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp; 0<br><br><br><br>

------=_Part_31162_22700708.1226819763238--


