Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R12NN-0004g6-Pl
	for mharc-grub-devel@gnu.org; Tue, 06 Sep 2011 16:36:09 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33874)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1R12NI-0004fS-Ju
	for grub-devel@gnu.org; Tue, 06 Sep 2011 16:36:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1R12NH-0007Jg-BB
	for grub-devel@gnu.org; Tue, 06 Sep 2011 16:36:04 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:41120)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1R12NH-0007JV-6J
	for grub-devel@gnu.org; Tue, 06 Sep 2011 16:36:03 -0400
Received: by wyi11 with SMTP id 11so5601354wyi.0
	for <grub-devel@gnu.org>; Tue, 06 Sep 2011 13:36:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=FGMRlwdYUGp+LOJ8lUEQneoAutpJIxO3gXUCFeb1tmk=;
	b=mL+LylnaAHNSJusjoGwD0HG9sPW9mSW14ILcM3bxy5n+sltcn3Yg8GAwzBEZaV09CR
	w+SvxnvksSLa4+17rziLYPphWZfIKCrOgaylBLFtGf/9jwFBI6LXBfHuHeVRTTyE/1tV
	8NUmNV5ngVUos+vePcS1TOWjzZYx6hSPBr2QY=
MIME-Version: 1.0
Received: by 10.216.131.134 with SMTP id m6mr5203669wei.78.1315341361676; Tue,
	06 Sep 2011 13:36:01 -0700 (PDT)
Received: by 10.216.2.203 with HTTP; Tue, 6 Sep 2011 13:36:01 -0700 (PDT)
In-Reply-To: <1315255867.4616.61.camel@pracovna>
References: <CAOMqctR7bkfgax6nz+K9RLT5pahOUg-ZpWwtFVOQgwZ=uZzWcA@mail.gmail.com>
	<4E54C70A.8050503@gmail.com>
	<CAOMqctRQKf0e9CpTG4H8GVABWZUwrQb4+8Mos0Wnu5--FVkT-g@mail.gmail.com>
	<1315255867.4616.61.camel@pracovna>
Date: Tue, 6 Sep 2011 15:36:01 -0500
Message-ID: <CAO_2OxW5fnqcdgcjfHAg2YmE_6C=Oq5Ht8TQrx2rvcd7zBWy_A@mail.gmail.com>
Subject: Re: Timeout broken with serial port
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Tue, 06 Sep 2011 20:36:08 -0000

On Mon, Sep 5, 2011 at 3:51 PM, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote:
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


An idle transmitter should be in the range -3V...-12V.  But here there
is no transmitter.  I would not be at all surprised if some hardware
implements "cable detect" using a weak pull to 0V.

Still, data shouldn't be reported by the receiver unless the voltage
is in the valid range, and the input should not be left floating
either.

