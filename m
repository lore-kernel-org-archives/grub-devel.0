Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JcDvE-00018q-Cb
	for mharc-grub-devel@gnu.org; Thu, 20 Mar 2008 02:06:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JcDvC-00018l-P6
	for grub-devel@gnu.org; Thu, 20 Mar 2008 02:06:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JcDvA-00018Y-Bb
	for grub-devel@gnu.org; Thu, 20 Mar 2008 02:06:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JcDvA-00018V-5f
	for grub-devel@gnu.org; Thu, 20 Mar 2008 02:06:36 -0400
Received: from ti-out-0910.google.com ([209.85.142.186])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JcDv9-0007rw-FP
	for grub-devel@gnu.org; Thu, 20 Mar 2008 02:06:35 -0400
Received: by ti-out-0910.google.com with SMTP id a20so345540tia.10
	for <grub-devel@gnu.org>; Wed, 19 Mar 2008 23:06:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=pGagNCza3U2nU05ah+27qW1clo3Z2hxIoubxmv67TtA=;
	b=HXtXUxNh2ks17AGMY02ur2qJ6VJ6r6GEbSp2rCLXbpbCNEfd99yZhD/qfLqTDXH307/KHM8q+oBpG73C5+OrvroyeB+VPF+RjJXtuI9Mc8UUsHuuyEuuuMhAT2QiM19uUv3OdpOrHbdEr8qIy7NRn15n6obZo3GFOPFtKqPnxHU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Vuwc/zwBT6kzVawDunsVP8SWZYjYQIaZzRXjknoNANXwuXf5W6u2gq8ZvjNsKXEGTrA0pOI0YZsyoHC4ZOCp1ieB3GQwsSyJRmtX9n2UZO23+dkm0s/hWMWYaYQF4ODJ/NLUsXcElU6/djc06ponv+KmeNpjG+ZGdsIalOcvqtk=
Received: by 10.110.92.8 with SMTP id p8mr170007tib.23.1205993193858;
	Wed, 19 Mar 2008 23:06:33 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Wed, 19 Mar 2008 23:06:33 -0700 (PDT)
Message-ID: <ca0f59980803192306i3a4156d8j8849f59d35c905dd@mail.gmail.com>
Date: Thu, 20 Mar 2008 14:06:33 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1205964575.6769.14.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980803050049x2d88e6a0tc10b6e91dadc7e26@mail.gmail.com>
	<ca0f59980803132233l5d9f6b8em96e911bd7bca67b3@mail.gmail.com>
	<1205515683.2321.18.camel@dv>
	<ca0f59980803141258p1674d139v3a068a9d67983e8c@mail.gmail.com>
	<ca0f59980803141356t5effec06te488f5d29df6fce0@mail.gmail.com>
	<47DAE712.6070805@nic.fi>
	<ca0f59980803150034t5faf16dek227dffe156b3c9fc@mail.gmail.com>
	<1205728263.2220.10.camel@dv>
	<ca0f59980803162321y1de9d7efxfe96ed920334f0bf@mail.gmail.com>
	<1205964575.6769.14.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] cdrom access patch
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
X-List-Received-Date: Thu, 20 Mar 2008 06:06:39 -0000

On Thu, Mar 20, 2008 at 6:09 AM, Pavel Roskin <proski@gnu.org> wrote:
>  I think it's OK to apply your patch, unless there are other objections.
>  Perhaps it's even better to apply the patch without the "cd" alias, so
>  that the aliases can be implemented separately in a more generic way.

Yes, i have similar feelings. The hard coded (cd0) alias seems like a
dirty hack to me.

-- 
Bean


