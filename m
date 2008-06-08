Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K5Q4w-0004i0-0d
	for mharc-grub-devel@gnu.org; Sun, 08 Jun 2008 14:57:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K5Q4t-0004hp-G5
	for grub-devel@gnu.org; Sun, 08 Jun 2008 14:57:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K5Q4s-0004hL-6t
	for grub-devel@gnu.org; Sun, 08 Jun 2008 14:57:19 -0400
Received: from [199.232.76.173] (port=50319 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K5Q4s-0004hH-0d
	for grub-devel@gnu.org; Sun, 08 Jun 2008 14:57:18 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:47723)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K5Q4r-0002bw-GF
	for grub-devel@gnu.org; Sun, 08 Jun 2008 14:57:17 -0400
Received: by ti-out-0910.google.com with SMTP id u5so509853tia.10
	for <grub-devel@gnu.org>; Sun, 08 Jun 2008 11:57:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=lBKxKoVVd2J5Ss2DgEhZsu1eIajlzndAAd9rsSkzs3k=;
	b=vCNKosgLtTGSfm1nsXceX9Gr4Jv+XpMR/cKj4qEkacFVgRbdOvo3eChrRObDNi3KFE
	2t7TDiQjnpBZPXN/jEH/PWTiW13jHsLOebjW7UtLpDSTVj/GqRpJYKbR9HZx/luK3Ujm
	nSwwYDR4XVCX9MI1NW99zyWf+qGMK8kToLIeA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=fCDXsJjARBfj0LrZeH+LH1iUPNDeaWBe+pdBi/oTTojUw7tqU68ThBg7URQzLu7Nq0
	DEEoEq9WHWx9KP+dKCEpLDI1mkR6UW4XfPdeJrSiXQv8i878WvT5sbX99TslJHL+6SN2
	a+ksssSV4AAMYonAM/vJsyF3hSz13iHly5/pw=
Received: by 10.110.70.5 with SMTP id s5mr589484tia.21.1212951433898;
	Sun, 08 Jun 2008 11:57:13 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 8 Jun 2008 11:57:13 -0700 (PDT)
Message-ID: <ca0f59980806081157v1d6fd59ducd9998c52a2196bc@mail.gmail.com>
Date: Mon, 9 Jun 2008 02:57:13 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1212950530.8619.7.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080604233536.GA21711@thorin>
	<20080607023314.kftgc01au2o4c8sw-cebfxv@webmail.spamcop.net>
	<ca0f59980806070048g4d150845jeb8c145b14b2f7fc@mail.gmail.com>
	<1212904845.3071.52.camel@rd>
	<ca0f59980806072344mccc9ac6l7a3dcd0d41a6ba0e@mail.gmail.com>
	<1212907952.31548.2.camel@rd>
	<ca0f59980806080011w6859c047v54bf72f680893183@mail.gmail.com>
	<1212910148.14564.4.camel@rd>
	<ca0f59980806080449q1982d4f6r7d3f89b9abae9ac@mail.gmail.com>
	<1212950530.8619.7.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Sun, 08 Jun 2008 18:57:20 -0000

On Mon, Jun 9, 2008 at 2:42 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Sun, 2008-06-08 at 19:49 +0800, Bean wrote:
>
>> Can you use grub-fstest ?
>>
>> Also, the header is from
>>
>> +  grub_printf ("header: %d %d %d\n", log->first_block,
>> log->last_block, log->start_block);
>>
>> I don't know why the number doesn't show, unless log is invalid
>> pointer. Perhaps the size is invalid, try to add a debug line to show
>> the allocated size of log:
>>
>>   log = grub_malloc (sizeof (struct grub_fshelp_journal) +
>>                      grub_be_to_cpu32 (jsb->maxlen) * sizeof
>> (grub_disk_addr_t));
>
> The debug output must be getting split somewhere.  If I replace colons
> and spaces with underscores, I get some numbers.  Anyway, the
> installation with the patch is unnecessary.
>
> I made a short partition and installed grub on it, but there are no
> problems with it in qemu.
>
> But I can reproduce the problem with grub-fstest on the root partition.
>
> [root@dv grub2]# grub-fstest /dev/sda1 ls /
> lost+found/ bin/ boot/ data/ dev/ etc/ home/ lib/ lib64/ media/ mnt/
> opt/ proc/ root/ sbin/ scratchbox/ selinux/ srv/ sys/ tftpboot/ tmp/
> usr/ var/ debug/ tftpboot;4834754b
> [root@dv grub2]# grub-fstest /dev/sda1 ls /boot
>
> [root@dv grub2]# ls /
> bin   debug  home   lost+found  opt   sbin        srv
> tftpboot;4834754b  var
> boot  dev    lib    media       proc  scratchbox  sys       tmp
> data  etc    lib64  mnt         root  selinux     tftpboot  usr
> [root@dv grub2]# ls /boot
> System.map                    grub                      vmlinuz
> System.map-2.6.26-rc4-wl      initrd-2.6.26-rc4-wl.img
> vmlinuz-2.6.26-rc4-wl
> System.map-2.6.26-rc4-wl.old  memtest86+-2.01
> vmlinuz-2.6.26-rc4-wl.old
> [root@dv grub2]#
>
> As you can see, "grub-fstest /dev/sda1 ls /boot" fails to find any
> files.  Then I patched grub with your patch.  The output of the same
> command is attached (compressed).

Hi,

Thanks, can you also give me the output of dumpe2fs ?

dumpe2fs /dev/sda1

-- 
Bean


