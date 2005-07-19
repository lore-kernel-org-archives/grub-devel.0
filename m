Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DuyPl-0004Jr-5T
	for mharc-grub-devel@gnu.org; Tue, 19 Jul 2005 16:10:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DuyPg-0004Ip-C4
	for grub-devel@gnu.org; Tue, 19 Jul 2005 16:10:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DuyPb-0004Gh-ML
	for grub-devel@gnu.org; Tue, 19 Jul 2005 16:09:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DuyPb-0004Gc-4l
	for grub-devel@gnu.org; Tue, 19 Jul 2005 16:09:55 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Duxvv-0001kb-27
	for grub-devel@gnu.org; Tue, 19 Jul 2005 15:39:15 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 4F293FED3E00
	for <grub-devel@gnu.org>; Tue, 19 Jul 2005 21:29:39 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	19 Jul 05 19:29:39 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 19 Jul 2005 21:29:13 +0200
User-Agent: KMail/1.7.2
References: <20050718223524.314614BEAD@ws1-1.us4.outblaze.com>
In-Reply-To: <20050718223524.314614BEAD@ws1-1.us4.outblaze.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200507192129.13778.okuji@enbug.org>
Subject: Re: 4Gb memory limit and ELF64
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
X-List-Received-Date: Tue, 19 Jul 2005 20:10:01 -0000

On Tuesday 19 July 2005 00:35, Ruslan Nikolaev wrote:
> When I say about 4Gb limit it means 4Gb limit when GRUB passing memory
> information for OS using multiboot specs. I have seen that GRUB doesn't
> want to detect more than 4Gb of RAM. In that case OS gets only 4Gb using
> multiboot specs. Of course GRUB doesn't need more than 4Gb and it's OK,
> but OS can use more than 4Gb of RAM. Isn't it?

Could you provide us detailed information? What information is passed 
precisely?

> ChangeLog:
>
> Added support for X86_64 ELF64:
>
> 1. Using ELF64 headers when ELF class is 64-bit.
>
> 2. Algorigthm is the same as for ELF32 + several validating:
>
> - separate code for validating ELF64 header
>
> - checking that entry_point is less than 0xffffffff
>
> and so on
>
> 3. If ELF class isn't ELF64 then using code for ELF32
>
> That's all.

This does not conform to the standard. Please follow the GNU Coding Standards.

Okuji


