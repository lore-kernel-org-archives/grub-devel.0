Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LAcN7-0002Sl-NG
	for mharc-grub-devel@gnu.org; Wed, 10 Dec 2008 22:37:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LAcN5-0002Pa-TJ
	for grub-devel@gnu.org; Wed, 10 Dec 2008 22:37:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LAcN4-0002NS-Mt
	for grub-devel@gnu.org; Wed, 10 Dec 2008 22:37:51 -0500
Received: from [199.232.76.173] (port=46402 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LAcN4-0002NF-KG
	for grub-devel@gnu.org; Wed, 10 Dec 2008 22:37:50 -0500
Received: from ti-out-0910.google.com ([209.85.142.185]:1787)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LAcN4-0006gE-6t
	for grub-devel@gnu.org; Wed, 10 Dec 2008 22:37:50 -0500
Received: by ti-out-0910.google.com with SMTP id u5so514408tia.10
	for <grub-devel@gnu.org>; Wed, 10 Dec 2008 19:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=aNSTUhyBQuu8yeq4OJvXYod13WN5nQbmvYKS9jhl2jc=;
	b=p+rIkNt1XGuqcdTDafUGerMo52QBeAA4qw5Ed2m8OaRFJN8HRKLUHtL+UbXQtYXf0C
	cTPj3mz4ewNUhynBLvWCoxvCOU3roiXSD9EOTGY64DoOzWD/jdcj8VZmB8sOBb4Egq91
	NhZ3WY+UBcBCQdBvNjo1/U3K2V2Nge7VzOFpU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=cbSL90NtKc1pZWMAZXwPV9dt3dyGi1tsg/hZUaPXtnGGmwlKYJLRNvFj1CUoBncC0s
	zBBkV9H26Ky4qehTs51EoqVSlo1fSFkZxO7geKeSrUsyzYko8ypyQNNEGrTYfqVsFJl6
	xILH8Cb4BO86ilRTyb07wWbqtRF0iIdiVi41U=
Received: by 10.110.53.19 with SMTP id b19mr3034816tia.38.1228966666982;
	Wed, 10 Dec 2008 19:37:46 -0800 (PST)
Received: by 10.110.20.10 with HTTP; Wed, 10 Dec 2008 19:37:46 -0800 (PST)
Message-ID: <ca0f59980812101937g16ef5452mf634d80af6fef2a2@mail.gmail.com>
Date: Thu, 11 Dec 2008 11:37:46 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <309a0db40812090823k182369c1m4957c32c1b23b231@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <309a0db40812090823k182369c1m4957c32c1b23b231@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix for PXE module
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
X-List-Received-Date: Thu, 11 Dec 2008 03:37:52 -0000

On Wed, Dec 10, 2008 at 12:23 AM, Alex Smith <alex@alex-smith.me.uk> wrote:
> Hi,
>
> A while ago I submitted a bug to the GRUB bugtracker with a patch
> attached to fix the PXE module
> (https://savannah.gnu.org/bugs/index.php?24661). It doesn't seem to
> have been noticed so I'm submitting it here too.
>
> The PXE TFTP API only allows one open connection at any one time. The
> PXE module in GRUB2 has code to handle this in some places, but in
> other places (grub_pxefs_open and grub_pxefs_close) it is not handled,
> causing errors. For example, when I try to insert the multiboot module
> from PXE, that wants to insert the _multiboot module, resulting in the
> PXE call failing because 2 connections are being made.
>
> I've attached a patch which handles this properly in grub_pxefs_open()
> and grub_pxefs_close(). With these changes made I can successfully
> load GRUB2 from PXE, and boot a kernel.

Hi,

Thanks for the patch. It looks good to me, would you please add the
changelog entry so that I can commit it to svn ?

-- 
Bean


