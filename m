Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R0pZM-0004tx-3c
	for mharc-grub-devel@gnu.org; Tue, 06 Sep 2011 02:55:40 -0400
Received: from eggs.gnu.org ([140.186.70.92]:35272)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1R0pZJ-0004ti-JO
	for grub-devel@gnu.org; Tue, 06 Sep 2011 02:55:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1R0pZI-0005cl-9e
	for grub-devel@gnu.org; Tue, 06 Sep 2011 02:55:37 -0400
Received: from mail-pz0-f44.google.com ([209.85.210.44]:53120)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1R0pZI-0005ch-2A
	for grub-devel@gnu.org; Tue, 06 Sep 2011 02:55:36 -0400
Received: by pzk36 with SMTP id 36so10516517pzk.17
	for <grub-devel@gnu.org>; Mon, 05 Sep 2011 23:55:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=snvmHCERUFHXd2+I3eehoIlZogd2/hdUTYt94NhN2FY=;
	b=MfMQhZHWcQ+qruMdFyCpzKria6/L9/3O41478kQkr68vZ6BCEksW7RTtoZsHSF9gys
	bXKld9fbefg6fDo6dcS57Wx0LjPPBfLlBwHdiapk6DWE48LTTejluDb/Ty9T/3ZKdjDU
	QsQKQB3DpszlwwQSxw32fA4jsKRFb0beWr4Ts=
Received: by 10.68.5.168 with SMTP id t8mr8524301pbt.93.1315292135069; Mon, 05
	Sep 2011 23:55:35 -0700 (PDT)
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.142.226.16 with HTTP; Mon, 5 Sep 2011 23:55:15 -0700 (PDT)
In-Reply-To: <1315255867.4616.61.camel@pracovna>
References: <CAOMqctR7bkfgax6nz+K9RLT5pahOUg-ZpWwtFVOQgwZ=uZzWcA@mail.gmail.com>
	<4E54C70A.8050503@gmail.com>
	<CAOMqctRQKf0e9CpTG4H8GVABWZUwrQb4+8Mos0Wnu5--FVkT-g@mail.gmail.com>
	<1315255867.4616.61.camel@pracovna>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Tue, 6 Sep 2011 08:55:15 +0200
X-Google-Sender-Auth: nldxC5PnlghAB9o7ptuNkgOMf5Y
Message-ID: <CAOMqctRO0XoW-RsNVABzYQV38KJpyJusC-ZYqAoBNze2n3iqoA@mail.gmail.com>
Subject: Re: Timeout broken with serial port
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.44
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
X-List-Received-Date: Tue, 06 Sep 2011 06:55:38 -0000

On 5 September 2011 22:51, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote:
> Hi,
>
> I think it is not GRUB related problem, more probably there is some HW
> problem on Your serial port. Try to check idle voltage on RxD pin of
> serial port (best with oscilloscope... :-) ). Or You can have some
> unwanted "leakage" between pins of connector or wires in cable (check
> resistance between wires of cable) etc.
>
> Normal serial port should NEVER do anything if there is nothing
> connected to it. According to RS232 (V24) specification there should be
> voltage in range from -12V to -3V on RxD pin in idle state (in simplest
> case there is some internal pull-up resistor connected from RxD to -Vcc
> directly inside UART or something else...).
> In this normal case nothing is received by serial port and nothing will
> be interpreted as keypress in GRUB, i.e. GRUB will boot normally.
>
> In Your case, probably something causes some noise on RxD pin or there
> is bad voltage level on RxD pin (e.g. >=3D +3V or near to 0V etc.) when
> nothing is connected - so serial port interprets it as receiving some
> character(s).
> When You connect Your serial port to another device (notebook in Your
> case), RxD is set to correct idle voltage from connected idle TxD, so
> the problem is corrected.
>
> From my long praxis with serial ports on different PCs and another
> (non-PC) devices, manufacturers very very often don't respect RS232
> (V24) specification (mainly for RxD/TxD signals voltage levels). It
> often caused bad situations, some of them were in fact the same as Your
> case.
>
> Using of DTR line is fine but if You have some HW problem on RxD line,
> there could be the same problem also on DTR (RTS, CTS ...) line and
> final effect will be the same...
> Additionally, lot of devices are working without using any additional
> link/modem state signals (i.e., only signals RxD, TxD and GND are used),
> it is simplest and almost working solution (and working well - of course
> it depends of kind of communication and it also expects that RS232
> specification is not violated and all HW is in order...).
>

FWIW I am using

       description: Motherboard
       product: DQ45CB
       vendor: Intel Corporation
       physical id: 0
       version: AAE30148-302

Since the BIOS does not support serial boot it is not tested for this
I guess. I don't have an oscilloscope so I can't tell what is going on
on the wires.

Is there some alternative to using the onboard port? Does Grub support
some serial addon cards?

Also since this seems to be a common problem with PC hardware perhaps
a warning in the manual and the configuration file should be added.

Thanks

Michal

