Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LLqLf-0003bZ-Vs
	for mharc-grub-devel@gnu.org; Sat, 10 Jan 2009 21:46:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LLqLd-0003bT-TE
	for grub-devel@gnu.org; Sat, 10 Jan 2009 21:46:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LLqLc-0003bH-B1
	for grub-devel@gnu.org; Sat, 10 Jan 2009 21:46:45 -0500
Received: from [199.232.76.173] (port=39516 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LLqLc-0003bE-6d
	for grub-devel@gnu.org; Sat, 10 Jan 2009 21:46:44 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12]:53315)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LLqLb-0003pG-GJ
	for grub-devel@gnu.org; Sat, 10 Jan 2009 21:46:43 -0500
Received: by bwz5 with SMTP id 5so21920863bwz.18
	for <grub-devel@gnu.org>; Sat, 10 Jan 2009 18:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=hmUOzqOYOZ4CIaXOAduLFc1JL+8abXLtJZegUEvZnlU=;
	b=L9LTgHuXqf+NbA6pQSLYWKWbDtGDfG5fwVx55f/TDJfTjGyXp3v9G+9GL0X22nC118
	OhWDsOYsYBdq8v0V65wx0LENfYUhuAkg/OaOWSFJmOE9PMN+chbPQeN8AR+b+9boNepm
	VRMvwt9TH1OuvrLJi0QncFohY7l9fBQS+1sOA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=kePnjFlMF2qnF2MEnYiocq+EjcCV1bSB6da0EBLQ9HnpH0U1r8UKurU+ERAWZ9qHwx
	ktuLog5+GBCYXzVUldwZR+e52wTqk7AWWw2vTqQLf9VxmbmMYzpFdWEM5M6gqvM7+eH9
	tVi9s+zAefUpsu85LsPofkSm8BH+tOhzsrbxE=
MIME-Version: 1.0
Received: by 10.181.11.3 with SMTP id o3mr10380966bki.172.1231642002113; Sat, 
	10 Jan 2009 18:46:42 -0800 (PST)
In-Reply-To: <48f46e890901101844j5563ad85w9d9d60ab782590c4@mail.gmail.com>
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901080402g678703a9xcd3261d16ec45427@mail.gmail.com>
	<48f46e890901101844j5563ad85w9d9d60ab782590c4@mail.gmail.com>
Date: Sun, 11 Jan 2009 13:46:42 +1100
Message-ID: <48f46e890901101846j560e82a7i3d1e6905cdcb5dfa@mail.gmail.com>
From: peter cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c5a66f06c2d304602c0018
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI Boot on MacPro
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
X-List-Received-Date: Sun, 11 Jan 2009 02:46:46 -0000

--001636c5a66f06c2d304602c0018
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

typo --with-platform=efi

On Sun, Jan 11, 2009 at 1:44 PM, peter cros <pxwpxw8@gmail.com> wrote:

> iMac8,1 - grub.efi x86_64 hangs.
>
> built and run on the imac81 --with-platfrom=efi --target=x86_64
> version 1913 and 1940 (current).
>
> Host ubuntu 810 amd64 kernel Linux im64 2.6.27-9-server #1 SMP Thu Nov 20
> 22:56:07 UTC 2008 x86_64 GNU/Linux
>
> grub.efi appears to be accepted by the firmware (started), but hangs
> immediately without any message.
> Tried with macosx bless, and with rEFIt, on HD and external usb.
>
>  This differs from the 64/32 mismatch behaviour with the refit message
> 'unsupported while loading grub.efi') or the apple boot default to MacOSX.
>
> The x86_64 reult is different - bug in the start up?
>
> I will try to get some debug info.
>

--001636c5a66f06c2d304602c0018
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

typo --with-platform=3Defi<br><br><div class=3D"gmail_quote">On Sun, Jan 11=
, 2009 at 1:44 PM, peter cros <span dir=3D"ltr">&lt;<a href=3D"mailto:pxwpx=
w8@gmail.com">pxwpxw8@gmail.com</a>&gt;</span> wrote:<br><blockquote class=
=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin=
: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
iMac8,1 - grub.efi x86_64 hangs.<br><br>built and run on the imac81 --with-=
platfrom=3Defi --target=3Dx86_64<br>version 1913 and 1940 (current).<br><br=
>Host ubuntu 810 amd64 kernel Linux im64 2.6.27-9-server #1 SMP Thu Nov 20 =
22:56:07 UTC 2008 x86_64 GNU/Linux<br>

<br>grub.efi appears to be accepted by the firmware (started), but hangs im=
mediately without any message. <br>Tried with macosx bless, and with rEFIt,=
 on HD and external usb.<br><br>&nbsp;This differs from the 64/32 mismatch =
behaviour with the refit message &#39;unsupported while loading grub.efi&#3=
9;) or the apple boot default to MacOSX. <br>

<br>The x86_64 reult is different - bug in the start up?<br><br>I will try =
to get some debug info.<br>
</blockquote></div><br>

--001636c5a66f06c2d304602c0018--


