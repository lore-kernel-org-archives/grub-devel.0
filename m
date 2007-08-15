Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ILJKz-00005f-J8
	for mharc-grub-devel@gnu.org; Wed, 15 Aug 2007 09:55:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ILJKw-0008Uq-Vi
	for grub-devel@gnu.org; Wed, 15 Aug 2007 09:55:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ILJKv-0008ST-BX
	for grub-devel@gnu.org; Wed, 15 Aug 2007 09:55:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ILJKv-0008SL-5J
	for grub-devel@gnu.org; Wed, 15 Aug 2007 09:55:01 -0400
Received: from nf-out-0910.google.com ([64.233.182.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1ILJKu-0008D8-O2
	for grub-devel@gnu.org; Wed, 15 Aug 2007 09:55:00 -0400
Received: by nf-out-0910.google.com with SMTP id f5so979919nfh
	for <grub-devel@gnu.org>; Wed, 15 Aug 2007 06:54:59 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=m7q8TxULSkcKH4opkR2p5zveIeCima1ZX+WkTbqXWasGbmRpqMyEEadwbDfxDD4PPi78bx9FvPEzKiVRbpw8W/43EMRySp54H994LYNFLhkrpVCTruIX0FcH8m4Ti2RncbtCDdSARjWrRoPs2F1uOi9iPpP5Un9rMdDUmKjGr+0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=QXJWqnMS6LMlmIXOH4jTFBQ+iOz2RXsA3UuM7D3Cw/Yso54K0/s2rCnDKe6hgdORWgRmnTH6jHsUjXr3zz42HeXyhYxXXY8MIZIlAI6GzmCBW9F1lhLZO51eGtS3ulkWAIHnvIZW0L4e4K4NzHwlfOVnmCi8+SU2G/p+SKkmfCw=
Received: by 10.86.28.5 with SMTP id b5mr442475fgb.1187186098870;
	Wed, 15 Aug 2007 06:54:58 -0700 (PDT)
Received: by 10.86.91.3 with HTTP; Wed, 15 Aug 2007 06:54:58 -0700 (PDT)
Message-ID: <8c0c43de0708150654u21f814eeg23bec50ef204d2b5@mail.gmail.com>
Date: Wed, 15 Aug 2007 09:54:58 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <873ayl177k.wl@dekkers.cx>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0708120914i6e759dbar83f286e826f02a48@mail.gmail.com>
	<87bqdb5o4s.fsf@xs4all.nl>
	<8c0c43de0708131144y7bc5c627m16811695945a1818@mail.gmail.com>
	<8c0c43de0708131740j60a74092q436f5e73a7ea91a9@mail.gmail.com>
	<873ayl177k.wl@dekkers.cx>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: Using GRUB2 for booting from CD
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
X-List-Received-Date: Wed, 15 Aug 2007 13:55:03 -0000

On 15/08/07, Jeroen Dekkers <jeroen@vrijschrift.org> wrote:
> Read what's in the file directly and compare it to what grub-emu
> reads. If it reads something different than that's a bug in the
> grub-emu or loopback code.

It reads something different... I just wanted to make sure I was using
the right procedure...

> Also don't forget about the possiblity that qemu might be buggy,
> especially if you're using bios functions that aren't really used that
> much. Testing on real hardware is really necessary sometimes.

Yes, I've gotten it to work farther along... It starts querying the
CD-ROM device for information... The problem right now is that the
c/h/s values that bochs/qemu returns when doing a diskinfo int13
extension check are all 0xFFFFFFFF... Same code on VMWare doesn't work
because it seems that VMWare doesn't support that EDD extensions on
their CD-ROM drive :(... I'll try it on my main PC today and let you
know.

> And whether your code is wrong or not is very difficult to tell if you
> don't post your code...

I wanted to see if the procedure is right... :)

Thanks!

-- 
Alex Roman <alex.roman@gmail.com>


