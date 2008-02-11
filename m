Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOfXK-0006e8-Cr
	for mharc-grub-devel@gnu.org; Mon, 11 Feb 2008 15:45:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOfXJ-0006dy-Bi
	for grub-devel@gnu.org; Mon, 11 Feb 2008 15:45:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOfXH-0006dL-0f
	for grub-devel@gnu.org; Mon, 11 Feb 2008 15:45:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOfXG-0006dE-P9
	for grub-devel@gnu.org; Mon, 11 Feb 2008 15:45:54 -0500
Received: from ti-out-0910.google.com ([209.85.142.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JOfXG-0003lw-BV
	for grub-devel@gnu.org; Mon, 11 Feb 2008 15:45:54 -0500
Received: by ti-out-0910.google.com with SMTP id a20so355682tia.10
	for <grub-devel@gnu.org>; Mon, 11 Feb 2008 12:45:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=n+qzN2MgGJcYCVbtZVOgVwrPDFBi4BRiSOq7ikeoIbw=;
	b=Ul5fVgJPuWjKR51YWaPbpXHjs4UeP4zJZuJN0feNuX72K3G2aQKYk7tCIByEY8ui8nP0lAmdrvDjcNrmO7V7otrptLwEA3PUZsQMfluZJKhdGRgDAziGEDpguerJBAy+8bDBZBnC14B0ZK7rGi2TRSIsA1eCVIWyP+oZyg8Pu7M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=OhWNfUUwVS8rDnfsE8mpiyIb0YGAHFssd49YDX9m+mQUcbi2Xvr64ZYbhscx7dpklIaW1DFp3ssCVO46LSJfXcmkPHi10yENW4DLApnb4N+qa6kcycMZv8JUqjAe075reqeBowk8zkyvtcFIt7IBlgJN4Dp/JPvorCzprzCduhk=
Received: by 10.110.62.14 with SMTP id k14mr430493tia.18.1202762752359;
	Mon, 11 Feb 2008 12:45:52 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Mon, 11 Feb 2008 12:45:52 -0800 (PST)
Message-ID: <ca0f59980802111245u20674c61h9435e19d3053c49a@mail.gmail.com>
Date: Tue, 12 Feb 2008 04:45:52 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980802110628n5813d59bq7bc204c42ca6166e@mail.gmail.com>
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
X-List-Received-Date: Mon, 11 Feb 2008 20:45:57 -0000

Hi,

Change in this patch:

1. support OpenBSD kernel:

set root=(hd0,3,a)
openbsd /bsd

The modules name is changed to bsd.mod.

2. Support setting kernel flags

one character represent one flag, for FreeBSD, it's "DhaCcdgmnpqrsv",
for OpenBSD, it's "abcsd".

for example, to enable ask for root device name, single user mode and
verbose output in FreeBSD:

set root=(hd0,2,a)
freebsd /boot/loader asv


-- 
Bean


