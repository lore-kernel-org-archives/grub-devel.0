Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOmN0-0005NY-RT
	for mharc-grub-devel@gnu.org; Mon, 11 Feb 2008 23:03:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOmMz-0005Mm-38
	for grub-devel@gnu.org; Mon, 11 Feb 2008 23:03:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOmMx-0005MM-Kw
	for grub-devel@gnu.org; Mon, 11 Feb 2008 23:03:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOmMx-0005MJ-E8
	for grub-devel@gnu.org; Mon, 11 Feb 2008 23:03:43 -0500
Received: from ti-out-0910.google.com ([209.85.142.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JOmMx-0008S7-2f
	for grub-devel@gnu.org; Mon, 11 Feb 2008 23:03:43 -0500
Received: by ti-out-0910.google.com with SMTP id a20so390183tia.10
	for <grub-devel@gnu.org>; Mon, 11 Feb 2008 20:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=rTMu/s13Pn9JrFC9C24hK12YnvM2eNCzFZTpBCCxtkc=;
	b=isms7eOJEqx21yoiOL9ncmG9I0EfjSsC6WHwxtnkTkhMxshqFdn6PhSHOsoPqp4cZXcXnrF6C5kjDwLVYOB8/jqgMYVnj23rLTqtxkOGNJB5se2cB1PnXGSd84gLks6eKjgeIR6g1P/RBtrA1i03nShJCGLgaorFvVZrZRpvSaE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=C396qYCqEvO2tXfR9X9Ij2dDs4QY4W7gUt5ERAUW0MyCTwTHmPHW0EDCO4NuQMxkE2mYf+QlE/Q5MfNlnLmTCsKODj/73iwD7m9PD251DuLsryrTV6NtXcQ+3+imnzn4BHQCnJ0eMGVs5eUdCIYF+TIbudsuHNjzri1qfZ0kuk8=
Received: by 10.110.49.6 with SMTP id w6mr613838tiw.2.1202789020585;
	Mon, 11 Feb 2008 20:03:40 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Mon, 11 Feb 2008 20:03:40 -0800 (PST)
Message-ID: <ca0f59980802112003q5fcc4791refb56f6c25f0626b@mail.gmail.com>
Date: Tue, 12 Feb 2008 12:03:40 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1202766709.5108.7.camel@k9.localnet>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802091041g7971cffeq74083b91bb229c5e@mail.gmail.com>
	<fol7j5$481$1@ger.gmane.org>
	<ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
	<fonfl2$kj5$1@ger.gmane.org>
	<ca0f59980802101428j33f31b63t3ec0f1d2575c78fb@mail.gmail.com>
	<fopl01$k6u$1@ger.gmane.org>
	<ca0f59980802110628n5813d59bq7bc204c42ca6166e@mail.gmail.com>
	<ca0f59980802111245u20674c61h9435e19d3053c49a@mail.gmail.com>
	<ca0f59980802111246v35aadc23s85c0e12910950d6a@mail.gmail.com>
	<1202766709.5108.7.camel@k9.localnet>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out support for multiboot and freebsd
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
X-List-Received-Date: Tue, 12 Feb 2008 04:03:45 -0000

On Feb 12, 2008 5:51 AM, walt <wa1ter@myrealbox.com> wrote:
>
> Any BSD kernel I try to load, including /boot/loader, gives me a 'free
> magic broken' error.  Same with 'multiboot netbsd'.
>
> A separate problem is that 'ls' will list the root directory of my
> OpenBSD partition, but not any of the subdirectories like usr, etc,
> home....  It just says 'out of disk' when I try.

This seems like a fs problem, are you using the same system as before ?

perhaps you can copy the kernel to a fat partition and see if it can be loaded.

-- 
Bean


