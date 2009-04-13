Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtBsn-0008Mx-DH
	for mharc-grub-devel@gnu.org; Sun, 12 Apr 2009 22:26:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtBsm-0008Ms-F3
	for grub-devel@gnu.org; Sun, 12 Apr 2009 22:26:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtBsh-0008Mg-5X
	for grub-devel@gnu.org; Sun, 12 Apr 2009 22:26:48 -0400
Received: from [199.232.76.173] (port=42192 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtBsg-0008Md-V0
	for grub-devel@gnu.org; Sun, 12 Apr 2009 22:26:42 -0400
Received: from rv-out-0708.google.com ([209.85.198.251]:40191)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LtBsg-0000nV-HE
	for grub-devel@gnu.org; Sun, 12 Apr 2009 22:26:42 -0400
Received: by rv-out-0708.google.com with SMTP id f25so2179952rvb.6
	for <grub-devel@gnu.org>; Sun, 12 Apr 2009 19:26:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=+hbp2T5ksNp2eFvKhEcMDikG2sXpBwixg1SwALjdUjQ=;
	b=iSs3NzyVRrWqyziNSaGu3JjO4fO1qVUW3a3LdJET7Rc9TAeQCuFCYC1/0fJzgUhdi7
	Eh8ZmUEXLuwUMZ7cc/UN2JQBgndaBEdV06Seb0bpmc1z8m+4McedQaemEN0tT1/I3Pw0
	FD8c0ZHwbQFipaQxkJWd99RXLuH0Q+LGfqMhg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=HYFdw8gGO/Q6PAvMercAC1k2QMoGWGAXPo1GoK0Xl5F+1BOkyOTEBDUMPZAoNutqbm
	2z5t41sqcgM4Vt6TFnQRRmimM1FT5CcEJQt+8oyNO6o5Z/w6QSoJyPZHFrl4TsTJD4Nv
	lqslXpVY8+55B2atky3hEqUUxga9QR+NrXix4=
MIME-Version: 1.0
Received: by 10.142.253.19 with SMTP id a19mr2406046wfi.85.1239589600478; Sun, 
	12 Apr 2009 19:26:40 -0700 (PDT)
In-Reply-To: <49E29515.1090804@gmail.com>
References: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
	<49E29515.1090804@gmail.com>
Date: Mon, 13 Apr 2009 02:26:40 +0000
Message-ID: <7abf96460904121926w20636510i4541c27b6630d075@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] FreeBSD 64-bit kernel support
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
X-List-Received-Date: Mon, 13 Apr 2009 02:26:49 -0000

+1

Beautiful!

Thanks a heap Bean...

Haven't tried it yet, but will!

Exactly what I've been requested, thanks once again!

Panarchy

On Mon, Apr 13, 2009 at 1:27 AM, phcoder <phcoder@gmail.com> wrote:
> Bean kindly allowed me to mess with this patch. So here comes an improved
> version. I moved helpers out of the kernels. Because of how FreeBSD expects
> the initial virtual memory mapping only first GB of physical memory is
> accessible so it was required to use of trampoline technique.
> Bean wrote:
>>
>> Hi,
>>
>> This patch allows you to load amd64 freebsd kernel directly, here is an
>> example:
>>
>> set root=(hd0,1,a)
>> freebsd /boot/kernel/kernel
>> freebsd_loadenv /boot/device.hints
>> set FreeBSD.vfs.root.mountfrom=ufs:/dev/ad0s1a
>> boot
>>
>> Test successfully on FreeBSD 7.1 amd64.
>>
>>
>>
>> ------------------------------------------------------------------------
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> --
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


