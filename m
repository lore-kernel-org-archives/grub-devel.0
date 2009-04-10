Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ls8p0-0004Aw-W6
	for mharc-grub-devel@gnu.org; Fri, 10 Apr 2009 00:58:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ls8oy-0004Ag-QX
	for grub-devel@gnu.org; Fri, 10 Apr 2009 00:58:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ls8ot-00049z-Nl
	for grub-devel@gnu.org; Fri, 10 Apr 2009 00:58:31 -0400
Received: from [199.232.76.173] (port=48733 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ls8ot-00049w-Hc
	for grub-devel@gnu.org; Fri, 10 Apr 2009 00:58:27 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:40559)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Ls8ot-00024K-0V
	for grub-devel@gnu.org; Fri, 10 Apr 2009 00:58:27 -0400
Received: by ti-out-0910.google.com with SMTP id y8so636664tia.10
	for <grub-devel@gnu.org>; Thu, 09 Apr 2009 21:58:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=IB3LPr3fbCQYRoxI2iUoBl3W2ML2ORVhXKOFprDJi44=;
	b=m6Cq2bbNfVoFiDbEXlMwMtl0YgRKuZ/1dRrFX8+gRVxSlpM0W3Q6AHRKPGBB8ZqUPd
	2y9CSWRn5wT0nzeTJnppGYs03pwDFSY2tRXqfQdb20WuNX2IUrjJ62mf4jGZy78dTUdg
	jjRYS8bhvRtFaB96ewytIdZSEg9x6YRK1zqdw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Ldti2wbDvbszLl2QjwSYsh6JQxnP9GtEI/qQa+zM+u/J6x6gffvSQ5q4Ak2ZyHvgSJ
	IefY0P9kTKOsJ9M+yPs6PGTlawJwy/t37jtqEVlf6SLB7u/uPiLHctbobSJ5zgBlFVCw
	RropUbVPueryHm4ZLqcWBkycIDZ8miOKFBk9Q=
MIME-Version: 1.0
Received: by 10.110.33.15 with SMTP id g15mr4399436tig.1.1239339501951; Thu, 
	09 Apr 2009 21:58:21 -0700 (PDT)
In-Reply-To: <7abf96460904091751xe0df469s2f0445b6eec95969@mail.gmail.com>
References: <7abf96460904072108g4f682722xd441a8cffad4a8ad@mail.gmail.com>
	<cone.1239318369.346408.3361.1000@toolshiner.phx1.kidfixit.com>
	<49DE82BA.2080505@gmail.com> <200904100839.45084.okuji@enbug.org>
	<7abf96460904091751xe0df469s2f0445b6eec95969@mail.gmail.com>
Date: Fri, 10 Apr 2009 12:58:21 +0800
Message-ID: <ca0f59980904092158t39eb30b1xb2fb85c8726a9146@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB2 - Please add support for 64-bit FreeBSD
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
X-List-Received-Date: Fri, 10 Apr 2009 04:58:33 -0000

On Fri, Apr 10, 2009 at 8:51 AM, Chip Panarchy <forumanarchy@gmail.com> wrote:
> Hello
>
> Thanks everyone for your replies.
>
> I know for a fact that FreeBSD 32-bit can work with GRUB2
> (http://forums.freebsd.org/showthread.php?t=3194&page=2).
>
> I have asked Djn (I'd created a topic asking how to install FreeBSD
> onto Logical Partitions, and he had worked out how to do so... with
> 32-bit, but couldn't work out 64-bit, which is why I am here) to reply
> to this mailing list, either through me, or personally.
>
> In the meantime, hopefully that forum topic will answer some of your questions.
>
> I will investigate the FreeBSD bootloader, and see what sections may
> be ported to GRUB2.
>
> Thanks for all antecedent & subsequent replies,
>
> Chip D. Panarchy

Hi,

Please try the btx loader in /boot/loader, which I believe to be
32-bit even in amd64 freebsd. The btx loader is an a.out executable,
grurb2 has supported for it already.

-- 
Bean


