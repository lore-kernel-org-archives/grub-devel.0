Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CwzxG-0006J3-Hl
	for mharc-grub-devel@gnu.org; Fri, 04 Feb 2005 04:40:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cwzwg-0006FY-TZ
	for grub-devel@gnu.org; Fri, 04 Feb 2005 04:40:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cwzwc-0006Eg-H2
	for grub-devel@gnu.org; Fri, 04 Feb 2005 04:40:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CwzwW-0006Am-TK
	for grub-devel@gnu.org; Fri, 04 Feb 2005 04:40:02 -0500
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CwzC4-0003d3-Uf
	for grub-devel@gnu.org; Fri, 04 Feb 2005 03:52:01 -0500
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 69F53F9BAAE3
	for <grub-devel@gnu.org>; Fri,  4 Feb 2005 09:51:58 +0100 (CET)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	4 Feb 05 08:51:58 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 4 Feb 2005 09:52:42 +0100
User-Agent: KMail/1.7.1
References: <200501231528.59397.okuji@enbug.org>
	<20050204082355.GE17995@schottelius.org>
In-Reply-To: <20050204082355.GE17995@schottelius.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200502040952.43292.okuji@enbug.org>
Subject: Re: config file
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
X-List-Received-Date: Fri, 04 Feb 2005 09:40:15 -0000

On Friday 04 February 2005 09:23, Nico -telmich- Schottelius wrote:
> ---------------------------------------------------------------------
>-
>
> [global]
>
>    timeout = 10
>    hd0 = /dev/hda
>
> [Linux 2.6]
>    root =
>    kernel = (hd0)/usr/src/linux/vmlinuz
>    kernel_args = root=/dev/hda12
>    password = my-sha1-hash
>

Quite incompatible against the shell syntax.

Okuji


