Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UzCcX-0006Pz-Sy
	for mharc-grub-devel@gnu.org; Tue, 16 Jul 2013 17:17:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54048)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1UzCcU-0006Jt-I3
	for grub-devel@gnu.org; Tue, 16 Jul 2013 17:17:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1UzCcT-0003DX-58
	for grub-devel@gnu.org; Tue, 16 Jul 2013 17:17:14 -0400
Received: from mail-vc0-x22c.google.com ([2607:f8b0:400c:c03::22c]:64072)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1UzCcS-0003Cx-Ui
	for grub-devel@gnu.org; Tue, 16 Jul 2013 17:17:13 -0400
Received: by mail-vc0-f172.google.com with SMTP id ib11so850968vcb.17
	for <grub-devel@gnu.org>; Tue, 16 Jul 2013 14:17:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=b5NNA5WAGU9Gm7BIGwsqaNc6QvKD8Kg65LZBi5vxJ+o=;
	b=kaQK114R/STkGk46TWIEKC6m3+PFNZwBV2Kts/W70pkJnZEnVXVaZxK1X28QRzKifJ
	rCL46hBEzV2a4ReWgfqzKU7ci3EzPw5nvBhAYvEkPRvMCIcaa5NVSfDKm3b7hqesBvyG
	HjEl+RyWVNaLbx1+7ld5NvANmmcxleT3pHfITxtNa93Qg6U5TJhA6p3QgqVVsN9Cq4Ie
	zj+Mj8Auz5VVYJnmSQSoidNNAVF35n56i4AOwXi4xyxqNyFWlLd30PyTN6I5Oswp8M9o
	feW+E8V1rX4jFkDiCS3my+CVSK8QWjn240ZMi/1RNz3xujAoadf6kaHBkChoGo3afH9V
	x+YQ==
MIME-Version: 1.0
X-Received: by 10.221.64.18 with SMTP id xg18mr1057055vcb.57.1374009430271;
	Tue, 16 Jul 2013 14:17:10 -0700 (PDT)
Received: by 10.220.163.70 with HTTP; Tue, 16 Jul 2013 14:17:10 -0700 (PDT)
In-Reply-To: <51E5888D.7070609@gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E02E16.5020404@volny.cz>
	<51E10C46.2070605@gmail.com> <51E197FC.7060905@volny.cz>
	<51E1B066.4010800@gmail.com> <51E1C52B.10204@volny.cz>
	<CALUrRGeqT560KmT6-Y_o62-v34Z8M4KM1yD2NgLcZinYP2Qz2g@mail.gmail.com>
	<CALUrRGdZJ8dVCN5mK4QFk0jB13YiUOEaHL6yC0-HFi6mE1-7kg@mail.gmail.com>
	<51E3CE3E.70009@gmail.com>
	<CALUrRGddioBmQq7nPwF4UYPMKPr0KWVs-BRMq7pqHc95hJzVaA@mail.gmail.com>
	<CALUrRGdha4rWUP8v9QJjZtfeuRcwFV2MDo5XHBKSrqHmAqDk4A@mail.gmail.com>
	<51E5888D.7070609@gmail.com>
Date: Tue, 16 Jul 2013 15:17:10 -0600
Message-ID: <CALUrRGcGZj4jPrA5N-YCMpn1r9wmQHziJo-XJjceGrFGWYJtBA@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::22c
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
X-List-Received-Date: Tue, 16 Jul 2013 21:17:15 -0000

| On Tue, Jul 16, 2013 at 11:53 AM, Vladimir '=CF=86-coder/phcoder'
Serbinenko <phcoder@gmail.com> wrote:
|
| | On 16.07.2013 15:50, Javier Vasquez wrote:
| |
| | ...
| | Having:
| |
| | GRUB_PRELOAD_MODULES=3D"ehci ohci usb_keyboard"
| |
| | and, combining with preload of usb_keyboard didn't do the magic either.=
..
|
| Try different ports and try with/without hub,
|

I'm not using an usb hub.  I have one, I might try it...  Though I
wanted to clarify I'm not using any, :-)

|
| different keyboards etc.
|

I have 2, but they are the same brand and model, so no luck with that...

One thing to mention is that the keyboard is a latam one (Spanish).
Though I can't imagine how that might affect.  Can't provide the model
(I'm not home right now), but it's an "illusion" one, similar to this
one:

http://www.google.com/imgres?imgurl=3Dhttp://www.entrale.com/images/4712318=
565268.jpg&imgrefurl=3Dhttp://www.entrale.com/product_info.php?products_id%=
3D78094&h=3D500&w=3D500&sz=3D90&tbnid=3D2xtJG8wCSE0XTM:&tbnh=3D126&tbnw=3D1=
26&zoom=3D1&usg=3D__gtuiMqsH72uP_PNqyrKiGrw8Uvo=3D&docid=3D5ExOhTcbab31bM&s=
a=3DX&ei=3DXrblUdvYHpaw4AP9goGgDw&ved=3D0CE0Q9QEwBg&dur=3D343

But latam...

|
| There is no problem on my system (but unlike you I don't use pmon).
|
| ...

Thanks,

--
Javier.

