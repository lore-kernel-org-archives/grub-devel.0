Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1Mmv-0000MI-JB
	for mharc-grub-devel@gnu.org; Wed, 28 May 2008 10:38:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1Mmt-0000Lf-5t
	for grub-devel@gnu.org; Wed, 28 May 2008 10:37:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1Mmq-0000K2-M0
	for grub-devel@gnu.org; Wed, 28 May 2008 10:37:58 -0400
Received: from [199.232.76.173] (port=60175 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1Mmp-0000Jd-0Q
	for grub-devel@gnu.org; Wed, 28 May 2008 10:37:55 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:37484)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K1Mmo-00027A-S7
	for grub-devel@gnu.org; Wed, 28 May 2008 10:37:55 -0400
Received: by ti-out-0910.google.com with SMTP id u5so3190317tia.10
	for <grub-devel@gnu.org>; Wed, 28 May 2008 07:37:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=co9Z2Nbhasm30cGMXt+q3sRYSzwjuLGEUZJDTi/4zIA=;
	b=J3gMGFJ+QIsry10C9XB08JXoEUe742E4JOWjE4RU9leulD5YlT0Yc9K6iW3o+NpglViNRr2V2yqAYLmMAtM1KumXytEM/8IILuj/saJ2ZoJ28fZHg23XPWqTG17a4jhPT2+821hzBk+eY6vTj2u2h7WxetJcRMNEXsRwxFKFHtI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=rvUlLtWGxgdJHALACKAFNnHIdO+YScqrE+TG5FJaJaxckATZNRx3P6Lpo1hARmSl+6rgITtXILXNcAM9KpX6lxV55Ort6bjfa6ikMJKJGdf8Ey7XXEiH8byvo2V3gL/oepC2zeBbt3N/3Zd2BVct7AS4eTv6LW8PdHi2RpeIZSk=
Received: by 10.110.26.20 with SMTP id 20mr384140tiz.23.1211985472530;
	Wed, 28 May 2008 07:37:52 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 28 May 2008 07:37:52 -0700 (PDT)
Message-ID: <ca0f59980805280737j6e3120e9r43f190fcd28996e@mail.gmail.com>
Date: Wed, 28 May 2008 22:37:52 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080528142026.GJ26495@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>
	<20080528142026.GJ26495@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: x86_64 EFI support for grub2 ?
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
X-List-Received-Date: Wed, 28 May 2008 14:37:59 -0000

On Wed, May 28, 2008 at 10:20 PM, Robert Millan <rmh@aybabtu.com> wrote:
> gnu-efi is licensed under GPL 2 or later.  There's no problem linking GRUB
> with it.

> Thourhg, if it's just a binary file converter license compatibility would
> probably not be required anyway.

It's nice to know, althought I don't need it anymore. gnu-efi is quite
simple, I can use the part I need in grub directly.

> Why not just drop the -m32 and always build "native" images?  So if you
> build the i386-efi target on i386, you get a 32-bit image and if you build
> it on x86_64 you get a 64-bit one?

There is situation where we need to build 32-bit image in 64-bit
machine, or vice verse. So it's better to make it separated.

> How about ia64?  Does the situation improve there?  Tristan Gingold (CCed)
> was in the process of merging his ia64 port of GRUB, and toolchain support
> for ia64-PE was one of the stumbling blocks.

I manage to hack grub-mkimage to convert from elf64 to PE32+, I think
it's similar in ia64. The tricky part is relocation, other is just
quite straight forward.

-- 
Bean


