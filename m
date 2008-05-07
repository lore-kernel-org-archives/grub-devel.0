Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jtgvu-0003XY-3B
	for mharc-grub-devel@gnu.org; Wed, 07 May 2008 06:31:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jtgvr-0003Wd-Us
	for grub-devel@gnu.org; Wed, 07 May 2008 06:31:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jtgvn-0003VC-KI
	for grub-devel@gnu.org; Wed, 07 May 2008 06:31:30 -0400
Received: from [199.232.76.173] (port=36259 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jtgvm-0003V4-VE
	for grub-devel@gnu.org; Wed, 07 May 2008 06:31:27 -0400
Received: from ti-out-0910.google.com ([209.85.142.187])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Jtgvl-0008Rn-Iw
	for grub-devel@gnu.org; Wed, 07 May 2008 06:31:25 -0400
Received: by ti-out-0910.google.com with SMTP id u5so59328tia.10
	for <grub-devel@gnu.org>; Wed, 07 May 2008 03:31:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=oBKxk/YHl0dJBBsC/Dd2h4E4cJO5YByBchjYoUxDAuw=;
	b=I9NCNqppvDYu+B2kUyDXNzZofVi09o4JUzLSqjHd/IF+ivS9ZlixJcweR+TaX4W1qMNSR7q6c1jzDFcyjpi+vmMf5rGZK5NX1Of/ssro3Mr4+uyf/efGTm9Jt13mG2GVA2/4Vh5kS67vJeECiRrYz51uNuwtoyws7woXButM8BM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=VN2tqrIn26kE9oouGGvM4FrSPndi/Z+FOLaRWrIjTqOoEfmPXV1caIUdFkJUd4CRsKVCFY1FiLRx6k+Lkzqu4xY6Mg7kFuSZGr7U3hq8RYk99418FLSU9byJGUKcc+g7AYqUQX3xm5xbEyltLjY8F8aoIFrmgAOdpcOQDUOkgJA=
Received: by 10.110.15.9 with SMTP id 9mr179352tio.50.1210156282062;
	Wed, 07 May 2008 03:31:22 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 7 May 2008 03:31:21 -0700 (PDT)
Message-ID: <ca0f59980805070331k253e4654la3e85d7c888852c1@mail.gmail.com>
Date: Wed, 7 May 2008 18:31:21 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1210114813.1721.3.camel@thinkpad.homenetwork>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1210114813.1721.3.camel@thinkpad.homenetwork>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub2 and efi-1.x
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
X-List-Received-Date: Wed, 07 May 2008 10:31:32 -0000

On Wed, May 7, 2008 at 7:00 AM, Peter Weber <peterle@hottemptation.org> wrote:
> Hello,
>  I've installed Gentoo-Linux x86_64 with ELILO-3.8 on my MacBook, but
>  ELILO is not able to load my Linux because ELILO's 64bit-Support is only
>  designed for UEFI-Systems (EFI-2.x).
>  Apple uses only EFI-1.x on their hardware :-(
>
>  I want use x86_64 with EFI, so here is the big question: Does GRUB2
>  support EFI-1.x and x86_64?
>
>  Thanks for your answers

Hi,

I recommend to use rEFIt, it works nicely on apple's intel mac.

-- 
Bean


