Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M6787-0007Fm-IS
	for mharc-grub-devel@gnu.org; Mon, 18 May 2009 14:00:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M6784-0007DG-3Y
	for grub-devel@gnu.org; Mon, 18 May 2009 14:00:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M677z-00079o-GA
	for grub-devel@gnu.org; Mon, 18 May 2009 13:59:59 -0400
Received: from [199.232.76.173] (port=44137 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M677z-00079d-Ah
	for grub-devel@gnu.org; Mon, 18 May 2009 13:59:55 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:50216)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M677y-00055y-UF
	for grub-devel@gnu.org; Mon, 18 May 2009 13:59:55 -0400
Received: by bwz5 with SMTP id 5so3539226bwz.42
	for <grub-devel@gnu.org>; Mon, 18 May 2009 10:59:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=PJsOO8jf2C5MDGajwJaJrzHmP20kPLV56MrrprJljpM=;
	b=WtSHLfCG3ri5iO0YO/BCJz7b4vO+whvT05SJL3cw3lcOs9aUsDU+LSkz8LcYAQ/OrB
	j5JpkBytEte31naceVayikOaZV9/SYllTR1+4ETg7KGwEIv6u5fOUSWxYOZdrBV1OJgy
	Odd5lnRr2AuCd6IRgGiwr2EdFabJzEOHfZbKg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ceTu1pBVob3AqyrlMMqgRxcXFEkUJsTHcQ5OAIhSTd6xx39a72wmuxikFFrcE4ByPz
	9d29BkOsZ6dnUUZJpTTqPwg80s6lqcbyoKObqTFWuzB8cvibTjP5Df+zEKHLgO+Ug4rI
	EOD9dzF0ShIvfc4abufqXvtT7539ZYzFM3bnc=
MIME-Version: 1.0
Received: by 10.204.76.129 with SMTP id c1mr7012068bkk.9.1242669593814; Mon, 
	18 May 2009 10:59:53 -0700 (PDT)
In-Reply-To: <d7ead6de0905181059i52f33c0fs40c48fb08e13f23b@mail.gmail.com>
References: <d7ead6de0905181059i52f33c0fs40c48fb08e13f23b@mail.gmail.com>
Date: Mon, 18 May 2009 19:59:53 +0200
Message-ID: <d7ead6de0905181059m39d37f65kb6506a1336ba7437@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ata.mod under qemu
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
X-List-Received-Date: Mon, 18 May 2009 18:00:00 -0000

On Mon, May 18, 2009 at 7:59 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Hello. While experimenting with ata.mod on qemu I noticed it doesn't
> see the CD when it wasn't already initialised by bios. Just putting
> the status check after identify check solves the problem. However I'm
> not familiar with ata so I would like someone to have a look at it
Forgotten attachement
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


