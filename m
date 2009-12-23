Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNUTC-0003cI-Bh
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2009 11:53:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNUTA-0003br-PX
	for grub-devel@gnu.org; Wed, 23 Dec 2009 11:53:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNUT6-0003Wp-B4
	for grub-devel@gnu.org; Wed, 23 Dec 2009 11:53:52 -0500
Received: from [199.232.76.173] (port=53577 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNUT6-0003Wb-4g
	for grub-devel@gnu.org; Wed, 23 Dec 2009 11:53:48 -0500
Received: from mail-vw0-f176.google.com ([209.85.212.176]:50919)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NNUT5-0001cr-QC
	for grub-devel@gnu.org; Wed, 23 Dec 2009 11:53:47 -0500
Received: by vws6 with SMTP id 6so2431414vws.14
	for <grub-devel@gnu.org>; Wed, 23 Dec 2009 08:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=bmTGj0G77qmklIb2PkevE5W4O3RBoy5EI/V+3WFkQM0=;
	b=q3YENuoJ+/k6QTuckbL9J1sqYKLTQl5Xj8FaR/J6jOL/QkqetxOhNLDIoKI0o0IxQF
	AMVhiz0w3eoNL2bfEsQ8UnQ5VgcsgFZB9FRLPTah9yNUG2rTJPzMt1RRbc36HDLaFXuS
	4mqthPaRXa47YziFdxzklISbJWEuB6Em3vGsk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=IVJFkXL2W0NwnyCDhKjai9zlTAWhACLNDGJAhHB1mhEN+obyS4MKxudXQtCWqa1AwK
	zVTmJdWsStvBEBTrOzz+uZiSVh5RvMSdj2HW7/A83XYBltIh//+dCZRQy79NVR0srSAd
	kKjpowDZpUsIjF9vEZ7MFizU77hqh7UqazpN8=
MIME-Version: 1.0
Received: by 10.220.124.23 with SMTP id s23mr5375916vcr.31.1261587224081; Wed, 
	23 Dec 2009 08:53:44 -0800 (PST)
In-Reply-To: <4B31FC0E.1010204@labri.fr>
References: <d019d53c0912220809o18495db4paef3c035f334503f@mail.gmail.com>
	<d019d53c0912220828o7c61fd1boe67982efb494837c@mail.gmail.com>
	<4B30FCCA.1000304@labri.fr> <4B310813.8070607@gmail.com>
	<d019d53c0912222201k3bcd0288t74e048900b823347@mail.gmail.com>
	<4B31FC0E.1010204@labri.fr>
Date: Wed, 23 Dec 2009 22:23:44 +0530
Message-ID: <d019d53c0912230853u642daa4cg2102a8acb7e3a974@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fix for grub_assert_fail undefined on NetBSD and other platforms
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
X-List-Received-Date: Wed, 23 Dec 2009 16:53:53 -0000

2009/12/23 Gre'goire Sutre <gregoire.sutre@labri.fr>:
>
> For your information, I tested it on NetBSD 5.0 (with default gcc 4.1.3),
> and everything seems fine.
>


Thanks Gre'goire.  I wanted to ask you to verify, but i forgot to mention :-(



-- 
bvk.chaitanya


