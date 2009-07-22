Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTfqY-0004YV-3C
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 13:43:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTfqX-0004Y0-1M
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:43:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTfqS-0004Vk-BH
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:43:16 -0400
Received: from [199.232.76.173] (port=36227 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTfqS-0004Vc-3S
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:43:12 -0400
Received: from mail-fx0-f208.google.com ([209.85.220.208]:59722)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTfqR-0003dR-NU
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:43:11 -0400
Received: by fxm4 with SMTP id 4so386104fxm.42
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 10:43:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=5W9Ew7D8ZaQSefXykGwrHjJj7/hgIEe2TWU4mTMaUpc=;
	b=sPNeUsKwahGNeWUUyOm/CfIpp71lEH52N3kUEUvP34Hp87K/dRtK5bMeGRoq2aTk2Q
	wOVPnJ/umvBaH+UwfLKJufzw9QG+clmVPbk+C/204DDcPTj65es+iA7/CjjVWkPVICpX
	Ojq5X2VqznW3Tb/YXt+FJX63t5CUrd/V9oqbU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=H7A1fgYxZLkdzdKquEaUoZLxk2aBiydRpaqYPLDXywrtqVJSLLRjo0lYNrh+dZK+h8
	saIQZXJsd/X3vd219srHispuw5hSQl0VQsenX6qrXb3ldxLjMjtFxT/DZN5HlpTVjgxP
	uqW2FY5YiHefBkt0jLX1T1uyc1xdAfBLSqfJ0=
MIME-Version: 1.0
Received: by 10.204.57.73 with SMTP id b9mr1091611bkh.45.1248284590724; Wed, 
	22 Jul 2009 10:43:10 -0700 (PDT)
In-Reply-To: <1248284185.10707.4.camel@mj>
References: <d7ead6de0907170941v377b4a95x283714d43fe6d885@mail.gmail.com>
	<20090717165140.GN11691@riva.ucam.org> <20090718184555.GH8867@thorin>
	<d7ead6de0907181201u2dd9d04cqc6caf07be9c16c86@mail.gmail.com>
	<20090718191741.GM8867@thorin> <20090719100741.GA12723@riva.ucam.org>
	<20090722171612.GC8706@thorin> <1248284185.10707.4.camel@mj>
Date: Wed, 22 Jul 2009 19:43:10 +0200
Message-ID: <d7ead6de0907221043q17c4136fia58c6862ba379c8a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix when installing on pationless but partionable medium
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
X-List-Received-Date: Wed, 22 Jul 2009 17:43:17 -0000

On Wed, Jul 22, 2009 at 7:36 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Wed, 2009-07-22 at 19:16 +0200, Robert Millan wrote:
> boot.img has holes for FAT and PC MBR. =A0That's two configurations we
> support. =A0No other partition tables or filesystems are supported.
Many filesystems leave first block free. These are supported too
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


