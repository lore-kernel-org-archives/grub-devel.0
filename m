Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBHdv-0006MW-Q1
	for mharc-grub-devel@gnu.org; Tue, 24 Jun 2008 19:09:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBHdu-0006Lu-4O
	for grub-devel@gnu.org; Tue, 24 Jun 2008 19:09:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBHds-0006Li-T8
	for grub-devel@gnu.org; Tue, 24 Jun 2008 19:09:41 -0400
Received: from [199.232.76.173] (port=32821 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBHds-0006Lf-MS
	for grub-devel@gnu.org; Tue, 24 Jun 2008 19:09:40 -0400
Received: from fk-out-0910.google.com ([209.85.128.188]:44299)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <trantorvega@gmail.com>) id 1KBHdr-0006VW-OA
	for grub-devel@gnu.org; Tue, 24 Jun 2008 19:09:40 -0400
Received: by fk-out-0910.google.com with SMTP id 18so3010017fkq.10
	for <grub-devel@gnu.org>; Tue, 24 Jun 2008 16:09:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=SiTfvpivzewA9Ns81EzhVnMmxK5mjdVUJtSqw6Rjdrc=;
	b=GeyalwT2/gB9NlE5lZerJ9c545JdgBbdplgMmPYtKt+pNUQ/CW8x8tHGuw0b6uCd94
	JuqYrPnendllKu68UQdb7ipQe0ZUyzzoy63/a2+k/zNUbicI1Qd3wgzaQU9Tn+n62nhK
	Mpqn7Z8EYHexC+J3OsuQyUTtWR28NTHFoFigE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=MJXgcfWQR3kexlUSbmaU/kfO70efAj6Ruy/bMu8SiF/BRHjhz8HmEZACVT2xc2IdP5
	HjGea90wX1ugJPc24QCwZ9DSIeuf5rhUWcLnJeruV0T7mk8dp/r6adrkTvHZ7BNjEr7s
	Wl62Hpe0Y07YhRbu33m5np6g70QdtJ7IITLsU=
Received: by 10.78.167.12 with SMTP id p12mr3564663hue.89.1214348974136;
	Tue, 24 Jun 2008 16:09:34 -0700 (PDT)
Received: by 10.78.129.5 with HTTP; Tue, 24 Jun 2008 16:09:34 -0700 (PDT)
Message-ID: <10d077c60806241609h355c09c4x458ba5a5876b01aa@mail.gmail.com>
Date: Wed, 25 Jun 2008 01:09:34 +0200
From: "Fulvio Scapin" <trantorvega@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <10d077c60806241337k444198dale41e1bf8edba9ae7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_28063_26688008.1214348974114"
References: <48601E23.7040009@gmail.com>
	<ca0f59980806232045sa001ae0xbfe2bc1f04819edd@mail.gmail.com>
	<10d077c60806241337k444198dale41e1bf8edba9ae7@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Grub2 usb stick boot error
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
X-List-Received-Date: Tue, 24 Jun 2008 23:09:42 -0000

------=_Part_28063_26688008.1214348974114
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

USB stick with dos label:

Model: Kingston DataTraveler 2.0 (scsi)
Disco /dev/sdf: 4006MB
Dimensione del settore (logica/fisica): 512B/512B
Tabella delle partizioni: msdos

Numero  Inizio  Fine    Dimensione  Tipo      File System  Flag
 1      31,7kB  55,1MB  55,1MB      primary   ext2
 2      55,1MB  185MB   130MB       primary   fat16        lba
 3      185MB   295MB   110MB       primary   fat16        lba
 4      295MB   4003MB  3708MB      extended
 5      295MB   405MB   110MB       logical   fat16        lba



2 and 5 with same data. The 2nd partition boots, the other doesn't.

Same stick, new layout:
Model: Kingston DataTraveler 2.0 (scsi)
Disco /dev/sdf: 4006MB
Dimensione del settore (logica/fisica): 512B/512B
Tabella delle partizioni: msdos

Numero  Inizio  Fine    Dimensione  Tipo      File System  Flag
 1      31,7kB  55,1MB  55,1MB      primary   ext2
 2      55,1MB  185MB   130MB       primary   fat16        lba
 3      185MB   398MB   213MB       extended
 5      185MB   398MB   213MB       logical   fat16        lba
 4      398MB   4003MB  3606MB      primary   fat32        lba

This time 2,4 and 5 all can succeed to boot. All contain the same data.
I confess I do not quite understand.
In both cases above I chainloaded Grub 2 from Grub Legacy.

------=_Part_28063_26688008.1214348974114
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

USB stick with dos label:<br><br>Model: Kingston DataTraveler 2.0 (scsi)<br>Disco /dev/sdf: 4006MB<br>Dimensione del settore (logica/fisica): 512B/512B<br>Tabella delle partizioni: msdos<br><br>Numero&nbsp; Inizio&nbsp; Fine&nbsp;&nbsp;&nbsp; Dimensione&nbsp; Tipo&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; File System&nbsp; Flag<br>
&nbsp;1&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 31,7kB&nbsp; 55,1MB&nbsp; 55,1MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; primary&nbsp;&nbsp; ext2&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <br>&nbsp;2&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 55,1MB&nbsp; 185MB&nbsp;&nbsp; 130MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; primary&nbsp;&nbsp; fat16&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; lba <br>&nbsp;3&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 185MB&nbsp;&nbsp; 295MB&nbsp;&nbsp; 110MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; primary&nbsp;&nbsp; fat16&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; lba <br>&nbsp;4&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 295MB&nbsp;&nbsp; 4003MB&nbsp; 3708MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; extended&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <br>
&nbsp;5&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 295MB&nbsp;&nbsp; 405MB&nbsp;&nbsp; 110MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; logical&nbsp;&nbsp; fat16&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; lba <br><br><br><br>2 and 5 with same data. The 2nd partition boots, the other doesn&#39;t.<br><br>Same stick, new layout:<br>Model: Kingston DataTraveler 2.0 (scsi)<br>
Disco /dev/sdf: 4006MB<br>Dimensione del settore (logica/fisica): 512B/512B<br>Tabella delle partizioni: msdos<br><br>Numero&nbsp; Inizio&nbsp; Fine&nbsp;&nbsp;&nbsp; Dimensione&nbsp; Tipo&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; File System&nbsp; Flag<br>&nbsp;1&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 31,7kB&nbsp; 55,1MB&nbsp; 55,1MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; primary&nbsp;&nbsp; ext2&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <br>
&nbsp;2&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 55,1MB&nbsp; 185MB&nbsp;&nbsp; 130MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; primary&nbsp;&nbsp; fat16&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; lba <br>&nbsp;3&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 185MB&nbsp;&nbsp; 398MB&nbsp;&nbsp; 213MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; extended&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <br>&nbsp;5&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 185MB&nbsp;&nbsp; 398MB&nbsp;&nbsp; 213MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; logical&nbsp;&nbsp; fat16&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; lba <br>&nbsp;4&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 398MB&nbsp;&nbsp; 4003MB&nbsp; 3606MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; primary&nbsp;&nbsp; fat32&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; lba <br>
<br>This time 2,4 and 5 all can succeed to boot. All contain the same data.<br>I confess I do not quite understand.<br>In both cases above I chainloaded Grub 2 from Grub Legacy.<br><br>

------=_Part_28063_26688008.1214348974114--


