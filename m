Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JVjmF-0003Q3-BL
	for mharc-grub-devel@gnu.org; Sun, 02 Mar 2008 03:42:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JVjmD-0003PX-NL
	for grub-devel@gnu.org; Sun, 02 Mar 2008 03:42:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JVjmC-0003PH-4j
	for grub-devel@gnu.org; Sun, 02 Mar 2008 03:42:33 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JVjmC-0003PE-0p
	for grub-devel@gnu.org; Sun, 02 Mar 2008 03:42:32 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1JVjmB-0000bC-Cz
	for grub-devel@gnu.org; Sun, 02 Mar 2008 03:42:31 -0500
Received: from ti-out-0910.google.com ([209.85.142.186])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JVjmA-0000oQ-Go
	for grub-devel@gnu.org; Sun, 02 Mar 2008 03:42:30 -0500
Received: by ti-out-0910.google.com with SMTP id a20so5129872tia.10
	for <grub-devel@gnu.org>; Sun, 02 Mar 2008 00:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=PBfcqzztM/ogjSVNsrJS4jZB1LjmPTzSf/sdlw4beI0=;
	b=haJzXOZLdNLxaj2wqxGorNSA3Dm1sCpP5vLgX9QFIHlxKONgiROI79cxCrB4N4Z9DE2H/C2pASXleB0x6xQEaqlfitvEQU6XN2m++52+pMG9iyOylKbsOHz11x8nO7xV6DB5GNoUhXyW/9nRYggoSqmvWSkWBbcHcSjcXtes274=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=d2EUtDBI0ceS6t9FvscH5NNO1qjLdERegq8pIeRxEBErldM0puALL8fV3v0MocvDc7WfoNY4JD7cizpCz6YiIOVvWxMiIjtnR1LDl9ZmXN778Ip5jFifNZrOTNasnm22Ci/EXc0XxcZLdEQXoAU6Ek/1CQG2eGP9WnOml3kxdag=
Received: by 10.110.2.2 with SMTP id 2mr7362769tib.14.1204447347939;
	Sun, 02 Mar 2008 00:42:27 -0800 (PST)
Received: by 10.110.20.10 with HTTP; Sun, 2 Mar 2008 00:42:27 -0800 (PST)
Message-ID: <ca0f59980803020042l6eb6a346i88c38a7a958fdb0f@mail.gmail.com>
Date: Sun, 2 Mar 2008 16:42:27 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <47B60083.2090102@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <47AEECBD.4070906@t-online.de>
	<ca0f59980802100437p49852d90h35ba3314aafd1e33@mail.gmail.com>
	<47AEF27B.2090403@t-online.de>
	<ca0f59980802100456v75d063c0x3bfd74eb96637bff@mail.gmail.com>
	<47AF0D4E.5040001@t-online.de> <47B60083.2090102@t-online.de>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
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
X-List-Received-Date: Sun, 02 Mar 2008 08:42:33 -0000

On Sat, Feb 16, 2008 at 5:13 AM, Christian Franke
<Christian.Franke@t-online.de> wrote:
> Christian Franke wrote:
>  > ...
>  > New patch below.
>  >
>
>  Further testing outdated this patch. The boot CD appeared under the
>  following drive numbers:
>
>  0x82 (old Toshiba Laptop with unknown BIOS)
>  0x9f (PC with Phoenix-Award BIOS, VMware)
>  0xe0 (VirtualBox)
>  0xef (PC with AMI BIOS, VirtualPC)
>
>  Current CVS would only work for 0xe0, with the previous patch it works
>  for all >= 0x9f.
>
>  This new patch also handles the case that the CD appears under the
>  legacy controller drive number (0x82 = secondary master). It is accessed
>  as "hd2" in this case.
>
>  Christian
>
>  2008-02-15  Christian Franke  <franke@computer.org>
>
>
>         * disk/i386/pc/biosdisk.c: Include <grub/machine/kernel.h>.
>         (grub_biosdisk_iterate): Always list boot drive.
>         (grub_biosdisk_open): Assume CD if get diskinfo fails for boot drive
>         not detected as CD before.
>
>         (GRUB_MOD_INIT): Make boot CD accessible even if BIOS does not report
>         INT13 Extensions for boot drive. Start CD scanning from
>
>
>         grub_boot_drive + 1.
>         * include/grub/i386/pc/biosdisk.h (GRUB_BIOSDISK_MACHINE_CDROM_START):
>         Change from 0xe0 to 0x9f to cover more BIOS variants.
>         * include/grub/i386/pc/kernel.h (grub_boot_drive): Add EXPORT_VAR.
>         * kern/i386/pc/init.c (make_install_device): Always set boot CD device
>         name to "(cd0)". Patch was provided by Bean.

I'm thinking, is there a more generic way to test for cd drive ? also,
if the cd drive can appear as (hd2), maybe we can use (hdx) for other
cases as well, such as (hd96), etc. The name might be a little
strange, but we can get the bios drive number quite easily, which can
be useful sometimes (some boot loader need to know the boot drive
number).

-- 
Bean


