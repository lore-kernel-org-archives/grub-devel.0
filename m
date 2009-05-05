Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M1EIg-0008DA-7L
	for mharc-grub-devel@gnu.org; Tue, 05 May 2009 02:38:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M1EId-0008A8-5W
	for grub-devel@gnu.org; Tue, 05 May 2009 02:38:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M1EIX-00089v-Jm
	for grub-devel@gnu.org; Tue, 05 May 2009 02:38:41 -0400
Received: from [199.232.76.173] (port=37875 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M1EIX-00089s-G2
	for grub-devel@gnu.org; Tue, 05 May 2009 02:38:37 -0400
Received: from mail-qy0-f116.google.com ([209.85.221.116]:35283)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1M1EIX-0007Gz-2R
	for grub-devel@gnu.org; Tue, 05 May 2009 02:38:37 -0400
Received: by qyk14 with SMTP id 14so8083742qyk.14
	for <grub-devel@gnu.org>; Mon, 04 May 2009 23:38:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=fmsu5qC0jI7aa7xKbeEcPqfgJgZQkEedaTd3FX/jXrw=;
	b=tE/7u0vannq5Obqz835sE9gIzXOUIn/YAmvbzzyO3RUOTcThOgizeBfyvClqfgBs3D
	I8djszRvd0DoxfbrFnZdZ25O7HuQCylh3qt2Ixc9W9qXXpPXPm6Frm4M9lhzsaNLVpu5
	liFnLeqGcomYkpuekVIMyC9eupsRDKdC9nKpU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=e9X6GZLp8BAz1mUZiTC52RQxkFEp5nzPSn0svcqylDoCdNWwCXKfZQaZh5vCIdnh9I
	65gl4FpJY4/4QLWoXl5EhZpk1u/YR8QRiDYGCT2OpCDj5qnQLB8l5VcHnM2nUhYH10D9
	xgu9FxORj/LPRlMsDaTrlid3gAJITEEIzBGmw=
MIME-Version: 1.0
Received: by 10.220.83.149 with SMTP id f21mr11247856vcl.34.1241505515771; 
	Mon, 04 May 2009 23:38:35 -0700 (PDT)
In-Reply-To: <ca0f59980905042245m608161e8q809bec47a4ad4703@mail.gmail.com>
References: <20090504192725.GA19518@thorin>
	<ca0f59980905041257g19b56822i594a87fddd94e1ad@mail.gmail.com>
	<20090504203911.GC6649@thorin>
	<ca0f59980905042245m608161e8q809bec47a4ad4703@mail.gmail.com>
Date: Tue, 5 May 2009 16:38:35 +1000
Message-ID: <48f46e890905042338n6d0e471djf3b6781baaa18084@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016364ec92441206f0469248704
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-dumpbios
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
X-List-Received-Date: Tue, 05 May 2009 06:38:43 -0000

--0016364ec92441206f0469248704
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Tue, May 5, 2009 at 3:45 PM, Bean <bean123ch@gmail.com> wrote:

> Hi,
>
> I've documented the usage of grub-dumpbios in wiki page:
>
> http://grub.enbug.org/TestingOnMacbook
>
> The commands can be placed there as well. I personally doesn't mind,
> but perhaps it would be easier for casual user to use a command
> instead of typing the dd's directly.
>
Hi,

It would be useful to have the commands engraved in the wiki, then it won't
matter what happens to grub-dumpbios, although it was handy to have it.

Cros (pxw)

--0016364ec92441206f0469248704
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Tue, May 5, 2009 at 3:45 PM, Bean <sp=
an dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.c=
om</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">
Hi,<br>
<br>
I&#39;ve documented the usage of grub-dumpbios in wiki page:<br>
<br>
<a href=3D"http://grub.enbug.org/TestingOnMacbook" target=3D"_blank">http:/=
/grub.enbug.org/TestingOnMacbook</a><br>
<br>
The commands can be placed there as well. I personally doesn&#39;t mind,<br=
>
but perhaps it would be easier for casual user to use a command<br>
instead of typing the dd&#39;s directly.<br></blockquote><div>Hi,</div><div=
><br></div><div>It would be useful to have the commands engraved in the wik=
i, then it won&#39;t matter what happens to grub-dumpbios, although it was =
handy to have it.</div>
<div>=A0</div></div>Cros (pxw)<br><br><br>

--0016364ec92441206f0469248704--


