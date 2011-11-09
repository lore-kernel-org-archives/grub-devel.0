Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RODxv-00007b-Th
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2011 14:37:43 -0500
Received: from eggs.gnu.org ([140.186.70.92]:45492)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jljusten@gmail.com>) id 1RODxp-00007R-4s
	for grub-devel@gnu.org; Wed, 09 Nov 2011 14:37:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jljusten@gmail.com>) id 1RODxo-0007Ki-Dg
	for grub-devel@gnu.org; Wed, 09 Nov 2011 14:37:37 -0500
Received: from mail-gy0-f169.google.com ([209.85.160.169]:48948)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jljusten@gmail.com>) id 1RODxo-0007Kc-B9
	for grub-devel@gnu.org; Wed, 09 Nov 2011 14:37:36 -0500
Received: by gyg10 with SMTP id 10so2514123gyg.0
	for <grub-devel@gnu.org>; Wed, 09 Nov 2011 11:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=64P9xzXeRt6Od7tl8oFEXyltOynpEbyFMZ74xCpwD/o=;
	b=VGE2PAatmVLhfv/iBwuUFwy6MwkviaIVmGE8RV9dKUw5gxkZgXwllL6BQXwwD0CQMQ
	d312Jsyui4oMuZDmSqghgnhEa6Y+6CFIfbEa3WH+aHxfj3Ohe7EjMn/DtX0xh/p/EJI5
	5Wof+6CIDzzIRp0eqxUtMUMXl5OQPeCjDyuSg=
MIME-Version: 1.0
Received: by 10.101.112.8 with SMTP id p8mr1743139anm.90.1320867455148; Wed,
	09 Nov 2011 11:37:35 -0800 (PST)
Received: by 10.151.84.19 with HTTP; Wed, 9 Nov 2011 11:37:35 -0800 (PST)
In-Reply-To: <4EBACDE3.6070803@cfl.rr.com>
References: <4EB9E16A.8040705@cfl.rr.com> <4EBA3F49.2020508@gmail.com>
	<4EBACDE3.6070803@cfl.rr.com>
Date: Wed, 9 Nov 2011 11:37:35 -0800
Message-ID: <CAFe8ug8bX25WAvZhfbbmU5sckMJv+qQPzGvqmxK_9GwCdWW=ug@mail.gmail.com>
Subject: Re: EFI Graphics
From: Jordan Justen <jljusten@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.160.169
Cc: =?ISO-8859-7?Q?Vladimir_=27=F6=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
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
X-List-Received-Date: Wed, 09 Nov 2011 19:37:42 -0000

2011/11/9 Phillip Susi <psusi@cfl.rr.com>:
> On 11/9/2011 3:52 AM, Vladimir '=F6-coder/phcoder' Serbinenko wrote:
>>
>> With GOP GRUB just uses whatever EFI gives it. How it is implemented
>> inside EFI GRUB has no idea and no control over it. So you have to ask
>> EFI developpers.
>
> Yes, but is EFI capable of supplying grub with graphics support or is the
> GOP interface inherently text only?

GOP is the GraphicsOutput protocol, so it is not text based.  There is
often a GraphicsConsole driver that will allow text to be drawn on the
screen (via GOP).

At the EFI shell, you might be able to verify GOP is present with dh.
For example:

Shell> dh -p graphicsoutput
Handle dump by protocol 'GraphicsOutput'
 71: DevPath (..0x2,0x0)/AcpiAdr(0x80010100))Txtout GraphicsOutput ConOut

Some older EFI systems may not support UEFI 2.0, which is when GOP was
added.  You might look at the output of the ver shell command.  But,
there are other reasons why GOP may not be available in the system
too.

-Jordan

