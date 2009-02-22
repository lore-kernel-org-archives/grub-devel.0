Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lb39k-0000Zi-Ux
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 20:29:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lb39j-0000Zb-5p
	for grub-devel@gnu.org; Sat, 21 Feb 2009 20:29:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lb39g-0000ZO-RB
	for grub-devel@gnu.org; Sat, 21 Feb 2009 20:29:17 -0500
Received: from [199.232.76.173] (port=54761 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lb39g-0000ZL-MH
	for grub-devel@gnu.org; Sat, 21 Feb 2009 20:29:16 -0500
Received: from mail-fx0-f174.google.com ([209.85.220.174]:46468)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1Lb39g-0001JQ-BG
	for grub-devel@gnu.org; Sat, 21 Feb 2009 20:29:16 -0500
Received: by fxm22 with SMTP id 22so837518fxm.18
	for <grub-devel@gnu.org>; Sat, 21 Feb 2009 17:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=Owt5g9ncZeM9ynZWkY+YvAtvF0jbg2toJXv5ylpJCbg=;
	b=OtL516Ez3PIUVBLLkIoM1cXGuisBzeWgq20Vc1lCs1e1+b7OLIg7xD/cCiokvzBZWM
	ZT+BqVwzvaJtklDYeiMnmC8sG+vk0A76BuA69CcfHhU8hconoLVKJ/P2p85IpX+W1rDS
	luepxiPfmsRf3KDqckHjm1QIODzrPDICecvyQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=SgXncypNm8DLV98RQjAMvwP3EEYZgeKzhPqmNVuWY1CdSA8hbqoLiO4kboOLaiQUpb
	+YVvLUWlOk+x0+lyN9LwjqLHOtC9Tx2iVMgNg45sMGz4hofIBHYjTBxNSIn1rK0ZKuEq
	Wus62cqCtmQZ2hT+zOy/+snh6pl88NlgjHfAE=
MIME-Version: 1.0
Received: by 10.181.149.19 with SMTP id b19mr908061bko.82.1235266153976; Sat, 
	21 Feb 2009 17:29:13 -0800 (PST)
Date: Sun, 22 Feb 2009 01:29:13 +0000
Message-ID: <5cc84b460902211729re63a55fxd619dca8e8ed5793@mail.gmail.com>
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] implement grub_millisleep in util/misc.c for grub-emu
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
X-List-Received-Date: Sun, 22 Feb 2009 01:29:19 -0000

Robert Millan wrote ..
>I'm not sure this is garanteed to work unless it's defined before any
>header is included.  Did it compile without warnings?

Compiles perfectly with the patch here.

Without the patch grub fails to compile when configured with
"--enable-grub-emu --enable-grub-fstest"


