Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqtDM-0005aM-GG
	for mharc-grub-devel@gnu.org; Wed, 01 Sep 2010 15:43:20 -0400
Received: from [140.186.70.92] (port=52516 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqtCD-0005PW-PY
	for grub-devel@gnu.org; Wed, 01 Sep 2010 15:43:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jamesinjersey@googlemail.com>) id 1OqtBz-0000M9-Cd
	for grub-devel@gnu.org; Wed, 01 Sep 2010 15:41:57 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:59457)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jamesinjersey@googlemail.com>) id 1OqtBz-0000Ld-4U
	for grub-devel@gnu.org; Wed, 01 Sep 2010 15:41:55 -0400
Received: by ewy28 with SMTP id 28so5664241ewy.0
	for <grub-devel@gnu.org>; Wed, 01 Sep 2010 12:41:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=BDzBj2vjVlAhIrURAiHjp8oL48keCxNZB0UqDpUNJcg=;
	b=PeTHaIXIb9fYOH3HhpOebGTzcUGYDiBH8dpWhjCWyhD8P1byftRFlK5M4Tyyy5GiEi
	OfSGAa7F6QY+s9GhyfjYIVYVYu1J7zUTw4cvj5J0WtDmfhxMGafe0cEvmDKw6C+wyeT9
	hZZe3Ydn3jDXsI7gZZ6TCqlpYLaJT0I+scl4k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=eEbAJ+4M9LVsBOZZNmLwQbtDBQpyb71LELCmoyR5ampybZ4HmclPlOPn6Sa38AcMd9
	C87etFwifIRH8Zt/vq13dJK4QhPbBOauI8Ph4gMtLAHj03cDgwDl4/vRyBpS0DH3bQDM
	S1ViiuMF5phi/CWbjrmB1q76pV/J123+v2Ys0=
MIME-Version: 1.0
Received: by 10.213.52.5 with SMTP id f5mr11683626ebg.35.1283370113036; Wed,
	01 Sep 2010 12:41:53 -0700 (PDT)
Received: by 10.213.30.17 with HTTP; Wed, 1 Sep 2010 12:41:52 -0700 (PDT)
In-Reply-To: <4c7e6d7b.5f82e50a.474f.ffffcf7fSMTPIN_ADDED@mx.google.com>
References: <4c7e6d7b.5f82e50a.474f.ffffcf7fSMTPIN_ADDED@mx.google.com>
Date: Wed, 1 Sep 2010 20:41:52 +0100
Message-ID: <AANLkTimzGw6H4jkEU7AsB4je3v28mAfoo6C0eb8Xey9d@mail.gmail.com>
From: James Miller <jamesinjersey@googlemail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=00c09f955c94b46240048f37e346
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub-devel Digest, Vol 79, Issue 2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 01 Sep 2010 19:43:18 -0000

--00c09f955c94b46240048f37e346
Content-Type: multipart/alternative; boundary=00c09f955c94b4622d048f37e344

--00c09f955c94b4622d048f37e344
Content-Type: text/plain; charset=ISO-8859-1

I've written an easy(ish) to understand paper on installing windows
7(primarily) and linux side by side on a gpt partitioned disk.  When I've
finished (it's from a clean install) I can boot windows from bootmgr and
when I press escape ubuntu loads but from boot using grub-pc.  I'd like to
be able to chainload the boot.img or core.img from the bootmgr with the
grub-efi-amd64 files on the efi-sys partition.  Any advice please.
Installing the grub files on the efi-sys partiion is not a problem but I
can't at the moment create a suitable boot.img that will make it to my gpt
partition.   I've tried using boot.img and core.img but I am unable to
create a chainloader that will load grub.efi.  My efi sys partition
structure is as follows - below the EFI directory is the microsoft directory
and the grub directory.  The instructions for preparing the gpt partition
etc is attached.  If you've any comments on the document I've attached then
let me know.  If you think it is ok then perhaps you could post it somewhere
for me but I'd appreciate knowing the above so I could finish writing it
myself.  Thanks.

--00c09f955c94b4622d048f37e344
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

I&#39;ve written an easy(ish) to understand paper on installing windows 7(p=
rimarily) and linux side by side on a gpt partitioned disk.=A0 When I&#39;v=
e finished (it&#39;s from a clean install) I can boot windows from bootmgr =
and when I press escape ubuntu loads but from boot using grub-pc.=A0 I&#39;=
d like to be able to chainload the boot.img or core.img from the bootmgr wi=
th the grub-efi-amd64 files on the efi-sys partition.=A0 Any advice please.=
=A0=A0 Installing the grub files on the efi-sys partiion is not a problem b=
ut I can&#39;t at the moment create a suitable boot.img that will make it t=
o my gpt partition.=A0=A0 I&#39;ve tried using boot.img and core.img but I =
am unable to create a chainloader that will load grub.efi.=A0 My efi sys pa=
rtition structure is as follows - below the EFI directory is the microsoft =
directory and the grub directory.=A0 The instructions for preparing the gpt=
 partition etc is attached.=A0 If you&#39;ve any comments on the document I=
&#39;ve attached then let me know.=A0 If you think it is ok then perhaps yo=
u could post it somewhere for me but I&#39;d appreciate knowing the above s=
o I could finish writing it myself.=A0 Thanks.<br>

--00c09f955c94b4622d048f37e344--
--00c09f955c94b46240048f37e346
Content-Type: application/vnd.openxmlformats-officedocument.wordprocessingml.document; 
	name="Installing windows 7.docx"
Content-Disposition: attachment; filename="Installing windows 7.docx"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gdklbc7u0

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
--00c09f955c94b46240048f37e346--

