Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4XzW-00052N-8Z
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2008 05:12:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4XzT-00051d-Ab
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:12:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4XzR-00051R-PT
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:12:06 -0400
Received: from [199.232.76.173] (port=35735 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4XzR-00051O-JK
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:12:05 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:2983)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K4XzQ-00041Z-Mn
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:12:05 -0400
Received: by ti-out-0910.google.com with SMTP id u5so320581tia.10
	for <grub-devel@gnu.org>; Fri, 06 Jun 2008 02:12:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=tdGj6HY4g0q9Rq8FflyOdbpbp2Gml26QIi4rB7jJnqo=;
	b=qgAu3IBJWCyYCoBuBv7VOm+3MBEqO1s5zeEB0+OC8Deb68musMjdPVTOIdsohtBYla
	kJJXme1Rs7MP/MuYFy3MAW+9bErnT2pyk49XWYxl5F41qEaivvOPybuI8VcINIWjIZbF
	IwKgF8bnY/eQ+vD6lfAr++2ItkWMjw4M4DJts=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=nMjz4UfqtZ/ppdA2mhnUdudtOqupV4VrhxLD65xzscBzVOlGrF9hLxXUbwDmkM+roG
	yL46Cf7ik3LwjV7Ep0aZpxMjHLOiUnRUFTS74aJaH16bXBWq3HMCMnZ7DaiL3SoDQBvs
	uVCAScGSxEBUx/Qtgc9HiwiF+HHjwr70rOVLA=
Received: by 10.110.109.12 with SMTP id h12mr628241tic.34.1212743522804;
	Fri, 06 Jun 2008 02:12:02 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 6 Jun 2008 02:12:02 -0700 (PDT)
Message-ID: <ca0f59980806060212k73c4dd15s58b6b7ace6d1e796@mail.gmail.com>
Date: Fri, 6 Jun 2008 17:12:02 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <4848FD8B.4040902@gup.uni-linz.ac.at>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4848F5C6.1060706@gup.uni-linz.ac.at>
	<ca0f59980806060156m4f994907ge632d63b5213570b@mail.gmail.com>
	<4848FD8B.4040902@gup.uni-linz.ac.at>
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
X-List-Received-Date: Fri, 06 Jun 2008 09:12:08 -0000

On Fri, Jun 6, 2008 at 5:04 PM, Christian Schaubschlaeger
<cs@gup.uni-linz.ac.at> wrote:
>
>> Hi,
>>
>> you should use core.img created by grub-mkimage.
>
> core.img apparently is not an ELF image. When I try to load it,
> grub says:
>
> error: unknown ELF class

It's an a.out format multiboot kernel, you should be able to load it in grub2.

-- 
Bean


