Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KiKL0-0004s6-34
	for mharc-grub-devel@gnu.org; Tue, 23 Sep 2008 22:42:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KiKKy-0004s1-7d
	for grub-devel@gnu.org; Tue, 23 Sep 2008 22:42:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KiKKw-0004rp-9L
	for grub-devel@gnu.org; Tue, 23 Sep 2008 22:42:43 -0400
Received: from [199.232.76.173] (port=42137 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KiKKw-0004rm-6z
	for grub-devel@gnu.org; Tue, 23 Sep 2008 22:42:42 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:36006)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KiKKv-0002SW-PS
	for grub-devel@gnu.org; Tue, 23 Sep 2008 22:42:42 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1605607tia.10
	for <grub-devel@gnu.org>; Tue, 23 Sep 2008 19:42:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=REOVaIOFh60RO+4LnV6MBhxVM//BgqzfbEgpnBXlVLQ=;
	b=Xk37mnxuBKVebOObwE31B8zycgDb9TuFtPUbV2Qznca4knWQ75GN4JFRhB3BrDdD+9
	xbe+My0NmSVHjrDbvkcmYmHLdIt/tSFuF5F0MULmg+8tyipK8ruZ1xfLBLOgtbbjYlyM
	cIqLVl/RbDqOml/YKLk1WaTiBjlu62O/ARz7g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=MJI0gzgripVx8dywLOJlasVHYxCaGEmjPLURsmbn379Y3hvQiIlf+uHq49aTNxgSpC
	UtMJrgz8Xuln+cIMe77Bh6YTSbAoGlyntkuVvQc5OLxGmO+35SSsT8GfQ7YfFiUJe3bC
	PYme38MNg3zd2X/2xAZir08IdtjIVmkw62Ymk=
Received: by 10.110.109.12 with SMTP id h12mr8388227tic.34.1222224160231;
	Tue, 23 Sep 2008 19:42:40 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 23 Sep 2008 19:42:40 -0700 (PDT)
Message-ID: <ca0f59980809231942x5c897a5fqb6da3d89351d4bf4@mail.gmail.com>
Date: Wed, 24 Sep 2008 10:42:40 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48D916F7.10001@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <200809232051.22749.bakshi12@gmail.com> <48D916F7.10001@nic.fi>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 summer code theme in debian?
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
X-List-Received-Date: Wed, 24 Sep 2008 02:42:44 -0000

On Wed, Sep 24, 2008 at 12:19 AM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wr=
ote:
> J.Bakshi wrote:
>> In my debian lenny, the grub2 has very simple look. I know it can be twe=
ak to
>> get ubuntu style graphical grub2 interface. After searchine google I hav=
e
>> found the Grub2 summer code project 2008 and I have downloaded the theme
>> folder. But I can't understand how to include the theme file in grub.cfg=
.
>> Please let me know how to use those theme with grub.cfg.
>
> Integration of the Summer of Code 2008 codes are still work-in-progress.
> So at this time this is not possible. You have to wait a bit in order
> integration to be completed.

Hi Vesa,

The integration process seems to be halted, I wonder if there is
something wrong. IMO, we can commit the patch if there is no serious
breakage, we can fix minor issues later.

--=20
Bean


