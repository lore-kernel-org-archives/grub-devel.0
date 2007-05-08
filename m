Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HlW6N-0000rv-Um
	for mharc-grub-devel@gnu.org; Tue, 08 May 2007 16:16:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HlW6M-0000rp-OD
	for grub-devel@gnu.org; Tue, 08 May 2007 16:16:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HlW6L-0000rI-6q
	for grub-devel@gnu.org; Tue, 08 May 2007 16:16:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HlW6L-0000rF-3r
	for grub-devel@gnu.org; Tue, 08 May 2007 16:16:01 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1HlVzD-0001ne-5z
	for grub-devel@gnu.org; Tue, 08 May 2007 16:08:39 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 201DF3D15B578;
	Wed,  9 May 2007 02:09:17 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id DBC573D15B577;
	Wed,  9 May 2007 02:09:16 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Tue, 8 May 2007 22:08:36 +0200
User-Agent: KMail/1.9.4
References: <20070506064150.4623.60299.reportbug@localhost>
	<20070507171054.GA24107@ananasz.dyndns.org>
	<20070508072217.GA9405@aragorn>
In-Reply-To: <20070508072217.GA9405@aragorn>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200705082208.36454.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000075, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Cc: =?utf-8?q?Sz=C3=A1nt=C3=B3_D=C3=A1niel?= <dtr@chello.hu>,
	422459-forwarded@bugs.debian.org, Robert Millan <rmh@aybabtu.com>
Subject: Re: grub2: After current update update-grub messes up device names,
	making the system unbootable.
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
X-List-Received-Date: Tue, 08 May 2007 20:16:02 -0000

On Tuesday 08 May 2007 09:22, Robert Millan wrote:
> On Mon, May 07, 2007 at 07:10:54PM +0200, Sz=C3=A1nt=C3=B3 D=C3=A1niel wr=
ote:
> > Root partition is /dev/md0.
>
> Ah, you should have mentioned that you're using software RAID or the like=
s.
>
> RAID is supported but it is not too mature.  Please can you run
> "grub-probe -v -t device /boot/grub" and send the output?
>
> I'm also forwarding this to upstream mailing list.  Keep them in CC.
>
> GRUB maintainers: Sz=C3=A1nt=C3=B3 got /dev/sda1 instead of /dev/md0 when=
 running
> grub-probe -t device.

Is it really mounted correctly? What is the content of /proc/mount?

Okuji


