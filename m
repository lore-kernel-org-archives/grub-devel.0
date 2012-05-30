Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SZflb-0007an-34
	for mharc-grub-devel@gnu.org; Wed, 30 May 2012 06:04:35 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50357)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <christer@weinigel.se>) id 1SZflU-0007Zs-F5
	for grub-devel@gnu.org; Wed, 30 May 2012 06:04:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <christer@weinigel.se>) id 1SZflO-00040v-Sf
	for grub-devel@gnu.org; Wed, 30 May 2012 06:04:28 -0400
Received: from 37-46-169-123.customers.ownit.se ([37.46.169.123]:57207
	helo=zoo.weinigel.se) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <christer@weinigel.se>) id 1SZflO-00040M-IN
	for grub-devel@gnu.org; Wed, 30 May 2012 06:04:22 -0400
Received: from [127.0.0.1] (zoo.weinigel.se [127.0.0.1])
	by zoo.weinigel.se (Postfix) with ESMTP id C26F460D07;
	Wed, 30 May 2012 11:28:00 +0200 (CEST)
Message-ID: <4FC5E820.1060505@weinigel.se>
Date: Wed, 30 May 2012 11:28:00 +0200
From: Christer Weinigel <christer@weinigel.se>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:12.0) Gecko/20120430 Thunderbird/12.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: EHCI driver
References: <4FC491EC.8010808@weinigel.se>
	<1338331586.6016.156.camel@king.jenpiliny.cz>
In-Reply-To: <1338331586.6016.156.camel@king.jenpiliny.cz>
X-Enigmail-Version: 1.4.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 37.46.169.123
Cc: =?UTF-8?B?QWxlxaEgTmVzcnN0YQ==?= <starous@volny.cz>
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
X-List-Received-Date: Wed, 30 May 2012 10:04:33 -0000

On 2012-05-30 00:46, Ale=C5=A1 Nesrsta wrote:

>> the EHCI driver in GRUB has some known problems with low-speed transfe=
rs
>> and split transactions [1].  On older machines this is not a big probl=
em
>> since it's possible to connect low speed devices such a USB keyboard
>> directly to a port and use the UHCI driver instead.  But modern Intel
>> chipsets do not have a UHCI companion controller any more, they only
>> have a EHCI controller with a normal USB 2.0 rate matching hub
>> permanently connected to the EHCI port inside the chipset.


> In fact there could be probably only two reasons of the problem:

> - my mistake in split transfer configuration (I checked it but who
> knows...)
> - GRUB "simulation" of interrupt transfer via bulk transfers is not
> working when it is used via EHCI split transfers

>

> From my point of view it is little bit more probable the second reason.
> In this case the solution could be real implementation of interrupt
> transfers in GRUB - at least for EHCI. It may be possible even though
> GRUB is not supporting CPU interrupts but currently I have no idea/time
> to think about.


Right.  I put a USB bus analyzer on the bus and it turns out that when a
queue head  where the Endpoint Speed field is set to 01b (indicating a
_low speed_ split transaction) is put on the asynchronous schedule, what
actually comes out on the wire is a split packet saying that it is a
_full speed_ bulk transfer. So the hub sees a full speed transfer for a
low speed port (or doesn't get any intelligible response) and returns a
stall condition.

This is all according to the standards I guess since bulk transfers are
not allowed for low speed.  GRUB is wrong in asking for such a transfer
and the behavior when it does is undefined.  It's a bit surprising
though, Intel engineers must have made an extra effort to disallow low
speed bulk transfers in the EHCI controller instead of just doing what
the user asks the controller to do.

I've done a quick hack to test this, basically changed grub_ehci_find_qh
like this:

if (transfer->dev->speed =3D=3D GRUB_USB_SPEED_LOW
    && transfer->type !=3D GRUB_USB_TRANSACTION_TYPE_CONTROL)
{
    // special case to link the QH to e->qh_virt[0]
    // which is the periodic schedule
    // also set the s-mask and c-mask for interrupt transfers
}
else
{
    // the normal code to link the QH to e->qh_virt[1]
    // which is the asynchronous schedule
}

This of course crashes after a while since the queues get mixed up but
it does allow me to talk to a USB keyboard connected to a USB 2.0 hub,
and the split packets seen on the wire now correctly say that they are
interrupt transfers to a low speed device.  So it looks like GRUBs
misuse of bulk transfers instead of proper interrupt transfers is the
root cause.

> If the reason is only my mistake in EHCI code then the solution is very
> simple - find the bug and correct it... :-)

I did find one fairly obvious bug, the High-Bandwidth Pipe Multiplier
(Mult) field of endpoint characteristics have the wrong defines:

  GRUB_EHCI_MULT_ONE =3D (0 << 30),
  GRUB_EHCI_MULT_TWO =3D (0 << 30),
  GRUB_EHCI_MULT_THREE =3D (0 << 30),

They should be 1, 2 and 3 instead.  The EHCI specification says "A zero
in this field yields undefined results."  But it doesn't seem to make
any difference though.

> If You have time and related knowledges or You know somebody like that,
> You are welcome to help us - at least to find the reason of the problem
> or check the EHCI split transfer code or invent implemention of
> interrupt transfers in EHCI GRUB driver etc...


Done. :-)

Now I just have to fix up the queue management so that it properly keeps
track of QHs for two queues instead of one. And figure out if there are
any other problems.

  /Christer

