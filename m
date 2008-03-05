Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JWngo-0008No-Ct
	for mharc-grub-devel@gnu.org; Wed, 05 Mar 2008 02:05:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JWngm-0008NJ-Un
	for grub-devel@gnu.org; Wed, 05 Mar 2008 02:05:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JWngk-0008LM-9f
	for grub-devel@gnu.org; Wed, 05 Mar 2008 02:05:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JWngk-0008LC-56
	for grub-devel@gnu.org; Wed, 05 Mar 2008 02:05:18 -0500
Received: from ti-out-0910.google.com ([209.85.142.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JWngj-0005f8-EF
	for grub-devel@gnu.org; Wed, 05 Mar 2008 02:05:17 -0500
Received: by ti-out-0910.google.com with SMTP id a20so1705987tia.10
	for <grub-devel@gnu.org>; Tue, 04 Mar 2008 23:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=CuL/P0nDZOqMgdZXWBeMuG2mQ0f6XCub6pGB+0N7STg=;
	b=TY+vPkhB4PpzKQmcl7/sw6R6VIDsN6gAsxuDHGJ86rwFLT36dRwGtjwZFs8bMnpE/XKRqvCfGSPPkKWcDETl8fottVM3AcCAPXTrRXGXys4jSyjRtsXZpzr+nf5W2RtYqc6bFYhmFTPmrgLek4BijyA2FI5vQbif2h2wey4ntzc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=B1ub017mnr64EKt5LHqAX9wIB66D139iWAiOvqmGZvfbRbE9Dwv3FyIloV7djqoQjAvzUpJLKYXST9y1v2KgiKwti/0FPkuGTdABSiTSje4GSnpS9Yf6Ld3B4tdDLkgnK+6EsUsKpFwKYkV31jsJ/be1KTpSyI0fyDCIVVgdcgg=
Received: by 10.110.10.11 with SMTP id 11mr252189tij.3.1204700715652;
	Tue, 04 Mar 2008 23:05:15 -0800 (PST)
Received: by 10.110.20.10 with HTTP; Tue, 4 Mar 2008 23:05:15 -0800 (PST)
Message-ID: <ca0f59980803042305j7f9f233ds2157b3f17b192b25@mail.gmail.com>
Date: Wed, 5 Mar 2008 15:05:15 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <47CC63AC.5060204@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <47AEECBD.4070906@t-online.de>
	<ca0f59980802100437p49852d90h35ba3314aafd1e33@mail.gmail.com>
	<47AEF27B.2090403@t-online.de>
	<ca0f59980802100456v75d063c0x3bfd74eb96637bff@mail.gmail.com>
	<47AF0D4E.5040001@t-online.de> <47B60083.2090102@t-online.de>
	<ca0f59980803020042l6eb6a346i88c38a7a958fdb0f@mail.gmail.com>
	<47CC63AC.5060204@t-online.de>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Ensure boot CD can be accessed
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
X-List-Received-Date: Wed, 05 Mar 2008 07:05:21 -0000

On Tue, Mar 4, 2008 at 4:46 AM, Christian Franke
<Christian.Franke@t-online.de> wrote:
> Bean wrote:
>  > On Sat, Feb 16, 2008 at 5:13 AM, Christian Franke
>  > <...> wrote:
>  >
>  >> ...
>
> >>  Further testing outdated this patch. The boot CD appeared under the
>  >>  following drive numbers:
>  >>
>  >>  0x82 (old Toshiba Laptop with unknown BIOS)
>  >>  0x9f (PC with Phoenix-Award BIOS, VMware)
>  >>  0xe0 (VirtualBox)
>  >>  0xef (PC with AMI BIOS, VirtualPC)
>  >>
>  >>  Current CVS would only work for 0xe0, with the previous patch it works
>  >>  for all >= 0x9f.
>  >>
>  >>  This new patch also handles the case that the CD appears under the
>  >>  legacy controller drive number (0x82 = secondary master). It is accessed
>  >>  as "hd2" in this case.
>  >>
>  >>  Christian
>  >>
>  >>  ...
>
> >>
>  >
>  > I'm thinking, is there a more generic way to test for cd drive ? also,
>  > if the cd drive can appear as (hd2), maybe we can use (hdx) for other
>  > cases as well, such as (hd96), etc. The name might be a little
>  > strange, but we can get the bios drive number quite easily, which can
>  > be useful sometimes (some boot loader need to know the boot drive
>  > number).
>  >
>  >
>
>  Good point.
>
>  Besides the heuristics "(boot drive >= 0x9f) => (likely a boot CD)",
>  there is apparently no clean method to distinguish CD from HDD on the
>  legacy BIOS call level.
>
>  Is the special handling for CD in grub_biosdisk_rw() necessary, or can
>  it be generalized to work with both CD and HDD? In the latter case, no
>  actual CD detection is necessary.
>
>  So is would be probably better to remove the (cdN) device names and
>  accept funny names like e.g. (hd111) for boot CD 0xef. It also would be
>  easier to track down problems when the boot device number is no longer
>  hidden behind (cd0).
>
>  BTW: None of the BIOSes I tested provided access to a second (non-boot)
>  CD drive.

I take a look at grub legacy, it uses INT 13 FUNC 4B01 to check for
cdrom, maybe i can write a patch later.

-- 
Bean


