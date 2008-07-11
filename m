Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHMdl-0007dd-WA
	for mharc-grub-devel@gnu.org; Fri, 11 Jul 2008 13:42:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHMdj-0007ap-N6
	for grub-devel@gnu.org; Fri, 11 Jul 2008 13:42:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHMdi-0007aA-PT
	for grub-devel@gnu.org; Fri, 11 Jul 2008 13:42:39 -0400
Received: from [199.232.76.173] (port=42843 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHMdi-0007a3-JZ
	for grub-devel@gnu.org; Fri, 11 Jul 2008 13:42:38 -0400
Received: from po-out-1718.google.com ([72.14.252.156]:22855)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KHMdi-0005Ta-Nc
	for grub-devel@gnu.org; Fri, 11 Jul 2008 13:42:38 -0400
Received: by po-out-1718.google.com with SMTP id c31so1491895poi.1
	for <grub-devel@gnu.org>; Fri, 11 Jul 2008 10:42:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=eXwPEMOzpki8ZM8es92GihXdmH194yscHXlUFgZUl5E=;
	b=wEe4OLeviajG+8WNw9aQ/V+y4AJDC9ZcO63h++qvwp9ogIA1eUW0JzBOa3pP8SbrAx
	8bdRyl0YrwfW5khWsfGEvE7sUbA2HCOMAuirPa52Zkqoe++ZiPmbTo1p5C0lj7Sf6I9T
	y0FQDHlGlk1/MP92u4t4BSoRM+md5wJS/bSeQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=CAyY5/96q6Ez1tyqLkgcpzjGM+DvWU4A7C6rxXWm5InLvnPSop47KSvVnnTN6SzBya
	l40osooAnyjUYTQ1y6NAoW2i5UejRbGRUUVq7ZLOWmdAhmfKGQ3NiT8/kE9Wk96DZDZo
	oZ05T4bvIhmqVgk8pYFX8bAbyQE0EiwXSQCLQ=
Received: by 10.110.15.19 with SMTP id 19mr6245233tio.59.1215798156478;
	Fri, 11 Jul 2008 10:42:36 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 11 Jul 2008 10:42:36 -0700 (PDT)
Message-ID: <ca0f59980807111042j5667907fnee903974b3f89e33@mail.gmail.com>
Date: Sat, 12 Jul 2008 01:42:36 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <E0B76BA4E5C34D31A5439C439C463045@fz>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com>
	<D3847051B34641FA9E3E67FBBDEF6C01@fz>
	<ca0f59980807110025m3ad93c8at706dcde24131dd97@mail.gmail.com>
	<AE1B09919A134F0E9D76869E67654202@fz>
	<ca0f59980807110117ycd1b586s5ed66d60e7e46e9f@mail.gmail.com>
	<2A763A121BC1406BB029D5488C4E5A10@fz>
	<ca0f59980807110834n669da078w4716098c394376ea@mail.gmail.com>
	<E0B76BA4E5C34D31A5439C439C463045@fz>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ext4 extent support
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
X-List-Received-Date: Fri, 11 Jul 2008 17:42:40 -0000

On Sat, Jul 12, 2008 at 1:11 AM, Felix Zielcke <fzielcke@z-51.de> wrote:
> From: "Bean" <bean123ch@gmail.com>
> Sent: Friday, July 11, 2008 5:34 PM
>>
>> Hi,
>>
>> This patch should fix the problem.
>>
>> --
>> Bean
>>
>
>
> Hello,
>
> yeah, it works fine now.
> Thanks very much

Hi,

Thanks for your testing, if there is no objection, I'd commit it soon.

-- 
Bean


