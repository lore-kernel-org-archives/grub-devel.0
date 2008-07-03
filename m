Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KETz0-00089m-F4
	for mharc-grub-devel@gnu.org; Thu, 03 Jul 2008 14:56:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KETyz-000897-36
	for grub-devel@gnu.org; Thu, 03 Jul 2008 14:56:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KETyx-00088V-Ic
	for grub-devel@gnu.org; Thu, 03 Jul 2008 14:56:40 -0400
Received: from [199.232.76.173] (port=59242 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KETyx-00088Q-8b
	for grub-devel@gnu.org; Thu, 03 Jul 2008 14:56:39 -0400
Received: from rv-out-0708.google.com ([209.85.198.246]:64620)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KETyw-0001Qe-Vs
	for grub-devel@gnu.org; Thu, 03 Jul 2008 14:56:39 -0400
Received: by rv-out-0708.google.com with SMTP id k29so1076478rvb.6
	for <grub-devel@gnu.org>; Thu, 03 Jul 2008 11:56:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=kg8Wh5KCVo4+S/O4NvfslvVsX2RR2+4r+RZZecbgrHM=;
	b=C+0+64DS+FErTJ78zH29Ic1L+hlLIq179PJg7nVo/KY5g2ZkGKsosUfgk2KEjphq6s
	BDqO2hQuK3Z+drUqidkt0WlynNs1tFUe1HCkLQo9D+5DYJ39RoXX6GioMlNLwEt5zchj
	UMrgnVUiajwN5YmsuzWDQO1oTX6oZZFF8hwEo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Vfi2nYhk7JVVZLW0baF6rbhRqgQ08U2ikktwGldD22deWrKS4J+/Kqtwa4z9O56hqO
	h20iH2YLI+Dee7JdMR2fTW84OQI8CCukPKlfRxbErACCxQqBWsI2qdmA5rIQJgEYrEer
	N73BhBaNUatCEWZEgNOJtT5AttM2kQA0sy46I=
Received: by 10.141.164.13 with SMTP id r13mr65252rvo.150.1215111397267;
	Thu, 03 Jul 2008 11:56:37 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Thu, 3 Jul 2008 11:56:37 -0700 (PDT)
Message-ID: <ca0f59980807031156h4865fc48w87f450cbbe8b68bf@mail.gmail.com>
Date: Fri, 4 Jul 2008 02:56:37 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87prpu6d1o.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807020639k4df0aa77r910560938b198284@mail.gmail.com>
	<20080702144227.GD21064@thorin>
	<ca0f59980807020811n27c8e48qfca443023c4b9675@mail.gmail.com>
	<ca0f59980807020900l764e2e9uf0246fb04b4af52a@mail.gmail.com>
	<87prpu6d1o.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] LZMA support in i386-pc kernel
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
X-List-Received-Date: Thu, 03 Jul 2008 18:56:41 -0000

On Fri, Jul 4, 2008 at 2:24 AM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Hi,
>
> Bean <bean123ch@gmail.com> writes:
>
>> This is the new patch.
>
> Can you please include a changelog entry?

Hi,

Oh, this is the changelog

2008-07-04  Bean  <bean123ch@gmail.com>

	* Makefile.in (enable_lzo): New rule.

	* i386-pc.rmk (grub_mkimage_SOURCES): New test with enable_lzo.

	* configure.ac (ENABLE_LZO): New option --enable-lzo.

	* include/grub/i386/pc/kernel.h (GRUB_KERNEL_MACHINE_RAW_SIZE): Change
	its value accordding to the compression algorithm used, lzo or lzma.

	* util/i386/pc/grub-mkimage.c (compress_kernel): Use different compression
	according to macro ENABLE_LZO.

	* kern/i386/pc/startup.S (codestart): Likewise.

	* kern/i386/pc/lzma_decode.S: New file.

	* include/grub/lib/LzFind.h: Likewise.

	* include/grub/lib/LzHash.h: Likewise.

	* include/grub/lib/LzmaDec.h: Likewise.

	* lib/LzFind.c: Likewise.

	* lib/LzmaDec.c: Likewise.

	* lib/LzmaEnc.c: Likewise.

-- 
Bean


