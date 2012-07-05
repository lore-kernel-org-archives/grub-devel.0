Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Smh4Y-0005WY-0e
	for mharc-grub-devel@gnu.org; Thu, 05 Jul 2012 04:05:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46454)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <npsomas@gmail.com>) id 1Smg7T-00041x-LK
	for grub-devel@gnu.org; Thu, 05 Jul 2012 03:05:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <npsomas@gmail.com>) id 1Smg7R-0006Ud-M9
	for grub-devel@gnu.org; Thu, 05 Jul 2012 03:04:55 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:46977)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <npsomas@gmail.com>) id 1Smg7R-0006UJ-DX
	for grub-devel@gnu.org; Thu, 05 Jul 2012 03:04:53 -0400
Received: by wgbds1 with SMTP id ds1so5711228wgb.30
	for <grub-devel@gnu.org>; Thu, 05 Jul 2012 00:04:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=R20qR3d8Mgod6wIIvwKQ/AKx7TpWiqreSrx5dkL7e2E=;
	b=WZyr2Bio6CV9gdWD/P4cb2gB9hjuuu7Gen33Vq/DHicoiE8Y78/9m/SounC6at1eGT
	QmjyXgQXxXdtdHrqRSYNekoXm7us201jKTtsUZ907JOEsYTELtXHDUzq2sCj2sM9paBc
	DRqCqjDcgTAGIRuZ9iQ33cFHgeLG0Z0fFHpxLuqSmSVJvM9lce3zKkLzE7Uc/C59sQzp
	tmLjAOIFuZdH762i8yqrD35L6Eqp/0cASO9hulkcbzKiyblmkCr9e00Qt/9Frf0QXaDt
	sNVAmcKprtQwBnv9RVSKq9gmVJb67Nu9oCQK6cTI7BJ0I9EUqxISyZbvBgp4jwyE6Ovz
	LXOg==
MIME-Version: 1.0
Received: by 10.180.98.69 with SMTP id eg5mr39638478wib.3.1341471890883; Thu,
	05 Jul 2012 00:04:50 -0700 (PDT)
Sender: npsomas@gmail.com
Received: by 10.216.192.132 with HTTP; Thu, 5 Jul 2012 00:04:50 -0700 (PDT)
Date: Thu, 5 Jul 2012 17:04:50 +1000
X-Google-Sender-Auth: YNHeRZN3d4v4hlALX7syPfPYl7M
Message-ID: <CAD+5mur31r+UommopV1dem8jEWgYL2Lca0hH79GCF_HJX+TNcg@mail.gmail.com>
Subject: Measurements during boot
From: Nicholas Psomas <npso385@cse.unsw.edu.au>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=f46d041828208845fb04c40fc307
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
X-Mailman-Approved-At: Thu, 05 Jul 2012 04:05:56 -0400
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
X-List-Received-Date: Thu, 05 Jul 2012 07:05:01 -0000

--f46d041828208845fb04c40fc307
Content-Type: text/plain; charset=ISO-8859-1

Hi,

I'm currently looking to add support to grub2 to provide code/data
measurement to the TPM on supported PC's (if you want more information on
this topic, google search "root of trust for reporting", otherwise I'm
happy to explain in a further post or email).  I've begun writing some
interfaces to the hardware (TPM), but was wondering what the best way of
structuring this entire operation might be.  To make my current goal clear,
I'm only beginning with the multiboot module as a starting point (but it
would be preferable if it was generic enough to be widely useable in any
loader modules), and I'm currently aiming for the boot loader to be used in
a PXE environment, so am not concerned in measuring separate stages (my
understanding for PXE at the moment is that everything is compiled together
into a single image which is downloaded and measured from a server by a PXE
boot rom, I don't intend to download separate grub modules afterwards).

No matter how I look at it, I feel that the only possible solution will be
one which edits the loader code to insert a call which measures the kernel
and module (initrd, not grub modules) code, just before boot.  Is it
worthwhile however hooking it in such a way that a user could create a line
such as:

measure multiboot /path/to/kernel kernel-cmd-line-args
measure module /path/to/module

or:

measure
multiboot /path/to/kernel kernel-cmd-line-args
module /path/to/module

as opposed to the usual configuration which is just:

multiboot /path/to/kernel kernel-cmd-line-args
module /path/to/module

in their grub.cfg.  Otherwise I could just hard code the measurement
process into the multiboot loader process, possibly making it optional at
compile time with a #define?

Thanks in advance for your time and input.

Nick

--f46d041828208845fb04c40fc307
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi,<div><br></div><div>I&#39;m currently looking to add support to grub2 to=
 provide code/data measurement to the TPM on supported PC&#39;s (if you wan=
t more information on this topic, google search &quot;root of trust for rep=
orting&quot;, otherwise I&#39;m happy to explain in a further post or email=
). =A0I&#39;ve begun writing some interfaces to the hardware (TPM), but was=
 wondering what the best way of structuring this entire operation might be.=
 =A0To make my current goal clear, I&#39;m only beginning with the multiboo=
t module as a starting point (but it would be preferable if it was generic =
enough to be widely useable in any loader modules), and I&#39;m currently a=
iming for the boot loader to be used in a PXE environment, so am not concer=
ned in measuring separate stages (my understanding for PXE at the moment is=
 that everything is compiled together into a single image which is download=
ed and measured from a server by a PXE boot rom, I don&#39;t intend to down=
load separate grub modules afterwards).</div>
<div><br></div><div>No matter how I look at it, I feel that the only possib=
le solution will be one which edits the loader code to insert a call which =
measures the kernel and module (initrd, not grub modules) code, just before=
 boot. =A0Is it worthwhile however hooking it in such a way that a user cou=
ld create a line such as:</div>
<div><br></div><div>measure multiboot /path/to/kernel kernel-cmd-line-args<=
/div><div>measure module /path/to/module</div><div><br></div><div>or:</div>=
<div><br></div><div>measure</div><div>multiboot /path/to/kernel kernel-cmd-=
line-args</div>
<div>module /path/to/module</div><div><br></div><div>as opposed to the usua=
l configuration which is just:</div><div><br></div><div>multiboot /path/to/=
kernel kernel-cmd-line-args</div><div>module /path/to/module</div><div>
<br></div><div>in their grub.cfg. =A0Otherwise I could just hard code the m=
easurement process into the multiboot loader process, possibly making it op=
tional at compile time with a #define?</div><div><br></div><div>Thanks in a=
dvance for your time and input.</div>
<div><br></div><div>Nick</div>

--f46d041828208845fb04c40fc307--

