Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JtqMZ-00023D-SV
	for mharc-grub-devel@gnu.org; Wed, 07 May 2008 16:35:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JtqMY-00022a-26
	for grub-devel@gnu.org; Wed, 07 May 2008 16:35:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JtqMW-00022L-Lc
	for grub-devel@gnu.org; Wed, 07 May 2008 16:35:41 -0400
Received: from [199.232.76.173] (port=35702 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JtqMW-00022I-Gd
	for grub-devel@gnu.org; Wed, 07 May 2008 16:35:40 -0400
Received: from ti-out-0910.google.com ([209.85.142.186])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JtqMV-0007DX-9c
	for grub-devel@gnu.org; Wed, 07 May 2008 16:35:40 -0400
Received: by ti-out-0910.google.com with SMTP id u5so189359tia.10
	for <grub-devel@gnu.org>; Wed, 07 May 2008 13:35:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=DyFc5HT9wTNIE9D5a2nyWnXRaMiqgoCFZgZ1bO4r33g=;
	b=FbTheBfdjQX1Zm9RYnW9GIxIkS1sIpSGwAewWeANsy1+jCbqwCeogSwo9JRgqwQRpgBC9DKO96P73cT2C/AyLjZBM1FNsjcMXJHtFR5I/DB3sy0vLAA2st5v3J9i3taczyD9UIKE3EdaomX7MWpeGl1wOSEEeUVhQ5tFiViGyEI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=kNMs7phJrdbiP4LcRRv38Lnc+2x/0t3o/+pYJ1PyWgcZ+HVfToFna/gXPjF4eRTFbOb9pwofj5YfvVHoHN63NdgQGPxSP2051KvuubBK2GxQOgH5WQsFkFtX8q2I1GsDNu7C5s2CLfKlPYdMeVFAUSZBrXNj15twg2saWxgbizY=
Received: by 10.110.39.16 with SMTP id m16mr228383tim.59.1210192535629;
	Wed, 07 May 2008 13:35:35 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 7 May 2008 13:35:35 -0700 (PDT)
Message-ID: <ca0f59980805071335s4e15dbd3k3936c5dbfed72deb@mail.gmail.com>
Date: Thu, 8 May 2008 04:35:35 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1210189669.2210.0.camel@thinkpad.homenetwork>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1210114813.1721.3.camel@thinkpad.homenetwork>
	<ca0f59980805070331k253e4654la3e85d7c888852c1@mail.gmail.com>
	<1210189669.2210.0.camel@thinkpad.homenetwork>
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
X-List-Received-Date: Wed, 07 May 2008 20:35:42 -0000

On Thu, May 8, 2008 at 3:47 AM, Peter Weber <peterle@hottemptation.org> wrote:
> refit is just an interface and not an "bootloader", it need always
>  grub/lilo (legcay-bios) or elilo (efi) as far as i know

I mean you should use refit + grub/lilo (legcay-bios) to load your
system. The latest apple intel mac seems to be able to load mix arch
efi image only, while grub-efi can't create it currently.

btw, even in legacy mode, bootcamp has a bug that can cause it to hang
when loading with grub, I have written a patch to fix this, you can
find it in the mail list.

-- 
Bean


