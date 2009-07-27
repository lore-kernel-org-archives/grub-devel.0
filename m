Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVXHW-0005go-L0
	for mharc-grub-devel@gnu.org; Mon, 27 Jul 2009 16:58:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVXHU-0005dK-V2
	for grub-devel@gnu.org; Mon, 27 Jul 2009 16:58:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVXHQ-0005Vv-P5
	for grub-devel@gnu.org; Mon, 27 Jul 2009 16:58:48 -0400
Received: from [199.232.76.173] (port=39864 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVXHQ-0005VL-Gn
	for grub-devel@gnu.org; Mon, 27 Jul 2009 16:58:44 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:32804)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <patrik.hornik@gmail.com>) id 1MVXHQ-0000AI-20
	for grub-devel@gnu.org; Mon, 27 Jul 2009 16:58:44 -0400
Received: by bwz17 with SMTP id 17so2294999bwz.42
	for <grub-devel@gnu.org>; Mon, 27 Jul 2009 13:58:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:reply-to:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=Z4sEo7KYJL3EjjhXqU9LKz5JaubUj6tMH7oj+fdWTME=;
	b=tJFeWrLMwaMhOKqftrwGb3CxIk9ujggwMnxuLp3AOt9KG6O5RAvvq+JEj9SzlYkjMV
	TbB5FWLCErOA7u9MD/sTHYAVn7vxYK4X0WzEr8/6swEICeRq8WjSC3fjHEPGhq1SczfB
	GEov6QgXIQRWvDf783Rc3HZuWxWhNRjA62/aQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:reply-to:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=MQaeE77qXJGtXyNySIDy7RJ2hUDQpPmtwhXznKo7zsKWg8AeevFJesHqY2deRQVo6A
	ZjXunVoXryd3cSE+P7q1DmgGd6XdwCuoS9jIXGAw3B+fOgn4E8gZ/OrGW++Kde138T1I
	dkCsy/nVAH0fuyYhiohjcUDE5HZ1rKxcYLwa4=
MIME-Version: 1.0
Sender: patrik.hornik@gmail.com
Received: by 10.223.115.146 with SMTP id i18mr2994264faq.6.1248728321988; Mon, 
	27 Jul 2009 13:58:41 -0700 (PDT)
In-Reply-To: <ca0f59980907191234o286574b3j94a60760abff5eae@mail.gmail.com>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<1340f8530907191211o53119415nf7510cc1e7a89ee1@mail.gmail.com>
	<ca0f59980907191234o286574b3j94a60760abff5eae@mail.gmail.com>
Date: Mon, 27 Jul 2009 22:58:41 +0200
X-Google-Sender-Auth: 7db752f4544d8fb3
Message-ID: <1340f8530907271358g2634fe16w15d4297b1b8f30df@mail.gmail.com>
From: =?ISO-8859-1?Q?Patrik_Horn=EDk?= <patrik@dsl.sk>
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
X-List-Received-Date: Mon, 27 Jul 2009 20:58:49 -0000

Hello Bean,

it still does not work, I've tested your patch today against revision
2448 from SVN.

- grub-probe works and detects ex2 filesystem on LVM volume on RAID5 arrays=
.

- However grub on boot still does not detect filesystem on root/boot
volume. It knows root LVM volume according ls command from grub
rescue, but still goes to rescue mode with error "unknown filesystem".

- grub-install also does not work, it creates core.img without some of
needed modules. It seems that raid modules are missing, because ls in
grub rescue shows only native partitions. I've created core.img
manually to test your patch, with modules "ext2 chain pc biosdisk lvm
raid mdraid".

Patrik Horn=EDk


On Sun, Jul 19, 2009 at 21:34, Bean<bean123ch@gmail.com> wrote:
> On Mon, Jul 20, 2009 at 3:11 AM, Patrik Horn=EDk<patrik@dsl.sk> wrote:
>> Bean, should Grub2 with this patch work if the boot partition is LVM
>> volume and LVM is placed on top of RAID 5 arrays?
>
> Hi,
>
> Yeah, it should work, please try it out.
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


