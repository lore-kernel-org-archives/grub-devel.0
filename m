Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C79DW-0000GE-Tv
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 05:03:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C79DU-0000Fy-DN
	for grub-devel@gnu.org; Tue, 14 Sep 2004 05:03:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C79DS-0000Fm-3o
	for grub-devel@gnu.org; Tue, 14 Sep 2004 05:03:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C79DR-0000Fj-R7
	for grub-devel@gnu.org; Tue, 14 Sep 2004 05:03:09 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C797i-0008Fv-NJ
	for grub-devel@gnu.org; Tue, 14 Sep 2004 04:57:14 -0400
Received: from localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 2A224F54F744
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 10:57:14 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 14 Sep 2004 10:57:29 +0200
User-Agent: KMail/1.6.1
References: <3371EF29-05E8-11D9-8F77-000A95A0560C@penguinppc.org>
In-Reply-To: <3371EF29-05E8-11D9-8F77-000A95A0560C@penguinppc.org>
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Message-Id: <200409141057.29503.okuji@enbug.org>
Subject: Re: [patch] build fix: memset, memcmp, memmove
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
X-List-Received-Date: Tue, 14 Sep 2004 09:03:12 -0000

On Tuesday 14 September 2004 02:51, Hollis Blanchard wrote:
> 2004-09-13	Hollis Blanchard	<hollis@penguinppc.org>
>
> 	* kern/misc.c: add aliases for memmove, memcmp, and memset

This changelog entry should be like this:

	* kern/misc.c (memmove): New alias for grub_memmove.
	(memcmp): New alias for grub_memcmp.
	(memset): New alias for grub_memset.

Anyway, I've applied your patch. Thank you.

Okuji


