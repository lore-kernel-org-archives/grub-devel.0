Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDPTz-0006qf-SF
	for mharc-grub-devel@gnu.org; Mon, 30 Jun 2008 15:56:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDPTy-0006pp-BF
	for grub-devel@gnu.org; Mon, 30 Jun 2008 15:56:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDPTx-0006pH-Pl
	for grub-devel@gnu.org; Mon, 30 Jun 2008 15:56:13 -0400
Received: from [199.232.76.173] (port=39716 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDPTx-0006p5-Ag
	for grub-devel@gnu.org; Mon, 30 Jun 2008 15:56:13 -0400
Received: from fk-out-0910.google.com ([209.85.128.184]:39941)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <trantorvega@gmail.com>) id 1KDPTw-0004Pj-P9
	for grub-devel@gnu.org; Mon, 30 Jun 2008 15:56:13 -0400
Received: by fk-out-0910.google.com with SMTP id 18so1509903fkq.10
	for <grub-devel@gnu.org>; Mon, 30 Jun 2008 12:56:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=zWHL8LDuUSa2dAFYwZtdCd3RTNOoGB6NDRO0cNjRAVo=;
	b=tPAaGLuO1zycnxzGbV3ppNVwqktFc7dXi7hQmuT7cH6yFCsesp06IVDwg7PrlHIDDO
	y43iMDHT2wDhSezQ8uKsYF37PZ9AjYHH6gY6QWbx9Hh9p4KXhtXZZmFrOXo1sFvabCKE
	2DKD4nI5ov5Vcssle/I+rVf9rbU0a+zihMvmM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=GxHyeT9PptD8WiG8Y1ZSzLFpi1jPc0EAj7/FGrKwWKEQ7c0xubMYRVHTF+wlODKo0P
	ChN7OpHSfZsAr9jJMY9oYUfx73JgpddQAwtUICP73pW5jKC8V9UjgnlpQ3vrHhVkEvfz
	LNmD6R0NLSiBPvE6nU0us07mvrMm79l+VRFi0=
Received: by 10.78.83.15 with SMTP id g15mr1441049hub.58.1214855769223;
	Mon, 30 Jun 2008 12:56:09 -0700 (PDT)
Received: by 10.78.132.19 with HTTP; Mon, 30 Jun 2008 12:56:08 -0700 (PDT)
Message-ID: <10d077c60806301256l52a43f71x56f1f1fb5d5956a0@mail.gmail.com>
Date: Mon, 30 Jun 2008 21:56:08 +0200
From: "Fulvio Scapin" <trantorvega@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <891e76af0806291928r242db017wd0891a67f2301e68@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_16254_5854139.1214855769219"
References: <891e76af0806291928r242db017wd0891a67f2301e68@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix chainloding + Chainloading into logical partitions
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
X-List-Received-Date: Mon, 30 Jun 2008 19:56:14 -0000

------=_Part_16254_5854139.1214855769219
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

2008/6/30 Lucas Gadani <lgadani@gmail.com>:

> Hello,
>
> This is my first patch for GRUB, and I haven't found any coding
> styles/formatting, nor developer documentation, so, if there's
> something wrong, please, forgive me and point me to the right
> direction.
>
> Current implementation of the chainloading code does not work, cause
> it reads the partition table from the first sector of the root device,
> and the root device does not contain partition information. I've
> changed the way partition table are loaded, keeping a copy of the
> partition entry in grub_partition_t structs data field, and just
> loading this information in the correct address when chainloading.
> I've also changed the logical partitions start address to point to the
> actual disk sector, instead of pointing to the sector relative to the
> beginning of the extended partition, so we can now boot into logical
> partitions (for example, syslinux doesn't boot if the partition table
> doesn't map to the correct disk sector).
>
> Any comments are appreciated.
>
> --
> Lucas
>
Thank you so much for this. I've been having problem for weeks trying to
boot some syslinux-bootable partitions on a usb stick. I knew of the problem
but lacked the necessary knowledge to contribute myself. I've just begun to
try the patched grub, but until now performs as expected.
Something that might be related: I've created a stick with a GPT label, and
I get partitions to boot using syslinux, or rather, they all boot until the
fourth. The fifth and the following ones don't, even when I clone the
contents of another partition which does boot.
I suspect a similar problem to the one you've addressed.
Thanks again for the effort.

------=_Part_16254_5854139.1214855769219
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<br><br><div class="gmail_quote">2008/6/30 Lucas Gadani &lt;<a href="mailto:lgadani@gmail.com">lgadani@gmail.com</a>&gt;:<br><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Hello,<br>
<br>
This is my first patch for GRUB, and I haven&#39;t found any coding<br>
styles/formatting, nor developer documentation, so, if there&#39;s<br>
something wrong, please, forgive me and point me to the right<br>
direction.<br>
<br>
Current implementation of the chainloading code does not work, cause<br>
it reads the partition table from the first sector of the root device,<br>
and the root device does not contain partition information. I&#39;ve<br>
changed the way partition table are loaded, keeping a copy of the<br>
partition entry in grub_partition_t structs data field, and just<br>
loading this information in the correct address when chainloading.<br>
I&#39;ve also changed the logical partitions start address to point to the<br>
actual disk sector, instead of pointing to the sector relative to the<br>
beginning of the extended partition, so we can now boot into logical<br>
partitions (for example, syslinux doesn&#39;t boot if the partition table<br>
doesn&#39;t map to the correct disk sector).<br>
<br>
Any comments are appreciated.<br>
<br>
--<br>
<font color="#888888">Lucas<br>
</font></blockquote><div>Thank you so much for this. I&#39;ve been having problem for weeks trying to boot some syslinux-bootable partitions on a usb stick. I knew of the problem but lacked the necessary knowledge to contribute myself. I&#39;ve just begun to try the patched grub, but until now performs as expected.<br>
Something that might be related: I&#39;ve created a stick with a GPT label, and I get partitions to boot using syslinux, or rather, they all boot until the fourth. The fifth and the following ones don&#39;t, even when I clone the contents of another partition which does boot.<br>
I suspect a similar problem to the one you&#39;ve addressed.<br>Thanks again for the effort.<br><br></div></div>

------=_Part_16254_5854139.1214855769219--


