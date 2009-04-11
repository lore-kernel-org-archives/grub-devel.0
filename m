Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LsaOJ-0003NH-UI
	for mharc-grub-devel@gnu.org; Sat, 11 Apr 2009 06:24:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LsaOI-0003Mz-8o
	for grub-devel@gnu.org; Sat, 11 Apr 2009 06:24:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LsaOH-0003MQ-FS
	for grub-devel@gnu.org; Sat, 11 Apr 2009 06:24:49 -0400
Received: from [199.232.76.173] (port=46400 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LsaOH-0003MF-7O
	for grub-devel@gnu.org; Sat, 11 Apr 2009 06:24:49 -0400
Received: from mail.nexedi.com ([91.121.25.85]:43340 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1LsaOG-0002SN-UN
	for grub-devel@gnu.org; Sat, 11 Apr 2009 06:24:49 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 8D4BA3D9FA
	for <grub-devel@gnu.org>; Sat, 11 Apr 2009 12:24:47 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 11 Apr 2009 19:24:53 +0900
User-Agent: KMail/1.9.10
References: <ca0f59980904110229n2301562dpc1ccf04194002478@mail.gmail.com>
In-Reply-To: <ca0f59980904110229n2301562dpc1ccf04194002478@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200904111924.53978.okuji@enbug.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] bug fix for grub-pe2elf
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
X-List-Received-Date: Sat, 11 Apr 2009 10:24:50 -0000

On Saturday 11 April 2009 18:29:00 Bean wrote:
> Hi,
>
> When symbol name is 8 or less, pe store it as short name, which is not
> necessary null-terminated.

Oh, I didn't know that. Where is it documented?

Regards,
Okuji


