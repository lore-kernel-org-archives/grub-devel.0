Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DyFsS-0005ct-Tj
	for mharc-grub-devel@gnu.org; Thu, 28 Jul 2005 17:25:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DyFsO-0005bI-SS
	for grub-devel@gnu.org; Thu, 28 Jul 2005 17:25:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DyFsL-0005ZH-LN
	for grub-devel@gnu.org; Thu, 28 Jul 2005 17:25:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DyFsH-0005XH-Bs
	for grub-devel@gnu.org; Thu, 28 Jul 2005 17:25:05 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DyG15-00030q-0E
	for grub-devel@gnu.org; Thu, 28 Jul 2005 17:34:11 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id BF0D5F9C0B01
	for <grub-devel@gnu.org>; Thu, 28 Jul 2005 23:22:30 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	28 Jul 05 21:22:30 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 28 Jul 2005 23:21:55 +0200
User-Agent: KMail/1.7.2
References: <20050727225634.600234BEAF@ws1-1.us4.outblaze.com>
In-Reply-To: <20050727225634.600234BEAF@ws1-1.us4.outblaze.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200507282321.55670.okuji@enbug.org>
Subject: Re: [PATCH] Updated ELF64 multiboot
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

On Thursday 28 July 2005 00:56, Ruslan Nikolaev wrote:
> I've found some time and update patch. Now it contains functions
> grub_load_elf32, grub_load_elf64 and grub_load_elf. The changes are the
> same but now code splitted into 3 functions.

Thank you. I will apply your patch in this weekend.

Okuji


