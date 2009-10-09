Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwFBP-0002QX-Vz
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2009 09:06:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwFBN-0002Oe-In
	for grub-devel@gnu.org; Fri, 09 Oct 2009 09:06:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwFBI-0002M6-Eh
	for grub-devel@gnu.org; Fri, 09 Oct 2009 09:06:52 -0400
Received: from [199.232.76.173] (port=43949 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwFBI-0002Lz-AD
	for grub-devel@gnu.org; Fri, 09 Oct 2009 09:06:48 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:46449)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1MwFBH-0003IH-Qe
	for grub-devel@gnu.org; Fri, 09 Oct 2009 09:06:48 -0400
Received: by fxm1 with SMTP id 1so5875195fxm.31
	for <grub-devel@gnu.org>; Fri, 09 Oct 2009 06:06:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=pRDno28LwV2XtLwJCnROKer0ddsRA4BhNqpiCdcWW/A=;
	b=xA2RvQzqVk3GZU9BCcTHf7KLS4dzEBev9/021em7UDpfFbUqciGgFMOK3+UgARteHR
	ROtkV7utK1c/lZnJgcKlAkIqErCfrogKGq927sumyegL3dls5RaDHTxjnQ8ORn0JbgMk
	CT5u6/McbaHv5USf/LaoqzeXRDAW65kOcHSF4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=iPhEBpd013RlRlXPrjWZjaRHSR7jlHVjemMeyPgpKU0D4ex+r/L9JF0Z9+aInfnQk1
	3hq0GeUzIrZ8q6KJ8zNnfFCFF23THGk+W+YPgFIxaKz28ab6GyJposxVRB9hUiKa94tK
	9Nb9p8khvf5MDsyMfYYqgWfm9fCNtYMDWAsoU=
MIME-Version: 1.0
Received: by 10.86.17.4 with SMTP id 4mr2316103fgq.13.1255093606053; Fri, 09 
	Oct 2009 06:06:46 -0700 (PDT)
In-Reply-To: <OF4CC7CF7B.E25A21BD-ON86257648.006A5DC6-86257648.006AC821@ni.com>
References: <OF4CC7CF7B.E25A21BD-ON86257648.006A5DC6-86257648.006AC821@ni.com>
Date: Fri, 9 Oct 2009 14:06:45 +0100
Message-ID: <ad2655cb0910090606x6c965ec0md6784693c0bdac2c@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: 16-bit bootloader support?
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
X-List-Received-Date: Fri, 09 Oct 2009 13:06:54 -0000

2009/10/7 Gabe Black <Gabe.Black@ni.com>:
>
> So I have a real-time OS named Pharlap that has a 16-bit bootloader that
> ends up switching to 32-bit protected mode and loads the OS. =A0I think i=
t
> relies on the first sector of the partition being loaded and execution
> simply started - but in real-mode.
>
> Is there any way to have grub do this (legacy or grub2)? =A0I tried
> chainloading, but I think that may be loading it in 32-bit mode. =A0Any
> pointers on what code I would have to modify to create that option for gr=
ub?
>
> Any help is appreciated.
>

I don't think grub can work on any CPU below a 80386.
It probably will no work on 8086, 80186 and 80286.


