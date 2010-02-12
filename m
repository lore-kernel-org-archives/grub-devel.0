Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nfmh6-0003Wd-Fu
	for mharc-grub-devel@gnu.org; Thu, 11 Feb 2010 22:59:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nfmh4-0003Vu-MK
	for grub-devel@gnu.org; Thu, 11 Feb 2010 22:59:50 -0500
Received: from [140.186.70.92] (port=43014 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nfmh3-0003Ve-7w
	for grub-devel@gnu.org; Thu, 11 Feb 2010 22:59:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1Nfmh2-0006GI-Ry
	for grub-devel@gnu.org; Thu, 11 Feb 2010 22:59:49 -0500
Received: from mail-vw0-f41.google.com ([209.85.212.41]:36068)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1Nfmh2-0006GA-PI
	for grub-devel@gnu.org; Thu, 11 Feb 2010 22:59:48 -0500
Received: by vws4 with SMTP id 4so755946vws.0
	for <grub-devel@gnu.org>; Thu, 11 Feb 2010 19:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=lh63QmMQ7RYeDS0tkA917onZN3y0NKxFhom2w6cA+XY=;
	b=W2JuTjOREarTejqHU2onlzXEgihuKggUBQxCA+IAcNJBHkQqsMjYbbgoooMG9nDJS8
	BCYI1YH5kMIszOhaZdqiMNc+B7f8HWkZIMRbWeld3AGSLHoxGubBHmoAQrCnYr9Bu3iK
	guTBSPVpfrHav+mlRCau/MpToLi+1jksE7xio=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=jxjchUo9Mik+QYXzs8JD3Fv71qUkBG6H8zFbTsYJiubFUe3/nuwTi5so0hqtBh+H80
	EN0div0FtazgLi9LyAv8CULuJ5tUlFkHBsr6UF40PcjVddpokR+EVqxOX3/KVEjJIAVh
	w8F8JXNyarEvHWkxPnP6Fl4GyTrw070fQfKtQ=
MIME-Version: 1.0
Received: by 10.220.124.170 with SMTP id u42mr472999vcr.170.1265947187544; 
	Thu, 11 Feb 2010 19:59:47 -0800 (PST)
In-Reply-To: <d019d53c1002100255mfacbfe8t123dfe169155f6ca@mail.gmail.com>
References: <d019d53c1002100255mfacbfe8t123dfe169155f6ca@mail.gmail.com>
Date: Fri, 12 Feb 2010 09:29:47 +0530
Message-ID: <d019d53c1002111959k7785eb6cq557be585db8bb01@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix for eating last char in menuentry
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
X-List-Received-Date: Fri, 12 Feb 2010 03:59:50 -0000

This is committed into experimental (and also in branches/lexer-rewrite).



-- 
bvk.chaitanya


