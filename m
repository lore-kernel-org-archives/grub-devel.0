Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4vLn-0003IC-Ah
	for mharc-grub-devel@gnu.org; Fri, 15 May 2009 07:13:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4vLk-0003HU-Vo
	for grub-devel@gnu.org; Fri, 15 May 2009 07:13:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4vLf-0003Fg-Jp
	for grub-devel@gnu.org; Fri, 15 May 2009 07:13:11 -0400
Received: from [199.232.76.173] (port=42827 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4vLf-0003Fd-Cn
	for grub-devel@gnu.org; Fri, 15 May 2009 07:13:07 -0400
Received: from mail-qy0-f116.google.com ([209.85.221.116]:59952)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1M4vLf-0002ZZ-3L
	for grub-devel@gnu.org; Fri, 15 May 2009 07:13:07 -0400
Received: by qyk14 with SMTP id 14so3575596qyk.14
	for <grub-devel@gnu.org>; Fri, 15 May 2009 04:13:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=EbH425EWQxiUEWFs0yuk6zV0vC/Rof5Lh1Mi8dGrIz8=;
	b=Os4AyVlfGAuFYbgHT3IJPxoY7T8VjOFaIOPFIr7+3KTppFu89Y3tV8njdpLY3uqFzv
	HBHkUxewWXASNYvq1a9aE5YPm4T9m/uFZpC2LP5Mivz1VOEK7NynhpQIE9+rTXLb4pB4
	MZBol9WiB5JJ0+kRvfX6435a2opopZvFTaPIM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wH7/XnUpPcDt6/cT20A9s1mcDT2ZTRxjuSE5XYWmJK8I4Y/7Uhx9iDxAwo+EJy0A19
	3cgAlUQxL/3+2dyJJfopEX/SgQ1w29KUAnTxWftmeuSKKg46bAXMumugndWHmAzSA7Fn
	jvL0PKTz2CboOyTL1MLGqTGRYmasgbImqkrvc=
MIME-Version: 1.0
Received: by 10.220.46.142 with SMTP id j14mr4351697vcf.96.1242385986363; Fri, 
	15 May 2009 04:13:06 -0700 (PDT)
In-Reply-To: <cone.1242353003.622559.26809.1000@toolshiner.phx1.kidfixit.com>
References: <7abf96460905100214p5fcfee46i26fe7e7dcfc1b306@mail.gmail.com>
	<cone.1242353003.622559.26809.1000@toolshiner.phx1.kidfixit.com>
Date: Fri, 15 May 2009 21:13:06 +1000
Message-ID: <7abf96460905150413i6bbca3dfq9f4b728c5c1d41f9@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [REQUEST]: GRUB2 - As replacement for the Windows BootLoader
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
X-List-Received-Date: Fri, 15 May 2009 11:13:13 -0000

Thanks

Tomorrow, when I boot into Linux, I'll add that line to my menu.lst.
Then I'll tell you if it works or not.

I was already suggested to request on ReactOS, so I did;
http://www.reactos.org/forum/viewtopic.php?t=3D6889

Thanks again for replying, if there's any more advice you'd like to
give, I'd appreciate it.

Thanks in advance,

Panarchy

On Fri, May 15, 2009 at 12:03 PM, Joey Korkames <joey+lists@kidfixit.com> w=
rote:
> Chip Panarchy writes:
>
>> If not, can we please work on a [PATCH] for GRUB2 to add support for
>> the Windows kernel?
>
> Does this work?
>
> =A0insmod ntfs
> =A0set root=3D(hd0,1)
> =A0chainloader bootmgr
>
> I don't have Vista/2008 so I can't test . . .
>
> Perhaps bean's "loadbin" could be extended to support wrapping bootmgr:
> http://www.mail-archive.com/grub-devel@gnu.org/msg03902.html
> http://svn.gna.org/viewcvs/grubutil/
>
> P.S: You might get more interest from the ReactOS crew (but NT5, not NT6,=
 is
> their target right now)
> http://svn.reactos.org/svn/reactos/trunk/reactos/boot/freeldr/
>
> -joey
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


