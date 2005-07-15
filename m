Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DtNyL-0000fK-5f
	for mharc-grub-devel@gnu.org; Fri, 15 Jul 2005 07:03:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DtNyC-0000bX-58
	for grub-devel@gnu.org; Fri, 15 Jul 2005 07:03:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DtNy6-0000YI-Pt
	for grub-devel@gnu.org; Fri, 15 Jul 2005 07:03:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DtNy4-0000WK-Vu
	for grub-devel@gnu.org; Fri, 15 Jul 2005 07:02:57 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DtO1Y-0000Cy-Jd
	for grub-devel@gnu.org; Fri, 15 Jul 2005 07:06:32 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 2CF3FFEFF31C
	for <grub-devel@gnu.org>; Fri, 15 Jul 2005 12:58:00 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=[::1]) by ASSP-nospam ;
	15 Jul 05 10:57:59 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 15 Jul 2005 12:57:41 +0200
User-Agent: KMail/1.7.2
References: <20050714224246.135514BEAD@ws1-1.us4.outblaze.com>
In-Reply-To: <20050714224246.135514BEAD@ws1-1.us4.outblaze.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200507151257.41588.okuji@enbug.org>
Subject: Re: [PATCH] ELF64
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
X-List-Received-Date: Fri, 15 Jul 2005 11:03:08 -0000

On Friday 15 July 2005 00:42, Ruslan Nikolaev wrote:
> Yesterday I sent patch for ELF64 multiboot support:
>
> http://lists.gnu.org/archive/html/grub-devel/2005-07/msg00102.html
>
> Any ideas about it?

I don't like the idea of converting 64 to 32. If you need to support 64-bit 
ELF, you should add support for 64-bit rather than making a workaround.

Okuji


