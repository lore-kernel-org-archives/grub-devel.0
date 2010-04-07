Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NzdOO-00071F-VI
	for mharc-grub-devel@gnu.org; Wed, 07 Apr 2010 18:06:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NzdON-000719-SE
	for grub-devel@gnu.org; Wed, 07 Apr 2010 18:06:35 -0400
Received: from [140.186.70.92] (port=35796 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NzdOM-000711-Ig
	for grub-devel@gnu.org; Wed, 07 Apr 2010 18:06:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <ksquirrel.iv@gmail.com>) id 1NzdOL-0000JA-4y
	for grub-devel@gnu.org; Wed, 07 Apr 2010 18:06:34 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:39281)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <ksquirrel.iv@gmail.com>) id 1NzdOK-0000J5-Ri
	for grub-devel@gnu.org; Wed, 07 Apr 2010 18:06:33 -0400
Received: by vws14 with SMTP id 14so851246vws.0
	for <grub-devel@gnu.org>; Wed, 07 Apr 2010 15:06:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:received:message-id
	:subject:from:to:content-type;
	bh=c87xmvBu27poZ7YJOPus7V6Am3zoWO1irwHVzIGamLg=;
	b=d1Gmo8h0tYrrFKCm+V+rkiVqr1ze6mL4/oHRmQYY+DTL4NP7U9od5fQhbSoEzKM7H6
	XTfyE+gNRJyqbo4Xh88Xomu5J6HtLp0VDHbjETJeS9BMkUFzkYNZtOA8deDIArn9r/o/
	+9G82gvfulGvQW1B7eY6un2N5VuSQrvmb/794=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=LEMZ5bJSbhyVB7VMnH/l3BncENUQUi55RKHGO+l6VyptsBJbMxBOcSkIiW2VYTO5PU
	WBDBJPLd7hc0/zlEOzJofAR03vf19Z18qAqn3DjMRrg9jbl5PnwDwPPYyhYr0N6HoVeG
	UTha3Xr5dQl6/sUaBgp+r1PbS2Ul0I9hTqWtE=
MIME-Version: 1.0
Received: by 10.220.92.137 with HTTP; Wed, 7 Apr 2010 15:06:30 -0700 (PDT)
Date: Thu, 8 Apr 2010 01:06:30 +0300
Received: by 10.220.116.129 with SMTP id m1mr4789230vcq.7.1270677990186; Wed, 
	07 Apr 2010 15:06:30 -0700 (PDT)
Message-ID: <i2n39840bc81004071506la2f3dbc5m3bb8ae94dabad49@mail.gmail.com>
From: Dmitry Baryshev <ksquirrel.iv@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001485e772b83aa5bb0483acc6d4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub 0.97 and squashfs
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
X-List-Received-Date: Wed, 07 Apr 2010 22:06:36 -0000

--001485e772b83aa5bb0483acc6d4
Content-Type: text/plain; charset=ISO-8859-1

Hello.

I'm using grub 0.97 with some work made for squashfs support. It can read
data from squash partitions. I have one separate small ext2 partition for
all grub data. It stores menu.lst, stage* files and so on. Menu.lst points
to squashfs parttions. I can call grub-install with this ext2 partition as a
--root-directory argument without any problem, and the system boots ok.

Then I tried to discard using small ext2 partition. I booted from USB stick,
and removed ext2 partition in fdisk and made a complete repartiotioning, now
my HDD has only squashfs partitions. Then I burned a system image with my
own tools. System itself is based on Debian Squeeze.

Then I created device.map file (still booted USB stick):

$ echo "(hd0) /dev/sda" > /tmp/device.map

Then I called grub from command line

$ grub --batch --device-map=/tmp/device.map <<EOF
root (hd0,4)
setup --stage2=/boot/grub/stage2 --prefix=/boot/grub (hd0)

After that my system completely freezed for unknown reason. Any ideas why
did it happen? Maybe grub tries to write something to squashfs partition and
fails?

Thanks for help.

-- 
Regards, Krasu

--001485e772b83aa5bb0483acc6d4
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div>Hello.</div><div><br></div><div>I&#39;m using grub 0.97 with some work=
 made for squashfs support. It can read data from squash partitions. I have=
 one separate small ext2 partition for all grub data. It stores menu.lst, s=
tage* files and so on. Menu.lst points to squashfs parttions. I can call gr=
ub-install with this ext2 partition as a --root-directory argument without =
any problem, and the system boots ok.</div>
<div><br></div><div>Then I tried to discard using small ext2 partition. I b=
ooted from USB stick, and removed ext2 partition in fdisk and made a comple=
te repartiotioning, now my HDD has only squashfs partitions. Then I burned =
a system image with my own tools. System itself is based on Debian Squeeze.=
</div>
<div><br></div><div>Then I created device.map file (still booted USB stick)=
:</div><div><br></div><div>$ echo &quot;(hd0) /dev/sda&quot; &gt; /tmp/devi=
ce.map</div><div><br></div><div>Then I called grub from command line<br cle=
ar=3D"all">
</div><div><br></div><div>$ grub --batch --device-map=3D/tmp/device.map &lt=
;&lt;EOF</div><div>root (hd0,4)</div><div>setup --stage2=3D/boot/grub/stage=
2 --prefix=3D/boot/grub (hd0)</div><div><br></div><div>After that my system=
 completely freezed for unknown reason. Any ideas why did it happen? Maybe =
grub tries to write something to squashfs partition and fails?</div>
<div><br></div><div>Thanks for help.</div><div><br></div>-- <br>Regards, Kr=
asu<br>

--001485e772b83aa5bb0483acc6d4--


