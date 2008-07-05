Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFAwu-0008Ow-04
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 12:49:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFAwp-0008GM-Ct
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:49:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFAwm-0008Bu-VW
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:49:18 -0400
Received: from [199.232.76.173] (port=46531 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFAwl-0008Al-QI
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:49:16 -0400
Received: from mx20.gnu.org ([199.232.41.8]:22616)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <mgerards@xs4all.nl>) id 1KFAwl-0003sL-Ay
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:49:15 -0400
Received: from smtp-vbr13.xs4all.nl ([194.109.24.33])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KF5R2-0003Ln-VW
	for grub-devel@gnu.org; Sat, 05 Jul 2008 06:56:09 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr13.xs4all.nl (8.13.8/8.13.8) with ESMTP id m65Au4Or071837
	for <grub-devel@gnu.org>; Sat, 5 Jul 2008 12:56:06 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1215137528.26019.58.camel@localhost>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 05 Jul 2008 13:04:38 +0200
In-Reply-To: <1215137528.26019.58.camel@localhost> (Javier
	=?iso-8859-1?Q?Mart=EDn's?= message of
	"Fri, 04 Jul 2008 04:12:08 +0200")
Message-ID: <87lk0gfv7d.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by mx20.gnu.org: FreeBSD 4.6-4.9
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] Drivemap module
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
X-List-Received-Date: Sat, 05 Jul 2008 16:49:21 -0000

Javier Mart=EDn <lordhabbit@gmail.com> writes:

> Just an updated version of the patch that adds support for device-like
> names instead of raw BIOS disk numbers, i.e. this is now supported:
> 	grub> drivemap (hd0) (hd1)
> In addition to the already supported:
> 	grub> drivemap (hd0) 0x81
> The effect is the same: the second BIOS hard drive will map to (hd0)
> through the installed int13h routine. The new syntax does not require
> the target device name to exist (hd1 need not exist in my example), and
> the parsing is very simple: it accepts names like (fdN) and (hdN) with
> and without parenthesis, and with N ranging from 0 to 127, thus allowing
> the full 0x00-0xFF range even though most BIOS-probing OSes don't bother
> going any further than fd7 and hd7 respectively.

Great!  Can you please send in a changelog entry?

--
Marco



