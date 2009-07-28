Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVdME-0004Vx-6x
	for mharc-grub-devel@gnu.org; Mon, 27 Jul 2009 23:28:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVdMC-0004Vk-SQ
	for grub-devel@gnu.org; Mon, 27 Jul 2009 23:28:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVdM7-0004VP-Gp
	for grub-devel@gnu.org; Mon, 27 Jul 2009 23:28:03 -0400
Received: from [199.232.76.173] (port=43524 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVdM7-0004VM-B7
	for grub-devel@gnu.org; Mon, 27 Jul 2009 23:27:59 -0400
Received: from rv-out-0708.google.com ([209.85.198.243]:27609)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MVdM6-0005vo-UY
	for grub-devel@gnu.org; Mon, 27 Jul 2009 23:27:59 -0400
Received: by rv-out-0708.google.com with SMTP id f25so1517220rvb.6
	for <grub-devel@gnu.org>; Mon, 27 Jul 2009 20:27:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=/CyI7N83YQICqIOe7Hm4wpDjytMzG6npEDXcGEhKMCA=;
	b=W4x7MLgFxUEtVqPw4k0hw5mLjZeTSL8l07SGPIZ77wnEgiskkTTdFJUkfILQr5/94Z
	w4ZwP0DU8dan0SF9VzjbOX7t9div+3gwP8/Q9t2puKVVp5/FSL2Py9YQpG/AQMBSmH0i
	NwCDMLf21w52YjjvmHrsAiSXr3sxFygDMBYwc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=xu6bdw1O6ZpJXtYS0TiK3pyYJy6RG7jgF85sDHqK22dI53DojJLb4DucMyYa74PAN/
	ZoVdlcFhoOxcQCa2GTgoPZndz0+peW/nMbycNufI1dzg6z+arK2cJUvYcwiSekvE10dy
	yI+aYiQPMDepGBCZKT+1Zj0gkeV8nDsX1HyH4=
MIME-Version: 1.0
Received: by 10.140.134.15 with SMTP id h15mr4497152rvd.152.1248751677843; 
	Mon, 27 Jul 2009 20:27:57 -0700 (PDT)
In-Reply-To: <1340f8530907271358g2634fe16w15d4297b1b8f30df@mail.gmail.com>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<1340f8530907191211o53119415nf7510cc1e7a89ee1@mail.gmail.com>
	<ca0f59980907191234o286574b3j94a60760abff5eae@mail.gmail.com>
	<1340f8530907271358g2634fe16w15d4297b1b8f30df@mail.gmail.com>
Date: Tue, 28 Jul 2009 11:27:57 +0800
Message-ID: <ca0f59980907272027o6fb0df5fk640cd35e79ce6a5f@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for LVM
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
X-List-Received-Date: Tue, 28 Jul 2009 03:28:05 -0000

On Tue, Jul 28, 2009 at 4:58 AM, Patrik Horn=EDk<patrik@dsl.sk> wrote:
> Hello Bean,
>
> it still does not work, I've tested your patch today against revision
> 2448 from SVN.
>
> - grub-probe works and detects ex2 filesystem on LVM volume on RAID5 arra=
ys.
>
> - However grub on boot still does not detect filesystem on root/boot
> volume. It knows root LVM volume according ls command from grub
> rescue, but still goes to rescue mode with error "unknown filesystem".
>
> - grub-install also does not work, it creates core.img without some of
> needed modules. It seems that raid modules are missing, because ls in
> grub rescue shows only native partitions. I've created core.img
> manually to test your patch, with modules "ext2 chain pc biosdisk lvm
> raid mdraid".

Hi,

Perhaps the install script still has problem to determine the correct
modules, maybe you can try to this list manually:

"ext2 chain pc biosdisk raid mdraid lvm".

The order is important, lvm must be loaded after raid and mdraid.

--=20
Bean


