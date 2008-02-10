Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOBRG-0000bO-2j
	for mharc-grub-devel@gnu.org; Sun, 10 Feb 2008 07:37:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOBRE-0000b9-Dt
	for grub-devel@gnu.org; Sun, 10 Feb 2008 07:37:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOBRC-0000aq-TT
	for grub-devel@gnu.org; Sun, 10 Feb 2008 07:37:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOBRC-0000ag-Py
	for grub-devel@gnu.org; Sun, 10 Feb 2008 07:37:38 -0500
Received: from ti-out-0910.google.com ([209.85.142.185])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JOBRC-0007OM-9S
	for grub-devel@gnu.org; Sun, 10 Feb 2008 07:37:38 -0500
Received: by ti-out-0910.google.com with SMTP id a20so184763tia.10
	for <grub-devel@gnu.org>; Sun, 10 Feb 2008 04:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=t2hbrvxT049QPv0J+2N/DHLfjKMhvvJHADttT4Q0Ihk=;
	b=hh/s+875XZlD+tbg+3EJoj6D9TIhCZCuk30EEqACM0BXatweZ60ubiJG38IpG1HSD5MWB3K7J945lEO5RGCHiebiPnN/HkmcR4tSU8jjPQssGwlmAU+UGNREK1padodNGowbKL3R5SCvN5CAYZULdkioqrhIMVhoMAiMCuKhZpw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=We6g4ulECQzNGMIY3IigNyEzW0KFkaX4bH2Pis7NVUMpOSvfZRK7Z0uDILhi/jDiuiqlCf16EhekKRgSHuK+b9xK26dOHUFKH1EaDl9iCvZepL3rdxraxtpu5atARNm/Iq7MXngeD5DR+O1MtgOoPX8mgPKU48BP1KwMt2P+dV8=
Received: by 10.110.42.13 with SMTP id p13mr7927708tip.19.1202647056142;
	Sun, 10 Feb 2008 04:37:36 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Sun, 10 Feb 2008 04:37:36 -0800 (PST)
Message-ID: <ca0f59980802100437p49852d90h35ba3314aafd1e33@mail.gmail.com>
Date: Sun, 10 Feb 2008 20:37:36 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <47AEECBD.4070906@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <47AEECBD.4070906@t-online.de>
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
X-List-Received-Date: Sun, 10 Feb 2008 12:37:40 -0000

On Feb 10, 2008 8:23 PM, Christian Franke <Christian.Franke@t-online.de> wrote:
> Detecting BIOS CD device by INT13 "Check Extensions" (AH=42) call does
> not work for all BIOSes.
>
> This patch fixes this to allow access to the boot CD.
>
> See also thread "[PATCH] Create floppy emulation boot CD with
> grub-mkimage". The "(cd0" patch from Bean is not included here but
> should also be applied.
>
> Christian
>
> 2008-02-10  Christian Franke  <franke@computer.org>
>
>         * disk/i386/pc/biosdisk.c: Include <grub/machine/kernel.h>.
>         (GRUB_MOD_INIT): Make boot CD accessible even if BIOS does not report
>         INT13 Extensions for grub_boot_drive.
>         * include/grub/i386/pc/biosdisk.h (GRUB_BIOSDISK_MACHINE_CDROM_START):
>         Change from 0xe0 to 0x9f to cover more BIOS variants.
>         * include/grub/i386/pc/kernel.h (grub_boot_drive): Add EXPORT_VAR.

i think we can assume grub_boot_drive as (cd0) if it's within range,
and start scanning from grub_boot_drive + 1.

-- 
Bean


