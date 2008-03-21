Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jcd49-0000RD-OQ
	for mharc-grub-devel@gnu.org; Fri, 21 Mar 2008 04:57:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jcd48-0000R6-CN
	for grub-devel@gnu.org; Fri, 21 Mar 2008 04:57:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jcd46-0000QZ-KF
	for grub-devel@gnu.org; Fri, 21 Mar 2008 04:57:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jcd46-0000QV-Aa
	for grub-devel@gnu.org; Fri, 21 Mar 2008 04:57:30 -0400
Received: from ti-out-0910.google.com ([209.85.142.187])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Jcd45-0006TA-Lp
	for grub-devel@gnu.org; Fri, 21 Mar 2008 04:57:30 -0400
Received: by ti-out-0910.google.com with SMTP id a20so475873tia.10
	for <grub-devel@gnu.org>; Fri, 21 Mar 2008 01:57:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=nKS+X+GQFYMiKTzswFa5e87+e3SzLON+8eelwLjbje4=;
	b=nzmQn1atg5+5piGT0LE3pVl9YS8K/nLs75Blpg4uj8LEbUFNGsKs24eyrMSrG040AkE+i1qnVxgrSDVaV88MgTrRXwxLizK4s5GuMqvFeZjz6cZ/s9FeuLnjNh1sP99X7S3r5Hrunw2sjd7HJuAa8No+54ykI9mPPEBTK58OoT4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tLoivi1YvwjomqQqqpF8Ceug9eEOIbuAwhdn2OC4a/df7OwYN2aWe+6YLB70vql1JeEdUdTjbCELr2AlD4MZRh/Arci18ki0cjUGqVg+T0rBWFdj+6bQrPoRiCEpHvZWGg1mBAGKGaew+WxdToRJMRmzu3CLsyAFxpUDZfb0N/w=
Received: by 10.110.43.18 with SMTP id q18mr875770tiq.52.1206089846026;
	Fri, 21 Mar 2008 01:57:26 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Fri, 21 Mar 2008 01:57:25 -0700 (PDT)
Message-ID: <ca0f59980803210157v3c3467bh2e25e5d5754eaf33@mail.gmail.com>
Date: Fri, 21 Mar 2008 16:57:25 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1206030362.31267.48.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080320040905.9tndjqzqf4so880g@webmail.spamcop.net>
	<ca0f59980803200528p6879cf6an2f06565947e78fb3@mail.gmail.com>
	<1206030362.31267.48.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Proposal for savedefault implementation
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
X-List-Received-Date: Fri, 21 Mar 2008 08:57:32 -0000

On Fri, Mar 21, 2008 at 12:26 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Thu, 2008-03-20 at 20:28 +0800, Bean wrote:
>
>  > I think using a separate sector to store the information is not very
>  > practical. First of all, we need to modify all of the file system
>  > modules  to support this new feature, which require non trivial work
>  > and testing.
>
>  I'm afraid you misunderstood something.  Are you talking about the
>  bootloader or about the utility for creating the sector?  The bootloader
>  should write only by the block number.  No filesystem code is involved.
>
>  The utility only needs to know which filesystems are safe to write to.
>  It should also know the sector number, but I think LILO can do it
>  somehow without any filesystem support.  Even GRUB should be able to do
>  it if it doesn't embed the core image.  The worst case scenario is that
>  we add some tracing code to our filesystem implementation (userspace
>  only), which would record the last sector accessed for reading.  This
>  way we'll know the location of the file by reading from it.
>
>
>  >  Besides, some file system doesn't have space for extra
>  > sector, for example, fat12/fat16. It would be annoying if this
>  > function can't be used on such fs.
>
>  What extra space are you talking about?  I actually think FAT is one of
>  the easiest filesystems to support because it has no checksums, no
>  compression, no tail packing and no sparse files.  A 512-byte long file
>  would always occupy exactly one sector.

I'm sorry, i do misunderstand your point. i thought you mean saving
the information in some reserved sector of file system.

>
>
>  > Perhaps we can just embed the information in core.img itself. We use
>  > blocklist to find out the disk location and write to it. As core.img
>  > is normally too big to fit within a filesystem cluster, we don't have
>  > to worry about inline data. Also, we can read from the sector and
>  > verify its content first, so that we won't overwrite other area even
>  > if blocklist give incorrect result.
>
>  I don't see much difference between using core.img and a separate file,
>  except that using a separate file gives more flexibility.
>
>  By the way, you are inconsistent here.  If writing a separate file
>  requires changes to all filesystems, how come writing to core.img
>  doesn't require it?
>
>  The only difference in my proposal is to have the blocklist (consisting
>  of one sector) in the writable file itself, not in the bootloader.
>

Yes, using core.img and a separate file is not that different. but if
we use normal file, we must create a large enough one.

-- 
Bean


