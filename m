Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIpXS-0002KW-QE
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 15:50:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIpXQ-0002Hs-Ji
	for grub-devel@gnu.org; Mon, 22 Jun 2009 15:50:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIpXM-0002AD-6i
	for grub-devel@gnu.org; Mon, 22 Jun 2009 15:50:44 -0400
Received: from [199.232.76.173] (port=43087 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIpXL-00029q-TI
	for grub-devel@gnu.org; Mon, 22 Jun 2009 15:50:39 -0400
Received: from mail-px0-f176.google.com ([209.85.216.176]:43070)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MIpXL-00061X-ES
	for grub-devel@gnu.org; Mon, 22 Jun 2009 15:50:39 -0400
Received: by pxi6 with SMTP id 6so3780215pxi.14
	for <grub-devel@gnu.org>; Mon, 22 Jun 2009 12:50:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=kByGueKiV3aUbVh9QcKFURSDzdqNeHPEC1Aj8P2pU7A=;
	b=CfcC9dt6r4JWFzl+iBdzhnzGOmF8exoeqnsTj/P/baumtecWm/iv7gS8kn/qZMayyf
	Cvf1u9oALuMBD6ZNdSDnfSao8XCE18xT09urG5KnwPdxOX3zShJ5hdRrZiGCs4HlIeTS
	3+4vUPETKFAN/qmylrKe+7n01Q69fx0ahVkx4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=IU6p2c5tupJ6sp+kdQa3UJ+PgmaG9i+KIkfJfDh3SBEn1OPSZBlMUZYpeKp1tdOkWA
	eRZl7nMs9fUk4iwN71v0JdO1O1ZMW48lDqJrcgAYb4LKFk3T2+tagzQnIyY45M6mjV7i
	qYAmey+K1F/zGv5msrSHZ9t3kdS1o3bbRJ0B4=
MIME-Version: 1.0
Received: by 10.114.152.17 with SMTP id z17mr5549385wad.137.1245700238437; 
	Mon, 22 Jun 2009 12:50:38 -0700 (PDT)
In-Reply-To: <1245698882.24040.1.camel@mj>
References: <ca0f59980906210433j1d89d0a6td3a9add7a427ae11@mail.gmail.com>
	<20090622094429.GB8969@thorin>
	<ca0f59980906220326i37739672y4c5150abe830257c@mail.gmail.com>
	<20090622105959.GI8969@thorin>
	<ca0f59980906221037i7d8af6ma17e27683d6c3488@mail.gmail.com>
	<1245695500.1926.10.camel@mj>
	<ca0f59980906221149r57871fa8t42552bedcffc40f8@mail.gmail.com>
	<1245697145.1926.11.camel@mj>
	<ca0f59980906221215v62b5cdf9x2dfd1a95ca5abcd8@mail.gmail.com>
	<1245698882.24040.1.camel@mj>
Date: Tue, 23 Jun 2009 03:50:38 +0800
Message-ID: <ca0f59980906221250g6912ce6fh3cde605cffbac08d@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] File access library for lua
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
X-List-Received-Date: Mon, 22 Jun 2009 19:50:45 -0000

On Tue, Jun 23, 2009 at 3:28 AM, Pavel Roskin<proski@gnu.org> wrote:
> On Tue, 2009-06-23 at 03:15 +0800, Bean wrote:
>
>> Oh, find the bug now, try this one.
>
> This one fails to find anything:
>
> sh:grub> source /boot/grub/osdetect.lua
> error: Lua: grub:1: attempt to call field 'enum_device' (a nil value)
> sh:grub>

Hi,

strange, it's working here, what's the device list ?

>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Bean


