Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Re7MO-0004ag-Gx
	for mharc-grub-devel@gnu.org; Fri, 23 Dec 2011 10:48:40 -0500
Received: from eggs.gnu.org ([140.186.70.92]:57673)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Re7ML-0004Zu-GL
	for grub-devel@gnu.org; Fri, 23 Dec 2011 10:48:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Re7MK-0002sE-Ew
	for grub-devel@gnu.org; Fri, 23 Dec 2011 10:48:37 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:41754)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Re7MK-0002sA-Bl
	for grub-devel@gnu.org; Fri, 23 Dec 2011 10:48:36 -0500
Received: by obcwo8 with SMTP id wo8so6279270obc.0
	for <grub-devel@gnu.org>; Fri, 23 Dec 2011 07:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=unZT9zObYGxRmGQvYIj+BI+VciPKr9hu1X+ffxDBPAI=;
	b=q/IUu4WH4CY58AJbzCJSyHHMfclIdnqRMxjwJ6Bhti0V19h2JNL1ruulHoZ5oPsCV3
	SJzVyKW8KkB6g1+73XZMZmx0j2qh9Hs0NBTAGf0xmSR4m0tvduEsUbMViTW29O1YXxt+
	QO7p1b4Filxroz3sCwxEWtdRqkNfS2V/gJZOE=
Received: by 10.182.45.102 with SMTP id l6mr13322669obm.0.1324655315288; Fri,
	23 Dec 2011 07:48:35 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.152.105 with HTTP; Fri, 23 Dec 2011 07:48:14 -0800 (PST)
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Fri, 23 Dec 2011 21:18:14 +0530
Message-ID: <CAMPnHXxB=Nd=V1tCc7pHxkvrmyMnWkHV=tjis4mUAJoBjA7yDQ@mail.gmail.com>
Subject: grub2 uefi x86_64 standalone image feature request
To: grub-devel <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d0444ef0b84840904b4c459b6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Fri, 23 Dec 2011 15:48:38 -0000

--f46d0444ef0b84840904b4c459b6
Content-Type: text/plain; charset=UTF-8

Hi,
    Is there any way to obtain the path info from which a standalone
grub.efi was launched. In case of grub-mkimage uisng --prefix="" results in
prefix being set to the dir from which the efi app was launched, but in the
standalone grub.efi the prefix is (memdisk)/boot/grub . In
(memdisk)/boot/grub/grub.cfg I added a search and configfile option that
points to the external grub.cfg (in <UEFISYS>/efi/grub/grub.cfg), but I
don't want to hardcode the grub.cfg file path in the configfile command in
the memdisk grub.cfg.

Is it possible to introduce a env var within grub2 (independent of prefix)
which gives the path (grub style) from which the grub.efi file was launched
by the firmware, so that I can do "configfile
(path_from_which_grub.efi_loaded)/grub.cfg" in (memdisk)/boot/grub/grub.cfg
in the standalone file. I want the standalone file to be be portable, no
hardcoding of path of external grub.cfg file (which is editable by the
user). Thanks in advance.

Regards.

Keshav

--f46d0444ef0b84840904b4c459b6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,<br>=C2=A0=C2=A0=C2=A0 Is there any way to obtain the path info from whi=
ch a standalone grub.efi was launched. In case of grub-mkimage uisng --pref=
ix=3D&quot;&quot; results in prefix being set to the dir from which the efi=
 app was launched, but in the standalone grub.efi the prefix is (memdisk)/b=
oot/grub . In (memdisk)/boot/grub/grub.cfg I added a search and configfile =
option that points to the external grub.cfg (in &lt;UEFISYS&gt;/efi/grub/gr=
ub.cfg), but I don&#39;t want to hardcode the grub.cfg file path in the con=
figfile command in the memdisk grub.cfg. <br>

=C2=A0<br>Is it possible to introduce a env var within grub2 (independent o=
f prefix) which gives the path (grub style) from which the grub.efi file wa=
s launched by the firmware, so that I can do &quot;configfile (path_from_wh=
ich_grub.efi_loaded)/grub.cfg&quot; in (memdisk)/boot/grub/grub.cfg in the =
standalone file. I want the standalone file to be be portable, no hardcodin=
g of path of external grub.cfg file (which is editable by the user). Thanks=
 in advance.<br>

<br>Regards.<br><br>Keshav<br>

--f46d0444ef0b84840904b4c459b6--

