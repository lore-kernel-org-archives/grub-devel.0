Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F0htd-0006FV-Ex
	for mharc-grub-devel@gnu.org; Sun, 22 Jan 2006 11:16:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F0hPi-0002HV-Kf
	for grub-devel@gnu.org; Sun, 22 Jan 2006 10:45:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F0hCz-0005KK-M4
	for grub-devel@gnu.org; Sun, 22 Jan 2006 10:33:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F0emY-0005mB-Lb
	for grub-devel@gnu.org; Sun, 22 Jan 2006 07:57:23 -0500
Received: from [194.109.24.37] (helo=smtp-vbr17.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1F0er7-0004nM-CO
	for grub-devel@gnu.org; Sun, 22 Jan 2006 08:02:05 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr17.xs4all.nl (8.13.3/8.13.3) with ESMTP id k0MCsbkl049032
	for <grub-devel@gnu.org>; Sun, 22 Jan 2006 13:54:38 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <cad70e530601220041r229cd85n12f0dd7b514bc6c5@mail.gmail.com>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sun, 22 Jan 2006 13:54:37 +0100
In-Reply-To: <cad70e530601220041r229cd85n12f0dd7b514bc6c5@mail.gmail.com>
	(Jago Pearce's message of "Sun, 22 Jan 2006 08:41:35 +0000")
Message-ID: <87k6csa0du.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Grub choosing IDE or SCSI / exit grub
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
X-List-Received-Date: Sun, 22 Jan 2006 16:16:51 -0000

Jago Pearce <jago25@gmail.com> writes:

> My linux drive is on my only SCSI disk, partition zero
> and
> Windows is on IDE disk , partition 1.
>
> I have tried all combinations of hd0,0 / hd0,1 / hd1,0 etc and cannot get
> grub to chainload Windows from the SCSI drive. At the moment I have to go
> into the BIOs and change from SCSI to IDE to select O/S.

Why do you post on this list?  This list is about the development of
GRUB 2.  You can better ask your question on bug-grub.

--
Marco



