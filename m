Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0xRL-0007AL-T6
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 08:38:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0xRK-0007AD-Gq
	for grub-devel@gnu.org; Mon, 04 May 2009 08:38:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0xRF-00077z-4f
	for grub-devel@gnu.org; Mon, 04 May 2009 08:38:33 -0400
Received: from [199.232.76.173] (port=42494 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0xRE-00077w-Vq
	for grub-devel@gnu.org; Mon, 04 May 2009 08:38:29 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:48620)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alon.barlev@gmail.com>) id 1M0xRE-0002O3-H4
	for grub-devel@gnu.org; Mon, 04 May 2009 08:38:28 -0400
Received: by fxm17 with SMTP id 17so3991670fxm.42
	for <grub-devel@gnu.org>; Mon, 04 May 2009 05:38:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=EePk8EcbgKBVnm38aML/1zeuJYGQoD0rFkCBhvz5SZw=;
	b=B5ZmC/E+i/y5afSjDP0e7Ghi3/AS+dWZbJWYifxDisk2fjdmXLFW8jt3elajh9Dvn4
	wXTjNuSFCNIklukvBECj91lVtcqyfbvqv9PMS2LkWOOQH4X5iHO6YGZ13OyIFbrE6mv5
	IjkmhNdaRGBEEu6n3H7QMPRnYY1dzo/JfNId8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=vlIVgHi4ZBaQu1Cnka83QL14OWTfW90gbADP7Xof1IczFGFrKs30hu9Yp6E3ogPRX1
	lSBXxBYJTjmajhDX+IemA5iHlsMSba1dldsGfg0PQ71DnpK0qCKJYASi7c/nxo6LYCrc
	QlzxcXAkV7+PzHQhKLFMnKD0La5opyEZM1r10=
MIME-Version: 1.0
Received: by 10.223.122.15 with SMTP id j15mr1706133far.10.1241440706392; Mon, 
	04 May 2009 05:38:26 -0700 (PDT)
In-Reply-To: <7abf96460905040527v137c12f9q828704a32dc5b028@mail.gmail.com>
References: <20090415185854.25415b00@debian> <20090502114058.GD28362@thorin>
	<7abf96460905021747g53730073m39daf797e9c5b98@mail.gmail.com>
	<20090503162856.GA22078@thorin>
	<7abf96460905040527v137c12f9q828704a32dc5b028@mail.gmail.com>
Date: Mon, 4 May 2009 15:38:26 +0300
Message-ID: <9e0cf0bf0905040538w6ca906d5x6f8f01ee2face074@mail.gmail.com>
From: Alon Bar-Lev <alon.barlev@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: truecrypt support in grub ?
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
X-List-Received-Date: Mon, 04 May 2009 12:38:35 -0000

loop-aes...

On 5/4/09, Chip Panarchy <forumanarchy@gmail.com> wrote:
> So I've got to use LUKS & FreeOTFE?
>
>  Seems a little hard... seeing as the different file-systems I need to
>  encrypt, including;
>
>  Ext3, HFS+, Ext4, NTFS, UFS2 & ZFS
>
>  Any other drive encryption tools you'd like to suggest, or should I
>  stick to TrueCrypt (will start using it once all my OSs are working
>  together)
>
>
>  On Mon, May 4, 2009 at 2:28 AM, Robert Millan <rmh@aybabtu.com> wrote:
>  > On Sun, May 03, 2009 at 10:47:00AM +1000, Chip Panarchy wrote:
>  >> ^Ah.
>  >>
>  >> What would you suggest instead, for a free full-drive encryption?
>  >
>  > LUKS
>  >
>  > --
>  > Robert Millan
>  >
>  >  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  >  how) you may access your data; but nobody's threatening your freedom: we
>  >  still allow you to remove your data and not access it at all."
>  >
>  >
>  > _______________________________________________
>  > Grub-devel mailing list
>  > Grub-devel@gnu.org
>  > http://lists.gnu.org/mailman/listinfo/grub-devel
>  >
>
>
>  _______________________________________________
>  Grub-devel mailing list
>  Grub-devel@gnu.org
>  http://lists.gnu.org/mailman/listinfo/grub-devel
>


