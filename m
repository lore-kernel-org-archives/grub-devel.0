Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PGxXB-0004pk-Se
	for mharc-grub-devel@gnu.org; Fri, 12 Nov 2010 12:35:33 -0500
Received: from [140.186.70.92] (port=33438 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PGxOj-0001VA-1K
	for grub-devel@gnu.org; Fri, 12 Nov 2010 12:26:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <metatechbe@gmail.com>) id 1PGxOh-0000oD-Ip
	for grub-devel@gnu.org; Fri, 12 Nov 2010 12:26:48 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:37742)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <metatechbe@gmail.com>) id 1PGxOh-0000mU-Ay
	for grub-devel@gnu.org; Fri, 12 Nov 2010 12:26:47 -0500
Received: by iwn9 with SMTP id 9so4082353iwn.0
	for <grub-devel@gnu.org>; Fri, 12 Nov 2010 09:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=5zY5yZ3uyEzx650z5/pfv+EHr/22ZAMV0kn/wPwIDDM=;
	b=hYDCGfMVz8iGcomhmYOFaNbZ05k5CsjCvoObtdr9TBz5kqyWT6drG3qpBR1Vi8uV6J
	/S0b5x8vc93RDyukcY43SzwpH5gczmpgSHnRgl+0tQgWtrdbUh9hMQoolI77y7NS6tvZ
	DaWeONwZ81Cup8Hq3kZDLgFGEsgh6Jv3CkaDc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=IGUIhX623J2GnjQyMTQjlLoj9bL0b+kNa5r1lmeDbyiQImC4doO7CgBBYpCzVDe++D
	1thQmH7J/PxObwwjUaYlA3XbcjXvjZ1SI6+Cy3HUSduLR2+x03echtAhSejkKtiV+O+2
	eYyCuUvMyl4NYlNPFFfzbQBizJuZRwob4QcQM=
Received: by 10.231.34.6 with SMTP id j6mr2271912ibd.93.1289582806150; Fri, 12
	Nov 2010 09:26:46 -0800 (PST)
MIME-Version: 1.0
Received: by 10.231.15.70 with HTTP; Fri, 12 Nov 2010 09:26:15 -0800 (PST)
From: Metatech <metatechbe@gmail.com>
Date: Fri, 12 Nov 2010 18:26:15 +0100
Message-ID: <AANLkTik+LdV7xh_=9DXSpX4iD7H9dT1Yy5BEKWL6zWtN@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Key remapping changed between 1.98 and trunk ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Nov 2010 17:35:32 -0000

Hello,

I use grub-efi on x86_64 to boot Ubuntu on my MacBook Pro.
Because the Ctrl-X key combination does not work in EFI, I use the tip
to define a mapping to the F1 key.
With grub 1.98, this works fine, but with grub trunk, this does not work.

I looked in the source code of grub 1.98, but I do not find where this
feature is implemented, ie where the grub environment variable is
retrieved to map the keyboard keys.  I also did not find the usage of
the command.
I found a new grub-mklayout but it does not seem to be a replacement
for this feature.

In my grub.cfg :
set F1=ctrl-x
set F2=ctrl-a
set F3=ctrl-e

Has it changed in trunk since 1.98 ? If yes, what is the new syntax ?

Thanks,

metatech

