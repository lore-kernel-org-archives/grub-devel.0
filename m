Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KG6Pd-00055N-1a
	for mharc-grub-devel@gnu.org; Tue, 08 Jul 2008 02:10:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KG6Pb-00055H-No
	for grub-devel@gnu.org; Tue, 08 Jul 2008 02:10:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KG6Pa-000552-4U
	for grub-devel@gnu.org; Tue, 08 Jul 2008 02:10:50 -0400
Received: from [199.232.76.173] (port=42225 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KG6PZ-00054z-WE
	for grub-devel@gnu.org; Tue, 08 Jul 2008 02:10:50 -0400
Received: from lvps87-230-0-242.dedicated.hosteurope.de ([87.230.0.242]:60190)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mike@it-loops.com>) id 1KG6PZ-0002m9-Hj
	for grub-devel@gnu.org; Tue, 08 Jul 2008 02:10:49 -0400
Received: (qmail 8254 invoked from network); 8 Jul 2008 08:10:46 +0200
Received: from 88-117-16-253.adsl.highway.telekom.at (HELO gibson.comsick.at)
	(88.117.16.253)
	by lvps87-230-0-242.dedicated.hosteurope.de with (AES256-SHA encrypted)
	SMTP; 8 Jul 2008 08:10:46 +0200
Received: from [127.0.0.1] (helo=mail.maru.homelinux.org ident=UVTofpvo)
	by gibson.comsick.at with esmtp (Exim 4.69)
	(envelope-from <mike@it-loops.com>) id 1KG6BG-0004j7-Hd
	for grub-devel@gnu.org; Tue, 08 Jul 2008 07:56:02 +0200
MIME-Version: 1.0
Date: Tue, 8 Jul 2008 07:56:02 +0200
From: Michael Guntsche <mike@it-loops.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1215494339.3238.164.camel@sycorax>
References: <1215494339.3238.164.camel@sycorax>
Message-ID: <4b05a48c8c50dfa7c5354b6383968688@localhost>
X-Sender: mike@it-loops.com
User-Agent: RoundCube Webmail/0.1b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Re: Still unable to install grub 2 on my lvm setup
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
X-List-Received-Date: Tue, 08 Jul 2008 06:10:52 -0000



On Tue, 08 Jul 2008 07:18:59 +0200, Jean-Christophe Haessig
<jean-christophe.haessig@dianosis.org> wrote:
> Er... There are no partitions on my disks. I create them like this :
> 
> pvcreate /dev/hda
> 
> Since the whole disk is used for LVM and LVM is some kind of
> partitioning scheme, I didn't find useful to make one big partition on
> each disk.

Initially I had a similar setup on one of my older machines. If the whole
disk is used as a PV there is no place for GRUB at all to embed the
core.img. If you really want to boot this system you could use a floppy or
USB stick to do that. Back then I created one big partition on each PV-disk
to solve this.

Kind regards,
Michael



