Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfZD4-0004AE-CB
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 09:03:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfZD2-00048w-FO
	for grub-devel@gnu.org; Mon, 24 Aug 2009 09:03:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfZCz-00045u-0y
	for grub-devel@gnu.org; Mon, 24 Aug 2009 09:03:40 -0400
Received: from [199.232.76.173] (port=47549 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfZCy-00045n-K2
	for grub-devel@gnu.org; Mon, 24 Aug 2009 09:03:36 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:47139)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfZCy-0002Gb-5y
	for grub-devel@gnu.org; Mon, 24 Aug 2009 09:03:36 -0400
Received: by ewy7 with SMTP id 7so2381422ewy.31
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 06:03:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=9HYoXQWW65k+R0ciHa+anSmfp8kNKUu6FR62d13JgFA=;
	b=ma4ZT/9jc32i6Yu9S7xR8u25Mji4gvHekhYBJuPnFY1lABRPj+JgIAP+wKl2/+3h42
	G+8qYpRl7ZkOaj2uD4Q5wLryCGrcwYwLFzKj5nVN9JZboQqYCweoE/7GvpXl9uSji83t
	G5U+BCOC1VNFSVHp4EGZSxU3jMxBYjhcvkiuM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wPTUdIrooZxVoLl2VhDeTqSllHtsFMjwX6BkMMfpLbFPkK1yitVo5SOC9IlBuosIgG
	W/57pmg/N6YmfA7ZxguutUtUUj3Jru5sI90DXmQeNPtMuBaUPTQ6QzXcb/lRgM1/rrXB
	bsp6jt+bp56R6kd9h7Wzjx0F1jbY46pdiF4Cc=
MIME-Version: 1.0
Received: by 10.210.17.14 with SMTP id 14mr4886885ebq.11.1251119014106; Mon, 
	24 Aug 2009 06:03:34 -0700 (PDT)
In-Reply-To: <d7ead6de0908230501y6d140cb0y1d9bdc8f24bd43c4@mail.gmail.com>
References: <d7ead6de0908230501y6d140cb0y1d9bdc8f24bd43c4@mail.gmail.com>
Date: Mon, 24 Aug 2009 15:03:34 +0200
Message-ID: <d7ead6de0908240603p71810f5aia7c3cab413fec6e5@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] NetBSD64 support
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
X-List-Received-Date: Mon, 24 Aug 2009 13:03:41 -0000

Committed as approved by Robert Millan for fast-track acception.

On Sun, Aug 23, 2009 at 2:01 PM, Vladimir 'phcoder'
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


