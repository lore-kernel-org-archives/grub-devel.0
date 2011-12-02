Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RWMWS-0003qN-RS
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2011 01:23:00 -0500
Received: from eggs.gnu.org ([140.186.70.92]:33263)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RWMWP-0003nT-Ky
	for grub-devel@gnu.org; Fri, 02 Dec 2011 01:22:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RWMWO-0006cR-7L
	for grub-devel@gnu.org; Fri, 02 Dec 2011 01:22:57 -0500
Received: from mail-pz0-f41.google.com ([209.85.210.41]:38300)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RWMWN-0006cN-TX
	for grub-devel@gnu.org; Fri, 02 Dec 2011 01:22:56 -0500
Received: by daek6 with SMTP id k6so1436939dae.0
	for <grub-devel@gnu.org>; Thu, 01 Dec 2011 22:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	bh=ZA4+PLljV3cZ/TwOs7rJGSGio183fw9A3P151jHK9m4=;
	b=k+L99uprzoN8GEEkeJTo6kfTrdDZ4Tsdma2SbN753WC63nTgLVTbfqhZ0cWQzMchfQ
	SMMSCDBcWzseCx7ACR0esGQ+/SYucFI7R4B2per+26tfZiz1I1pMhQTKA/hrGh+r+ocV
	4lYqogechhCgxxNEZ4kTmOqtEnjlLcigKE43Y=
Received: by 10.68.39.138 with SMTP id p10mr10203365pbk.29.1322806974316; Thu,
	01 Dec 2011 22:22:54 -0800 (PST)
MIME-Version: 1.0
Received: by 10.142.50.17 with HTTP; Thu, 1 Dec 2011 22:22:33 -0800 (PST)
In-Reply-To: <4ED49F36.50905@gmail.com>
References: <4ED38BC0.6090100@gmail.com> <4ED409C8.1000307@gmail.com>
	<36DA8C1F-F042-48E9-A552-3B1C076306DA@oracle.com>
	<CAMPnHXygSyM=JuOgreKX-B33LM49S+KirM018h83mYeotJUNkw@mail.gmail.com>
	<4ED49F36.50905@gmail.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Fri, 2 Dec 2011 11:52:33 +0530
Message-ID: <CAMPnHXyyKXN1=JTAKRk67Zj2dL9VpxSv1EC1WJx8Yx=PCTTpyQ@mail.gmail.com>
Subject: Re: [PATCH, RFC, RFT] Mactel integration
To: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: multipart/alternative; boundary=bcaec51ddcfbcf7f3b04b315ff69
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 02 Dec 2011 06:22:58 -0000

--bcaec51ddcfbcf7f3b04b315ff69
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

2011/11/29 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>

> On 29.11.2011 08:25, Keshav P R wrote:
>
>> grubx64.efi is installed at /boot/efi/efi/grub2/grubx64.**efi ,  but the
>> modules are located at /boot/grub (which is $grubdir aka prefix set in
>> grubx64.efi/core.efi). But this again creates confusion for some users w=
ho
>> have to find out the "actual" prefix dir in case he/she wants to modify
>> grub.cfg and grubenv in that dir. The only way to force grub-install to
>> install "everything" in /boot/efi/efi/grub/ is to us
>>
>

>  The modules and configuration files form platform-independent part as fa=
r
> as install is concerned (it's always handles the same way). The grub.efi =
is
> the EFI specific part which needs to go where EFI expects it. /efi
> directory on ESP as its name implies stores files for EFI, perhaps some
> small config files, it is not to store our bunch of modules. It's ok to u=
se
> ESP to store modules unless they go into /efi directory but it's hard to
> say if such a long list of files will trigger any bugs in firmware
> implementation but in any case platform-independent part shouldn't go int=
o
> firmware-specific directories. We've already had issues with IEEE1275 whe=
n
> we did something similar
>

The problem i have is installing both grub2 i386-pc and x86_64-efi . Both
have /boot/grub as $grubdir . I use /boot/grub for all grub2-bios stuff and
/boot/efi/efi/grub for all grub2-efi-x86_64 related stuff. I have not seen
any issue with having modules in <UEFISYS>/efi/grub dir itself. AFAIK the
modules are platform dependent since one can't use i386-pc modules in
i386-efi and vice-versa. x86_64-efi is out of question since its a
different arch. I guess for now doing

sed 's|/boot/grub|/boot/efi/efi/grub|g' -i grub-mkconfig

will do, until you implement the platform specific subdir idea you
mentioned. Thanks for clarifying this. For me this is not an issue. But I
also maintain grub2 packages in Archlinux. What should I tell the users
(those who have both grub2-bios and grub2-efi-x86_64), use
/boot/efi/efi/grub for everything or do the sed stuff for
grub-{install,mkconfig}?

sed 's|/boot/grub|/boot/grub-efi|g' -i grub-{install,mkconfig}

TIA.

Regards.

Keshav

>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>

--bcaec51ddcfbcf7f3b04b315ff69
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">2011/11/29 Vladimir &#39;=CF=86-coder/phcoder&#3=
9; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">ph=
coder@gmail.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">

<div class=3D"im">On 29.11.2011 08:25, Keshav P R wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
grubx64.efi is installed at /boot/efi/efi/grub2/grubx64.<u></u>efi , =C2=A0=
but the modules are located at /boot/grub (which is $grubdir aka prefix set=
 in grubx64.efi/core.efi). But this again creates confusion for some users =
who have to find out the &quot;actual&quot; prefix dir in case he/she wants=
 to modify grub.cfg and grubenv in that dir. The only way to force grub-ins=
tall to install &quot;everything&quot; in /boot/efi/efi/grub/ is to us<br>

</blockquote></div></blockquote><div>=C2=A0</div><blockquote class=3D"gmail=
_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; border-left: 1px solid rgb(204,=
 204, 204); padding-left: 1ex;"><div class=3D"im"><blockquote class=3D"gmai=
l_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; border-left: 1px solid rgb(204=
, 204, 204); padding-left: 1ex;">


</blockquote></div>
The modules and configuration files form platform-independent part as far a=
s install is concerned (it&#39;s always handles the same way). The grub.efi=
 is the EFI specific part which needs to go where EFI expects it. /efi dire=
ctory on ESP as its name implies stores files for EFI, perhaps some small c=
onfig files, it is not to store our bunch of modules. It&#39;s ok to use ES=
P to store modules unless they go into /efi directory but it&#39;s hard to =
say if such a long list of files will trigger any bugs in firmware implemen=
tation but in any case platform-independent part shouldn&#39;t go into firm=
ware-specific directories. We&#39;ve already had issues with IEEE1275 when =
we did something similar<br>

<div class=3D"HOEnZb"><div class=3D"h5"></div></div></blockquote><div><br>T=
he problem i have is installing both grub2 i386-pc and x86_64-efi . Both ha=
ve /boot/grub as $grubdir . I use /boot/grub for all grub2-bios stuff and /=
boot/efi/efi/grub for all grub2-efi-x86_64 related stuff. I have not seen a=
ny issue with having modules in &lt;UEFISYS&gt;/efi/grub dir itself. AFAIK =
the modules are platform dependent since one can&#39;t use i386-pc modules =
in i386-efi and vice-versa. x86_64-efi is out of question since its a diffe=
rent arch. I guess for now doing <br>

<br>sed &#39;s|/boot/grub|/boot/efi/efi/grub|g&#39; -i grub-mkconfig<br><br=
>will do, until you implement the platform specific subdir idea you mention=
ed. Thanks for clarifying this. For me this is not an issue. But I also mai=
ntain grub2 packages in Archlinux. What should I tell the users (those who =
have both grub2-bios and grub2-efi-x86_64), use /boot/efi/efi/grub for ever=
ything or do the sed stuff for grub-{install,mkconfig}? <br>

<br>sed &#39;s|/boot/grub|/boot/grub-efi|g&#39; -i grub-{install,mkconfig}<=
br><br>TIA.<br><br>Regards.<br><br>Keshav <br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; border-left: 1px solid rgb(2=
04, 204, 204); padding-left: 1ex;">

<div class=3D"HOEnZb"><div class=3D"h5">
<br>
-- <br>
Regards<br>
Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<br>
<br>
</div></div></blockquote></div><br>

--bcaec51ddcfbcf7f3b04b315ff69--

