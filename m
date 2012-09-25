Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGa5W-00055r-9x
	for mharc-grub-devel@gnu.org; Tue, 25 Sep 2012 14:42:30 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52353)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1TGa5U-00054h-Da
	for grub-devel@gnu.org; Tue, 25 Sep 2012 14:42:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1TGa5T-00084n-6c
	for grub-devel@gnu.org; Tue, 25 Sep 2012 14:42:28 -0400
Received: from mail-oa0-f41.google.com ([209.85.219.41]:60048)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1TGa5T-00084j-1A
	for grub-devel@gnu.org; Tue, 25 Sep 2012 14:42:27 -0400
Received: by oagk14 with SMTP id k14so4577474oag.0
	for <grub-devel@gnu.org>; Tue, 25 Sep 2012 11:42:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=IafD2nbUUGjprJ95Z7Aikg8DkyxlLG1khQIMQeKf6sg=;
	b=eUm661KNVfYKuuwCMEbLhUqNAFqX9wm0SaInf0faJYtJH00xNejodfmgf9+juzCpm+
	b7lARjiRA7lZu4eYC4+PlcjyN4sixCHeBVLZSQlOxTy3Z7DjU+xSwELkFQ/UC0bwZC2Y
	QmtZAwgxorEuXNAjjBj9frbmo91rewfhjxyUVnxRzxd86KYNzOeMAsRJMp9BuBW01Z4D
	KnKSMRCKo+KSPM0ORM9VArv0XJ9Sv8AXI0amXAgJDYXoLvSwNt/3n50URKbMZMihnQuB
	H939jxnhKP29TOv7BqLNhJkBEmDhg1xdd1zIf+Goc2oadrS7i5lzzyFgeUlJyP+OJOi3
	56yQ==
MIME-Version: 1.0
Received: by 10.60.170.83 with SMTP id ak19mr12708876oec.113.1348598545876;
	Tue, 25 Sep 2012 11:42:25 -0700 (PDT)
Received: by 10.182.138.2 with HTTP; Tue, 25 Sep 2012 11:42:25 -0700 (PDT)
In-Reply-To: <2454CB9A-1CA0-4A60-95E8-10CF0A1975EB@colorremedies.com>
References: <CAHCtW1j=H5WRXSvoCgst5mtYnAcXH_Pa-HWz==T5TCjoUXeTvQ@mail.gmail.com>
	<CAO3UsUSR_5jgFQ5wd_72rcQSZkaeQDVBHpv7gYMcu4Kpax5R5Q@mail.gmail.com>
	<CAHCtW1gR7bWUes-P-UoOtGuatff9Q5fh53PCnYEysKZWWq-7rg@mail.gmail.com>
	<2454CB9A-1CA0-4A60-95E8-10CF0A1975EB@colorremedies.com>
Date: Tue, 25 Sep 2012 20:42:25 +0200
Message-ID: <CAHCtW1goPzO4ZNhazGAi9WfO-gKsXTuXdz6X5U4DnsZHDeWzqw@mail.gmail.com>
Subject: Re: [2.00] grub-install use on UEFI system?
From: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec54a336845884a04ca8b11fb
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.219.41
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
X-List-Received-Date: Tue, 25 Sep 2012 18:42:29 -0000

--bcaec54a336845884a04ca8b11fb
Content-Type: text/plain; charset=ISO-8859-1

2012/9/25 Chris Murphy <lists@colorremedies.com>

>
> On Sep 25, 2012, at 6:17 AM, yannubuntu@gmail.com wrote:
>
>
> With 1.99, i only had to use 'grub-install' (without any parameter, and
> not necessarily booted in EFI mode).
> It would be nice (for retrocompatibility) if 2.00 could do the same (eg it
> could guess the 32/64 architecture, and set --efi-directory to /boot/efi by
> default).
>
>
> It's not that simple. /boot/efi is just a mount point for the EFI System
> partition. grub.efi can't free float on that partition, it won't be found.
> It needs to go in /efi/grub or /efi/fedora or /efi/suse or whatever, per
> the UEFI spec. I think for upstream grub it probably would be
> <mountpoint>/efi/grub. And then each distribution can modify so their
> grub-install will place grub.efi in the distribution specific location on
> the EFI System partition.
>

Thanks Chris,

I agree that GRUB needs to know in which ESP's sub-folder (eg /efi/fedora)
it needs to create the grub*.efi file, but then i wonder:

1) why does 'grub-install' (without any parameter) work for Ubuntu12.04
(grub1.99) ?
2) why does the command indicated by Aaron for 2.00 (grub-install
--target=x86_64-efi --efi-directory="<root efi directory, eg. /boot/efi>")
does not specify this sub-folder ?

Regards
Yann

--bcaec54a336845884a04ca8b11fb
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">2012/9/25 Chris Murphy <span dir=3D"ltr"=
>&lt;<a href=3D"mailto:lists@colorremedies.com" target=3D"_blank">lists@col=
orremedies.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<div style=3D"word-wrap:break-word"><div class=3D"im"><br><div><div>On Sep =
25, 2012, at 6:17 AM, <a href=3D"mailto:yannubuntu@gmail.com" target=3D"_bl=
ank">yannubuntu@gmail.com</a> wrote:</div><blockquote type=3D"cite"><div cl=
ass=3D"gmail_quote">
<div><font color=3D"#000000"><br></font>With 1.99, i only had to use &#39;g=
rub-install&#39; (without any parameter, and not necessarily booted in EFI =
mode). <br>It would be nice (for retrocompatibility) if 2.00 could do the s=
ame (eg it could guess the 32/64 architecture, and set --efi-directory to /=
boot/efi by default).</div>
</div></blockquote><br></div></div><div>It&#39;s not that simple. /boot/efi=
 is just a mount point for the EFI System partition. grub.efi can&#39;t fre=
e float on that partition, it won&#39;t be found. It needs to go in /efi/gr=
ub or /efi/fedora or /efi/suse or whatever, per the UEFI spec. I think for =
upstream grub it probably would be &lt;mountpoint&gt;/efi/grub. And then ea=
ch distribution can modify so their grub-install will place grub.efi in the=
 distribution specific location on the EFI System partition.<br>
</div></div></blockquote><div><br>Thanks Chris,<br><br>I agree that GRUB ne=
eds to know in which ESP&#39;s sub-folder (eg /efi/fedora) it needs to crea=
te the grub*.efi file, but then i wonder:<br><br>1) why does &#39;grub-inst=
all&#39; (without any parameter) work for Ubuntu12.04 (grub1.99) ?<br>
2) why does the command indicated by Aaron for 2.00 (grub-install --target=
=3Dx86_64-efi --efi-directory=3D&quot;&lt;root efi directory,
eg. /boot/efi&gt;&quot;) does not specify this sub-folder ?<br><br>Regards<=
br>Yann <br></div></div><br>

--bcaec54a336845884a04ca8b11fb--

