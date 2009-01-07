Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKQko-0005Rl-O1
	for mharc-grub-devel@gnu.org; Wed, 07 Jan 2009 00:14:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKQkn-0005Rg-0q
	for grub-devel@gnu.org; Wed, 07 Jan 2009 00:14:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKQkk-0005RU-Kr
	for grub-devel@gnu.org; Wed, 07 Jan 2009 00:14:51 -0500
Received: from [199.232.76.173] (port=43882 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKQkk-0005RR-Ge
	for grub-devel@gnu.org; Wed, 07 Jan 2009 00:14:50 -0500
Received: from wa-out-1112.google.com ([209.85.146.179]:58628)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LKQkk-0005D3-6w
	for grub-devel@gnu.org; Wed, 07 Jan 2009 00:14:50 -0500
Received: by wa-out-1112.google.com with SMTP id j32so4739246waf.26
	for <grub-devel@gnu.org>; Tue, 06 Jan 2009 21:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=j6Q8VWJSSbkVWFeX4LAnXigml76/Id921vIXzwzYkqU=;
	b=kWuIA7p8tPvBXNI2nK3auN5/d0mOkogZP4759eiuaRLTkX5VCR85bXk111+++k+/ag
	Mtpkghdu470IgfXofePL1q0+GNzjV6X/lONaGMhgrkO+BVTi+54aiUAmUUV1MomeBYGU
	CDcwlEMU7RSTJuha0/rjKyRd2834jF7heepV0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=kgLU9yJPLxQzGabswhqsUXrxeduxkbsYCz/6WxVkgne4Ne14mdeZQlPyFWtaP9Zi8n
	6843vC5fToY5t55CLSmxn/WgxGejPpHDqHvqHv/jwaXVyjluhUI3cOwLx78gglC+AKJZ
	FPq1354DnlHAcErFElCiyuVAzU9A2Abh1ZsYM=
Received: by 10.114.57.1 with SMTP id f1mr14977171waa.145.1231305288318;
	Tue, 06 Jan 2009 21:14:48 -0800 (PST)
Received: by 10.114.13.4 with HTTP; Tue, 6 Jan 2009 21:14:48 -0800 (PST)
Message-ID: <ca0f59980901062114q68328488g1b9ed28b2dc050f5@mail.gmail.com>
Date: Wed, 7 Jan 2009 13:14:48 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48f46e890901062054i3bfbcf52l17320cecc540b6b1@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901062054i3bfbcf52l17320cecc540b6b1@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI Boot on MacPro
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
X-List-Received-Date: Wed, 07 Jan 2009 05:14:53 -0000

On Wed, Jan 7, 2009 at 12:54 PM, peter cros <pxwpxw8@gmail.com> wrote:
> Hi,
>
> The kernel vesion may be the bug there, I have found grub.efi needs 2.6.26
> or later, configured with EFI enabled, else the result is similar to yours.
>
> I have had a grub.efi test package built from vesion 1913, running  in
> ubuntuforums.com (apple intel) for a while, a number of people tried it.
>
> grub.efi it would load and run for Apple MacBook2,1, Apple mini2,1
> MacBook pro 2,2 or earlier , i.e. none of the current Apple MacBooks, but no
> reports   for Apple xserver, Imac or Mac Pro.
>

Later models have switched to 64-bit firmware, you need to use
x86_64-efi version of grub2.

-- 
Bean


