Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F0awd-0000z5-EV
	for mharc-grub-devel@gnu.org; Sun, 22 Jan 2006 03:51:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F0awY-0000tU-Iu
	for grub-devel@gnu.org; Sun, 22 Jan 2006 03:51:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F0awV-0000qP-Pl
	for grub-devel@gnu.org; Sun, 22 Jan 2006 03:51:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F0awT-0000nz-TL
	for grub-devel@gnu.org; Sun, 22 Jan 2006 03:51:22 -0500
Received: from [64.233.184.196] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1F0b10-0006Ks-UP
	for grub-devel@gnu.org; Sun, 22 Jan 2006 03:56:03 -0500
Received: by wproxy.gmail.com with SMTP id 67so789236wri
	for <grub-devel@gnu.org>; Sun, 22 Jan 2006 00:48:40 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=G/fRPQi/VjDuAEK0nxy8wiaTtTSgk6WpYCP+N1sKLkTVr+RQJ9ii0fTaW21vb1P1LoR5sLfBuBYyXPmAs+FGy3zNIM/o7b7UUuILzB2NLV4Vwh+6/5ngEBz1e3xwKW+GOPjCB8kwKDNH8kVr/sJyzsZ8Wltjif0KXakqcCH1Pao=
Received: by 10.65.132.5 with SMTP id j5mr24831qbn;
	Sun, 22 Jan 2006 00:41:34 -0800 (PST)
Received: by 10.65.231.3 with HTTP; Sun, 22 Jan 2006 00:41:35 -0800 (PST)
Message-ID: <cad70e530601220041r229cd85n12f0dd7b514bc6c5@mail.gmail.com>
Date: Sun, 22 Jan 2006 08:41:35 +0000
From: Jago Pearce <jago25@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_18693_20320521.1137919295009"
Subject: Grub choosing IDE or SCSI / exit grub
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
X-List-Received-Date: Sun, 22 Jan 2006 08:51:28 -0000

------=_Part_18693_20320521.1137919295009
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

My linux drive is on my only SCSI disk, partition zero
and
Windows is on IDE disk , partition 1.

I have tried all combinations of hd0,0 / hd0,1 / hd1,0 etc and cannot get
grub to chainload Windows from the SCSI drive. At the moment I have to go
into the BIOs and change from SCSI to IDE to select O/S.


Also, I couldn't see a way to get grub to not boot anything and fail. This
would also have solved the problem because when SCSI fails to boot the BIOs
falls back to IDE.

Thanks for any pointers.

------=_Part_18693_20320521.1137919295009
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<div>My linux drive is on my only SCSI disk, partition zero</div>
<div>and</div>
<div>Windows is on IDE disk , partition 1.</div>
<div>&nbsp;</div>
<div>I have tried all combinations of hd0,0 / hd0,1 / hd1,0 etc and cannot =
get grub to chainload Windows from the SCSI drive. At the moment I have to =
go into the BIOs and change from SCSI to IDE to select O/S.</div>
<div>&nbsp;</div>
<div>&nbsp;</div>
<div>Also, I couldn't see a way to get grub to not boot anything and fail. =
This would also have solved the problem because when SCSI fails to boot the=
 BIOs falls back to IDE.</div>
<div>&nbsp;</div>
<div>Thanks for any pointers.</div>

------=_Part_18693_20320521.1137919295009--


