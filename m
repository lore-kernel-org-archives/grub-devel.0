Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jb8j6-0002QS-VX
	for mharc-grub-devel@gnu.org; Mon, 17 Mar 2008 02:21:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jb8j5-0002Ps-DL
	for grub-devel@gnu.org; Mon, 17 Mar 2008 02:21:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jb8j3-0002P8-Ji
	for grub-devel@gnu.org; Mon, 17 Mar 2008 02:21:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jb8j3-0002P1-BH
	for grub-devel@gnu.org; Mon, 17 Mar 2008 02:21:37 -0400
Received: from ti-out-0910.google.com ([209.85.142.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Jb8j2-0002Kf-Bp
	for grub-devel@gnu.org; Mon, 17 Mar 2008 02:21:37 -0400
Received: by ti-out-0910.google.com with SMTP id a20so1616955tia.10
	for <grub-devel@gnu.org>; Sun, 16 Mar 2008 23:21:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=NyuTklq3uiFJm060HVqCS3DhS4GTIzlbY8XNYGUdh5Q=;
	b=K65EyXo8xMPmcRqgg+glW39Bfl/Su7nppE7NlRl+38BRM5XaSBjQJN/B6tucYpz0hCLpfZGphGq1U9ABTLGoo8O+GmLQVKdnk+xsdxV8kZv+F9AMDXt5zMpD5IvSC2+8V4q1mOqwLSdlcNJmMkcQ91f6aUSuO7drnvCQxFlQ+pE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Nh+ROO2Y+gqSes75q0SSEKDolGyOfKMfIRh6HzlEvCIhXFkdYXo413CKWsHmxgiPVZ/VrU2WxekcfqfgtaAsQbZbU2bBxxnloQC3VN3VTN0zhOKbW5tsvjFC+oIRL27SJRWCz4Zf6GSUo/GRP0cjZIWi8ysxorLvUXAuuHaelpk=
Received: by 10.110.42.13 with SMTP id p13mr3895590tip.34.1205734891540;
	Sun, 16 Mar 2008 23:21:31 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Sun, 16 Mar 2008 23:21:31 -0700 (PDT)
Message-ID: <ca0f59980803162321y1de9d7efxfe96ed920334f0bf@mail.gmail.com>
Date: Mon, 17 Mar 2008 14:21:31 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1205728263.2220.10.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980803050049x2d88e6a0tc10b6e91dadc7e26@mail.gmail.com>
	<ca0f59980803112226o24a602eyfafcb20151e7d37c@mail.gmail.com>
	<47D9B1CF.30801@t-online.de>
	<ca0f59980803132233l5d9f6b8em96e911bd7bca67b3@mail.gmail.com>
	<1205515683.2321.18.camel@dv>
	<ca0f59980803141258p1674d139v3a068a9d67983e8c@mail.gmail.com>
	<ca0f59980803141356t5effec06te488f5d29df6fce0@mail.gmail.com>
	<47DAE712.6070805@nic.fi>
	<ca0f59980803150034t5faf16dek227dffe156b3c9fc@mail.gmail.com>
	<1205728263.2220.10.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] cdrom access patch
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
X-List-Received-Date: Mon, 17 Mar 2008 06:21:39 -0000

On Mon, Mar 17, 2008 at 12:31 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Sat, 2008-03-15 at 15:34 +0800, Bean wrote:
>
>  > Ok, the new patch add (cd0) alias for cdrom device, the corresponding
>  > (hdN) is also present.
>  ...
>
> >       (grub_biosdisk_call_hook): Only handle (hdN) device name.
>
>  I still don't understand this part.  Maybe you could split your patch
>  into smaller parts?
>
>  Suppose we hard drives at 0x80 and 0x82 and a CD at 0x90.  We can call
>  grub_biosdisk_get_cdinfo_int13_extension() and figure out that 0x90 is
>  the boot CD, so we call it (cd0).  Then we go through the drives and
>  call them (hd0), (hd1).
>
>  If it's OK to have an alias, why not suppress of hide the original name?
>
>  At what point do we need to use the _name_ to calculate the BIOS number?
>  Why cannot we simply store that number into some field?

If we use (cd0) as primary name, there are three places where the
cdrom has to been checked.

1. make_install_device in init.c.
Here, given the boot drive number grub_boot_drive, we need to figure
out the root device name. This is outside biosdisk, can't access
device or disk.

2. grub_biosdisk_iterate in biosdisk.c
We need to calculate all the disk names belong to this device, and
call the hook. No parameter is passed.

3. grub_biosdisk_open in biosdisk.c
Given a name, we need to figure out the bios number in order to
initialize the disk parameter.

4. Some boot loader
We need use the root variable to determine the bios number.

The call order is as follows, make_install_device will always be
called at init time, grub_biosdisk_open is called when we open a disk,
and grub_biosdisk_iterate is called when we iterate disk using ls or
search.

The tricky part is how to make them all consistent. In order to do so,
we have to detect cdrom and store the number as global variable
somewhere. If we put it the kernel, it's workable, but it seems odd
because this is clearly a biosdisk related function. If we put it in
biosdisk, then kernel and boot loader would have to depend on
biosdisk, then what if we want to use ata ?

Also some thoughts about generic alias handling, it's not easy to
implement. First, we need to decide where to create the alias. We
can't create it in grub_biosdisk_open, the mapping should be made
before calling grub_biosdisk_open. We can't create it in
grub_biosdisk_iterate, as it's not necessary called before
grub_biosdisk_open. It seems we can only do it in module
initialization. But then, we need to iterate disks in order to find
the cdrom, this somehow duplicate grub_biosdisk_iterate's job. Then,
We also need to consider when to release the alias.

-- 
Bean


