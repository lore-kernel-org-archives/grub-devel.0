Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0OVB-0005Ca-T7
	for mharc-grub-devel@gnu.org; Sat, 02 May 2009 19:20:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0OVB-0005CV-3b
	for grub-devel@gnu.org; Sat, 02 May 2009 19:20:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0OV5-00059m-KU
	for grub-devel@gnu.org; Sat, 02 May 2009 19:20:11 -0400
Received: from [199.232.76.173] (port=51989 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0OV5-00059j-FQ
	for grub-devel@gnu.org; Sat, 02 May 2009 19:20:07 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:56779)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M0OV4-0008DZ-V4
	for grub-devel@gnu.org; Sat, 02 May 2009 19:20:07 -0400
Received: by ewy6 with SMTP id 6so3178964ewy.42
	for <grub-devel@gnu.org>; Sat, 02 May 2009 16:20:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=liVgQ8WOEJIlYGkO8HcpzlhFlJbzrXByOOvYKt+8gX4=;
	b=IK+Ow+ErS2hqk4SVGhwI8dCxL9dIKWdlKi2nSRPvucZv9QvRfPLHYuzKRcPpJvc2Wj
	St0scgrdBHi7rLwcbiKbvNlSPjTL4kibiPw9Y1EfVVhVeI8i5kjAl49IHcf2TWcpCv1Z
	5kyxroROYsxaZDWMs8418qAdpkqE+ojp1hIAM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=U3PVmZ5qUPZJ9a8TjPtmV2diUy7JWS661Tz/vRMLvPxWdPo8CySVWT2fRreBqWk/9Y
	EojrmARTN1SBz2+AGORqdS2yb0feEWBr6E3haQIIec2I8pqTvH/fOf4PTP/2vhZ21S5i
	G112ahs1OFJr+JzdXgmrir6MY3n9O1LTJ8zuM=
MIME-Version: 1.0
Received: by 10.210.78.16 with SMTP id a16mr4454976ebb.74.1241306405147; Sat, 
	02 May 2009 16:20:05 -0700 (PDT)
In-Reply-To: <d7ead6de0904271237g60e0839cj9cc61d5dbea27620@mail.gmail.com>
References: <49E10653.70705@gmail.com>
	<d7ead6de0904271237g60e0839cj9cc61d5dbea27620@mail.gmail.com>
Date: Sun, 3 May 2009 01:20:05 +0200
Message-ID: <d7ead6de0905021620m55edd839s2f3c4452f34cd2e0@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd1eb705613750468f62bca
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ACPI spoofing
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
X-List-Received-Date: Sat, 02 May 2009 23:20:13 -0000

--000e0cd1eb705613750468f62bca
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

commited
On Mon, Apr 27, 2009 at 9:37 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Should work on EFI now
>
> On Sat, Apr 11, 2009 at 11:06 PM, phcoder <phcoder@gmail.com> wrote:
>
>> Hello, here is the patch to spoof ACPI tables. It's useful for
>> developement and debugging but also for the end-users. Unfortunately many
>> manufacturers ship ACPI tables that work well only with win. Fortunately now
>> linux has an interpreter which workarounds most known bugs and has an
>> ability to put dsdt on ramdisk. But it's not the case for all OS. Hence this
>> patch
>>  --
>>
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--000e0cd1eb705613750468f62bca
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br>commited<br><div class=3D"gmail_quote">On Mon, Apr 27, 2009 at 9:37 PM,=
 Vladimir &#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mai=
lto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquo=
te class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204)=
; margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Should work on EFI now <br><div><div></div><div class=3D"h5"><br><div class=
=3D"gmail_quote">On Sat, Apr 11, 2009 at 11:06 PM, phcoder <span dir=3D"ltr=
">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.=
com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Hello, here is the patch to spoof ACPI tables. It&#39;s useful for develope=
ment and debugging but also for the end-users. Unfortunately many manufactu=
rers ship ACPI tables that work well only with win. Fortunately now linux h=
as an interpreter which workarounds most known bugs and has an ability to p=
ut dsdt on ramdisk. But it&#39;s not the case for all OS. Hence this patch<=
br>

<font color=3D"#888888">
-- <br>
<br>
Regards<br>
Vladimir &#39;phcoder&#39; Serbinenko<br>
</font></blockquote></div><br><br clear=3D"all"><br></div></div><font color=
=3D"#888888">-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br>
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br>

--000e0cd1eb705613750468f62bca--


