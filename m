Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MxURz-0007km-9B
	for mharc-grub-devel@gnu.org; Mon, 12 Oct 2009 19:37:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MxURx-0007kC-5y
	for grub-devel@gnu.org; Mon, 12 Oct 2009 19:37:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MxURo-0007jA-Se
	for grub-devel@gnu.org; Mon, 12 Oct 2009 19:37:07 -0400
Received: from [199.232.76.173] (port=50361 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MxURo-0007j7-Jt
	for grub-devel@gnu.org; Mon, 12 Oct 2009 19:37:00 -0400
Received: from mail-gx0-f212.google.com ([209.85.217.212]:47027)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <btrotter@gmail.com>) id 1MxURo-0000SL-9N
	for grub-devel@gnu.org; Mon, 12 Oct 2009 19:37:00 -0400
Received: by gxk4 with SMTP id 4so10428033gxk.8
	for <grub-devel@gnu.org>; Mon, 12 Oct 2009 16:36:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=1h42Kjd1EWf1x7i1jlh4U14udah/ugviyXTdvjaJQk4=;
	b=lOxRtHSopP/FxenHl3eylRQgPi6JKl22+2Zsyxl2t+fWLzSqyBuJJHpqVW3PSTqaJW
	x6gcmDa5XPakC4ks0stkDq2w6Y5b1gZlyguWNtBwBmyqZvkECiJHwqx2O1fnNN3yOZxi
	nfmK3YR8cwno/RijJzYuVWy6E+L/yUT27WpLw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=fXSoKjHwPNg2GEEiAbhOAfs9n8Bv6tEMLiWrR+WKdAESHAueydPIynOJxIBWzqy8cg
	DiiWIMYm48N8PxwX3l6iWFPnI94ysIY4iqXgOQeghK4WA9LDHAOSPQn3bVWGLeo0pBx+
	8BdGjAjMMaRffK4lRDYgkOyEs8jeuSJwW7kn0=
MIME-Version: 1.0
Received: by 10.150.183.4 with SMTP id g4mr11137117ybf.313.1255390619050; Mon, 
	12 Oct 2009 16:36:59 -0700 (PDT)
In-Reply-To: <b2ac5deb0910120521w5ea01b0eje50500ee46ec878b@mail.gmail.com>
References: <b2ac5deb0910070652y4ebecc46o7d7cdc1012f9dbcb@mail.gmail.com>
	<1254926336.2818.5.camel@fz.local>
	<b2ac5deb0910120521w5ea01b0eje50500ee46ec878b@mail.gmail.com>
Date: Tue, 13 Oct 2009 10:06:59 +1030
Message-ID: <b1ebdcad0910121636j5fa9a946o24950fe0148f8d1@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Handling multiple cores by GRUB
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
X-List-Received-Date: Mon, 12 Oct 2009 23:37:09 -0000

Hi,

On Mon, Oct 12, 2009 at 10:51 PM, Swapnil Pimpale
<swapnil.pict@gmail.com> wrote:
> Actually we are doing an academic project in which we need to have two co=
res
> of Intel Core 2 Duo, running inside the GRUB simultaneously. For that we
> need to send an IPI from primary core to the secondary core.=A0 Can you
> suggest any pointers to implement this? Has someone done anything similar=
 to
> this before?

Is there any sane reason for this? None of GRUB's code is designed for
multiple CPUs, and I'd assume that no firmware is designed to handle
multiple CPUs either (I know that "PC BIOS" isn't), and I expect that
if you wasted your time and got multiple CPUs running inside GRUB then
one of the CPUs would do everything while any extra CPU/s would do
nothing (until an OS is started and you need to shut down the "do
nothing" CPU/s).

The method for starting extra CPUs (for 80x86 only) is:
- find the ACPI "APIC" table and get the address of the local APIC and
the APIC ID for the CPU/s you want to start
- if there's no ACPI, use the "Multi-Processor Specification" tables
to find the address of the local APIC and the APIC ID for the CPU/s
you want to start (you shouldn't need to do this on modern systems)
- get the local APIC version (from either ACPI, MP spec or directly
from the BSP's local APIC) and determine what type of APIC it is
- (for "xAPIC" only) send an INIT IPI
- (for "xAPIC" only) wait 10 ms
- (for "xAPIC" only) send a SIPI IPI
- (for "xAPIC" only) wait for up to 200 us for the other CPU to set a
"I started" flag
- (for "xAPIC" only) if the "I started" flag wasn't set in time, send
another SIPI IPI
- (for "xAPIC" only) if the "I started" flag wasn't set in time, wait
for a while (at least 200 s, but typically several seconds for the
other CPU to set a "I started" flag

The SIPI IPI includes the address that you want the other CPU to start
executing. This needs to be on a page boundary and must be below
0x00100000. The other CPU will start in real mode, and one of the
first things it should do is set some sort of "I started" flag (to
tell the first CPU that it can stop waiting and that there hasn't been
some sort of "CPU failed to start" error).

For different types of local APIC there's variations, but you probably
don't need to care about the old 82489DX local APICs (only used on
80486 and early Pentium); and the new "x2APIC" is compatible with the
"xAPIC" (unless there's a very large number of CPUs present and the
APIC ID for the CPU/s you want to start is above 0x000000FF).

For reference materials, see Intel's System Programming Guide, Intel's
Multi-Processor Specification (even if you're using ACPI), the ACPI
specification, and generic OS development resources (e.g.
http://www.osdev.org/, the #osdev IRC channel, etc).


Cheers,

Brendan


