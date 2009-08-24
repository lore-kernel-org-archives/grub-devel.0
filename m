Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfZVa-0002ls-Tt
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 09:22:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfZVY-0002kM-5C
	for grub-devel@gnu.org; Mon, 24 Aug 2009 09:22:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfZVX-0002jt-JH
	for grub-devel@gnu.org; Mon, 24 Aug 2009 09:22:47 -0400
Received: from [199.232.76.173] (port=54906 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfZVX-0002jX-4i
	for grub-devel@gnu.org; Mon, 24 Aug 2009 09:22:47 -0400
Received: from ey-out-1920.google.com ([74.125.78.148]:46635)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfZVW-0006AP-Nd
	for grub-devel@gnu.org; Mon, 24 Aug 2009 09:22:46 -0400
Received: by ey-out-1920.google.com with SMTP id 5so705010eyb.24
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 06:22:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=z4/lXa0hdvpyZ9fh/9h6nv0Eq/88zTwdWX+CBwGBDt4=;
	b=uxzuyZNDxRVr+V9gStNQZn9KWe448dm9G1ULZNJHLjY5Rk7sTjKI2DcwUt/eO9XQKE
	CP6SevUJcHEHOmIIGZb8MRgaK+u+8ylhsIVN7Mc2c2HBw2ofbi26iApyijSvcnjQoJC4
	Ds6QFx21Y/igzg0ltLNtZ9V06DoG3+H4LZJIQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=L4uvBB12879hXNpsqvKOw2PKoPFgIpwuhfgfiV9EAaq8Y6RFbRnCc1byMHNYVCw0Vv
	FGDmmfZnjjHNcoDyjR69NcaC8emkrdCSBZupUfCo71bP1mpM420ZmDGW5jNIMNIsQJ5/
	ZWiC98yr42Mjb/GQuddSSAKk7pwkS59CNBwkE=
MIME-Version: 1.0
Received: by 10.210.17.16 with SMTP id 16mr4953567ebq.17.1251120163620; Mon, 
	24 Aug 2009 06:22:43 -0700 (PDT)
In-Reply-To: <d7ead6de0908231336m4b8042y629550c9e7fd8e4@mail.gmail.com>
References: <d7ead6de0908231336m4b8042y629550c9e7fd8e4@mail.gmail.com>
Date: Mon, 24 Aug 2009 15:22:43 +0200
Message-ID: <d7ead6de0908240622k69e38adcybc46552995ecdc20@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] BSD fixes (make OpenBSD work again)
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
X-List-Received-Date: Mon, 24 Aug 2009 13:22:48 -0000

Committed. Now NetBSD32, NetBSD64, OpenBSD32 and OpenBSD64 are all
bootable by SVN.

On Sun, Aug 23, 2009 at 10:36 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


