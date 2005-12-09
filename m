Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkqoL-0005cH-85
	for mharc-grub-devel@gnu.org; Fri, 09 Dec 2005 17:33:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkqoJ-0005aL-CK
	for grub-devel@gnu.org; Fri, 09 Dec 2005 17:33:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkqoH-0005Xs-JP
	for grub-devel@gnu.org; Fri, 09 Dec 2005 17:33:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkqoH-0005Xj-F9
	for grub-devel@gnu.org; Fri, 09 Dec 2005 17:33:49 -0500
Received: from [194.109.24.34] (helo=smtp-vbr14.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EkqpX-0002pK-Mz
	for grub-devel@gnu.org; Fri, 09 Dec 2005 17:35:08 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr14.xs4all.nl (8.13.3/8.13.3) with ESMTP id jB9MXO7K027622
	for <grub-devel@gnu.org>; Fri, 9 Dec 2005 23:33:24 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <435B72E9.6070603@nic.fi> <200511252125.29459.okuji@enbug.org>
	<4387AC45.20208@nic.fi> <200511262052.53100.okuji@enbug.org>
	<43891540.6010103@nic.fi>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Fri, 09 Dec 2005 23:33:25 +0100
In-Reply-To: <43891540.6010103@nic.fi> (Vesa =?iso-8859-1?Q?J=E4=E4skel=E4?=
	=?iso-8859-1?Q?inen's?= message of "Sun, 27 Nov 2005 04:09:04 +0200")
Message-ID: <87irtxq4sq.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Video subsystem draft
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
X-List-Received-Date: Fri, 09 Dec 2005 22:33:51 -0000

Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:

> If I remember correctly I also saw caching of sectors in disk code, so
> basicly if disk cache is big enough old font data will already be in
> memory. And this will only cause little delay as there is no I/O
> latency. Actual testing in real hardware will tell how good this is. I
> am currently only running this on vmware.

The disk cache is invalidated after one second, IIRC.

--
Marco



