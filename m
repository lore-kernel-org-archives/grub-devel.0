Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JQ5lO-0004xu-Ep
	for mharc-grub-devel@gnu.org; Fri, 15 Feb 2008 13:58:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JQ5lL-0004wY-NI
	for grub-devel@gnu.org; Fri, 15 Feb 2008 13:58:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JQ5lJ-0004vZ-Rx
	for grub-devel@gnu.org; Fri, 15 Feb 2008 13:58:19 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JQ5lJ-0004vS-HI
	for grub-devel@gnu.org; Fri, 15 Feb 2008 13:58:17 -0500
Received: from ti-out-0910.google.com ([209.85.142.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JQ5lI-0006Wv-Tt
	for grub-devel@gnu.org; Fri, 15 Feb 2008 13:58:17 -0500
Received: by ti-out-0910.google.com with SMTP id a20so654831tia.10
	for <grub-devel@gnu.org>; Fri, 15 Feb 2008 10:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=+bwYJJjrtziaOS8lyXm9Yj7Gvhjpxe5IXMnt0QStHCA=;
	b=DkIpa900vl6Z28CMbmoy3daSTcg5duL7s6BbvRv+H5G4siVt6GjbJHN8yzE0uxfQiRY+tkwhe/i7ZGwIePdkn8UpDZxr2Tu4h09pXNra9wgGNYan0DmEgJqytsc1sOzaZu8jJzt4eZVBEimKvq3fsxRN7eopWP5q0ABQNm/7C4E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=E2+NtlXeLJrZvXYj+2QDdsTaAdHPWDjWXr3S6L3gwv4yTUwhHNxFTwVwpDiLO++usZEzDXjvw55IVa9FKLpTEtbdEyKi/XW0nt33Z76EtuEq9ZVpTXL0n8x3+MK5SiClxXo3nYzxlMMnnxBiDoxAuljjB+tIdYuUiRt9Msw8+R0=
Received: by 10.110.28.2 with SMTP id b2mr2532823tib.40.1203101894586;
	Fri, 15 Feb 2008 10:58:14 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Fri, 15 Feb 2008 10:58:14 -0800 (PST)
Message-ID: <ca0f59980802151058y1730a332xa54286960e523c00@mail.gmail.com>
Date: Sat, 16 Feb 2008 02:58:14 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <fp4mft$nog$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
	<20080212193650.GA3319@thorin>
	<ca0f59980802130240nfa34e5fw8b02ddf297ea6c84@mail.gmail.com>
	<fov95d$7sn$1@ger.gmane.org>
	<ca0f59980802130937w19d47caap68e43c19ebcb90d7@mail.gmail.com>
	<fovk0e$j4c$1@ger.gmane.org>
	<ca0f59980802131843u7524dc5ew1d32cc07448306c7@mail.gmail.com>
	<fp442l$dpl$1@ger.gmane.org>
	<ca0f59980802150614k5b1e1295s29c9a4648db73ed8@mail.gmail.com>
	<fp4mft$nog$1@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out support for multiboot and freebsd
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
X-List-Received-Date: Fri, 15 Feb 2008 18:58:20 -0000

On Sat, Feb 16, 2008 at 2:43 AM, walt <wa1ter@myrealbox.com> wrote:
>
> Bean wrote:
>  > On Fri, Feb 15, 2008 at 9:29 PM, walt<wa1ter@myrealbox.com>  wrote:
>  >>   I made a small openbsd image to send you, but it works perfectly with
>  >>   your g2ldr so there's no point in sending it :o)  I think that problem
>  >>   is not worth your time or mine.
>  >
>  > BTW, how big is your ufs partition ? I have tested FreeBSD 6.3, NetBSD
>  > 4.0 and OpenBSD 4.2 in a 1G virtual disk, they all seems ok, perhaps
>  > if the disk is larger, the problem would occur.
>
>  Your instructions to load only the needed modules works great, thanks.
>
>  My openbsd partition is 7GB, but some other ufs partitions are bigger
>  than that.  I suspect that I have some disklabel conflict on that disk.
>  I have netbsd, openbsd, freebsd all installed on the same disk, each
>  with its own disklabel.  I don't know why it would cause that problem
>  in particular, though.
>
>  I'd like to know exactly how you create your virtual disks for testing.
>  I've been creating appropriate-size partitions on a USB stick and then
>  copying whatever files I need onto it.  Then I use dd to make an img
>  file to run in qemu.  It's a very slow process and I'd like to do it
>  better.  Any hints?

I'm creating a blank disk using qemu-img, then install using the iso file.

-- 
Bean


