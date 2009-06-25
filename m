Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJxbw-0004PQ-OD
	for mharc-grub-devel@gnu.org; Thu, 25 Jun 2009 18:40:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJxbv-0004NA-1f
	for grub-devel@gnu.org; Thu, 25 Jun 2009 18:40:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJxbt-0004M7-E2
	for grub-devel@gnu.org; Thu, 25 Jun 2009 18:40:02 -0400
Received: from [199.232.76.173] (port=59420 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJxbt-0004M2-B4
	for grub-devel@gnu.org; Thu, 25 Jun 2009 18:40:01 -0400
Received: from ey-out-1920.google.com ([74.125.78.148]:62272)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MJxbs-0006db-Vg
	for grub-devel@gnu.org; Thu, 25 Jun 2009 18:40:01 -0400
Received: by ey-out-1920.google.com with SMTP id 5so92219eyb.24
	for <grub-devel@gnu.org>; Thu, 25 Jun 2009 15:39:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ffzd9EIf++htdrIQB7oCL5o+q31qI8KdHfz4PiMch3Q=;
	b=WgMIyDPzfaoejei1GFU82fJEsioWcyUa2cGR59a6DUMUxG6W+3SE7fpyK3r3wHvQfl
	4D7kZN7B9KPfot3PeTDEa3Dgard6MikOju0uWROgelbRLWsHMbiWptE9orkYRt/ohh+V
	zjxCj8y9GJeiIuvMrstsfF1Znt+UkiNe8VIIA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=PpIEwuhdxay7K25XlHKUattowhXkzTO1tGANohAqvgXB6zGSpBHYIu92Jcn2BwhT5O
	IGcdxtk4vOkRhYvWCpXA2zrerTdSlvNZBDTWxvzfX/Vp41tRbY2lMj+QvtGI7pbrir8I
	McuGXrKpApew/J0sqpGSLBxNZnVokFDoodV+Y=
MIME-Version: 1.0
Received: by 10.210.16.10 with SMTP id 10mr2735009ebp.86.1245969599183; Thu, 
	25 Jun 2009 15:39:59 -0700 (PDT)
In-Reply-To: <1245701210.2754.12.camel@mj>
References: <ca0f59980906210433j1d89d0a6td3a9add7a427ae11@mail.gmail.com>
	<20090622105959.GI8969@thorin>
	<ca0f59980906221037i7d8af6ma17e27683d6c3488@mail.gmail.com>
	<1245695500.1926.10.camel@mj>
	<ca0f59980906221149r57871fa8t42552bedcffc40f8@mail.gmail.com>
	<1245697145.1926.11.camel@mj>
	<ca0f59980906221215v62b5cdf9x2dfd1a95ca5abcd8@mail.gmail.com>
	<1245698882.24040.1.camel@mj>
	<ca0f59980906221250g6912ce6fh3cde605cffbac08d@mail.gmail.com>
	<1245701210.2754.12.camel@mj>
Date: Fri, 26 Jun 2009 00:39:59 +0200
Message-ID: <d7ead6de0906251539n6c912088sd1a38bae87207415@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Thu, 25 Jun 2009 22:40:03 -0000

On Mon, Jun 22, 2009 at 10:06 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Tue, 2009-06-23 at 03:50 +0800, Bean wrote:
>
>> strange, it's working here, what's the device list ?
>
> My mistake. =A0I installed an unpatched GRUB.
>
> The entries are created now. =A0However, the initrd is not picked up. =A0=
The
> old kernel (vmlinuz-2.6.30-wl.old) goes before the new one
> (vmlinuz-2.6.30-wl). =A0And most importantly, the syntax for the root
> command is wrong.
>
> "root hd0,3" has not effect. =A0"root (hd0,3)" and "root=3Dhd0,3" work.
> Yes, that's a bug in the root command.
Can't root command be ditched altogether? It sounds like completely
redundant to me and just taking precious kernel space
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



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


