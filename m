Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DyFsS-0005ca-DT
	for mharc-grub-devel@gnu.org; Thu, 28 Jul 2005 17:25:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DyFsO-0005at-2Z
	for grub-devel@gnu.org; Thu, 28 Jul 2005 17:25:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DyFsH-0005Xr-MP
	for grub-devel@gnu.org; Thu, 28 Jul 2005 17:25:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DyFsF-0005XH-1f
	for grub-devel@gnu.org; Thu, 28 Jul 2005 17:25:03 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DyG0Y-0002w2-H1
	for grub-devel@gnu.org; Thu, 28 Jul 2005 17:33:38 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 734FAF9C0B01
	for <grub-devel@gnu.org>; Thu, 28 Jul 2005 23:21:56 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	28 Jul 05 21:21:56 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 28 Jul 2005 23:21:21 +0200
User-Agent: KMail/1.7.2
References: <1Dxg1o-1iPeQy0@fwd21.aul.t-online.de>
In-Reply-To: <1Dxg1o-1iPeQy0@fwd21.aul.t-online.de>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200507282321.21181.okuji@enbug.org>
Subject: Re: grub-install awk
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
X-List-Received-Date: Thu, 28 Jul 2005 21:25:13 -0000

On Wednesday 27 July 2005 09:08, marm.mm@t-online.de wrote:
> I'm not a pc expert but I would agree with the option, that writing a
> tool for autochoosing the filesystem module for the core image. Here is
> a little awk script which reads a file containing a mount table and
> picks the file system that is used on the mounted device.

It is not that simple, because:

- We need to translate a grub device to an OS device.

- We must handle hard links and symbolic links.

Okuji


