Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z3IZE-0003cX-U8
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2015 02:35:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57824)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z3IZA-0003ba-9u
	for grub-devel@gnu.org; Fri, 12 Jun 2015 02:35:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z3IZ6-0006Ze-VC
	for grub-devel@gnu.org; Fri, 12 Jun 2015 02:35:48 -0400
Received: from mail-lb0-x22f.google.com ([2a00:1450:4010:c04::22f]:36744)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z3IZ6-0006ZY-N6
	for grub-devel@gnu.org; Fri, 12 Jun 2015 02:35:44 -0400
Received: by lbbqq2 with SMTP id qq2so14427771lbb.3
	for <grub-devel@gnu.org>; Thu, 11 Jun 2015 23:35:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=DBffJ5MKboE6iG7AcxaNrJApCNPeO1o9VE+a9QiPl6Y=;
	b=xtgtX9wIqa0R7nNpq610yi4Wyr4RM19QIiQaf8tTuohf4EyrkbjDfkMy+baX3t4fL8
	xTXZQz8nNETfqYir5mMcjVcDD6S9nN+uBiAblrLawqwpAiY+kkW49sIFC2mMNWPfSm2g
	zYcRIpY/9unKfGP3/Dzj/2H4r2v6q3Qne0BQg3yH0kQR+FQvFu/V9kGM4rOPAyAbMhiL
	zHMdHTlffCrTusw6t2FtNHCt/Gh9BcAhvXwz51j+g50+zosbKjigBTxXdU6qr+lIdKpq
	DA4tSioxvqxnnWViQ6NmcgJJx17PUhG23e46n7NzgaXuC3+frsKmLYbSXaFj2uUz3y5r
	gS4Q==
X-Received: by 10.152.87.13 with SMTP id t13mr13760537laz.66.1434090943843;
	Thu, 11 Jun 2015 23:35:43 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id t1sm646586laj.33.2015.06.11.23.35.43
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 11 Jun 2015 23:35:43 -0700 (PDT)
Date: Fri, 12 Jun 2015 09:35:42 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Jan Kara <jack@suse.cz>
Subject: Re: [PATCH 0/2 v3] Support for XFS v5 filesystem
Message-ID: <20150612093542.63dbb34b@opensuse.site>
In-Reply-To: <1433161726-9587-1-git-send-email-jack@suse.cz>
References: <1433161726-9587-1-git-send-email-jack@suse.cz>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.28; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22f
Cc: grub-devel@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Jun 2015 06:35:49 -0000

=D0=92 Mon,  1 Jun 2015 14:28:44 +0200
Jan Kara <jack@suse.cz> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

>=20
>   Hi,
>=20
>   this is the third version of patches to add support for v5 XFS
> filesystems into grub. Since previous version I have implemented
> Andrei's comments - most notably we now check much more strictly whether
> we understand all the feature bits in the superblock.
>=20
> 								Honza

applied. Thanks!

