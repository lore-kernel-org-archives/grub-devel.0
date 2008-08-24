Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KXIEM-0008S3-OG
	for mharc-grub-devel@gnu.org; Sun, 24 Aug 2008 12:14:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KXIEK-0008Rv-TL
	for grub-devel@gnu.org; Sun, 24 Aug 2008 12:14:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KXIEG-0008Ni-G4
	for grub-devel@gnu.org; Sun, 24 Aug 2008 12:14:15 -0400
Received: from [199.232.76.173] (port=45920 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KXIEG-0008NV-8u
	for grub-devel@gnu.org; Sun, 24 Aug 2008 12:14:12 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:43664)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KXIEF-00088E-QU
	for grub-devel@gnu.org; Sun, 24 Aug 2008 12:14:12 -0400
Received: by ti-out-0910.google.com with SMTP id u5so694274tia.10
	for <grub-devel@gnu.org>; Sun, 24 Aug 2008 09:14:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=O9qOwcQnzAf63DNCmKyYz0vGKmjJpYfwYFEV8/UVfM4=;
	b=A014GZnPmMNkBjfbIlH9Wx7kEBsbJr61W8JTqWsHdrXN5MU9MrgYVBhzlnCMzCyADf
	n3BYk+UGcjdSZAkd1GJneHnJ2eRRsYtpCOwWKOl+TYl8iO2kyNn/MrCL7nm09QGcGCVI
	UDoXXU5lV1y8H0C1YOFZ8XKUFWdIZZpgce9J8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=cHjZoFz+v3ihKh6Q//qEfMAgcRVCfMb2oRZFZdgBQpWgopIzB5rMDdeLd0+/RWAvUl
	VRkZUSlfD6a3Hd2niZ4+gPytP2KF0Y3LynGNglCHObUorSBVQVYE3KSSUVDOJ9qeEo25
	2jtj2DuWOYzjL+Wq2vJTzrjrzYJ7dkZyqHt7w=
Received: by 10.110.103.5 with SMTP id a5mr3886032tic.2.1219594449809;
	Sun, 24 Aug 2008 09:14:09 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 24 Aug 2008 09:14:09 -0700 (PDT)
Message-ID: <ca0f59980808240914yac8a91bo97cfea1cd893b85@mail.gmail.com>
Date: Mon, 25 Aug 2008 00:14:09 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48B1868A.8050608@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <ca0f59980808230711t2fdabb4ev448f2851c7e77222@mail.gmail.com>
	<48B156D5.4020203@t-online.de>
	<ca0f59980808240712p4decc5e7s22f94e48edf37c7b@mail.gmail.com>
	<48B1868A.8050608@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Mingw support for grub2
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
X-List-Received-Date: Sun, 24 Aug 2008 16:14:17 -0000

On Mon, Aug 25, 2008 at 12:04 AM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wr=
ote:
> Bean wrote:
>> Yes, it works, although mingw can't use device names like /dev/sda,
>> but it can use windows special name //./PHYSICALDRIVE0.
>
> That should be with back slashes ('\'). Or is there some hack somewhere
> to support that?

Hi,

Mingw would translate / to \, so both are ok. But using / is more
clear, as \ is the escape character in cygwin shell, so we need to use
two of them, \\\\.\\PHYSICALDRIVE0.

--=20
Bean


