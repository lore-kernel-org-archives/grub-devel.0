Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrX5M-00013A-9A
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 09:13:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrX5L-00012d-6J
	for grub-devel@gnu.org; Sat, 26 Sep 2009 09:13:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrX5G-0000zW-6p
	for grub-devel@gnu.org; Sat, 26 Sep 2009 09:13:10 -0400
Received: from [199.232.76.173] (port=56577 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrX5G-0000zT-06
	for grub-devel@gnu.org; Sat, 26 Sep 2009 09:13:06 -0400
Received: from mail-pz0-f181.google.com ([209.85.222.181]:48881)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MrX5F-0005w9-HF
	for grub-devel@gnu.org; Sat, 26 Sep 2009 09:13:05 -0400
Received: by pzk11 with SMTP id 11so1248720pzk.14
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 06:13:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=HcrvBMYDahtqSf+i+HukRX0pwlgC5CQvSosJoOxFbXI=;
	b=mheigRTY1bDB7xX/BfU/JzDetwP8eO07u8yvED6Y903TOlfOP9YFFcDQLx/oYgj57I
	lUXbbniSDzVKfzm910qSsb4GY7CU64N2djKzQ6fz5VIbfg7q9Kvwa84n9Af9Jk8KROfp
	BAss+ufdpDYC+/uas9hpQZGUyv0s5qASCQKu4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=b4kl5yfgGUBxdsRxZJpT5SFr532Dri04Q0/8Qz7+JR+BdNm0JIPWsyFaxOqoDC9WYh
	ZwUgstJHA8gq+aEnX/p9gF4SSTHjVR3w6SV0P5ylnfSPWpAg55T7M2B5EyHgiTuc14eQ
	AbUhn0bcQUBRCJS+0wi2vf56MbVSPr9fwgZ50=
MIME-Version: 1.0
Received: by 10.140.165.21 with SMTP id n21mr32966rve.1.1253970784008; Sat, 26 
	Sep 2009 06:13:04 -0700 (PDT)
In-Reply-To: <4ABE0A5A.7020709@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>
	<4AB90A90.7000703@zbh.uni-hamburg.de>
	<1253641375.2840.32.camel@fz.local>
	<4AB90F3F.7020904@zbh.uni-hamburg.de>
	<ca0f59980909221127l44459a9fucbf4730b08fe1d70@mail.gmail.com>
	<4AB92F99.3020302@zbh.uni-hamburg.de>
	<ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>
	<4ABBBC1B.7020102@zbh.uni-hamburg.de>
	<4ABE0A5A.7020709@zbh.uni-hamburg.de>
Date: Sat, 26 Sep 2009 21:13:03 +0800
Message-ID: <ca0f59980909260613q789d8064v1d664f911088d8f1@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sat, 26 Sep 2009 13:13:11 -0000

On Sat, Sep 26, 2009 at 8:34 PM, Stefan Bienert
<bienert@zbh.uni-hamburg.de> wrote:
> Hi again,
>
> 2 days of booting with grub2 in EFI mode and still happy...
>
> Now I have several further questions:
>
> - Depending on whether an USB disk is connected, or not, the hd numbers
> change. Is there a setup to avoid changing the numbers in the entries on
> boot?

Hi,

You can use search command to locate the root device. Something like this:

search --set /vmlinuz
linux /vmlinuz ...
initrd /initrd.img

>
> - The menu is rather small, is it possible to expand the display to
> 1280x800?
>
> - Since I own a Macbook, I want my boot manager nice and shiny. How do I
> set the looks? E.g. Background image? Couldn't find helpful info in the
> manual-draft.

If you use my repo, you can enable graphic mode for EFI, it even
allows you to set a background image. Add these lines in grub.cfg:

set gfxmode="0x0"
loadfont /unifont.pf2
terminal_output.gfxterm
background_image /splash.png

You need to include these modules when generating grub.efi: video
efi_fb gfxterm font png jpeg

unifont.pf2 is the font file, you can generate it using grub-mkfont,
or just download it here:

http://grub4dos.sourceforge.net/unifont.pf2

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


