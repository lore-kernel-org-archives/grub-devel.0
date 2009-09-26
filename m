Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrdLx-00014n-Qi
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 15:54:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrdLv-00013p-LU
	for grub-devel@gnu.org; Sat, 26 Sep 2009 15:54:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrdLq-00010y-IP
	for grub-devel@gnu.org; Sat, 26 Sep 2009 15:54:43 -0400
Received: from [199.232.76.173] (port=60018 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrdLq-00010v-DC
	for grub-devel@gnu.org; Sat, 26 Sep 2009 15:54:38 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:62257)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1MrdLp-0003p4-Qk
	for grub-devel@gnu.org; Sat, 26 Sep 2009 15:54:38 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8QJsZFi027328
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 21:54:36 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id DDE8920108
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 21:54:35 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 14183-01 for <grub-devel@gnu.org>;
	Sat, 26 Sep 2009 21:54:31 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 3F51620107
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 21:54:31 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 2276D1C0C25
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 21:54:31 +0200 (CEST)
Message-ID: <4ABE7177.5020302@zbh.uni-hamburg.de>
Date: Sat, 26 Sep 2009 21:54:31 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090923)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>	<4AB90A90.7000703@zbh.uni-hamburg.de>	<1253641375.2840.32.camel@fz.local>	<4AB90F3F.7020904@zbh.uni-hamburg.de>	<ca0f59980909221127l44459a9fucbf4730b08fe1d70@mail.gmail.com>	<4AB92F99.3020302@zbh.uni-hamburg.de>	<ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>	<4ABBBC1B.7020102@zbh.uni-hamburg.de>	<4ABE0A5A.7020709@zbh.uni-hamburg.de>
	<ca0f59980909260613q789d8064v1d664f911088d8f1@mail.gmail.com>
In-Reply-To: <ca0f59980909260613q789d8064v1d664f911088d8f1@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: AIX 4.3.2 and earlier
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
X-List-Received-Date: Sat, 26 Sep 2009 19:54:44 -0000

Hi again,

> Hi,
> 
> You can use search command to locate the root device. Something like this:
> 
> search --set /vmlinuz
> linux /vmlinuz ...
> initrd /initrd.img

Well, this does not work. I get a message about wrong search term or
something similar.

> If you use my repo, you can enable graphic mode for EFI, it even
> allows you to set a background image. Add these lines in grub.cfg:

> set gfxmode="0x0"
> loadfont /unifont.pf2
> terminal_output.gfxterm
> background_image /splash.png

Does this go on one line? Where does the image go? Root of the partition
where the grub.efi is?
I tried the lines above each on their own line, picture is on the linux
partition.


> You need to include these modules when generating grub.efi: video
> efi_fb gfxterm font png jpeg

Did that.

> unifont.pf2 is the font file, you can generate it using grub-mkfont,
> or just download it here:
> 
> http://grub4dos.sourceforge.net/unifont.pf2
> 

I left the font out for the first try. Does this hurt?

greetins,

Stefan


