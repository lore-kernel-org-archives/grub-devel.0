Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RJALJ-0004aR-Bq
	for mharc-grub-devel@gnu.org; Wed, 26 Oct 2011 16:44:57 -0400
Received: from eggs.gnu.org ([140.186.70.92]:34870)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RJALF-0004XT-1O
	for grub-devel@gnu.org; Wed, 26 Oct 2011 16:44:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RJALC-0006AN-U2
	for grub-devel@gnu.org; Wed, 26 Oct 2011 16:44:53 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:43551)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RJALC-0006AF-PX
	for grub-devel@gnu.org; Wed, 26 Oct 2011 16:44:50 -0400
Received: by eye4 with SMTP id 4so2186623eye.0
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 13:44:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=yrNfxm4EcXzsJn/6McmXjEj7hAr9DS4nubwCgupzA7E=;
	b=PF7n48r5GTScix8dtsictWCDFI0/mMuWbHZZomTo9ilMyRsDdHWvwnoKqrro9IXPV7
	SfLJOs7qnc9s3QjFyFXU60SzSTvq437eDoKrQey436viNbOAOdyRrSRUWFPUDlusAMDx
	b+oR1xCCEPSRniJip7B2qxl8NCPKW2C+5ZDak=
Received: by 10.182.74.4 with SMTP id p4mr5740992obv.15.1319661889135; Wed, 26
	Oct 2011 13:44:49 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.182.43.8 with HTTP; Wed, 26 Oct 2011 13:44:29 -0700 (PDT)
In-Reply-To: <loom.20111013T232741-512@post.gmane.org>
References: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>
	<loom.20111013T232741-512@post.gmane.org>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Thu, 27 Oct 2011 02:14:29 +0530
Message-ID: <CAMPnHXxjWP1kes0W9_1CO8LcBxyABnH1pLwSyV51oossP6WV+A@mail.gmail.com>
Subject: Re: Add prefix option to grub-mkconfig
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d044518292024c004b039ba98
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.169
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
X-List-Received-Date: Wed, 26 Oct 2011 20:44:54 -0000

--f46d044518292024c004b039ba98
Content-Type: text/plain; charset=UTF-8

Hi all,
        As discussed in #grub irc, I think going the --boot-directory way as
phcoder suggested will lead to unnecessary complexity. I would prefer
directly mentioning the path to grub_prefix dir, as in case of uefi installs
the prefix dir could be anything (/efi/grub, /efi/grub2, /efi/grub_custom,
/efi/redhat, /efi/ubuntu etc.). Using --boot-directory in such a case also
requires --bootloader-id etc. to be provided.
       Proper GRUB_PREFIX is required for video.lst and locale_dir setting
in grub.cfg. The patch with --prefix option is at
http://pastie.org/2763921. Please give your views.

Regards.

Keshav

--f46d044518292024c004b039ba98
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi all, <br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 As discussed in #gru=
b irc, I think going the --boot-directory way as phcoder suggested will lea=
d to unnecessary complexity. I would prefer directly mentioning the path to=
 grub_prefix dir, as in case of uefi installs the prefix dir could be anyth=
ing (/efi/grub, /efi/grub2, /efi/grub_custom, /efi/redhat, /efi/ubuntu etc.=
). Using --boot-directory in such a case also requires --bootloader-id etc.=
 to be provided. <br>

=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Proper GRUB_PREFIX is required for vid=
eo.lst and locale_dir setting in grub.cfg. The patch with --prefix option i=
s at <a href=3D"http://pastie.org/2763921">http://pastie.org/2763921</a> . =
Please give your views.<br>
<br>
Regards.<br><br>Keshav<br>

--f46d044518292024c004b039ba98--

