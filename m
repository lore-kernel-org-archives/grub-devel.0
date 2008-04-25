Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JpNvQ-000843-8r
	for mharc-grub-devel@gnu.org; Fri, 25 Apr 2008 09:25:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JpNvN-00082p-Ry
	for grub-devel@gnu.org; Fri, 25 Apr 2008 09:25:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JpNvH-00080i-Pl
	for grub-devel@gnu.org; Fri, 25 Apr 2008 09:25:13 -0400
Received: from [199.232.76.173] (port=53017 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JpNvH-00080f-Jg
	for grub-devel@gnu.org; Fri, 25 Apr 2008 09:25:07 -0400
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JpNvG-0003Di-Ml
	for grub-devel@gnu.org; Fri, 25 Apr 2008 09:25:06 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 4EEB73D92A
	for <grub-devel@gnu.org>; Fri, 25 Apr 2008 15:25:25 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 25 Apr 2008 15:25:02 +0200
User-Agent: KMail/1.9.4
References: <D9ABFF67D4DD4866BF5E002A7BDEA530@JerryPC>
	<1208139234.5319.44.camel@dv>
	<7EFCC64C5EDA4A2189B87856219D5FAB@JerryPC>
In-Reply-To: <7EFCC64C5EDA4A2189B87856219D5FAB@JerryPC>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200804251525.02977.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: GRUB2 and Multiboot?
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
X-List-Received-Date: Fri, 25 Apr 2008 13:25:14 -0000

On Monday 14 April 2008 04:52, Julian Salazar wrote:
> Sorry if I wasn't more specific, but I was talking about the multiboot
> draft at http://grub.enbug.org/MultibootDraft, specifically the Multiboot
> Information Format.
>
> > Or maybe you mean that the kernel should tell the bootloader whether the
> > control should be passed to it in the 64-bit mode?
>
> Exactly what I mean - maybe there should a flag of some kind, or a
> parameter...

The Multiboot Specification 2 will always pass control in 32-bit mode on 
x86_64. I think this was the conclusion of a past discussion...

Okuji


