Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g2Lr6-0004LC-5c
	for mharc-grub-devel@gnu.org; Tue, 18 Sep 2018 15:40:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44173)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1g2Lr4-0004L5-3B
	for grub-devel@gnu.org; Tue, 18 Sep 2018 15:40:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1g2Lr0-0006dX-3I
	for grub-devel@gnu.org; Tue, 18 Sep 2018 15:40:13 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229]:41536)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1g2Lqz-0006Sm-MO
	for grub-devel@gnu.org; Tue, 18 Sep 2018 15:40:10 -0400
Received: by mail-lj1-x229.google.com with SMTP id y17-v6so2845704ljy.8
	for <grub-devel@gnu.org>; Tue, 18 Sep 2018 12:40:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=InrRMHo69aFJLI5I3GeiJWICIHeO4FQMfjjgWTO+naA=;
	b=jQFXAqEjNYenKDXDjiVKGbAs8+LOF7Ry/qAn22fkmu9rD6TmXl4L3M+lJtSQFkxGfZ
	+JNrcrXnLLAYeMZPVm7FgJ3+C6cqp6ejgOR0MmKCX9StMyZHuoCA3Sm7TQ5MYjDu7f9C
	BN/sHdElc1x2Pmi0fvmdqiSrrDviCS2t8vSwQYbxVANyFVnlb8H2SIHvGu8Fu2lgyCgl
	TqNIg3XTuFWidpdKWLYIp6IPGMc4QpS9x6qH/N0r+mSMW6WH7ar+bgYCZ8+WfJYk3Poq
	awseZGHE39WgJV6RPCglQann6RZVd2oknD8oSQiPEK0phKmr7VHprLDktf5SsSKuS+nO
	FR4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=InrRMHo69aFJLI5I3GeiJWICIHeO4FQMfjjgWTO+naA=;
	b=FAE93jS02l5oILEW7J/gR0+puetzO0G7HfHdCZfmeCOSNK5i7EaQPAfQZASrwWLtgB
	mHTSI/iIpACW0QjIyU1zpOLuXyF9uHEZbAqa4NYfaao8wDmKvNcnVsy+Y3W7o0GcFy0T
	Y0qSeB/Bzktjkd6pwfFdm/n64ecS9IofxjWOKrzBnfL3A5UA8rCRoY0nGG+0JS+4UPVw
	aGrIQVeVf6kJ71Wp8rCrhQOizIcye/OZ+i+KtvG5wzbwQslzFhosaDCteNjLTFwiAN1W
	j+AzWVENxBg9QkAmDHbopz98+8NvgB/Hexl77nIMzrMOGVUZvoYvOIDWG9wSrGYDN4cQ
	PsmQ==
X-Gm-Message-State: APzg51DMvM5mlPBIO7tpjzqxGHPjuZ0eNDsqVxemjIOedsvHIZMS53/5
	syfuOSKSBD2keMkv2KILb6oismG5a7069ppSFIvCpQ==
X-Google-Smtp-Source: ANB0VdaQKnCCcrZvww/4tRSvKl2kV2PhW8Ih9bhwf3ebQmZdMZNTi5Ll2Y6FErK3q8hcJyTGWYXSDY+Qdb8eD9GgM/E=
X-Received: by 2002:a2e:b007:: with SMTP id
	y7-v6mr19145009ljk.22.1537299607595; 
	Tue, 18 Sep 2018 12:40:07 -0700 (PDT)
MIME-Version: 1.0
Sender: chris@colorremedies.com
Received: by 2002:ab3:5697:0:0:0:0:0 with HTTP; Tue, 18 Sep 2018 12:40:06
	-0700 (PDT)
X-Originating-IP: [69.7.113.20]
In-Reply-To: <CAJCQCtQwQUuL1McMoLG-SYfuB6ckD5Xxs7ZzcKVXGrV7RWU6jw@mail.gmail.com>
References: <CAJCQCtQwQUuL1McMoLG-SYfuB6ckD5Xxs7ZzcKVXGrV7RWU6jw@mail.gmail.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Tue, 18 Sep 2018 13:40:06 -0600
X-Google-Sender-Auth: lCE1eb4dS00J9LeCL31iiVWSf-E
Message-ID: <CAJCQCtQABdpB17_MG9j5B_e_T7v986aRvvfH0d0KK5JU2nNx4w@mail.gmail.com>
Subject: Re: grubenv on md, Btrfs, LUKS, etc
To: Chris Murphy <lists@colorremedies.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::229
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 18 Sep 2018 19:40:14 -0000

On Mon, Sep 17, 2018 at 10:59 PM, Chris Murphy <lists@colorremedies.com> wrote:
> Hi,
>
> GRUB code can certainly read files that are on Btrfs, md devices,
> LUKS, LVM, and so on. But GRUB code can also write to the physical
> block for grubenv - but are there safe guards that prevent it from
> doing so if grubenv is on something like Btrfs, mdadm raid5, LUKS?
>
> And also what about XFS? This used to be safe, but now with reflink
> support, grubenv could be reflink copied, meaning any overwrite is
> disallowed and must be COW'd. How is that handled?
>
> I'm pretty sure on Btrfs GRUB knows is can't write to grubenv, I'm
> just curious about the other cases.

OK so it allows me to create a grubenv on Btrfs without any complaint.
Will the bootloader actually try to write to this if grub.cfg contains
save_env?

$ sudo grub2-editenv --verbose grubenv create
[sudo] password for chris:
[chris@f29h ~]$ ll
-rw-r--r--. 1 root  root     1024 Sep 18 13:37 grubenv
[chris@f29h ~]$ stat -f grubenv
  File: "grubenv"
    ID: ac9ba8ecdce5b017 Namelen: 255     Type: btrfs
Block size: 4096       Fundamental block size: 4096
Blocks: Total: 46661632   Free: 37479747   Available: 37422535
Inodes: Total: 0          Free: 0
[chris@f29h ~]$


-- 
Chris Murphy

