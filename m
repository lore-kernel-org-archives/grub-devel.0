Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N9Djk-0005n0-8b
	for mharc-grub-devel@gnu.org; Sat, 14 Nov 2009 03:12:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N9Djh-0005mQ-OJ
	for grub-devel@gnu.org; Sat, 14 Nov 2009 03:11:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N9Djc-0005ly-8O
	for grub-devel@gnu.org; Sat, 14 Nov 2009 03:11:56 -0500
Received: from [199.232.76.173] (port=49657 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N9Djc-0005lv-3b
	for grub-devel@gnu.org; Sat, 14 Nov 2009 03:11:52 -0500
Received: from mx20.gnu.org ([199.232.41.8]:49837)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1N9Djb-0004gd-Dn
	for grub-devel@gnu.org; Sat, 14 Nov 2009 03:11:51 -0500
Received: from mail-iw0-f174.google.com ([209.85.223.174])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N9Dja-0005iN-9g
	for grub-devel@gnu.org; Sat, 14 Nov 2009 03:11:50 -0500
Received: by iwn4 with SMTP id 4so3011379iwn.14
	for <grub-devel@gnu.org>; Sat, 14 Nov 2009 00:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=T9CnRkdPtfVREvGNTo2SLHxB9wWN+/DdY/GvvlekAHY=;
	b=NMF+TKGf0+l+a91kLrU86uTidvvljIubhzaiWoW8uAsWunroJyMThZb7BW89QvOJYX
	Oxgj0e4XniS1+vTsJvZLNMyKZabBsXUK+t5pNhzohCm6ObiZc4Ut9UCKyoQePvcqgQzr
	HJCdgGwPGyhi3n2DgKOwaeKFlQ6ZjE8HUQVBc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=w0IFjlr/wMiq6fE2W/mFNf9I7YYLcijbk/UN/kjI4oZUksn8x3G9wGwTJ/fvM7bYGf
	vNLbAH7O36h+Hntx5xfZNc0L46zmZVGTs8FnuTC1Ijb7Jg1aZH19cJC1lYEAN4tYnMKf
	WtR0HxDf01t4ELlO9Gcp9acLflYDuh2Tzd1Ec=
MIME-Version: 1.0
Received: by 10.231.29.149 with SMTP id q21mr716318ibc.35.1258186308964; Sat, 
	14 Nov 2009 00:11:48 -0800 (PST)
In-Reply-To: <4AFDBFEB.6060702@gmail.com>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
	<20091112103856.GA27359@thorin>
	<e763acc10911130008u42bf8c08wb39a5967af34e4ee@mail.gmail.com>
	<4AFD48DA.2050903@gmail.com>
	<e763acc10911130734vdf74ce3l2f604ce35e8b842a@mail.gmail.com>
	<ca0f59980911131012i139fd72bs11fc15a6fc261683@mail.gmail.com>
	<20091113190629.GA7123@thorin>
	<ca0f59980911131134x4ff1d1a4qb625d8431afc428c@mail.gmail.com>
	<4AFDBFEB.6060702@gmail.com>
Date: Sat, 14 Nov 2009 16:11:48 +0800
Message-ID: <ca0f59980911140011i7a8a988dxe594b6b3f2e357e4@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Roadmap for LUA support in GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 14 Nov 2009 08:11:57 -0000

On Sat, Nov 14, 2009 at 4:22 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>> And as they have two revision system, this make
>> it difficult to track previous bug. For example, it's hard to tell
>> which revision of grub-extra can compile with which main stream
>> revision.
> It's always latest-to-latest. And it's how it's done in Debian.

Hi,

Consider this problem. I've made some patch on LUA that uses
experimental feature. I can't commit it to grub-extra as it would
break the building of grub-pc, I can't commit to my branch either as
LUA is not in it, so where do I commit the patch ?

-- 
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


