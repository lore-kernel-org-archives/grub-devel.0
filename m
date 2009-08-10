Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaayQ-0007MU-PL
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 15:56:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaayP-0007Ka-BX
	for grub-devel@gnu.org; Mon, 10 Aug 2009 15:56:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaayJ-0007Ey-72
	for grub-devel@gnu.org; Mon, 10 Aug 2009 15:56:00 -0400
Received: from [199.232.76.173] (port=42338 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaayJ-0007Ev-4r
	for grub-devel@gnu.org; Mon, 10 Aug 2009 15:55:55 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:34904)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MaayH-0000nU-9F
	for grub-devel@gnu.org; Mon, 10 Aug 2009 15:55:53 -0400
Received: by fxm1 with SMTP id 1so2524862fxm.31
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 12:55:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=NufP6y4ihSxu7BpIUR9lHOBS9MG5F/jSF4yIQkvWsYo=;
	b=T6MxvfKwIciLJKXeYlSJLliiXxCYwhQHqpWOQWkjhg8MouoLm3DX2cGmXS0ocw1XHX
	D4p6WnGTf41QMft24MP383pXsNfymGjwVHaPdodfTWCHQV74Ud5LHeOsjtHK3LX05xzo
	o1k6+/7Jnub9LsaLYZ/YMqbPV95S41YUqPvx4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Z8khtLh2QC6+/hx1hyAtFYJ9+13duv6E5DibiY3Me2w5qYG6Wz6K//J4Df9RnUpEqi
	0Fbh1D+4UeNseaovPyK44/v0Sbte4sDo0JCLVkh/BVx8VfyRE7V1s6n5OXbtTpV4ugXx
	xX46b56bb8RsrLRWGkwtUA+5Umaa5p443ewKQ=
MIME-Version: 1.0
Received: by 10.204.117.16 with SMTP id o16mr6435616bkq.100.1249934152131; 
	Mon, 10 Aug 2009 12:55:52 -0700 (PDT)
In-Reply-To: <4A806DA2.3070006@t-online.de>
References: <20090802232422.GA23320@thorin> <4A791A24.8050602@t-online.de>
	<20090807105810.GB6695@thorin>
	<a5d587fb0908070417q34d885f2sd47182ea5c782322@mail.gmail.com>
	<20090807114344.GO6695@thorin>
	<5FD279B0-A670-4A9F-8F5C-C3A56AAABFAB@zetam.org>
	<d7ead6de0908080455u49f7a03dt369727298e6db695@mail.gmail.com>
	<4A7DF4DC.5010106@t-online.de> <20090810115224.GJ9344@thorin>
	<4A806DA2.3070006@t-online.de>
Date: Mon, 10 Aug 2009 21:55:52 +0200
Message-ID: <d7ead6de0908101255o5bd5a256w2dec7fc9598ceae6@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ntldr support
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
X-List-Received-Date: Mon, 10 Aug 2009 19:56:01 -0000

> grub4dos checks for ntldr as follows:
> - file starts with 0xe9, 0x??, 0x01,
> - first sector does not end with bootsector signature 0x55,0xaa,
> - file size exceeds 0x30000.
For me it sounds like a heuristic. I would prefer to trust user rather
than introducing heuristics to check file type.
>
> --
> Regards
> Christian Franke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


