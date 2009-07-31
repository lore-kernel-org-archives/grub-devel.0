Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWwYe-0003NM-BA
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 14:10:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWwYc-0003NH-QE
	for grub-devel@gnu.org; Fri, 31 Jul 2009 14:10:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWwYY-0003N5-DG
	for grub-devel@gnu.org; Fri, 31 Jul 2009 14:10:18 -0400
Received: from [199.232.76.173] (port=46991 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWwYY-0003N2-7N
	for grub-devel@gnu.org; Fri, 31 Jul 2009 14:10:14 -0400
Received: from rv-out-0708.google.com ([209.85.198.242]:2179)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MWwYX-0004o3-ST
	for grub-devel@gnu.org; Fri, 31 Jul 2009 14:10:14 -0400
Received: by rv-out-0708.google.com with SMTP id f25so1016671rvb.6
	for <grub-devel@gnu.org>; Fri, 31 Jul 2009 11:10:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=1xZKm1uDitC9TnhpAebhKVL+5hKhva21TOwS/bjYg3w=;
	b=CUc19EiXYinOqsWRmWKt2ok5qbYtaJvIpS9iIUvoDt2r9WNtlL1qSpdDmQ1VuEb7AL
	FqBL3bjKaeJWaq6X1lqzB9Ud97cjyCeul/Gz3ozJifbPlXVKi+MpmnHniCQzRfxTAlx0
	NyqonT3R0gxV0W0+hzHQrQU0gm4iDxcZoaIjk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=dwSNkViEhcpxviLTZ3sBGv5Cq1lLcy70+IehX5KqG3xb2uDEgjBqqVVlhqfGA7E5Mw
	rNLe8LPk/fdZZSvQHiK9Lc95mc4q/n0qzk7XBM5nLp0diKumUmlpTtQoMLNM5mG0sKv1
	+7FmjbIkizjdWDurialn1i7HX7CseQ/Rdsquo=
MIME-Version: 1.0
Received: by 10.140.193.15 with SMTP id q15mr2287520rvf.62.1249063812867; Fri, 
	31 Jul 2009 11:10:12 -0700 (PDT)
In-Reply-To: <ca0f59980907300751g7d9ef6a4lac4533a4c4e380a2@mail.gmail.com>
References: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
	<ca0f59980907220412r49f42c18s61cd238ec80188f5@mail.gmail.com>
	<1248263254.10302.11.camel@accesodirecto.casa>
	<ca0f59980907220634h22e653d1g6dd5cb662aaf0a00@mail.gmail.com>
	<1248270128.10302.14.camel@accesodirecto.casa>
	<ca0f59980907220752g57cd049di5eb26162737c0d19@mail.gmail.com>
	<ca0f59980907251233w7e69551doad36f3911f3fed3e@mail.gmail.com>
	<ca0f59980907271141t149d2136td5f2b0e6ea382eac@mail.gmail.com>
	<ca0f59980907280400k7c7bbeccj17a546c524288229@mail.gmail.com>
	<ca0f59980907300751g7d9ef6a4lac4533a4c4e380a2@mail.gmail.com>
Date: Sat, 1 Aug 2009 02:10:12 +0800
Message-ID: <ca0f59980907311110w418faea8yafbeccca393d0404@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New object format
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
X-List-Received-Date: Fri, 31 Jul 2009 18:10:19 -0000

Hi,

Update:

Fix for i386-efi and x86_64-efi platform, now grub-mkimage works just
like i386-pc, it linked the modules to form the runtime image instead
of embedding them.

-- 
Bean


