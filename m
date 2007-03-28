Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HWdK4-0007AV-VI
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2007 14:56:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HWdK3-0007AQ-Gq
	for grub-devel@gnu.org; Wed, 28 Mar 2007 14:56:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HWdK2-0007AE-EQ
	for grub-devel@gnu.org; Wed, 28 Mar 2007 14:56:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HWdK2-0007AB-Bh
	for grub-devel@gnu.org; Wed, 28 Mar 2007 13:56:38 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1HWdHX-0006Zb-10
	for grub-devel@gnu.org; Wed, 28 Mar 2007 14:54:03 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 9C4963CF23078
	for <grub-devel@gnu.org>; Thu, 29 Mar 2007 00:36:56 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 06E303CEF9F34
	for <grub-devel@gnu.org>; Thu, 29 Mar 2007 00:36:56 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 28 Mar 2007 19:53:59 +0100
User-Agent: KMail/1.8.2
References: <e12e59640703230823l6719006blafc599e017b367e3@mail.gmail.com>
	<1174752747.602.18.camel@diesel> <4607590C.3010907@iquis.com>
In-Reply-To: <4607590C.3010907@iquis.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200703282053.59640.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000005, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: LVM as root device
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
X-List-Received-Date: Wed, 28 Mar 2007 18:56:39 -0000

On Monday 26 March 2007 07:24, Juan Pedro Paredes wrote:
> grub2+LVM+XEN issues
>
> ----8<------------
> devel:/boot/grub# cat /boot/grub/device.map
> (hd0)   /dev/hda

Shouldn't this be /dev/dm-9 in your case?

> devel:/boot/grub# grub-probe --device-map=/boot/grub/device.map
> /boot/grub -t device
> /dev/dm-9
> devel:/boot/grub# grub-probe --device-map=/boot/grub/device.map
> /boot/grub -t drive
> cannot find a GRUB drive for /dev/dm-9.
> -----8<-----------
> must be (devel-devel-root)

Okuji


