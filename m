Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4Y6L-0007AU-0r
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2008 05:19:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4Y6E-00079l-G5
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:19:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4Y69-000794-H6
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:19:04 -0400
Received: from [199.232.76.173] (port=57908 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4Y67-00078u-UT
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:19:00 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:3991)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K4Y64-0004xS-U5
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:18:59 -0400
Received: by ti-out-0910.google.com with SMTP id u5so321408tia.10
	for <grub-devel@gnu.org>; Fri, 06 Jun 2008 02:18:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=dYgIb/KsHCp88wf5GILJzOVQdlIbIMT9kNjY5u30a2w=;
	b=IXpf9ONHEeE7JN+EAbtf7/PgPEuQ94OjD/FIzf80Y71JIpJD/1+5zOgDaCXOVW8yXR
	PzWHztOd1SDaVJ7hqAYfEuwTQOmVWH0VevUG+VF6ELuOqYlA7Z0Ilz23FeqvKymBnjhb
	bCj14WgAyR1UIhBLq5i2nrkFkJGyEp8vYODvA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=KYgQebrOHWAJznSSvzc52VF/eDi0xaZ00sCYJH/4OBEY9X8//ZDD2r/JHiWJljUTHY
	BHutasqFIarz/ztd3J3CWUlM9xe+OaEggWVuHnu7rtIXq/qEZVUB7GS3VzeU4c9JxrUL
	vjrKPEtZPxORB2RYIKKsAnWLXRYi+XsxUmn6Q=
Received: by 10.110.43.20 with SMTP id q20mr637268tiq.14.1212743927823;
	Fri, 06 Jun 2008 02:18:47 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 6 Jun 2008 02:18:47 -0700 (PDT)
Message-ID: <ca0f59980806060218o66a87ad6v742e7463bc80f330@mail.gmail.com>
Date: Fri, 6 Jun 2008 17:18:47 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806060212k73c4dd15s58b6b7ace6d1e796@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4848F5C6.1060706@gup.uni-linz.ac.at>
	<ca0f59980806060156m4f994907ge632d63b5213570b@mail.gmail.com>
	<4848FD8B.4040902@gup.uni-linz.ac.at>
	<ca0f59980806060212k73c4dd15s58b6b7ace6d1e796@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Grub-2 Multiboot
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
X-List-Received-Date: Fri, 06 Jun 2008 09:19:08 -0000

On Fri, Jun 6, 2008 at 5:12 PM, Bean <bean123ch@gmail.com> wrote:
> On Fri, Jun 6, 2008 at 5:04 PM, Christian Schaubschlaeger
> <cs@gup.uni-linz.ac.at> wrote:
>>
>>> Hi,
>>>
>>> you should use core.img created by grub-mkimage.
>>
>> core.img apparently is not an ELF image. When I try to load it,
>> grub says:
>>
>> error: unknown ELF class
>
> It's an a.out format multiboot kernel, you should be able to load it in grub2.

Oh, btw, I take a look at the changelog. The a.out support is added
after 1.96 have been released, so you need to use the cvs version.


-- 
Bean


