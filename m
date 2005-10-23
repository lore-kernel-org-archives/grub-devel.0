Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETbLJ-0005n4-2w
	for mharc-grub-devel@gnu.org; Sun, 23 Oct 2005 04:36:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETbKq-0005b9-VL
	for grub-devel@gnu.org; Sun, 23 Oct 2005 04:36:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETbKA-0005Fm-HC
	for grub-devel@gnu.org; Sun, 23 Oct 2005 04:35:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETazO-0007Mx-5I
	for grub-devel@gnu.org; Sun, 23 Oct 2005 04:13:58 -0400
Received: from [72.14.204.200] (helo=qproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ETazM-0002ia-UT
	for grub-devel@gnu.org; Sun, 23 Oct 2005 04:13:57 -0400
Received: by qproxy.gmail.com with SMTP id m21so214234qbe
	for <grub-devel@gnu.org>; Sun, 23 Oct 2005 01:13:54 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=lziNlZ4hD/AfV5eBWAXqcptSHSSfyUTmxpHi+xK3LFecjuMHgWTGycGHgqAjdPjFsoTrS3FI1nc4UfZja7/nsvp0gZXVJDYfSgLRWCdU8V3xeNK9sJ44EYLIlKVmgSFOmSppiZnan9cc6IfAiSB7aTvKnlUNGDb3W9e+HCGx5zE=
Received: by 10.65.72.17 with SMTP id z17mr2512418qbk;
	Sun, 23 Oct 2005 01:13:54 -0700 (PDT)
Received: by 10.64.150.7 with HTTP; Sun, 23 Oct 2005 01:13:54 -0700 (PDT)
Message-ID: <9a9e5ab90510230113u59a2c7e8j1eae510a7ba5e8c6@mail.gmail.com>
Date: Sun, 23 Oct 2005 13:43:54 +0530
From: Nilesh Agrawal <nilesh.agrawal@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Subject: elf substitute for nbgrub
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
X-List-Received-Date: Sun, 23 Oct 2005 08:36:33 -0000

Hi all,
I am trying to boot IBM netvista thin clients using nbgrub, but it
says unsupported file type.
I want an elf executable which is equivalent to nbgrub (Netboot image, mode=
 2)
How can i create it ??
pls help..

thanks
nilesh
--
And ye shall know the truth (source) and the truth shall set you free.


