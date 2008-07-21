Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKt4m-0008MT-4y
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2008 06:57:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKt4j-0008Ix-Nr
	for grub-devel@gnu.org; Mon, 21 Jul 2008 06:57:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKt4g-0008FS-Ql
	for grub-devel@gnu.org; Mon, 21 Jul 2008 06:57:05 -0400
Received: from [199.232.76.173] (port=46986 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKt4g-0008F8-KV
	for grub-devel@gnu.org; Mon, 21 Jul 2008 06:57:02 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:33704)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KKt4g-0003zS-4H
	for grub-devel@gnu.org; Mon, 21 Jul 2008 06:57:02 -0400
Received: by ti-out-0910.google.com with SMTP id u5so740605tia.10
	for <grub-devel@gnu.org>; Mon, 21 Jul 2008 03:57:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=ZO5xUAEnYxmpN3lXNgWq/hCLQgPCKCR3/2ksA7R28IE=;
	b=xq2Gs3kZJCDYBrFGmiMKYbzI1PU2K3jTbDyW38/1oM8kiAOLKgkInV+b5i0Xm9ODHx
	SUkErKKGqjVrbYWRpj9ZiIdL7JaoE9FL0U6D9VnyJlZ6LtQ9aZn6LqE/rrMvNEZhi97I
	/Z9gKFodbSUlGqF9pcUeDMAw+s2LuV04vO98o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=lwy5YmvUrrltbvgcVfZ2koTgGxqhPkKiuwoHtDrLqZXOvhkrqc5SJ/BOJ8oTQzYCL3
	yXNsKSqtf8M6+zoDG//iBi0gC3uY2Q4mxiRPiHBX4QiVHc267I/nr4RymmCs51g3ewO5
	SuhBRWHuV4avegA1sWBT/xRvvPrFDzL0UvqP0=
Received: by 10.110.69.5 with SMTP id r5mr3650410tia.17.1216637820091;
	Mon, 21 Jul 2008 03:57:00 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 21 Jul 2008 03:56:59 -0700 (PDT)
Message-ID: <ca0f59980807210356w21d64b42o5ab33580359a6955@mail.gmail.com>
Date: Mon, 21 Jul 2008 18:56:59 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1KKshv-1kdy2C0@fwd33.aul.t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4883A568.10709@t-online.de>
	<ca0f59980807210002v479176bcm363e11aa52454f56@mail.gmail.com>
	<ca0f59980807210025y21fa51dbjcadddb6a1d48fc29@mail.gmail.com>
	<1KKshv-1kdy2C0@fwd33.aul.t-online.de>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Kernel fixes for Cygwin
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
X-List-Received-Date: Mon, 21 Jul 2008 10:57:06 -0000

On Mon, Jul 21, 2008 at 6:33 PM, Christian Franke
<Christian.Franke@t-online.de> wrote:
> Hi,
>
> due to the complexity of PE, a stand-alone converter may likely be
> larger than the ~680 LoC converter I already offered here. It was
> rejected, see this thread:
> http://lists.gnu.org/archive/html/grub-devel/2007-11/msg00174.html
>

Hi,

I can't find the source code for your converter, perhaps you can repost it ?

IMO, it's better to use our own tool, if it's not very complicated. I
learn this lesson when writing efi support for x86_64. The gnu-efi
toolchain can produce efi image, but it turns out to have some
limitation on relocation, and it's hard to fix. I end up modifying
grub-mkimage to support converting elf to pe32+. Relying on external
tool means we are at the mercy of them, it's annoying when they have
issue, as we can't expect upstream to fix it soon.

-- 
Bean


