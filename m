Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KP8p5-00033O-HE
	for mharc-grub-devel@gnu.org; Sat, 02 Aug 2008 00:34:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KP8p3-00032H-Vh
	for grub-devel@gnu.org; Sat, 02 Aug 2008 00:34:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KP8p3-00031o-Gt
	for grub-devel@gnu.org; Sat, 02 Aug 2008 00:34:29 -0400
Received: from [199.232.76.173] (port=51512 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KP8p3-00031g-Ca
	for grub-devel@gnu.org; Sat, 02 Aug 2008 00:34:29 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:58804)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KP8p3-0003MX-1Q
	for grub-devel@gnu.org; Sat, 02 Aug 2008 00:34:29 -0400
Received: by ti-out-0910.google.com with SMTP id u5so301834tia.10
	for <grub-devel@gnu.org>; Fri, 01 Aug 2008 21:34:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=IsiEHj5qMQTV/66tcWOpcPSYXqiZm052dHd4T4K1Zuw=;
	b=G1lRnaXWQdVIWxM/vfMfcEO36pzceyeO6YhZR2jfo2x+Bi5ERABrqEPObv6UrAuVX+
	c7mhrxXuP30hkCvMz3l9aadBCbYNb5Px0bzRgEFNlVt+NJhzbKixNCtoGvBX6WMvMsPX
	E/Q5BTXxvBEoxohFKLNVV73bC0U5cGJP/EvNo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=I/yZ8BQVwFiT5JZKDEtNaMuJ3qe7A0oLU3cmKBDy+JzxW2JHDNRKsLK6lHjvFhh/fc
	7M77IGxNHlJggEanFWtWJNh9tW8p/KRc0OhLmgvcIWKz6RtQ/NxreE5bqKaJWJY9lw9C
	823NSGwPe5UCdhpk5YsOBJfUUrit6jKv8rmVg=
Received: by 10.110.14.12 with SMTP id 12mr8760972tin.31.1217651666693;
	Fri, 01 Aug 2008 21:34:26 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 1 Aug 2008 21:34:26 -0700 (PDT)
Message-ID: <ca0f59980808012134r1dc2479dj39ac8544c95f0609@mail.gmail.com>
Date: Sat, 2 Aug 2008 12:34:26 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980808010959j723e657eq67beab9faca49cab@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807300950t5e155c9dw29ab517bab9bdab0@mail.gmail.com>
	<ca0f59980807312046m664cad71s98e3aa9edd506795@mail.gmail.com>
	<1217562763.19448.8.camel@dv> <20080801113206.GA8259@thorin>
	<1217607690.13107.2.camel@dv>
	<ca0f59980808010959j723e657eq67beab9faca49cab@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] PXE support for grub2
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
X-List-Received-Date: Sat, 02 Aug 2008 04:34:30 -0000

On Sat, Aug 2, 2008 at 12:59 AM, Bean <bean123ch@gmail.com> > Hi,
>
> This kind of usage have been around for some time. In grub legacy, it
> generates pxe image by catenating pxeloader and pre_stage2.
> pxeboot.img is basiclly identical to pxeloader.S, and pre_stage2 and
> core.img loaded at the same address, so it can conclude pxe image can
> be built by combining pxeboot.img and core.img. But I agree that
> perhaps not many people know about it, it's a good idea to write some
> doc in the wiki.
>
> BTW, any comment on the content of the patch ?

Hi,

If there is no objection, I'd commit it soon.

-- 
Bean


