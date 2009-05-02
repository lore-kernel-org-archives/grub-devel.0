Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0OVY-0005Nk-KY
	for mharc-grub-devel@gnu.org; Sat, 02 May 2009 19:20:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0OVV-0005Me-5A
	for grub-devel@gnu.org; Sat, 02 May 2009 19:20:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0OVO-0005KU-PZ
	for grub-devel@gnu.org; Sat, 02 May 2009 19:20:31 -0400
Received: from [199.232.76.173] (port=51995 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0OVO-0005KP-KT
	for grub-devel@gnu.org; Sat, 02 May 2009 19:20:26 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:56779)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M0OVO-0008DZ-8F
	for grub-devel@gnu.org; Sat, 02 May 2009 19:20:26 -0400
Received: by mail-ew0-f162.google.com with SMTP id 6so3178964ewy.42
	for <grub-devel@gnu.org>; Sat, 02 May 2009 16:20:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=9NEF/TVvlDBSgD02LDw8QBEBiIK+FhEy9EdLD7sy5ps=;
	b=ilKurvY7x5f59FrKue+XvUsAuEkvSPUEzXL3qO+IlpQmVV/qUsYus7N9xGNIp5Fmlh
	QOwa/nEg82vR2iK11W4L0pHPHXoUpyQj5ZSftRd/2ud3k9avJJcvl8aPnu68gNhawHVg
	Zl6P1VjUGBLZSIvxMuVNOE7Lvzuixr3AnXID4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Qg9p2+etUPlGfnb4cOxoZ8rVegWeS9VBj8uGKowJm5Sdfwbt/NMZlEFEf/itUhRaTQ
	FN8wKWxwB2/9BsAvfSrgOwAwXDEKK17apRWDa/cpHOauhWBk/9dm2aNAkL6/NdSNXlX4
	6HVt82u4REyPPtP7Ummz9rBuDT3XsyeU/ewzY=
MIME-Version: 1.0
Received: by 10.210.41.14 with SMTP id o14mr1139552ebo.8.1241306425958; Sat, 
	02 May 2009 16:20:25 -0700 (PDT)
In-Reply-To: <d7ead6de0904271240j32049255te00033c6312cfc3e@mail.gmail.com>
References: <49E509D3.6080108@gmail.com>
	<d7ead6de0904271240j32049255te00033c6312cfc3e@mail.gmail.com>
Date: Sun, 3 May 2009 01:20:25 +0200
Message-ID: <d7ead6de0905021620g6459efa9r3deb6434da241f2@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c34a493a2400468f62c12
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] efiemu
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
X-List-Received-Date: Sat, 02 May 2009 23:20:34 -0000

--0015174c34a493a2400468f62c12
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

commited

On Mon, Apr 27, 2009 at 9:40 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Install scripts fixed. Additionally now skipped commands (efiemu_loadcore,
> efiemu_pnvram) are executed automatically
>
>
> On Wed, Apr 15, 2009 at 12:10 AM, phcoder <phcoder@gmail.com> wrote:
>
>> Hello here is rediff & update of my efiemu patch. Now it's patched on top
>> of following patch chain:
>> bootmove->preboot->mmap->acpi
>> Now to use it do ([32|64] means 32 for 32-bit version, 64 for 64-bit
>> version):
>> efiemu_loadcore /grub/loadcore[32|64].o
>> efiemu_pnvram [pnvram file if any]
>> efiemu_prepare
>> <commands to load OS using efiemu>
>> --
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

--0015174c34a493a2400468f62c12
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

commited<br><br><div class=3D"gmail_quote">On Mon, Apr 27, 2009 at 9:40 PM,=
 Vladimir &#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mai=
lto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquo=
te class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204)=
; margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Install scripts fixed. Additionally now skipped commands (efiemu_loadcore, =
efiemu_pnvram) are executed automatically<div><div></div><div class=3D"h5">=
<br><br><div class=3D"gmail_quote">On Wed, Apr 15, 2009 at 12:10 AM, phcode=
r <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_bla=
nk">phcoder@gmail.com</a>&gt;</span> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">Hello here is red=
iff &amp; update of my efiemu patch. Now it&#39;s patched on top of followi=
ng patch chain:<br>


bootmove-&gt;preboot-&gt;mmap-&gt;acpi<br>
Now to use it do ([32|64] means 32 for 32-bit version, 64 for 64-bit versio=
n):<br>
efiemu_loadcore /grub/loadcore[32|64].o<br>
efiemu_pnvram [pnvram file if any]<br>
efiemu_prepare<br>
&lt;commands to load OS using efiemu&gt;<br><font color=3D"#888888">
-- <br>
<br>
Regards<br>
Vladimir &#39;phcoder&#39; Serbinenko<br>
</font></blockquote></div><br><br clear=3D"all"><br></div></div><font color=
=3D"#888888">-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br>
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br>

--0015174c34a493a2400468f62c12--


