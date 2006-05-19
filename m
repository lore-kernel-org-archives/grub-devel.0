Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fh353-0006LV-8w
	for mharc-grub-devel@gnu.org; Fri, 19 May 2006 07:23:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fh351-0006JJ-4p
	for grub-devel@gnu.org; Fri, 19 May 2006 07:23:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fh34z-0006Ie-BN
	for grub-devel@gnu.org; Fri, 19 May 2006 07:23:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fh34z-0006Ib-8m
	for grub-devel@gnu.org; Fri, 19 May 2006 07:23:37 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fh38I-0004sb-0M
	for grub-devel@gnu.org; Fri, 19 May 2006 07:27:02 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 441873C827EBD
	for <grub-devel@gnu.org>; Fri, 19 May 2006 14:52:55 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 41F6D3C822FBC
	for <grub-devel@gnu.org>; Fri, 19 May 2006 14:52:48 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 19 May 2006 13:23:27 +0200
User-Agent: KMail/1.8.2
References: <7ecfc990605181814t6026d81ex183cf43551ad5647@mail.gmail.com>
In-Reply-To: <7ecfc990605181814t6026d81ex183cf43551ad5647@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200605191323.27515.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.497987, version=0.17.2
Subject: Re: grub-mkimage cannot be found?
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
X-List-Received-Date: Fri, 19 May 2006 11:23:39 -0000

On Friday 19 May 2006 03:14, lee shaver wrote:
> when I run grub-install(configure with --prefix=/usr) on my i386-pc,
> it report "/usr/sbin/grub-mkimage cannot be found". instead, this file
> is installed in path "/usr/bin".
> In the grub-install script:
>    grub_mkimage=$(prefix)/sbin/grub-mkimage
> but in the files /conf/i386-pc.mk and /conf/i386-pc,rmk:
>      bin_UTILITY=grub-mkimage
>      sbin_UTILITY=grub-setup....
> in the files i386-efi.[r]mk, like this.

Thank you for your report. I've fixed it right now.

Okuji


