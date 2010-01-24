Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZ6Wt-0008ME-NF
	for mharc-grub-devel@gnu.org; Sun, 24 Jan 2010 12:45:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZ6Wr-0008Ln-VF
	for grub-devel@gnu.org; Sun, 24 Jan 2010 12:45:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZ6Wm-0008L9-2D
	for grub-devel@gnu.org; Sun, 24 Jan 2010 12:45:40 -0500
Received: from [199.232.76.173] (port=40213 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZ6Wl-0008L3-Se
	for grub-devel@gnu.org; Sun, 24 Jan 2010 12:45:35 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:63178)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <skodabenz@gmail.com>) id 1NZ6Wk-0004Sa-Tp
	for grub-devel@gnu.org; Sun, 24 Jan 2010 12:45:35 -0500
Received: by bwz7 with SMTP id 7so2169347bwz.26
	for <grub-devel@gnu.org>; Sun, 24 Jan 2010 09:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:from:date:message-id
	:subject:to:content-type;
	bh=2cuciK80hKHyYITr+upam0vDZ8R0de2q6gnoz7Fyd64=;
	b=Iqfi83wUou7ZpiigiWez+5WVaIvIBfraFQbGEaKV+w6lc+Nc9wNNKS/kWMey96cVRT
	s0mEstJrGrqr728iZcs50mY5/VT3cqRXpmdimzIhmgbEhIglMLqapX5Pc/RfpJW0o7bn
	mqsbaxJ/T6cS/YDpmTpffRd2xhn1MQU0PQ0BM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=IXbS3IrGwCrJE9uNWjWuyVgLoMbHqBt5DKhuh3HB0+jpcfcG8OU7ZFIBVo+iFi4QTu
	gsuCsQssMzbtePU1zbx3gav073CjtbcA94uA2Ne1Di2/U0Nygc7I9v/U7+lryJsELyBD
	GVet5dz4x8MmebgeLUB2d1KaIDezxTmur4MTM=
MIME-Version: 1.0
Received: by 10.204.155.76 with SMTP id r12mr276875bkw.175.1264355131115; Sun, 
	24 Jan 2010 09:45:31 -0800 (PST)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Sun, 24 Jan 2010 23:15:11 +0530
Message-ID: <3c6a49541001240945u56f01b6fn405d5aa1cfcc47cf@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=0015175df2b675cad0047dec9e9a
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Changes in GRUB help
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
X-List-Received-Date: Sun, 24 Jan 2010 17:45:42 -0000

--0015175df2b675cad0047dec9e9a
Content-Type: multipart/alternative; boundary=0015175df2b675cac7047dec9e98

--0015175df2b675cac7047dec9e98
Content-Type: text/plain; charset=UTF-8

Hi, I am Keshav from India. First of all, thank you to all the GRUB and
GRUB2 developers. I am no programmer but I do know a few technical details
of a computer. I have been using GRUB2 for few months now, in both BIOS-GPT
mode and UEFI-X64-GPT mode. It is working in both modes perfectly although
some utilities like grub-mkconfig create more BIOS compatible grub.cfg and
the likes. I do not own any Apple Mac ( both PowerPC or Intel ). My UEFI is
tianocore.org EDK DUET - not EDK2 -
http://tiano-efi-duet-folder-sk.4shared.com - EDK_UEFI64 option ) . I would
like to recommend few changes and features in GRUB2 as follows :-

* Add scrolling support for help command in GRUB2 command-line (very
annoying - not able to see all possible commands) .

* Add a utility that converts grub.conf or menu.lst to grub.cfg .

* Add support for Fedora's initramfs (semi-patch attached) - name like
initramfs-2.6.31.9-174.fc12.x86_64.img .

* Add a minimalist text editor (similar to GNU nano) to edit grub.cfg using
GRUB2 command-line.

Please document grub-extras in grub.enbug.org website.

For those interested I have written few linux shell scripts that can compile
and setup GRUB2 in BIOS and/or UEFI modes. Please go to
http://grub2-linux-scripts-sk.4shared.com to download them. Feel free to
recommend changes to them, but with info as to how to do it  (I am not so
good in shell scripting either). Thank you all again.

--0015175df2b675cac7047dec9e98
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi, I am Keshav from India. First of all, thank you to all the GRUB and GRU=
B2 developers. I am no
programmer but I do know a few technical details of a computer. I have been=
 using GRUB2 for few months now, in both BIOS-GPT mode and UEFI-X64-GPT mod=
e. It is working in both modes perfectly although some utilities like grub-=
mkconfig create more BIOS compatible grub.cfg and the likes. I do not own a=
ny Apple Mac ( both PowerPC or Intel ). My UEFI is <a href=3D"http://tianoc=
ore.org">tianocore.org</a> EDK DUET - not EDK2 - <a href=3D"http://tiano-ef=
i-duet-folder-sk.4shared.com">http://tiano-efi-duet-folder-sk.4shared.com</=
a> - EDK_UEFI64 option ) . I would like to recommend few changes and featur=
es in GRUB2 as follows :-<br>

<br>* Add scrolling support for help command in GRUB2 command-line (very an=
noying - not able to see all possible commands) .<br><br>* Add a utility th=
at converts grub.conf or menu.lst to grub.cfg .<br><br>* Add support for Fe=
dora&#39;s initramfs (semi-patch attached) - name like initramfs-2.6.31.9-1=
74.fc12.x86_64.img .<br>

<br>* Add a minimalist text editor (similar to GNU nano) to edit grub.cfg u=
sing GRUB2 command-line.<br><br>Please document grub-extras in <a href=3D"h=
ttp://grub.enbug.org">grub.enbug.org</a> website.<br><br>For those interest=
ed I have written few linux shell scripts that can compile and setup GRUB2 =
in BIOS and/or UEFI modes. Please go to <a href=3D"http://grub2-linux-scrip=
ts-sk.4shared.com">http://grub2-linux-scripts-sk.4shared.com</a> to downloa=
d them. Feel free to recommend changes to them, but with info as to how to =
do it=C2=A0 (I am not so good in shell scripting either). Thank you all aga=
in.<br>


--0015175df2b675cac7047dec9e98--
--0015175df2b675cad0047dec9e9a
Content-Type: application/octet-stream; name="grub-1.97.1-initramfs.patch"
Content-Disposition: attachment; filename="grub-1.97.1-initramfs.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g4u3uaqg0

ZGlmZiAtdU5yIGdydWItMS45Ny4xLW9yaWcvdXRpbC9ncnViLmQvMTBfbGludXguaW4gZ3J1Yi0x
Ljk3LjEvdXRpbC9ncnViLmQvMTBfbGludXguaW4KLQkgICAiaW5pdHJkLSR7YWx0X3ZlcnNpb259
LmltZyIgImluaXRyZC0ke2FsdF92ZXJzaW9ufSI7IGRvCisJICAgImluaXRyZC0ke2FsdF92ZXJz
aW9ufS5pbWciICJpbml0cmQtJHthbHRfdmVyc2lvbn0iIFwKKyAgICAgICAgICAgImluaXRyYW1m
cy0ke3ZlcnNpb259LmltZyIgOyBkbwo=
--0015175df2b675cad0047dec9e9a--


