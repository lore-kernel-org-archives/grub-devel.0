Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1clYvm-00012D-7V
	for mharc-grub-devel@gnu.org; Wed, 08 Mar 2017 05:34:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51054)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ard.biesheuvel@linaro.org>) id 1clWWx-0001dc-Gz
	for grub-devel@gnu.org; Wed, 08 Mar 2017 03:01:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ard.biesheuvel@linaro.org>) id 1clWWs-00089b-4C
	for grub-devel@gnu.org; Wed, 08 Mar 2017 03:01:07 -0500
Received: from mail-it0-x230.google.com ([2607:f8b0:4001:c0b::230]:36659)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ard.biesheuvel@linaro.org>)
	id 1clWWr-00089A-Tw
	for grub-devel@gnu.org; Wed, 08 Mar 2017 03:01:02 -0500
Received: by mail-it0-x230.google.com with SMTP id h10so89356388ith.1
	for <grub-devel@gnu.org>; Wed, 08 Mar 2017 00:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=WhxkgWYWXh2vnIy7Bss89HmtS6SR+LSW7HQdKCz4zkU=;
	b=HOQsPqr64wy72LkzkPmZ0thoIQOfoV/j3QezWhGaMe6izF2rJ3WZI96XaqeV3rFDmj
	ryjHNogV2sviwhDzsmwsXsc685TVGA3IS9iuubixialV5+G4sodz9xblZVPJpWsRMVJj
	U5a6+d1gjI+qHcUrQEeiBof1+inEPaFu4Q7qc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=WhxkgWYWXh2vnIy7Bss89HmtS6SR+LSW7HQdKCz4zkU=;
	b=nCM9skOZTNhEJUho8feEeuWcQNTJuKg3rRJNW6hwLLmctFMJqcc7dJBGhyr4BuE36z
	2NZU02OlW4WCJPwyKBsHPm+tQRTg4B9ZLKfpFARuGfGiUh8cJP726IT0O7578PkPdF1K
	yKGIuTwWcbobOffviRepXbGlCXqQZSWpinTBPMSohiYMyxsO6CeKXJpxPkFucbpbzauO
	18SD6Qnk+PnOAb8kEjT4MlpkkHJSwy+bhaVcgrquh0EZd3mm4aoyZqW/YLygGw9Se2zj
	np+LqCBdTG/beA3zprj8z+zIGXt8kyi8I+jXZlYVADQg8GqMRt+Peis9iyMt8zAi7plu
	u13w==
X-Gm-Message-State: AMke39mTfpM2a/C0OV1Apt5CDYwbHHNRKRhsSIlYjZfvw0XeczEui2/BBGsbv7/xZe+0arrfAYpaQ7KkM4V+fm7o
X-Received: by 10.107.13.130 with SMTP id 124mr4623791ion.83.1488960059696;
	Wed, 08 Mar 2017 00:00:59 -0800 (PST)
MIME-Version: 1.0
Received: by 10.107.10.27 with HTTP; Wed, 8 Mar 2017 00:00:59 -0800 (PST)
In-Reply-To: <1488959876.6514.25.camel@redhat.com>
References: <20170228223537.9685-1-leif.lindholm@linaro.org>
	<1488959876.6514.25.camel@redhat.com>
From: Ard Biesheuvel <ard.biesheuvel@linaro.org>
Date: Wed, 8 Mar 2017 09:00:59 +0100
Message-ID: <CAKv+Gu_j+dyeA1JBcp=kGwSwO3W_+YY=1BvhjmoZX8L8R4RhgQ@mail.gmail.com>
Subject: Re: [PATCH 0/7] efi: improved correctness, arm unification,
	and cleanup
To: Gerd Hoffmann <kraxel@redhat.com>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org, 
	Alexander Graf <agraf@suse.de>, Laszlo Ersek <lersek@redhat.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c0b::230
X-Mailman-Approved-At: Wed, 08 Mar 2017 05:34:52 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Mar 2017 08:01:13 -0000

On 8 March 2017 at 08:57, Gerd Hoffmann <kraxel@redhat.com> wrote:
> On Di, 2017-02-28 at 22:35 +0000, Leif Lindholm wrote:
>> This patch series is really three different ones, but they unite around
>> the need for (and the implementation) of more flexible control of memory
>> allocation on UEFI systems.
>
> Works fine in my testing, grub loads kernel, initrd, device tree just
> fine, kernel successfully unpacks initramfs.
>
> Then the kernel crashes when trying to access the efi variables.  But
> that is a kernel bug, not a grub issue (Ard already submitted a fix for
> this one).
>

... and it was pulled yesterday into mainline (with cc stable) so I
suppose this will make its way into the Fedora kernels as well.

