Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2e72-00047t-OD
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2009 00:56:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2e70-00047X-M8
	for grub-devel@gnu.org; Tue, 27 Oct 2009 00:56:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2e70-00047D-2P
	for grub-devel@gnu.org; Tue, 27 Oct 2009 00:56:50 -0400
Received: from [199.232.76.173] (port=39096 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2e6z-00047A-UB
	for grub-devel@gnu.org; Tue, 27 Oct 2009 00:56:49 -0400
Received: from ey-out-1920.google.com ([74.125.78.147]:20930)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ciprian.craciun@gmail.com>) id 1N2e6z-0006Wm-Dy
	for grub-devel@gnu.org; Tue, 27 Oct 2009 00:56:49 -0400
Received: by ey-out-1920.google.com with SMTP id 3so12955578eyh.34
	for <grub-devel@gnu.org>; Mon, 26 Oct 2009 21:56:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=4jGn3/iPbn29biQUIcZ3HckZD90dSMNYKMzOhwBuJiw=;
	b=U9R7VaSmGJMPB1RSvzQ7U6LeMs958CnkQ9RcOz7xHfBeR5Jv8fXRzQ7AY108dtONoW
	uQtiXSTkS6SfxEn6C3KITRIaiS1CqgUARwXDKLdoRTiBiVYzKiJ0f/v4BnY9NpDiENAO
	MXwNzc5/RUlWM6QJzPnTP/WKPehwrJfNxL/fc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=buMrb0z++mrvvpHdgUGspESeKl9g9y87TPDbWm98hRhqf7/DYI8CNZFsVH3RGlWg8t
	ULyaW2f6T5oku5hzpvT/JKpLLm1NS3L74ZP9yPZMnOS1D1gl6oKAd+DUSB7jaZ6BJCM8
	Jk+EpJi/RPQ1SVneURbflhw0tn5O2dTBpfvS0=
MIME-Version: 1.0
Received: by 10.210.9.5 with SMTP id 5mr5467782ebi.78.1256619407995; Mon, 26 
	Oct 2009 21:56:47 -0700 (PDT)
In-Reply-To: <1256593239.3276.25.camel@fz.local>
References: <8e04b5820910261401r6a54d9aao35fd4c8b09493e05@mail.gmail.com>
	<8e04b5820910261432m61c0d8a8h574ef0af35e845df@mail.gmail.com>
	<1256593239.3276.25.camel@fz.local>
Date: Tue, 27 Oct 2009 06:56:47 +0200
Message-ID: <8e04b5820910262156j2ad9e4d2w24074371d1d83d77@mail.gmail.com>
From: "Ciprian Dorin, Craciun" <ciprian.craciun@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fwd: Problems with linux and framebuffer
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
X-List-Received-Date: Tue, 27 Oct 2009 04:56:50 -0000

On Mon, Oct 26, 2009 at 11:40 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Montag, den 26.10.2009, 23:32 +0200 schrieb Ciprian Dorin, Craciun:
>> I've tried initially to send this email to the mailing list
>> without beeing subscribed. Now I've subscribed and send the email
>> again.
>>
>> =C2=A0 =C2=A0 Ciprian.
>>
>> =C2=A0 =C2=A0 P.S.: Is there any mailing list for Grub users?
>>
>
> There is help-grub@gnu.org but it's pretty low traffic and at least I'm
> not subscribed there.
> For support questions about grub2 our IRC channel is better: #grub on
> irc.freenode.net
>
>> ---------- Forwarded message ----------
>> From: Ciprian Dorin, Craciun <ciprian.craciun@gmail.com>
>> Date: Mon, Oct 26, 2009 at 11:01 PM
>> Subject: Problems with linux and framebuffer
>> To: grub-devel@gnu.org
>>
>>
>> =C2=A0 =C2=A0Hello all!
>>
>> =C2=A0 =C2=A0I've just installed Grub 1.97 on my laptop, and tried it...=
 (I've
>> installed it manualy by calling grub-mkimage and grub-setup.)
>>
>> =C2=A0 =C2=A0The problem is related with not beeing able to boot a Linux=
 kernel
>> with framebuffer... (I've already tried the gfx dance...) :) (See the
>> attached config where I've commented the lines in discussion.)
>>
>> =C2=A0 =C2=A0Can anyone send me a working grub.cfg example?
>
> grub-mkconfig should generate a gfxterm config if you have the fonts
> compiled.
> If you used grub-mkfont yourself you can use
> GRUB_FONT_PATH=3D/boot/myfont.pf2 in /etc/default/grub
> or /usr/local/default/grub depending what --prefix option was used
> to ./configure
>
> For `set gfxpayload=3D1024x768x32' or the deprecated `vga=3D0x317' to wor=
k
> you need at least `insmod vbe'
>
> --
> Felix Zielcke
> Proud Debian Maintainer and GNU GRUB developer

    My grub.cfg is created by hand, but I've followed the same
procedure as grub-mkconfig dose. Bellow is my config:

~~~~
root (hd0,1)

insmod vbe
insmod font
insmod gfxterm

set default=3D0
set timeout=3D2
set gfxmode=3D1024x768

loadfont /grub/boot/unifont.pf2
terminal_output gfxterm

menuentry "ArchLinux (2.6.30.9-erebus)" {
	set gfxpayload=3Dkeep
	linux /linux/kernels/2.6.30.9-erebus root=3D/dev/sda4 ro
}

menuentry "ArchLinux (2.6.30.9-erebus) single" {
	linux /linux/kernels/2.6.30.9-erebus root=3D/dev/sda4 ro single
}

menuentry "ArchLinux (2.6.30.5-eros)" {
	set gfxpayload=3Dkeep
	linux /linux/kernels/2.6.30.5-eros root=3D/dev/sda4 ro
}

menuentry "ArchLinux (2.6.30.5-eros) single" {
	linux /linux/kernels/2.6.30.5-eros root=3D/dev/sda4 ro single
}
~~~~

    Ciprian.


