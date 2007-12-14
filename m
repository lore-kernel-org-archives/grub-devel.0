Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J33kP-00020i-9Q
	for mharc-grub-devel@gnu.org; Fri, 14 Dec 2007 01:10:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J33kM-00020I-Aj
	for grub-devel@gnu.org; Fri, 14 Dec 2007 01:10:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J33kK-0001zr-SW
	for grub-devel@gnu.org; Fri, 14 Dec 2007 01:10:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J33kK-0001zn-7f
	for grub-devel@gnu.org; Fri, 14 Dec 2007 01:10:04 -0500
Received: from py-out-1112.google.com ([64.233.166.178])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1J33kJ-00051S-On
	for grub-devel@gnu.org; Fri, 14 Dec 2007 01:10:03 -0500
Received: by py-out-1112.google.com with SMTP id a73so2663628pye.14
	for <grub-devel@gnu.org>; Thu, 13 Dec 2007 22:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=aO+uZbMhOPlMhu1O8iNCbT8TiOuFCi2FBTdyTeTCOLA=;
	b=CDka7iR+p2o0Zf8icyIyy9HTsbk/jGEGcq4vjXqg2qM7aPsAEGQvwul49gBGaM23XyWIQYxLgvlR+kBrFBarYQZU9Z1GHYKzQ0ZI+M6fyl+mfGI/h59ReYzOK8zFE992w5ADLeZxfWuzM25EnwXtXhYtZYB9tb7k9Lo50rucHeM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=lWl12tBXIH+FsJAHtBQrSTPZYL/uOMkpIUpHIrz2sYO4eL6c0etz8E3gis7QZxgicyiZt0kdgXoXYUG64n9rKXrw0t6UNU2tImQFSXsNvywhcBWcz4/bu36uxzHWgtVKGj3ZBU8Dzh84qNV0J4DFnVicTLXxTuFvxB254+rOzfU=
Received: by 10.35.98.6 with SMTP id a6mr3254038pym.10.1197612602124;
	Thu, 13 Dec 2007 22:10:02 -0800 (PST)
Received: by 10.35.123.19 with HTTP; Thu, 13 Dec 2007 22:10:02 -0800 (PST)
Message-ID: <ca0f59980712132210s3df9379aw8d639b8e19bbdfd9@mail.gmail.com>
Date: Fri, 14 Dec 2007 14:10:02 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071214004538.pthqu4q1fooookwc@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1195873630.7449.8.camel@dv>
	<1196029564.26555.9.camel@localhost.localdomain>
	<1196072924.26555.13.camel@localhost.localdomain>
	<1196080540.13422.7.camel@dv>
	<1196081685.26555.25.camel@localhost.localdomain>
	<1196082387.14380.6.camel@dv> <20071212154534.GB8783@thorin>
	<20071214004538.pthqu4q1fooookwc@webmail.spamcop.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix for linker build ID in Fedora 8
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
X-List-Received-Date: Fri, 14 Dec 2007 06:10:06 -0000

Hi,

In fact, i would prefer to use linker script to solve this problem.
Linker script direct the link process, you can combine the sections in
any way you want. For example, the following linker script:

SECTIONS
     {
       .=0x8000
       .text :
       {
         *(.text)
       }
     }

should only copy .text section to the output expectable.

To use the linker script:

ld -T my_script ...

I use this method to solve a problem in the cygwin ld. Its default
linker script create __CTOR_LIST__ and __DTOR_LIST__ variable at the
end of the text section, so it can't get the length right. After using
the new linker script, I'm able to create the exact content that I
want.

-- 
Bean


