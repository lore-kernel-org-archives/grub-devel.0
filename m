Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IGf8M-00007W-Rw
	for mharc-grub-devel@gnu.org; Thu, 02 Aug 2007 14:10:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IGf8K-00006m-IC
	for grub-devel@gnu.org; Thu, 02 Aug 2007 14:10:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IGf8H-000063-Sv
	for grub-devel@gnu.org; Thu, 02 Aug 2007 14:10:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IGf8H-000060-O9
	for grub-devel@gnu.org; Thu, 02 Aug 2007 14:10:45 -0400
Received: from el-out-1112.google.com ([209.85.162.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1IGf8H-0003eG-Bg
	for grub-devel@gnu.org; Thu, 02 Aug 2007 14:10:45 -0400
Received: by el-out-1112.google.com with SMTP id j27so93966elf
	for <grub-devel@gnu.org>; Thu, 02 Aug 2007 11:10:44 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=uY1xTZ33bpYgU2XDJchAlUZ7CVUX6YFIBX/HD+7SoPWRlfI0cVjJKTy6yv6eUeaG6I+uKK3EuW/z0d9QzY9GRAWliJJe745KaB6KhJYV9b1hgDoY/w8W+n2D1B10+qMInYKJ7785jgQLesEDP3Bs6tzg6+Z3pXFP5OKG1knwfZc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tlzzLQYdV/o51YCJt7PlasiZ1ZI6E1q1x4yG8nTAjWiEzT3pA6W4wIyPMgoAAPOxr+SiTbiU1XXkcpbQmGqGUhOfNPGRQHnHrpc3xFxCk+iF6wj8IbFCwd81GFDNK+4kHFsoyOUDY0upt7TRB7CmVIomQTs7ohSQ5I5qENn4aLc=
Received: by 10.90.118.8 with SMTP id q8mr2274269agc.1186078244314;
	Thu, 02 Aug 2007 11:10:44 -0700 (PDT)
Received: by 10.64.48.11 with HTTP; Thu, 2 Aug 2007 11:10:44 -0700 (PDT)
Message-ID: <ca0f59980708021110u23c89db6n82078ddd9aa9a972@mail.gmail.com>
Date: Fri, 3 Aug 2007 02:10:44 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <871welan0k.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980707311310k402a851ew9e5aac020a473ee3@mail.gmail.com>
	<871welan0k.fsf@xs4all.nl>
X-Detected-Kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: NTFS file system driver (update 4)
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
X-List-Received-Date: Thu, 02 Aug 2007 18:10:48 -0000

On 8/3/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
> Hi,
>
> > I improve the driver a little bit. Now it uses grub_fshelp_read_file
> > to read uncompressed files. I also disable the hook when reading
> > compressed files, because disk layout doesn't make much sense for
> > compressed data.
>
> You didn't fix some issues I mentioned in my first review:
>
> - You use u16at, etc. Can you please replace those by the matching
>   functions like grub_le_to_cpu16, etc?

I'm not quite sure what you mean. The u16at is a macro that calls
grub_le_to_cpu16:

#define u16at(buf,ofs)	grub_le_to_cpu16(valueat(buf,ofs,grub_uint16_t))

> - You have unclear errors like "B2". Can you improve those so I know
>   what went wrong if I get such error?

I'm sorry, I forget to change this one.

> - Clean up the list of include files

I think these two can be omit:

#include <grub/err.h>
#include <grub/types.h>

-- 
Bean


